# CGDS-RUN-044 — SLSA Build L3 Runbook and Dependency Proxy

| Field | Value |
|---|---|
| Document ID | CGDS-RUN-044 |
| International title | SLSA Build Level 3 Runbook and Dependency Proxy |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 1.0 Draft for Approval |
| Owner (Accountable) | Head of Engineering |
| Author (Responsible) | DevOps |
| Tester of the negative case | AppSec (não é o mesmo que escreveu o workflow) |
| Applies | Tier 1, dias 60–90, depois do L2 do STD-041 estar evidenciado |
| Parent rule | CGDS-STD-041. Risks: CGDS-RSK-043 |

Quem aplica é DevOps, na plataforma que o Stage 1 já escolheu. Não se instala uma segunda. Os blocos abaixo são esqueleto: substituir `REPLACE_*` no dia da adoção e arquivar o digest usado. **Não inventar um hash.** Um digest falso que alguém copie para produção é pior do que não ter pin.

Pré-condição para começar a parte A: lista Tier 1 fechada, build só no CI, secret scanning e SoD do Stage 1 verdes. Se não estiverem, este runbook não começa; o PM devolve para o WP-010.

---

## Part A — Isolate the builder (dias 60–70)

### A1. One platform admin group

1. Criar o grupo `CICD_PLATFORM_ADMIN`. Pessoas: no máximo as que já operam o CI. Nominal, MFA, entra na recertificação de privilegiados.
2. Desenvolvedor de feature não entra nesse grupo. Se a instituição for pequena e a mesma pessoa desenvolve e opera o CI, registrar acúmulo no termo do ROL-003 e tirar essa pessoa da aprovação do próprio PR de workflow (outro admin, ou o Head of Engineering, aprova).
3. Prova: export do grupo + tentativa de um feature dev alterar secret do CI, falhando. Arquivar em `/evidence/CGDS/02-stage-2/supply-chain/admin-separation/`.

### A2. Protect the workflow

No repositório de cada Tier 1 e no repositório de templates de CI:

1. `CODEOWNERS` (ou equivalente) exigindo o grupo de plataforma em:
   - `.github/workflows/**`
   - `.gitlab-ci.yml` e `ci/**`
   - `Dockerfile`, arquivos de base image, `pom.xml`/`package-lock` não precisam de plataforma para mudar dependência de aplicação — isso é review normal + SCA. O que é da plataforma é o **como o build assina e promove**.
2. Ruleset sem bypass de admin para esses caminhos, igual à branch protection do Stage 1.
3. Prova: PR de feature que só mexe em workflow não mergeia sem aprovação de plataforma.

### A3. Least privilege of the job token

GitHub: todo workflow de build começa com `permissions` explícitas. O default da organização deve ser restricted, não read/write amplo.

O bloco é referência. Os uses com digest **não estão preenchidos de propósito**.

```yaml
# REFERENCE — not a drop-in. Pin every action before the first real run.
# How to pin: open the action release, copy the commit SHA, then
# git ls-remote or the UI "copy SHA". Record the SHA in the evidence folder.
# Do not paste a SHA from memory or from this document.
name: core-build
on:
  pull_request:
  push:
    branches: [main]
permissions:
  contents: read
  id-token: write
  packages: write
jobs:
  build:
    runs-on: REPLACE_RUNNER_LABEL
    steps:
      - name: checkout
        uses: actions/checkout@REPLACE_WITH_PINNED_DIGEST
      - name: build artifact
        run: REPLACE_BUILD_COMMAND
      - name: attach provenance and sign with KMS
        run: REPLACE_SEE_PART_C
```

GitLab: o job de build usa `id_tokens` para OIDC e não recebe `CI_JOB_TOKEN` com permissão de escrever em outro projeto. Runners de Tier 1 são runners dedicados, não shared runners públicos da internet se a instituição tem runner próprio. Se só existir SaaS compartilhado, isso é fato do SC-16, não um defeito escondido: escrever no aceite de plataforma.

```yaml
# REFERENCE — GitLab CI
build_tier1:
  stage: build
  id_tokens:
    SIG_ID_TOKEN:
      aud: REPLACE_KMS_OR_VERIFY_AUDIENCE
  script:
    - REPLACE_BUILD_COMMAND
    - REPLACE_SIGN_AND_ATTEST
  rules:
    - if: $CI_COMMIT_BRANCH == "main" || $CI_PIPELINE_SOURCE == "merge_request_event"
```

**DoD da parte A:** grupo separado, CODEOWNERS ativo, token sem write-all, um PR de teste barrado.

---

## Part B — Dependency proxy (dias 60–74, paralelo à parte A)

Sem esta parte o L3 não fecha SC-01. Dono: DevOps. AppSec define o que pode ser espelhado.

### B1. Stand up one proxy

Usar o que já existir (Nexus, Artifactory, GitHub Packages, GitLab Package Registry). Se não existir nenhum, subir **um** repositório proxy para as linguagens que o Tier 1 realmente usa, não para todas as linguagens do mercado. Registrar o produto e a URL interna.

Regras:

1. O proxy é a única URL de resolução no CI.
2. O runner de build não tem rota de egresso para `registry.npmjs.org`, `pypi.org`, `repo.maven.apache.org`, `proxy.golang.org`, `rubygems.org`, Docker Hub, ou o que a linguagem usar. A prova é um comando de resolução direta falhando dentro do job.
3. Dev na estação pode usar o mesmo proxy. Se a estação ainda acessa o público, isso não fura o L3, porque artefato de estação não promove. Não gastar o stage inteiro fechando o notebook.
4. Cache: o que já passou pelo proxy permanece disponível se o upstream cair (SC-15).

### B2. Point the build at the proxy

Aplicar só os arquivos da linguagem do serviço. Exemplos de configuração, não de versão de pacote:

```
# npm — .npmrc inside the repo used by CI
registry=https://REPLACE_PROXY/npm/
```

```
# pip
index-url = https://REPLACE_PROXY/pypi/simple
```

```
# Maven — settings.xml used only by CI
<mirrors>
  <mirror>
    <id>internal</id>
    <url>https://REPLACE_PROXY/maven</url>
    <mirrorOf>*</mirrorOf>
  </mirror>
</mirrors>
```

```
# Go
GOPROXY=https://REPLACE_PROXY/go,off
GOSUMDB=sum.golang.org
```

`GOSUMDB` permanece ligado. Desligar o sumdb para “facilitar” reabre adulteração. Se o proxy exigir sumdb interno, o CISO registra a troca; não se usa `GOSUMDB=off`.

Docker: `FROM` usa o espelho interno por digest.

```
FROM REPLACE_PROXY/library/REPLACE_BASE@sha256:REPLACE_WITH_PINNED_DIGEST
```

### B3. Proof

1. Job com a URL pública forçada: falha de rede. Arquivar o log.
2. Job normal: resolve pelo proxy e gera lockfile. Arquivar.
3. Pacote novo em serviço que move valor: a RFC cita o nome. Não é um comitê extra.

**DoD da parte B:** egresso público de registro bloqueado no runner Tier 1; um log de falha; um build bom via proxy.

---

## Part C — Sign, attest, verify (dias 75–88)

### C1. Key

1. Criar chave assimétrica no KMS ou HSM. Alias sugerido: `cgds-build-signer`.
2. Política da chave: `Sign` apenas para o principal OIDC do job de build do repositório Tier 1 (subject amarrado a org/repo/workflow/ref, não à organização inteira).
3. Ninguém tem `GetPublicKey` + export da privada. A privada não sai.
4. Se o KMS não chegar até o dia 60: secret de chave no cofre do CI, leitura só pelo job, issue aberta com data de migração para KMS **antes do Stage Gate 3**. Isso é L3 degradado, registrado no checklist como `L3-interim`, e o Board vê a palavra interim. Não chamar de final.

Fulcio público não é passo deste runbook.

### C2. What the build must emit

No mesmo job que compilou:

1. O artefato (imagem OCI ou pacote) identificado por digest.
2. Um attestation SLSA provenance (in-toto, predicate provenance) cujo `subject` é esse digest e cujo material inclui o SHA do commit e o id do workflow.
3. Assinatura dessa attestation pela chave C1.
4. SBOM CycloneDX do mesmo job, ligado à proveniência pelo `serialNumber`, e verificado no deploy junto com ela. O procedimento é o CGDS-TST-045. Não basta nomear o arquivo com o digest.

Gerador: o oficial da plataforma, pinado por digest no dia da adoção, ou o gerador SLSA mantido upstream igualmente pinado. Script caseiro só com review de AppSec arquivada. O script caseiro não é o recomendado.

Comandos de verificação (o deploy e o teste usam a mesma política):

```bash
# Verify attestation. REPLACE_CERT_IDENTITY is the expected OIDC subject
# or the KMS key id written in the evidence file — not a guess.
cosign verify-attestation \
  --key REPLACE_PUBLIC_KEY_OR_KMS_URI \
  --type slsaprovenance \
  --certificate-identity REPLACE_EXPECTED_SUBJECT \
  --certificate-oidc-issuer REPLACE_ISSUER_OR_OMIT_IF_KMS_KEY \
  REPLACE_IMAGE@sha256:REPLACE_DIGEST
```

Se a instalação não usa cosign, o verificador pode ser outro, desde que recuse assinatura de outra chave e grave o motivo da recusa. O nome da ferramenta entra na evidência.

### C3. Deploy gate

O job de deploy, que já é o único caminho para produção desde o Stage 1:

1. Recebe digest, não tag.
2. Roda a verificação da C2.
3. Se a verificação falha, o job para com código diferente de zero **antes** de aplicar qualquer mudança.
4. Grava no log o digest e o resultado. O log vai para a trilha que o desenvolvedor não apaga.
5. HML e Prod recebem o mesmo digest. O job de Prod recusa se o digest não for o que HML registrou no ticket da mudança normal (ou o registro do pipeline, se a mudança for standard).

### C4. Negative test (AppSec executa, DevOps testemunha)

Os dez testes, o que conta como pass e o que é desculpa estão em **CGDS-TST-045**. Resumo do que o Gate exige no piloto:

| Test | Recusa exigida |
|---|---|
| N1 | Assinatura de chave de laptop |
| N2 | Provenance de outro digest |
| N3a / N3b | KMS nega outro repo; o deploy nega outra identidade |
| N4 | Não existe build no job de produção |
| N5 | SBOM de outro digest |
| N6 | SBOM sem assinatura, mesmo com JSON no bucket |
| N7 | SBOM assinado pela chave de laptop |
| N8 | Payload do SBOM alterado depois da assinatura |
| N9 | `sbomSerial` da provenance diferente do `serialNumber` |
| N10 | SBOM assinado sem hash do artefato |

Nos demais Tier 1, antes do Gate 2, repetir só N1, N5 e N6. Campanha em homologação. O script é `scripts/verify-release.sh`, o mesmo do deploy.

**DoD da parte C:** folha do TST-045 completa no piloto; N1/N5/N6 nos outros Tier 1; um deploy real com o mesmo digest em HML e Prod; checklist do STD-041 marcado `L3` ou `L3-interim`.

---

## Part D — What DevOps does on Monday of each week (Stage 2, supply chain only)

| Week | Days | Done when |
|---|---|---|
| 1 | 60–64 | Grupo admin, CODEOWNERS, um PR de workflow barrado |
| 2 | 65–74 | Proxy no ar, runner sem egresso público, um build bom e um ruim arquivados. Riscos SC-01, SC-03, SC-11, SC-13 marcados no RSK-043 |
| 3 | 75–81 | Chave no KMS (ou interim registrado), um attestation verificado à mão |
| 4 | 82–88 | Deploy gate = `scripts/verify-release.sh`. Campanha N1–N10 no piloto (CGDS-TST-045) |
| 5 | 89–90 | Checklist por serviço Tier 1. O que não chegou vira Exception antes do Gate, não na véspera à noite |

## Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| DevOps lead (prepared) | | | | |
| AppSec (negative tests witnessed) | | | | |
| CISO | | | | |
| Head of Engineering (approved) | | | | |
