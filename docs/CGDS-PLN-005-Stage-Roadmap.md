# CGDS-PLN-005 — Stage Roadmap, Tolerances and Team Swimlanes

| Field | Value |
|---|---|
| Document ID | CGDS-PLN-005 |
| International title | Stage Roadmap, Tolerances and Team Swimlanes |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.9 Draft for Approval |
| Status | Draft for Approval |
| Owner (Accountable) | Project Manager |
| Approver | Executive |
| PRINCE2 product | Stage Plans (three) summarized; detail of how is in the Work Packages |

## 1. New roadmap (substitui o de 90 dias e o de 150 dias anterior)

O plano anterior estava certo na duração de 150 dias e errado na alocação: deixava crosswalk, evidência e supply chain para o fim, e não dizia **quem faz o quê em qual semana**. Este plano antecipa o que a auditoria pergunta no primeiro dia e só deixa para a Onda 3 o que precisa de controle já operando (conciliação de CMDB, KPI com histórico, auditoria interna).

| Stage | Dias | Método | Resultado que o Board vê no Gate |
|---|---|---|---|
| SU Starting up | −5 a 0 | PRINCE2 | Brief e nomeações prontos para assinar no dia 1 |
| 1 Regulatory Foundation | 1–45 | PRINCE2 + Kanban | Produção do core sem push direto, sem deploy manual de dev, com MFA admin e GMUD em três classes |
| 2 Controlled Build and Resilience | 46–90 | PRINCE2 + Scrum + ITIL | Demanda nova do core não entra sem RFC/DoR/threat model; incidente P1 tem playbook; restore testado; Tier 1 em SLSA L3 |
| 3 Assurance and Handover | 91–150 | PRINCE2 + internal audit | CMDB conciliado, KPI no comitê, crosswalk v1.0, plano de ação de auditoria, BAU assume |
| BAU | 151+ | ITIL + COBIT + ISO | Comitê mensal permanece. Project Board dissolve |

**Must** que, se falhar, o Gate não é “Go”:

- Gate 1: CGDS-WP-010 seção “Exit criteria”.
- Gate 2: CGDS-WP-020 seção “Exit criteria”.
- Gate 3: CGDS-WP-030 seção “Exit criteria” + End Project Report.

Gate pode sair **Go with exception** somente para item que não seja controle *must*, com data e dono no Exception Report. Controle *must* reprovado = **Stop** daquele pedaço: o stage não fecha e o seguinte não começa na parte dependente.

## 2. Swimlanes — quem não espera o outro

Trabalho paralelo é obrigatório. A dependência real está só onde diz **bloqueia**.

| Equipe | Stage 1 (o que faz) | Stage 2 | Stage 3 |
|---|---|---|---|
| Executive / Project Board | Assina brief, RACI, tolerações. Comitê 1. | Stage Gate 2. Não entra em sprint. | Gate 3, dissolve o Board do programa, mantém o comitê. |
| Project Manager | Kanban, RAID, Highlight, pasta de evidência, Gate. | Igual + não sequestra a sprint. | Auditoria: fornece evidência, não influencia achado. |
| Product Owner | Aceita o recorte do que é Tier 1. Ordena o backlog de padrões para a Onda 2. | Dono do DoR. Aceita RFC na review. | Aceita que demanda sem dado de CMDB não é “pronta” se criar serviço novo. |
| Scrum Master | Nomeado, inativo. Pode facilitar workshop de 90 min se o PM pedir. | Quatro eventos Scrum. | Só nas sprints de correção de achado, se houver. |
| CISO + IAM | RBAC, MFA, JML, recertificação, log de privilegiado. | Threat model junto com arquitetura. Exceção de vuln. | Amostra de acesso na auditoria. |
| Head of Engineering / DevOps | Branch protection, SAST, secret scan, SoD, SLSA L2, GMUD técnica. | SCA, SBOM, DAST em HML, promoção imutável, SLSA L3 Tier 1, cobertura. | Pipeline como fonte de KPI. |
| Head of Architecture | Lista Tier 1 (com PO). Piloto de 1 threat model no dia 40. | RFC, ADR, STRIDE, NFR, DoR no board. | ADR de item de CMDB que for serviço. |
| Head of Operations / SRE | Inventário de quem acessa prod. Consumidor de JML. | Severidade, playbooks, PIR, RTO/RPO, backup, restore. | Conciliação CMDB, drift, runbooks ligados ao CI. |
| Compliance | Pasta, crosswalk v0.1, mapa *must* × CMN. | Atualiza crosswalk quando controle liga. | Crosswalk v1.0, auditoria interna, pacote do relatório anual. |
| Auditoria interna | Consultada no desenho. Não executa o controle. | Observa um PIR. | Executa a auditoria do escopo (MEA04). Não implementa a correção. |
| CAB Chair | Publica as três classes de mudança. | Opera o CAB semanal. | CAB segue em BAU. |

## 3. Calendário que a equipe aplica (sem reinterpretar)

### Stage 1

| Dias | Engineering | IAM / CISO | PM + Compliance | Architecture / PO |
|---|---|---|---|---|
| 1–5 | Freeze de Tier 1 fora de emergência enquanto o Git não protege | Lista de administradores de produção, nuvem, banco, Git | Assinatura do brief, RACI, pasta `/evidence` | Confirmar lista Tier 1 (máx. 15 serviços na primeira lista) |
| 6–15 | Branch protection, 2 reviews, secret scanning no CI e pre-commit | MFA condicional: Git, VPN, nuvem, banco admin | Crosswalk v0.1 só com linhas dos controles desta onda | — |
| 16–25 | SAST bloqueante crítico/alto. Tirar acesso de deploy humano em prod | Procedimento JML publicado e 1 offboarding real ensaiado | GMUD padrão/normal/emergencial escrita e CAB nomeado | — |
| 26–35 | SLSA L2: build só no CI, proveniência gerada, actions pinadas por digest | Primeira recertificação dos privilegiados de produção | Evidência anexada em 1 mudança normal piloto | Rascunho do template de threat model (não o padrão final) |
| 36–45 | Provar com 1 mudança real que dev não promove | Log de privilegiado indo para trilha (mesmo que ainda sem anomalia fina) | Highlight de fechamento + Stage Gate 1 | 1 threat model piloto em fluxo não crítico, para aprender o ritual |

### Stage 2

| Dias | Foco |
|---|---|
| 46–59 | Sprint 1: DoR no board, template RFC, ADR no Git, STD-040 vigente, primeira demanda real no trilho |
| 60–74 | Sprint 2: SCA+SBOM, proxy interno de dependência no CI, DAST em HML do piloto, playbooks P1, promoção pelo mesmo digest. Riscos SC-01 a SC-06 do CGDS-RSK-043 tratados ou com Form C. |
| 75–90 | Sprint 3: SLSA L3 nos Tier 1 conforme CGDS-RUN-044 (verificação no deploy + teste negativo), RTO/RPO, backup imutável, restore com ata, NFR. |

### Stage 3

| Dias | Foco |
|---|---|
| 91–110 | CMDB: esquema, carga inicial do Tier 1, dono, dependência, runbook. IaC e cofre de segredo onde ainda houver senha em arquivo |
| 111–125 | Conciliação automatizada (ao menos 1 ciclo). Baseline CIS nos Tier 1 e relatório de drift. KPI definidos e primeira extração |
| 126–140 | Crosswalk v1.0. Auditoria interna (abertura, testes, relatório). Dashboard no comitê |
| 141–150 | Plano de ação dos achados no backlog. Handover BAU. End Project Report. Encerramento |

## 4. Kanban rules (Stage 1 only)

- Quadro único. Colunas: `Ready` / `Doing` / `Evidence attached` / `Accepted by A`.
- WIP do `Doing`: 5 itens por equipe.
- Card sem evidência não entra em `Accepted`.
- Não há *story point*. Há data do calendário acima.
- Reunião do quadro: 25 min, 2 vezes por semana, PM facilita. Não é Daily Scrum e não se chama assim.

## 5. Scrum rules (Stage 2–3, engineering squad only)

- Um squad. Se houver mais de um time de core, o SM e o PO deste programa atendem o time plataforma/esteira, não todos os times de feature. Os outros times **consomem** o DoR; não têm outro Scrum Master de governança.
- DoD mínimo do incremento de engenharia, além do DoD da task: pipeline verde, evidência no ticket, sem exceção crítica aberta.
- Sprint não cancela GMUD. Mudança normal continua no CAB.

## 6. Tolerances (operational)

Herdadas do Brief. Complemento:

| Item | Dentro da tolerância do PM | Exception |
|---|---|---|
| Task *should* atrasada ≤ 5 dias | PM replaneja na semana | — |
| Task *must* atrasada qualquer dia | — | Exception no mesmo dia |
| Ferramenta de SAST ainda não contratada no dia 10 | PM aceita ferramenta já disponível ou OSS (ex.: Semgrep + secret scanner) | Trocar o controle por “vamos comprar depois” é Exception e o Board tende a negar |
| Pedido de pular threat model “porque é urgente” | — | Só cabe como mudança emergencial, e o threat model entra na regularização de 48 h |

## 7. Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager (prepared) | | | | |
| Product Owner | | | | |
| Senior Supplier | | | | |
| CISO | | | | |
| Head of Operations | | | | |
| Compliance Lead | | | | |
| Executive (approved) | | | | |
