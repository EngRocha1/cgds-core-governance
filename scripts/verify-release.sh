#!/usr/bin/env bash
# CGDS-TST-045 — the deploy gate. Fail closed.
# Homologation and production call this same file.
# There is no --skip-sbom flag on purpose.
#
# Usage:
#   CGDS_TARGET=hml \
#   CGDS_KEY=REPLACE_KMS_URI_OR_PUBKEY \
#   CGDS_IDENTITY=REPLACE_OIDC_SUBJECT \
#   CGDS_ISSUER=REPLACE_OIDC_ISSUER \
#   ./scripts/verify-release.sh registry.example/core/service@sha256:HEX
#
# CGDS_TARGET=prod is allowed only for the real deploy job.
# Negative tests must set CGDS_TARGET=hml. Any other value is refused.

set -euo pipefail

if [[ "${CGDS_TARGET:-}" != "hml" && "${CGDS_TARGET:-}" != "prod" ]]; then
  echo "REFUSED: set CGDS_TARGET=hml or CGDS_TARGET=prod" >&2
  exit 2
fi

IMAGE="${1:-}"
if [[ ! "$IMAGE" =~ @sha256:[0-9a-f]{64}$ ]]; then
  echo "REFUSED: argument must be name@sha256:<64 hex>. Tags are not accepted." >&2
  exit 2
fi

DIGEST_HEX="${IMAGE##*sha256:}"
: "${CGDS_KEY:?REFUSED: CGDS_KEY is required}"
: "${CGDS_IDENTITY:?REFUSED: CGDS_IDENTITY is required}"

for bin in cosign python3; do
  command -v "$bin" >/dev/null || { echo "REFUSED: $bin not installed" >&2; exit 2; }
done

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

COSIGN_ARGS=(--key "$CGDS_KEY")
if [[ -n "${CGDS_ISSUER:-}" ]]; then
  COSIGN_ARGS+=(--certificate-identity "$CGDS_IDENTITY" --certificate-oidc-issuer "$CGDS_ISSUER")
fi

echo "CHECK provenance for $DIGEST_HEX"
cosign verify-attestation "${COSIGN_ARGS[@]}" --type slsaprovenance "$IMAGE" >"$WORK/prov.json"

echo "CHECK cyclonedx for $DIGEST_HEX"
cosign verify-attestation "${COSIGN_ARGS[@]}" --type cyclonedx "$IMAGE" >"$WORK/sbom.json"

python3 - "$WORK" "$DIGEST_HEX" <<'PY'
import base64, json, sys
work, digest = sys.argv[1], sys.argv[2].lower()

def payloads(path):
    raw = open(path).read().strip()
    try:
        data = json.loads(raw)
        docs = data if isinstance(data, list) else [data]
    except json.JSONDecodeError:
        docs = [json.loads(line) for line in raw.splitlines() if line.strip()]
    out = []
    for doc in docs:
        payload_b64 = doc.get("payload") or doc.get("dsseEnvelope", {}).get("payload")
        if not payload_b64:
            raise SystemExit("REFUSED: attestation envelope has no payload")
        out.append(json.loads(base64.b64decode(payload_b64)))
    if not out:
        raise SystemExit("REFUSED: no attestation payload")
    return out

def predicate(statement):
    pred = statement.get("predicate")
    if pred is None:
        raise SystemExit("REFUSED: statement without predicate")
    return pred

prov = predicate(payloads(f"{work}/prov.json")[0])
bom = predicate(payloads(f"{work}/sbom.json")[0])

ext = (prov.get("buildDefinition") or {}).get("externalParameters") or {}
if not ext:
    # SLSA v0.2 kept parameters under invocation.environment or invocation.parameters
    ext = (prov.get("invocation") or {}).get("parameters") or {}
serial_expected = str(ext.get("sbomSerial") or "")
serial_got = str(bom.get("serialNumber") or "")
if not serial_expected or serial_expected != serial_got:
    raise SystemExit(
        f"REFUSED: sbom serial mismatch provenance={serial_expected or 'missing'} sbom={serial_got or 'missing'}"
    )

comp = ((bom.get("metadata") or {}).get("component") or {})
hashes = [str(h.get("content", "")).lower() for h in (comp.get("hashes") or []) if h.get("alg") == "SHA-256"]
if digest not in hashes:
    raise SystemExit(f"REFUSED: SBOM component hash missing or not {digest}")

props = {p.get("name"): p.get("value") for p in (comp.get("properties") or [])}
if not props.get("cgds:commit") or not props.get("cgds:workflow"):
    raise SystemExit("REFUSED: SBOM missing cgds:commit or cgds:workflow")

commit = str(ext.get("commit") or props.get("cgds:commit"))
workflow = str(ext.get("workflow") or props.get("cgds:workflow"))
if props.get("cgds:commit") != commit or props.get("cgds:workflow") != workflow:
    raise SystemExit("REFUSED: SBOM commit or workflow does not match provenance parameters")

print("ACCEPTED", digest, "serial", serial_got, "commit", props.get("cgds:commit"))
PY

echo "ACCEPTED $IMAGE"
exit 0
