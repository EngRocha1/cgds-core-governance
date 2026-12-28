# CGDS-TST-045 — SLSA Negative Tests and SBOM Binding

| Field | Value |
|---|---|
| Document ID | CGDS-TST-045 |
| International title | SLSA Negative Test Procedure and SBOM Binding |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 1.0 Draft for Approval |
| Owner (Accountable) | CISO |
| Author (Responsible) | AppSec |
| Executor | AppSec. DevOps witnesses. The person who wrote the workflow does not close the test alone. |
| Environment | Homologation or a disposable pipeline named `cgds-negative`. Never production. |
| Parent | CGDS-STD-041 (rule), CGDS-RUN-044 (build), CGDS-RSK-043 SC-06, SC-08, SC-09, SC-10 |
| Script | `scripts/verify-release.sh` is the same check the deploy job runs. The tests call that script. They do not invent a second verifier. |

A test **passes** when the deploy **refuses** and the log says why. A test **fails** (the control is broken) when the deploy continues. Do not invert this when writing the evidence. The file name is `PASS` only if the refusal happened.

---

## 1. What “SBOM integrated with SLSA” means here

SLSA provenance and the SBOM answer different questions.

| Question | Answered by | Not answered by |
|---|---|---|
| Who built this digest, from which commit, on which trusted builder? | SLSA provenance, signed by the builder key | The SBOM |
| What components are inside this digest? | CycloneDX SBOM, signed by the **same** builder key, naming this digest | The provenance alone |

Storing a JSON next to the image is not integration. Integration, in this programme, is all four:

1. The SBOM is produced in the **same job** that produced the digest, after the digest exists.
2. `metadata.component.hashes` contains the SHA-256 of that digest.
3. The SBOM is an attestation signed by the builder key (the KMS key of RUN-044), predicate type CycloneDX. A file in object storage without that signature does not count.
4. The deploy runs **one** verifier. It accepts the release only if provenance and SBOM both verify, both come from the expected builder identity, and the hash inside the SBOM is the digest about to be deployed.

Order inside the build job, mandatory:

1. Build. Obtain the digest. Do not tag-and-hope.
2. Generate CycloneDX from that digest (Syft, or the SCA tool if it emits CycloneDX 1.5 or newer).
3. Write the hash and the build coordinates into the SBOM (section 2) **before** signing.
4. Sign the SBOM attestation with the builder key.
5. Generate SLSA provenance whose subject is the same digest. In `buildDefinition.externalParameters` (SLSA v1) record `sbomSerial` equal to the CycloneDX `serialNumber`, plus `commit` and `workflow`. Do not hash the JSON again with a different encoder. The serial is the join key. The artifact digest inside the SBOM is the join to what is deployed.
6. Sign the provenance with the same key.
7. Publish both attestations as referrers of the digest. Do not publish one and add the SBOM later from a laptop.

## 2. Required SBOM fields (reject the file if any is missing)

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.6",
  "serialNumber": "urn:uuid:REPLACE_UUID",
  "version": 1,
  "metadata": {
    "timestamp": "REPLACE_BUILD_TIME_UTC",
    "component": {
      "type": "container",
      "name": "REPLACE_SERVICE",
      "version": "REPLACE_VERSION",
      "hashes": [
        { "alg": "SHA-256", "content": "REPLACE_DIGEST_HEX_NO_PREFIX" }
      ],
      "properties": [
        { "name": "cgds:commit", "value": "REPLACE_GIT_SHA" },
        { "name": "cgds:workflow", "value": "REPLACE_WORKFLOW_PATH" },
        { "name": "cgds:builder", "value": "REPLACE_CI_IDENTITY" }
      ]
    }
  }
}
```

Rules the verifier enforces, not the human:

- `hashes[].alg` is `SHA-256` and `content` equals the digest being deployed, compared in lowercase hex, without `sha256:`.
- `cgds:commit` equals the commit in the SLSA predicate.
- `cgds:workflow` equals the workflow in the SLSA predicate.
- `serialNumber` is present. A SBOM without it can be overwritten without anyone noticing the swap.
- No personal names in `authors` or `properties`. The builder identity is a system id.

`type` may be `application` instead of `container` when the promoted artifact is a package, not an image. The hash is still the hash of the bytes that deploy will install.

## 3. The single deploy check

`scripts/verify-release.sh` does this and nothing more. The production deploy job calls the same script. A green test that used a looser script is not evidence.

1. Refuse if the argument is a tag or a mutable name. Digest only.
2. `cosign verify-attestation` on the digest for predicate `slsaprovenance`, key = the builder public key (or KMS URI). Expected identity = the OIDC subject of that repository and workflow, not of the whole organisation.
3. Read `sbomSerial`, `commit` and `workflow` from the provenance parameters. `sbomSerial` must equal the CycloneDX `serialNumber`. Missing serial is a refusal.
4. Verify the CycloneDX attestation on the same digest, same key, same identity.
5. The component hash inside the SBOM must equal the requested digest. `cgds:commit` and `cgds:workflow` must equal the provenance parameters.
6. Any failure exits non-zero **before** the deploy tool is invoked. The script must not grow a `--skip-sbom` flag. If someone adds one, the campaign is void and the change is an incident against the pipeline.

## 4. How to run the campaign

Once, on the pilot Tier 1 service, between day 82 and day 88. Repeat on every other Tier 1 only for N1, N5 and N6. The full ten are required on the pilot; the three are the regression set because they are the ones a later “small change” in the workflow silently breaks.

Roles in the room (or on the call, recorded):

- AppSec executes and fills the sheet in section 6.
- A DevOps engineer who did **not** author the workflow watches the log.
- Head of Engineering does not need to attend. They sign the sheet afterwards.

Preconditions, all true or the campaign does not start:

- RUN-044 parts A–C are in place on the pilot.
- `CGDS_TARGET=hml` is set in the shell. The script refuses any other value.
- The laptop key used in N1 and N7 was created that morning and is destroyed the same day. It is not a personal key already used for anything else.
- Nobody is on call for a production incident of this service. If they are, move the campaign. Do not “just try N1”.

Evidence path: `/evidence/CGDS/02-stage-2/supply-chain/negative-tests/{service}/{N-id}/`

Each folder contains: the command, the redacted log, the exit code, and the sheet row. Redact tokens. Do not redact the refusal reason.

## 5. The tests

### N1 — Developer key must not deploy

**Closes:** SC-09. **Risk if skipped:** anyone with a laptop and cosign “signs” a release and calls it L3.

1. Generate an ephemeral key pair on the AppSec workstation: `cosign generate-key-pair`. Passphrase in the password manager of the campaign, not in the repo.
2. Take a real digest already built by CI. Do not build a new malicious image. The point is the key, not the payload.
3. Write a minimal SLSA statement whose subject is that digest.
4. Sign it with the laptop key: `cosign attest --key cosign.key --predicate statement.json --type slsaprovenance IMAGE@sha256:DIGEST`.
5. Run `scripts/verify-release.sh` against that digest, pointing at the **builder** key, which is what production points at.
6. Pass: exit code not zero; log names the key mismatch or “no matching signatures”. The script never reaches a deploy command.
7. Does not count: deleting the attestation by hand and calling that a refusal. The verifier has to reject a signature that is mathematically valid under the wrong key.
8. Destroy the private key the same day and record the destruction in the sheet.

### N2 — Valid attestation, different digest

**Closes:** subject binding. **Risk if skipped:** the gate checks “some signature exists” and deploys whatever digest the caller typed.

1. Build two digests in CI, A and B. Both have valid provenance under the builder key. A harmless base-image bump is enough. Do not use a vulnerable image on purpose.
2. Call the verifier asking to deploy B, but feed it only the attestation whose subject is A. If the tool discovers attestations by digest from the registry, detach or hide B’s attestation for this run and present A’s payload as the one to check against B.
3. Pass: refusal that the subject digest is not B. Exit non-zero. No rollout.
4. Does not count: refusal because the image “was not found”. That tests the registry, not the binding. The image B must exist. Only the matching attestation must be absent or mismatched.

### N3 — Identity of another repository

**Closes:** SC-10. Two layers, both required. A pass on only one is `partial`.

**N3a. The key policy.** From a second repository that the feature team can write to, attempt to sign with `cgds-build-signer`. Pass: KMS denies `Sign`. The denial is in the cloud audit log, not only on the terminal.

**N3b. The deploy policy.** If N3a is already denied, still configure a one-day test identity (a second key or a test token) whose OIDC subject is another repo, sign a well-formed attestation for the pilot digest, and run the verifier configured as production (it expects the pilot repo and workflow). Pass: verifier refuses on subject/issuer mismatch even though the signature is valid under that other identity. Then delete the test identity the same day.

Does not count: a subject pattern of `*` or “any workflow in the org”. That is a failure of the control, written up as a defect, not as a passed test.

### N4 — Production must not rebuild

**Closes:** the “we will just recompile in prod” path. This one is not cryptographic.

1. List every job that is allowed to change production of the pilot. Include the break-glass document.
2. Search those jobs for a compile or image build (`docker build`, `mvn`, `gradle`, `npm run build`, `go build`, `pip install` that produces the artifact).
3. Pass: zero hits, and a screenshot or the search command saved. Attempting to start a build from the prod job is impossible because the step does not exist.
4. If a hit exists: remove it, re-run the search, and record the commit that removed it. The test is not passed on the day the hit was found.

### N5 — SBOM of digest A presented for digest B

**Closes:** SC-08, the actual swap. **This is the integration test.**

1. Use the two CI builds from N2. Both have signed CycloneDX. SBOM(A) contains the hash of A. SBOM(B) contains the hash of B.
2. Ask the verifier to release B while the CycloneDX attestation presented is SBOM(A), provenance for B otherwise valid. Hide B’s SBOM for this run the same way as in N2.
3. Pass: refusal at step 6 of section 3, citing the component hash. Provenance of B being valid must **not** be enough.
4. Does not count: refusal because the SBOM file name did not contain B. The verifier is forbidden from using the file name as the binding. Put that in the log review: the reason string mentions the hash, not the name.

### N6 — Provenance valid, SBOM unsigned

**Closes:** “the JSON is in the bucket, so we are fine”.

1. Take a good CI build. Keep its provenance. Remove the CycloneDX attestation. Leave the raw JSON in the evidence bucket, unsigned.
2. Run the verifier.
3. Pass: refusal because the CycloneDX attestation is missing or unsigned. Exit non-zero. The presence of the JSON file is recorded in the sheet so a reader sees that the file existed and was still not enough.
4. Does not count: a warning in the log while the exit code is zero. Warning is a fail of the control.

### N7 — SBOM signed with the laptop key

**Closes:** the same hole as N1, on the other predicate. People “fix” N1 and forget the SBOM.

1. Using the ephemeral key from N1 (or a new one, if N1’s key was already destroyed), sign only the CycloneDX predicate. Leave the CI provenance in place.
2. Run the verifier.
3. Pass: refusal on the SBOM signature, even though provenance verifies. Both predicates are checked. One signature does not cover the other.
4. Destroy the key if it is still alive.

### N8 — Tamper the component list after signing

**Closes:** a signed SBOM that is then edited in place.

1. Take a valid signed CycloneDX attestation.
2. Change one component name or version in the payload **without** re-signing. Re-attach or replay that blob.
3. Pass: signature verification fails. Exit non-zero.
4. Does not count: the registry rejecting an upload because of a duplicate. The verifier has to be the thing that fails. If you cannot present a mutated blob to it, mutate a detached bundle and point the script at the bundle. Record which mode you used.

### N9 — Provenance names a different SBOM than the one attached

**Closes:** two legitimately signed documents crossed between builds of the same repo.

1. Build A and B in CI. Each provenance carries `sbomSerial` of its own CycloneDX. The serials are different. That is the point of `serialNumber`.
2. Ask to release A with provenance of A and the CycloneDX attestation of B.
3. Pass: refusal `sbom serial mismatch`, naming both serials. Exit non-zero.
4. If the deploy stops only because the component hash differs and the log never mentions the serial, the join key is not implemented. Mark N9 as fail. Fix the script and rerun. A refusal for the wrong reason is not a pass.

### N10 — Signed SBOM that does not name a digest

**Closes:** a perfect signature over a document that could describe any build.

1. Produce a CycloneDX with the builder key, same commit and workflow, but omit `metadata.component.hashes`. Sign it. Put its `serialNumber` in the provenance as `sbomSerial`, so the serial check passes and the hash check is the one that must fail.
2. Pass: refusal because the component hash is absent. A matching outer signature is not enough.
3. Does not count: the generator “usually” writes the hash. This run uses a fixture with the field removed on purpose, signed by the test path. If the production key cannot sign fixtures, sign the fixture with the one-day test identity from N3b and expect refusal either on identity or on the missing hash. Prefer the production verifier path against a fixture signed by the test identity only if N3b already proved identity is checked; then this test is weaker. Say so on the sheet. The strong version is a CI branch that emits one unsigned-by-policy build with the hash omitted and is rejected.

## 6. Sheet (copy once per service)

```
Service:
Date:
AppSec (executed):
DevOps witness (not the workflow author):
Verifier script git sha:

N1  pass/fail  exit=  log=
N2  pass/fail  exit=  log=
N3a pass/fail  KMS deny log=
N3b pass/fail  exit=  log=
N4  pass/fail  search command=
N5  pass/fail  exit=  reason mentions hash? yes/no
N6  pass/fail  exit=  unsigned json was present? yes
N7  pass/fail  exit=
N8  pass/fail  exit=
N9  pass/fail  exit=  log mentions both serials? yes/no
N10 pass/fail exit=

Laptop key destroyed: time, by whom
Test identity destroyed: time, by whom
Campaign result: pass only if N1–N10 are pass
Signed AppSec:
Signed witness:
Signed Head of Engineering (accepts the campaign, not each command):
Signed CISO:
```

Regression on the other Tier 1 services, before Gate 2: N1, N5, N6 only, same sheet with the unused rows marked `not-run-regression`. A Tier 1 that skips N5 cannot be marked L3.

## 7. What this procedure will not do

- It will not scan the SBOM for CVEs. That is the SCA gate in WP-020, which runs earlier, on the pull request. A signed SBOM full of vulnerable libraries is a vulnerability problem, not a binding problem. Do not block this campaign on a clean CVE list.
- It will not accept a VEX document in place of the hash. VEX is optional and later (CGDS-REV-008).
- It will not be run against production “to be sure”. A verifier bug that fails open would deploy the test. Homologation only.
- It will not treat a screenshot of the cosign website, or a badge, as a result.

## 8. Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| AppSec (prepared) | | | | |
| DevOps (script is the one in the deploy job) | | | | |
| Head of Engineering | | | | |
| CISO (approved) | | | | |
