# CGDS-WP-030 — Stage 3 Work Package: Assurance and Handover to BAU

| Field | Value |
|---|---|
| Document ID | CGDS-WP-030 |
| International title | Stage 3 Work Package — Assurance and Handover to BAU |
| Days | 91–150 |
| Method | PRINCE2 + internal audit (ISO 19011 style). Scrum só se o PO abrir sprint de correção |
| Entry | Stage Gate 2 Go, ou exceção sem *must* aberto |
| Owner (Accountable) | Project Manager até o encerramento; depois os A da RACI de BAU |

Regra desta onda: não abrir frente nova de “amadurecer cultura”. Fechar inventário, medição e verificação independente. Auditor não implementa. Implementador não conclui a própria auditoria.

---

## WP-3.1 Configuration and assets — COBIT BAI09, BAI10; ISO A.5.9, A.8.9; CIS Controls v8, controles 1 e 2

**A:** Head of Operations. **R:** analista de configuração + SRE. **C:** Arquitetura, Engenharia, CISO. **I:** Compliance.

### Task 2.3.1.1 — CMDB structure (dias 91–100, MUST)

Não comprar uma suíte de CMDB se isso atrasar a carga. Uma base estruturada (a ITSM que já existe, ou tabela controlada) vale mais que um projeto de ferramenta.

**Campos obrigatórios de cada CI (configuration item):**

| Field | Rule |
|---|---|
| CI-ID | `CI-CORE-####` |
| Name | nome do serviço, banco, fila, repo, cluster ou certificado |
| Type | `service` `repository` `database` `queue` `api` `cluster` `certificate` `pipeline` |
| Tier | 1, 2 ou 3 |
| Environment | prod / hml / dev. Um CI por ambiente quando o objeto for distinto |
| Technical owner | uma pessoa |
| Business owner | uma pessoa (Senior User designa) |
| Data class | igual à RFC: pessoal, financeiro, etc. |
| Dependencies | CI-IDs, não texto solto |
| Runbook URL | vazio só com prazo |
| Repo URL | se houver código |
| Deploy identity | pipeline, não “o time” |
| Certificate expiry | se type = certificate |

**Steps:** publicar o esquema; carregar **todos** os Tier 1 antes dos outros; recusar CI sem dono técnico.

**DoD:** esquema versionado + 100% dos Tier 1 com CI-ID.

### Task 2.3.1.2 — Criticality (MUST, junto da carga)

Usar a definição já fechada no Stage 1 com o PO. Se um serviço de “apoio” derruba liquidação, ele é Tier 1. A classificação é pelo efeito no negócio, não pelo orgulho do time. PO e Head of Operations assinam a lista.

### Task 2.3.1.3 — Owners, dependencies, runbooks (MUST nos Tier 1)

Dependência “chama o PIX” não serve. Dependência é outro CI-ID ou um externo nomeado (`EXT-ARRANJO-PIX`, por exemplo) com dono do contrato. Runbook mínimo: como ver se está no ar, como escalar, o que não reiniciar sem CAB. Linkar, não colar o texto no CMDB.

### Task 2.3.1.4 — IaC and secrets (MUST onde ainda houver segredo em arquivo; SHOULD IaC completo)

**Steps:**

1. Busca no Git por padrões de segredo e por arquivos de config de produção com senha. O que aparecer: migrar para o cofre (o que a instituição já tiver; se não tiver, adotar um cofre e tirar o segredo do repositório na mesma tarefa — não “estudar vault” sem mover nada).
2. Rotacionar o que vazou para o Git, mesmo que o repositório seja privado.
3. Infra nova do core entra por código (Terraform, Helm, ou o que já for padrão). Mudança manual em Tier 1 vira dívida registrada no CI, com data para virar código. Não bloquear o Gate inteiro se um legado não virar IaC em 20 dias; bloquear se **segredo em texto** continuar.

**A:** Head of Engineering no cofre e no IaC. **C:** CISO.
**DoD:** zero segredo conhecido em arquivo de repositório Tier 1; lista de legado manual com data.

### Task 2.3.1.5 — Reconciliation of what runs vs inventory (MUST um ciclo, dias 105–120)

**Steps:**

1. Fonte da verdade de “o que roda”: API da nuvem, inventário do cluster, lista de bancos. Não um questionário.
2. Job mensal que compara essa fonte com o CMDB e abre diferença: existe na nuvem e não no CMDB; existe no CMDB e não roda há 30 dias; dono vazio.
3. Executar uma vez, corrigir as diferenças de Tier 1, arquivar o relatório antes/depois.
4. Agendar a recorrência. Dono do job: SRE. Dono do dado: Head of Operations.

**DoD:** um relatório de conciliação e as diferenças Tier 1 zeradas ou com exceção datada do Board.

### Task 2.3.1.6 — Secure baselines and drift (MUST nos Tier 1, dias 111–125)

**Steps:**

1. Escolher o benchmark CIS correspondente à plataforma real (sistema, Kubernetes, banco — o que de fato roda). Não escrever baseline “no feeling”.
2. Documentar o perfil: quais recomendações estão *on*, quais estão em exceção e por quê (a exceção é A.8.9: desvio justificado, não falha escondida).
3. Medir uma vez. Drift novo em Tier 1 entra como mudança ou como incidente de configuração, conforme a política do CAB. Configuração à mão que brigue com o IaC é defeito.
4. Certificados: o CMDB mostra expiração; alarme 30 dias antes. Isso atende o tema de certificados da política de segurança cibernética sem um projeto paralelo.

**DoD:** perfil aplicado ou exceção assinada pelo CISO; um relatório de drift; alarme de certificado existente para os Tier 1.

---

## WP-3.2 Measurement — COBIT MEA01, MEA02

**A:** PM durante o programa; o IT Governance Committee assume no handover. **R:** analista indicado pelo PM (pode ser de engenharia de dados ou o próprio DevOps). **C:** todos os donos de fonte.

### Task 4.1.1.1 — Official KPI list (dias 111–118, MUST)

Publicar só indicadores que têm fonte automática ou contagem objetiva. Meta default:

| KPI-ID | Name | Formula | Target | Source |
|---|---|---|---|---|
| KPI-CHG-01 | Change success rate | mudanças normais sem rollback / mudanças normais no mês | ≥ 95% | ITSM |
| KPI-CHG-02 | Emergency regularization ≤ 48 h | emergenciais regularizadas no prazo / emergenciais | 100% | CAB |
| KPI-INC-01 | P1 MTTR | média do tempo P1 do mês | tendência; teto inicial = RTO Tier 1 | ITSM |
| KPI-AVL-01 | Tier 1 availability | minutos no ar / minutos do mês, fora janela aprovada | ≥ 99,95% | monitor |
| KPI-SEC-01 | Repos with blocking SAST | repos no escopo com o check / repos no escopo | 100% | Git |
| KPI-SEC-02 | Privileged recertification on time | campanhas fechadas no prazo / campanhas devidas | 100% | IAM |
| KPI-SEC-03 | Critical SCA exceptions overdue | contagem | 0 | SCA |
| KPI-REC-01 | Reconciliation breaks open > 1 business day | contagem | 0 | operação |
| KPI-AUD-01 | Open audit actions overdue | contagem | 0 | Compliance |

Indicador sem fonte não entra. Não criar índice composto “nota de governança” que esconda um *must* vermelho.

### Task 4.1.1.2 — Extraction (dias 118–130, MUST a primeira carga)

Extrair de Git, CI, ITSM e monitor. Planilha com atualização manual só é aceitável na primeira apresentação, com data de automação ≤ 60 dias após o encerramento. Cada número do pacote do comitê aponta para a extração arquivada. Número que não reproduz não é KPI.

### Task 4.1.1.3 — Executive dashboard (dias 126–140, MUST uma visão)

Uma página para o comitê: RAG por KPI contra a meta, não 40 gráficos. O PM apresenta na sessão do comitê. Alerta = KPI *must* fora da meta, e isso entra na pauta como decisão, não como decoração.

### Task 4.1.1.4 — ISO and resolution indicators (incluídos na tabela)

KPI-SEC-* e KPI-AUD-01 cobrem o pedido. Não criar outro conjunto “de conformidade” paralelo com nome diferente para o mesmo fato.

---

## WP-3.3 Audit readiness — COBIT MEA03, MEA04; ISO/IEC 27001 cláusula 9.2; CMN 4.893 art. 8º quando aplicável

**A:** Compliance Lead para o crosswalk e para o pacote regulatório. **A:** Auditoria interna para o parecer de auditoria (independente do Compliance). **R:** auditores e analistas de compliance, em papéis que não se misturam.

### Task 4.2.1.1 — Crosswalk v1.0 (dias 126–135, MUST)

Congelar CGDS-REG-042 v1.0. Cada linha em escopo tem status `in place`, `partial` ou `not in place`, link de evidência, dono e gap. A palavra `certified` não é usada. A palavra `compliant` só pode ser usada pelo auditor interno **depois** do teste, e ainda assim limitada ao escopo testado.

### Task 4.2.1.2 — Evidence repository (MUST já nasceu na Onda 1; aqui se confere)

Compliance percorre a árvore e marca o que está `Approved` versus o que ainda é draft. Draft não entra no pacote de auditoria como se estivesse vigente. Lista de lacunas vai ao PM uma semana antes da abertura da auditoria.

### Task 4.2.1.3 — Internal audit (dias 130–145, MUST)

**Independência:** quem testa não é o DevOps que configurou o pipeline nem o IAM que concedeu o acesso. Se a auditoria interna não tiver gente, o Executive nomeia dois avaliadores de área que não operam o controle, e registra a limitação. Não contratar o mesmo squad para “se auditar”.

**Steps (ISO 19011, reduzido ao escopo):**

1. **Opening meeting** (modelo CGDS-MIN-050): escopo, critérios (esta work package + STD-040 + STD-041 + controles ISO listados no crosswalk), agenda, o que é achado.
2. Testes mínimos, com amostra:
   - um PR Tier 1: 2 aprovações, SAST, SCA, sem push direto;
   - uma promoção: mesmo digest, SBOM presente;
   - uma conta de desenvolvedor sem write em produção;
   - uma recertificação com revogação executada;
   - uma mudança normal com solicitante ≠ aprovador;
   - uma emergência, se houve, regularizada em 48 h; se não houve, o procedimento e o relógio;
   - um PIR;
   - o restore e a ata;
   - um CI Tier 1 com dono e a conciliação;
   - um threat model anterior a código, se houve demanda no escopo.
3. Achado = fato + critério + evidência + causa, classificado `major` (controle *must* ausente ou quebrado) ou `minor`.
4. **Closing meeting:** achados lidos, sem surpresa. Plano de ação não precisa estar pronto na hora; precisa em 10 dias úteis, com dono e data.
5. Auditoria não altera classificação de incidente antigo nem reescreve ata.

**DoD:** relatório assinado pelo líder do time de auditoria; plano de ação no board; nenhum `major` sem dono.

### Task 4.2.1.4 — Annual pack for the board (MUST se a CMN 4.893 se aplicar; senão registrar não aplicabilidade)

Se a instituição deve relatório anual da política de segurança cibernética: o Compliance monta o índice do que este programa contribui (controles implementados, incidentes do período, testes de continuidade, plano de ação). Não redige o relatório inteiro da instituição se ele cobre mais que o core — entrega o capítulo de escopo, com evidência, para o diretor responsável assinar no rito dele. Data legal (quando vigente, apresentação até 31 de março relativa à data-base de 31 de dezembro) fica no calendário do Compliance, não “no fim do projeto”.

Se a norma não se aplica: uma página assinada pelo Compliance dizendo por quê. Isso evita o programa produzir relatório teatral para o supervisor errado.

---

## WP-3.4 Handover and closing — PRINCE2 Closing a Project

**R:** PM. **A:** Executive.

**Steps (dias 141–150):**

1. Cada Team Manager assina o termo de BAU: “assumo o controle X na frequência Y, evidência em Z” (texto em CGDS-FRM-060).
2. Project Board realiza a última sessão e se dissolve. O IT Governance Committee continua mensal, agora com pauta de BAU (KPI, P1, exceção, risco aceito).
3. PM emite End Project Report de no máximo 6 páginas: o que ficou `in place`, exceções ainda abertas, benefícios do Brief (os 5) com evidência ou com falha honesta, riscos transferidos ao comitê.
4. Lição: o que não repetir. Uma página. Sem lição, o closing está incompleto.
5. Scrum Master encerra. Novas demandas de produto seguem o DoR, facilitadas pelo SM do time de produto se existir, não por um programa zumbi.

**DoD:** End Project Report `Approved`; termos de BAU assinados; comitê seguinte já agendado; RAID residual transferido.

## Exit criteria — Stage Gate 3

1. CMDB com 100% Tier 1 e uma conciliação feita.
2. Segredo conhecido fora do código.
3. Baseline CIS (ou exceção) nos Tier 1.
4. KPI com primeira extração reproduzível apresentada ao comitê.
5. Crosswalk v1.0.
6. Relatório de auditoria interna e plano de ação com dono.
7. Handover assinado e End Project Report aprovado.
8. Nenhuma ação corretiva de PIR ou de auditoria `major` sem data.

## Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager | | | | |
| Head of Operations | | | | |
| Head of Engineering | | | | |
| CISO | | | | |
| Compliance Lead | | | | |
| Internal Audit lead | | | | |
| Executive | | | | |
