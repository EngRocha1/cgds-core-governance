# CGDS-STD-041 — Software Supply-Chain Standard (SLSA)

| Field | Value |
|---|---|
| Document ID | CGDS-STD-041 |
| International title | Software Supply-Chain Standard — SLSA Build Track |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.9 Draft for Approval |
| Owner (Accountable) | Head of Engineering |
| Co-owner | CISO |
| Standards | SLSA v1.0 build track; NIST SP 800-218 PS.1–PS.3; ISO/IEC 27001:2022 A.8.4, A.8.8, A.8.28, A.8.31, A.8.32; CycloneDX; Sigstore cosign where adopted |

## 1. Decision

A instituição adota a trilha **Build** do SLSA, não um selo decorativo.

| Milestone | Level | Who | By when |
|---|---|---|---|
| Every Tier 1 service built in the institution CI | Build L2 | DevOps | End of Stage 1 (day 45) |
| Every Tier 1 service | Build L3 | DevOps | End of Stage 2 (day 90) |
| Tier 2 | Build L2, L3 if cheap once the platform exists | DevOps | L2 day 45 if they share the same CI; else day 90 |
| Build L4 | Not a target of this programme | — | Do not write L4 in any report |

SLSA L4 exige build hermético e reprodutível de um jeito que quase nenhum core bancário entrega em 150 dias. Prometer L4 é não conformidade futura contra a própria política. L3 já separa o desenvolvedor do gerador da proveniência, que é o controle que o auditor e o incidente de supply chain realmente perguntam.

Dependências: SCA + SBOM CycloneDX (WP-020) acompanham o L3. SBOM não é nível SLSA; é o controle ISO A.8.8 ao lado.

## 2. What each level means here (plain language)

**Build L2 — hosted, provenance exists.**

- O build que gera o artefato promovível roda num serviço de CI, não no notebook.
- A proveniência diz qual repositório, qual commit, qual workflow e qual artefato saíram.
- O desenvolvedor ainda pode, em tese, alterar o workflow se tiver permissão de merge no repositório. Por isso L2 não basta para Tier 1 depois do dia 90.

**Build L3 — isolated, provenance unforgeable by the developer.**

- O build roda numa plataforma isolada que o grupo de desenvolvedores de feature **não administra**.
- A proveniência é gerada pela plataforma, não por um script que o PR consegue editar e ainda assim “assinar”.
- Quem consegue mudar a lógica de build (maintainers de plataforma) é grupo pequeno, com review, e não é o autor da mudança de negócio.
- O artefato é assinado pela identidade da plataforma de build. **Caminho padrão neste core:** chave assimétrica no KMS ou HSM da instituição, uso via OIDC do job de CI, sem exportação da chave. **Não** é padrão usar Fulcio/CA pública. CA pública só com Form C (CGDS-FRM-060) do CISO, porque a identidade do builder passa a depender de um terceiro e o erro de issuer/subject é um risco de supply chain (SC-10).

## 3. Steps for Level 2 (Stage 1, apply in order)

1. Inventariar o CI real (GitHub Actions, GitLab CI, Jenkins, Azure DevOps, outro). Escrever o nome. Não manter dois CIs promovendo o mesmo serviço.
2. Apagar ou desautorizar o caminho “build local e sobe”. O pipeline recusa artefato sem proveniência.
3. Pin de tudo que influencia o build: actions e imagens-base por **digest**, não por `latest` nem por tag móvel. Dependência de aplicação pinada no lockfile já versionado.
4. Permissão do job: o token de CI só faz o que o build precisa. Em GitHub: `permissions` explícitas, sem `write-all` herdado. Em GitLab: job token limitado.
5. Gerar proveniência no formato SLSA (in-toto Statement, predicate provenance). Opções aceitas, nesta ordem de preferência:
   - gerador oficial da plataforma, se existir e for mantido;
   - slsa-github-generator ou equivalente, pinado por digest;
   - step próprio **somente** se AppSec revisar e a proveniência for assinada. Step próprio é o caminho frágil; não é o preferido.
6. Guardar a proveniência ao lado do artefato (registro do CI ou OCI attestation).
7. Prova: pegar um build, mostrar o arquivo, conferir que `repository`, `sha` do commit e identificador do workflow batem com o que gerou o artefato. Arquivar em `/evidence/CGDS/01-stage-1/supply-chain/`.

**DoD L2:** checklist da seção 6 marcado para L2, com links, para cada serviço Tier 1.

## 4. Steps for Level 3 (Stage 2, Tier 1)

O passo a passo executável, com workflow de referência, teste negativo e proxy de dependência, está em **CGDS-RUN-044**. Esta seção é a regra. O runbook é o que o DevOps aplica. Se os dois divergirem, vale o runbook na versão aprovada mais alta e esta seção deve ser alinhada no mesmo dia.

1. Separar papéis no CI: time de feature não é admin da plataforma de build e não edita o workflow protegido sem review de plataforma. Workflow de build fica em ruleset igual ao de código, com CODEOWNERS de plataforma.
2. Identidade do builder: **padrão = chave no KMS/HSM, chamada por OIDC do job.** Chave estática no secret do CI só se o KMS não existir até o dia 60, com issue datada para migrar e sem permissão de leitura humana. Fulcio público não é o padrão (ver seção 2).
3. A política de verificação, no deploy, checa a assinatura e o digest. Deploy sem verificação não é L3.
4. Teste negativo conforme CGDS-RUN-044: attestation feita à mão é recusada. Arquivar a recusa.
5. O digest promovido é o mesmo verificado em HML. L3 com rebuild na promoção não conta.
6. Administradores da plataforma de build: grupo nomeado, MFA, recertificação, log já exigido no Stage 1.
7. Dependência só entra pelo proxy interno (CGDS-RUN-044, parte B). SLSA do build sem controle do que o build baixa não fecha o risco SC-01.

**DoD L3:** campanha N1–N10 do CGDS-TST-045 arquivada no piloto, regressão N1/N5/N6 nos demais Tier 1, política de verificação ligada no deploy, SBOM assinado pelo mesmo builder e recusado quando o digest não bate, admins do CI dentro da recertificação.

## 5. Dependencies and SBOM (bound to SLSA, Stage 2)

1. Lockfile obrigatório. Build que resolve versão “a mais recente” no momento do build falha, para linguagem que tenha lockfile maduro.
2. SCA bloqueante conforme WP-020. CVE não é este controle.
3. SBOM CycloneDX do mesmo job, com o digest em `metadata.component.hashes` e `serialNumber` próprio.
4. O SBOM é attestation assinada pela mesma chave da proveniência. A proveniência carrega `sbomSerial` igual a esse `serialNumber`. O deploy usa `scripts/verify-release.sh`. Arquivo solto não conta. Procedimento e testes: CGDS-TST-045.
5. Biblioteca nova em fluxo que move valor: uma linha na RFC. AppSec pode vetar por CVE ou por abandono do upstream.

## 6. Checklist the team fills (one per service)

```
Service / CI-ID:
CI platform:
Level claimed: L2 | L3
[ ] Build only on CI
[ ] Base images and CI actions pinned by digest
[ ] Lockfile used; floating versions fail
[ ] Provenance file stored, commit sha matches
[ ] CI token is least privilege
[ ] (L3) Feature developers are not build-platform admins
[ ] (L3) Provenance signed by platform identity
[ ] (L3) Deploy verifies signature and digest
[ ] (L3) Hand-crafted attestation was rejected (N1, link)
[ ] SBOM signed by the builder key and serial linked in provenance
[ ] N5 and N6 refused (wrong digest, unsigned SBOM)
Evidence folder:
Reviewed by DevOps (name, date):
Accepted by Head of Engineering (name, date):
Concurred by AppSec (name, date):
```

## 7. Exception

Serviço Tier 1 que não alcançar L3 no dia 90 só continua promovendo com Exception Report: risco, compensação (por exemplo, deploy manual proibido e revisão reforçada — compensação fraca, o Board deve ver a fraqueza), data de saída. Silêncio não é exceção. Tier 3 pode ficar fora com registro de uma linha. Tier 1 não fica fora sem o Board.

## 8. What not to do

- Não declarar “usamos SLSA” porque há um badge no README.
- Não assinar no notebook e chamar de L3.
- Não pinchar tag hoje e esquecer: o digest é o controle.
- Não colocar a chave de assinatura no repositório “temporariamente”.
- Não usar L4 em slide de comitê.

## 9. Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Head of Engineering (owner) | | | | |
| CISO | | | | |
| AppSec lead | | | | |
| Project Manager (concurred: dates match the stage plan) | | | | |
| Executive | | | | |
