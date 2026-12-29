# CGDS-CHR-002 — Programme Brief

| Field | Value |
|---|---|
| Document ID | CGDS-CHR-002 |
| International title | Programme Brief (PRINCE2 Project Brief) |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.9 Draft for Approval |
| Status | Draft for Approval |
| Classification | Internal — Controlled |
| Owner (Accountable) | Executive |
| Author (Responsible) | Project Manager |
| PRINCE2 product | Project Brief, authorizing Starting up and Stage 1 |

Texto padrão abaixo está pronto para assinatura. Substituir apenas os campos `____`. Não reescrever a justificativa sem levar a mudança ao Project Board.

## 1. Purpose of the brief

Autorizar o programa CGDS para que a mudança no core bancário chegue ao cliente sem travamento interno e com trilha. O setor que conduz facilita. Não fiscaliza. Fiscalizar cabe à auditoria interna e ao supervisor. O programa mostra o que já está construído e deixa o caminho padrão pronto. O controle que protege saldo, dado pessoal e produção continua de pé. O resto não espera.

## 2. Business justification (default text — do not weaken)

O core processa movimentação financeira e dado pessoal. O risco não se resolve travando a entrega. Resolve-se com um caminho por onde a entrega passa: mudança com dono, acesso com nome, evidência que a auditoria acha sem reconstruir na véspera. Isso atende a Resolução CMN nº 4.893/2021 (e as alterações vigentes, inclusive CMN nº 5.274/2025, no que couber), a LGPD quando houver dado pessoal, e os objetivos COBIT BAI06, DSS05 e MEA03.

O setor que opera este programa é facilitador. O valor ao cliente é o critério. Feature que precise furar um controle que protege saldo, dado ou produção espera, ou sobe por Exception Report. Qualquer outro atraso é travamento, e o setor é quem o remove. Não se cria etapa para o setor parecer rigoroso.

Benefício observável no dia 150:

1. Nenhuma promoção a produção de serviço Tier 1 sem pipeline, revisão e artefato imutável.
2. MFA e recertificação de privilegiados operando, com registro.
3. Incidente P1/P2 com severidade, comunicação e PIR em até 48 horas.
4. Backup do core com restore testado e ata.
5. Pasta de evidências e crosswalk v1.0 capazes de sustentar uma auditoria de escopo sem reconstituição emergencial.

## 3. Scope

**In scope:** comitê e RACI do core; requisitos e arquitetura segura das demandas do core; esteira, GMUD e SoD de produção; inventário e configuração dos componentes do core; acesso; incidente e problema do core; continuidade e backup do core; KPI do programa; crosswalk; auditoria interna deste escopo; threat modelling STRIDE; SLSA Build L2 e, para Tier 1, L3.

**Out of scope:** reescrita do core; certificação ISO 27001 (pode ser decisão posterior); SOC completo se inexistente; BCP de canais físicos; sistemas que não suportam o core, salvo dependência direta nomeada no CMDB.

**Constraint:** quem desenvolve não aprova o próprio merge para o ramo protegido nem executa deploy manual em produção.

## 4. Tolerances (Project Board delegates only inside these)

| Tolerance | Limit | Breach action |
|---|---|---|
| Time | +5 dias corridos por stage | Exception Report antes de estourar |
| Scope | Zero desvio em controle *must* (MFA admin, SoD de produção, branch protection, GMUD emergencial regularizada em 48 h, PIR de P1/P2) | Stop. Não é desvio, é falha de controle |
| Risk | Nenhum achado SAST crítico/alto em aberto no ramo de produção | Merge bloqueado pelo pipeline, não por acordo verbal |
| Quality | Artefato sem dono, versão e evidência não conta como feito | PM devolve a task |
| Cost | Registrado, não é o eixo. Estouro relevante de ferramenta paga (licença ISO, vault, scanner) | Exception se passar do teto que o Executive escrever aqui: R$ __________ |

## 5. Outline stages

| Stage | Calendar | Must be true to exit |
|---|---|---|
| Stage 1 Regulatory Foundation | Dias 1–45 | Brief assinado; RACI vigente; branch protection + SAST bloqueante + secret scanning; SoD de produção; MFA nos acessos administrativos e de repositório; procedimento JML; primeira recertificação dos privilegiados de produção; GMUD em três classes; SLSA L2 no CI principal; pasta de evidência e crosswalk v0.1 |
| Stage 2 Controlled Build and Resilience | Dias 46–90 | RFC/ADR/DoR/NFR/threat model obrigatórios; SCA+SBOM; promoção imutável; playbooks P1; RTO/RPO assinados; backup imutável monitorado; um restore testado; SLSA L3 nos Tier 1; Scrum operando só nesse squad |
| Stage 3 Assurance and Handover | Dias 91–150 | CMDB do core conciliado uma vez; baselines CIS nos Tier 1; KPI no comitê; crosswalk v1.0; auditoria interna do escopo com plano de ação; handover a BAU; *End Project Report* |

## 6. Named roles (fill before signature)

| PRINCE2 / international role | Appointed name | Alternate |
|---|---|---|
| Executive | | |
| Senior User (business owner of the core) | | |
| Senior Supplier (Head of Engineering) | | |
| Project Manager | | |
| Product Owner (Governance Backlog) | | |
| Scrum Master (effective day 46) | | |
| CISO (Team Manager — security) | | |
| Head of Operations (Team Manager — run) | | |
| Head of Architecture (Team Manager — design) | | |
| Compliance Lead (Team Manager — MEA03) | | |
| CAB Chair | | |

Regra de nomeação: Executive e Compliance Lead não são a mesma pessoa que executa deploy. CISO não aprova sozinho a exceção de um controle que ele próprio deixou de implementar, sem registro do Board.

## 7. Top risks (starting RAID — PM maintains the log)

| ID | Risk | Response |
|---|---|---|
| R1 | Pipeline atual permite push direto em produção | Stage 1, task de branch protection nos primeiros 10 dias. Até lá, *change freeze* de Tier 1 fora de emergência. |
| R2 | Conta compartilhada de banco ou de nuvem | Inventário de contas não humanas na Onda 1. Compartilhada em produção = não conformidade aberta. |
| R3 | Equipe trata COBIT como documento e não muda o Git | DoD só fecha com print/log de configuração, não com ata. |
| R4 | Scrum engole o programa e a evidência some no quadro | Stage 1 sem Scrum. SM não altera controle *must*. |
| R5 | Backup existe e nunca foi restaurado | Stage 2 não fecha sem ata de restore. |
| R6 | Fornecedor de build ou de lib sem proveniência | SLSA L2 no CI da instituição; dependência crítica sem SCA não promove. |

## 8. Authorization (default text)

O Executive autoriza o Project Manager a executar o Stage 1 dentro das tolerâncias desta brief, a gastar tempo das equipes nomeadas e a recusar mudança de produção que viole controle *must*. O Project Manager reporta por Highlight Report semanal e só escala o que romper tolerância ou controle *must*.

O Product Owner aceita que padrão de engenharia (RFC, DoR, threat model) passa a ser critério de entrada de demanda do core a partir do Stage 2, e que demanda sem isso não entra em desenvolvimento.

O Senior Supplier aceita que deploy manual em produção por desenvolvedor deixa de ser prática permitida ao fim da task de SoD do Stage 1.

## 9. Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager (prepared) | | | | |
| Product Owner (accepted) | | | | |
| Senior Supplier (accepted) | | | | |
| CISO (concurred) | | | | |
| Compliance Lead (concurred) | | | | |
| Senior User (accepted) | | | | |
| Executive (approved) | | | | |
