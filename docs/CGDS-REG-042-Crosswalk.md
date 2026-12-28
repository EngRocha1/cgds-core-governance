# CGDS-REG-042 — Crosswalk: COBIT 2019 × ISO/IEC 27001:2022 × CMN 4.893

| Field | Value |
|---|---|
| Document ID | CGDS-REG-042 |
| International title | Control Crosswalk — COBIT 2019, ISO/IEC 27001:2022 Annex A, CMN Resolution 4.893 |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.1 Draft (seed in Stage 1); freeze as 1.0 in Stage 3 |
| Owner (Accountable) | Compliance Lead |
| Author | Compliance |
| Rule | Status is written only as `not in place`, `partial`, `in place`. The word `compliant` is reserved for the internal audit report, and only for what was tested. |

## 1. How to use this register

Uma linha = um controle que o programa pretende conseguir mostrar. A coluna CMN é o **tema** da política de segurança cibernética da Resolução CMN nº 4.893/2021, com a redação decorrente das alterações vigentes (incluindo CMN nº 5.274/2025), **se** essa resolução se aplicar à instituição. Se Compliance tiver registrado que não se aplica, a coluna fica `n/a — see applicability note` e o resto do crosswalk continua, porque ISO e COBIT não dependem do Bacen.

LGPD entra apenas onde há dado pessoal. Não marcar toda linha como LGPD.

Este registro não copia texto normativo pago. Aponta o identificador. O detalhe de implementação da ISO/IEC 27002:2022 fica na licença da instituição, se for comprada; até lá, o identificador e o artefato CGDS bastam para operar.

## 2. Applicability note (Compliance fills on day 5)

| Question | Answer |
|---|---|
| Does CMN 4.893 apply to this institution? | yes / no |
| Basis (one paragraph) | |
| Named director for the cybersecurity policy (art. 7 when applicable) | |
| LGPD controller for core customer data | |
| Signed | Compliance Lead, date |

## 3. Crosswalk

Status de partida sugerido no dia 20: `not in place`, exceto onde a evidência do Stage 1 já existir. Não pré-marcar `in place`.

| CGDS ref | COBIT 2019 | ISO/IEC 27001:2022 | CMN 4.893 theme (if applicable) | Evidence the auditor asks for | Stage |
|---|---|---|---|---|---|
| TOR + Board | EDM01, APO01 | A.5.1, A.5.2, 7.5 documented information | Policy approved by board or executive (art. 9 when applicable); named director | Signed ToR, minutes DEC-nnn | 1 |
| RACI | APO01, EDM01 | A.5.2, A.5.3 | Roles inside the cybersecurity policy | RACI with names | 1 |
| Branch protection | BAI03, BAI06 | A.8.4, A.8.28, A.8.32 | Secure development and change, when the policy covers system development | Rule export + negative push test | 1 |
| SAST blocking | BAI03 | A.8.28, A.8.29, A.8.8 | Vulnerability handling | CI check + exception rule | 1 |
| Secret scanning | BAI03, DSS05 | A.8.4, A.8.28 | Credential control | Canary blocked + rotations | 1 |
| SoD production | BAI06, DSS05 | A.5.3, A.8.31, A.8.2 | Access control; segregation | Negative deploy test, break-glass procedure | 1 |
| GMUD 3 classes | BAI06, BAI07 | A.8.32 | Change and traceability | Policy + one normal change file | 1 |
| SLSA L2 | BAI03 | A.8.4, A.8.31, A.8.32 | Secure development | Provenance file matching commit | 1 |
| RBAC | APO13, DSS05, DSS06 | A.5.15, A.5.18, A.8.2, A.8.3 | Access control | Role × action matrix | 1 |
| MFA | DSS05 | A.8.5 | Authentication; MFA for external admin access where the rule requires it | IdP policy numbers | 1 |
| JML | DSS05, APO07 | A.5.16, A.5.18, A.6.5 | Access grant and revocation, including third parties | One leaver with timestamps | 1 |
| Recertification | DSS05 | A.5.18, A.8.2 | Periodic review of permissions | Campaign file, silence = revoke | 1 |
| Privileged log | DSS05, MEA01 | A.8.15, A.8.16 | Traceability, retention, tamper resistance | Query showing the SoD test | 1 |
| Evidence tree + this register v0.1 | MEA03 | 7.5, 9.1 | Records available to the supervisor | Folder + this file | 1 |
| RFC + data class | BAI02, APO14 | A.8.26, A.5.12, A.5.13 | Data classification in the cybersecurity policy | RFC-0001 | 2 |
| ADR | APO03, BAI02 | A.8.27 | Secure architecture | ADR accepted in Git | 2 |
| Threat model | BAI02, APO13 | A.8.26, A.8.27 | Security requirements before build | TM accepted before commit | 2 |
| DoR | BAI02 | A.8.25, A.8.26 | Secure lifecycle | Board rule + blocked card | 2 |
| NFR | BAI04, BAI02 | A.8.6, A.8.26 | Capacity and availability expectations | Signed NFR + one measurement | 2 |
| Maker-checker | DSS06 | A.5.3, A.8.3 | Traceability of material operations | Demonstration, two users | 2 |
| SCA + SBOM bound to SLSA | BAI03 | A.8.8, A.8.28, A.5.21 | Vulnerability management and build integrity | Blocked PR plus N5/N6/N9 in CGDS-TST-045 | 2 |
| Tests on financial rule | BAI03, BAI07 | A.8.29 | Security testing | CI red/green proof | 2 |
| DAST in HML | BAI07 | A.8.29 | Vulnerability assessment | Report + decisions | 2 |
| Immutable promotion | BAI07, BAI06 | A.8.32, A.8.31 | Change control | Same digest in HML and prod | 2 |
| SLSA L3 Tier 1 | BAI03 | A.8.4, A.8.31, A.5.21 | Supply chain of the build | Negative forged-attestation test (CGDS-RUN-044) | 2 |
| Dependency proxy | BAI03, APO10 | A.8.8, A.5.21, A.5.22 | ICT supply chain; third-party components | CI cannot resolve the public registry; lockfile only | 2 |
| Severity matrix | DSS02 | A.5.24, A.5.25 | Incident response plan | Published matrix, roster read it | 2 |
| Playbooks | DSS02 | A.5.26 | Incident response | Three playbooks + tabletop minutes | 2 |
| PIR ≤ 48 h | DSS02, DSS03 | A.5.27, A.5.28 | Cause and impact analysis | One PIR | 2 |
| LGPD field on incident | MEA03, APO14 | A.5.24, A.5.34 | Personal data incident handling | Ticket field + decision | 2 |
| RTO / RPO | DSS04 | A.5.29, A.5.30 | Continuity scenarios | Signed targets consistent with backup design | 2 |
| Immutable backup + alarm | DSS04 | A.8.13 | Backups | Lock configuration + alarm test | 2 |
| Restore exercise | DSS04, MEA04 | A.8.13, A.5.30 | Test of recovery | Honest minutes | 2 |
| CMDB Tier 1 | BAI09, BAI10 | A.5.9, A.8.9 | Asset and configuration awareness | CI list with owners | 3 |
| CMDB reconciliation | BAI10 | A.8.9, A.5.9 | — | Before/after report | 3 |
| CIS baseline / drift | BAI10, DSS05 | A.8.9 | Secure configuration | Profile + exceptions | 3 |
| Secrets in vault | DSS05, BAI03 | A.8.4, A.5.17 | Credential protection | Scan result empty or rotated | 3 |
| Certificate expiry alarm | BAI09, DSS05 | A.8.24 | Digital certificates | Alarm 30 days | 3 |
| KPI set | MEA01, MEA02 | 9.1 | Monitoring of the policy | Extraction + committee minutes | 3 |
| Crosswalk v1.0 | MEA03 | 4.1, 6.1.3 d) Statement of Applicability inputs | Annual information set | This register frozen | 3 |
| Internal audit | MEA04, MEA02 | 9.2 | Independent view of controls | Audit report + action plan | 3 |
| BAU handover | EDM01, APO01 | 7.5, 10 improvement | Policy remains operated, not only projected | Handover letters + next committee date | 3 |

Controles ISO vizinhos que o programa **não** fecha sozinho e o CISO deve marcar no SoA da instituição, se existir: A.5.7 threat intelligence, A.8.7 malware, A.8.16 monitoring amplo, A.8.20–A.8.22 rede, A.7 físico. Não marcar `in place` aqui por osmose. Se o core usa nuvem, A.5.23 entra na linha de SCA/SLSA apenas quanto ao **build e ao artefato**; o contrato de nuvem em si é trabalho de APO10, fora do centro deste programa, e vira issue do CISO se não houver dono.

## 4. Gap row (copy for each item that is not `in place`)

```
CGDS ref:
Status: partial | not in place
Gap in one sentence:
Owner:
Date to close:
Exception approved by: none | name
```

## 5. Approval block (v0.1 at Stage Gate 1, v1.0 at Stage Gate 3)

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Compliance Lead (owner) | | | | |
| CISO | | | | |
| Internal Audit (concurred that the register is testable; not a compliance opinion) | | | | |
| Executive | | | | |
