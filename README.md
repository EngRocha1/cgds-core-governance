# CGDS — Core Governance & Delivery System

Management products for a core-banking delivery system. COBIT 2019, ISO/IEC 27001:2022 Annex A, and CMN Resolution 4.893 as applicable. Draft for approval. This repository is not a certificate and not an audit opinion.

## Browse

Public page: [https://engrocha1.github.io/cgds-core-governance/](https://engrocha1.github.io/cgds-core-governance/)

The same text is in [docs/](docs/) as Markdown, which GitHub renders directly. Start at [docs/CGDS-IDX-000-Document-Register.md](docs/CGDS-IDX-000-Document-Register.md).

## What to read for the supply chain

| Question | Document |
|---|---|
| Rule (L2, L3, what is out) | [CGDS-STD-041](docs/CGDS-STD-041-SLSA-Supply-Chain.md) |
| How DevOps builds and proxies dependencies | [CGDS-RUN-044](docs/CGDS-RUN-044-SLSA-L3-Runbook.md) |
| Negative tests N1–N10 and how the SBOM is bound to SLSA | [CGDS-TST-045](docs/CGDS-TST-045-SLSA-Negative-Tests-and-SBOM.md) |
| The script the deploy job must call | [scripts/verify-release.sh](scripts/verify-release.sh) |
| Risks | [CGDS-RSK-043](docs/CGDS-RSK-043-Supply-Chain-Risks.md) |

A test passes only when the deploy refuses. The SBOM counts only when it is signed by the builder key, names the artifact digest, and its CycloneDX `serialNumber` is the `sbomSerial` inside the SLSA provenance.

## Status

`Draft for Approval`. A document without the signature block filled is not evidence.
