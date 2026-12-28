# CGDS-REV-008 — Critical Revision: What Entered, What Left, What Is Next

| Field | Value |
|---|---|
| Document ID | CGDS-REV-008 |
| International title | Critical Revision of Scope |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 1.0 Draft for Approval |
| Owner (Accountable) | Executive |
| Author (Responsible) | Project Manager |
| Status | Draft for Approval |
| Reads with | CGDS-POL-001 and CGDS-CHR-002. If this revision conflicts with an older paragraph, this revision wins until the older file is edited. |

## 1. Judgement

O pacote anterior estava certo no método (PRINCE2 por fora, Scrum só na Onda 2, SLSA sem L4, threat model antes do código) e incompleto no ponto que o anexo pediu: **dava a regra de SLSA L3 e não o comando que o DevOps executa**, tratava supply chain como checklist e não como risco, e dizia “cada equipe aplica” sem o cartão da semana.

Três buracos faziam o L3 de mentira se ninguém corrigisse:

1. **Assinatura via Fulcio público como opção de primeira linha.** Para core, a identidade do builder não deve nascer numa CA externa sem aceitação formal. O padrão passa a ser chave no KMS/HSM com OIDC do job. Fulcio só com Form C.
2. **SLSA sem proxy de dependência.** O build pode ser isolado e ainda assim baixar um pacote trocado do registro público (dependency confusion, typosquat, maintainer comprometido). Isso entra como controle *must* do Stage 2, não como ideia de BAU.
3. **Verificação que ninguém liga no deploy.** Proveniência guardada e não checada é arquivo morto. O runbook exige que o passo de deploy recuse digest sem attestation válida.

## 2. What entered (already edited into the pack)

| Addition | Where | Why it earns a place |
|---|---|---|
| SLSA L3 runbook with reference workflows, negative test, KMS signing | CGDS-RUN-044 | Sem isso a Onda 2 não é aplicável |
| Internal dependency proxy as a must | RUN-044 parte B, PLN sprint 2, exit do WP-020, linha no REG-042 | Fecha SC-01, que o SLSA sozinho não fecha |
| Supply-chain risk register with owner and treatment | CGDS-RSK-043 | Riscos altos ou têm controle ou têm Form C até o dia 74 |
| Team execution cards | CGDS-EXE-070 | A pessoa lê só a sua seção |
| Signing default changed | CGDS-STD-041 seções 2 e 4 | Tira a CA pública do caminho padrão |
| Crosswalk row for the proxy | CGDS-REG-042 | Auditor acha o controle |

## 3. What was rejected (do not add, even if a slide suggests it)

| Proposal | Verdict | Reason |
|---|---|---|
| SLSA Build L4 / hermetic rebuild | Fora | Não cabe em 150 dias e vira meta falsa |
| Trocar de plataforma de CI neste programa | Fora | O runbook tem dois esqueletos (GitHub Actions e GitLab CI). Jenkins ou Azure DevOps seguem a mesma regra, sem projeto de migração |
| Fulcio público como padrão | Fora | Risco SC-10. Exceção só com Form C |
| Segundo Scrum por time de feature | Fora | Um SM de governança. Os outros times consomem o DoR |
| Certificação ISO 27001 dentro dos 150 dias | Fora | O crosswalk prepara evidência. Certificar é outro projeto, outro orçamento |
| Bug bounty | Fora | Exige regra jurídica e canal. Não reduz o risco de build desta janela |
| Blockchain para proveniência | Fora | Não adiciona controle além de assinatura e digest |
| Commit assinado como *must* | Fora do *must* | Autor com chave válida ainda publica código ruim. Útil depois, não segura o Gate |
| Pentest no lugar de threat model | Fora | Pentest olha o que já foi construído. O STD-040 continua obrigatório antes do código |
| Chaos engineering amplo | Fora | O restore isolado é o teste que o Gate exige. Game day fica no backlog de BAU |
| Portal interno do desenvolvedor | Fora | Não é controle. É conforto |
| CMDB enterprise novo | Fora | WP-030 já proíbe esperar ferramenta. Tabela na ITSM existente |
| PCI-DSS, DORA, SOX como eixo | Fora, salvo aplicabilidade | Compliance registra numa linha se algum desses regimes pega a instituição. Não se copia controle estrangeiro “por via das dúvidas” |
| NBR 14724 no documento operacional | Fora | Já decidido no IDX. Documento de gestão não é tese |
| Quatro ferramentas de SAST ao mesmo tempo | Fora | Uma que bloqueia crítico/alto. A segunda é projeto de ruído |
| VEX obrigatório no dia 60 | Fora do *must* | Entra como *should* no RSK-043 para não parar o core em CVE não explorável. Sem processo de VEX, a exceção de 7 dias do WP-020 continua valendo |

## 4. What is proposed next — and deliberately not started

Isto não é trabalho escondido. É o backlog que o End Project Report deve transferir ao comitê, só se o Stage 3 fechar. Ninguém abre esses itens antes do dia 150 sem Exception.

| ID | Next implementation | Why it waits |
|---|---|---|
| N1 | Admission policy no cluster (Ratify, Kyverno ou Gatekeeper) repetindo a mesma verificação do deploy | Só vale se o runtime for Kubernetes e o RUN-044 já recusar digest no pipeline. Fazer os dois agora duplica |
| N2 | Rebuild reproduzível e diff do binário (caminho para um L4 futuro, sem chamar de L4) | Exige base pinada e proxy estável. Medir depois de 90 dias de L3, não antes |
| N3 | Revisão anual do SaaS de CI (herança de admin, logs, subprocessadores) | Risco aceito de plataforma está no RSK-043 como SC-16. Revisão é BAU do CISO |
| N4 | Assinatura de commit no grupo de plataforma, não no feature team inteiro | Pequeno ganho depois que CODEOWNERS do workflow existe |
| N5 | VEX formal ligado ao SCA | Quando o volume de exceção de CVE passar de dez por mês |
| N6 | Projeto próprio de certificação ISO/IEC 27001, se o Board quiser selo | O CGDS entrega evidência, não certificado |
| N7 | Teste de failover de site, se o Stage 2 saiu só com restore | O WP-020 já deixa isso datado. Não reabrir como épico novo sem essa data estourar |

## 5. What changed in the exit criteria (so nobody follows the old Gate)

Stage Gate 2, item de supply chain, passa a exigir os três juntos: L3 verificado no deploy, teste negativo arquivado, proxy interno no CI dos Tier 1. Um dos três sozinho não é Go.

## 6. Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager (prepared) | | | | |
| Head of Engineering | | | | |
| CISO | | | | |
| Compliance Lead | | | | |
| Executive (approved) | | | | |
