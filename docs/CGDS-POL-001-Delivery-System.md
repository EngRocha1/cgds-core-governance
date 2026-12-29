# CGDS-POL-001 — Delivery System and Tailoring Decision

| Field | Value |
|---|---|
| Document ID | CGDS-POL-001 |
| International title | Delivery System and Tailoring Decision |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.9 Draft for Approval |
| Status | Draft for Approval |
| Classification | Internal — Controlled |
| Owner (Accountable) | Executive (Project Board) |
| Author (Responsible) | Project Manager |
| Effective date | ____ / ____ / ________ |
| Related | PRINCE2 7, PMBOK 7, Scrum Guide 2020, ITIL 4, COBIT 2019, ISO/IEC 27001:2022 |

## 0. Stance — facilitator, not an internal inspector

Decisão de trabalho, anterior ao método. O setor que conduz o CGDS **facilita**. Não é fiscal interno.

Quem fiscaliza é a auditoria interna e, quando couber, o supervisor. Este setor existe para o processo andar e o valor chegar ao cliente. O trabalho dele é tirar travamento: template pronto, caminho padrão mais curto que a exceção, e o que já foi construído visível para ser reusado em vez de refeito.

Um controle para quando a mudança machuca o cliente: integridade de saldo, dado pessoal, ou produção sem dono e sem volta atrás. Parar é a exceção, escrita, com o caminho de volta na mesma página. O setor não cria gate extra para parecer rigoroso. Como cada sala anda, sem travar, está no CGDS-FAC-081.

## 1. Decision (ler isto e parar de debater método)

O programa **não** adota PRINCE2 puro, PMBOK puro nem Scrum puro.

Adota um sistema com **um método governante** e **práticas encaixadas por tipo de trabalho**:

| Camada | Padrão internacional | O que governa | O que não governa |
|---|---|---|---|
| Programa e ondas | **PRINCE2 7** (princípios, *stages*, *tolerances*, *exception*, *management products*) | Brief, estágios, RAID, Stage Gate, papéis de Board, exceção | Backlog de código, daily, severidade de incidente |
| Medição e tailoring | **PMBOK 7** (*performance domains*: Stakeholders, Uncertainty, Measurement, Tailoring) | Como o PM mede e adapta. Não gera um segundo plano. | Não cria PMO paralelo nem duplica o Stage Plan |
| Incremento de engenharia | **Scrum Guide 2020** | Somente a partir da Onda 2, e só no squad que implementa padrões no core | Não governa CAB, comitê, incidente, auditoria, nem a Onda 1 |
| Fluxo de controle na Onda 1 | **Kanban** (WIP limitado) | Instalação de política, IAM, branch protection, SoD | Não estima *story points* de política |
| Operação | **ITIL 4**: Change Enablement, Incident Management, Problem Management, Service Continuity, Information Security Management | GMUD, P1–P4, PIR, backup/DR, segurança operacional | Não prioriza o *Product Backlog* |
| Objetivo de governança de I&T | **COBIT 2019** (40 objetivos) | “O que tem de ser verdade” (EDM, APO, BAI, DSS, MEA) | Não é cronograma |
| Sistema de gestão e controle | **ISO/IEC 27001:2022** + orientação **ISO/IEC 27002:2022** | Controles e evidência certificável | Não substitui a Resolução CMN |
| Engenharia segura | **NIST SP 800-218 (SSDF)**, **OWASP ASVS Level 3**, **OWASP SAMM**, **SLSA** | Como o pipeline e o threat model são feitos | Não substituem o CAB |

Nome internacional do sistema: **CGDS — Core Governance & Delivery System**.

Qualquer pessoa ou modelo que leia um documento CGDS deve reconhecer: *PRINCE2 stage*, *Scrum Product Owner*, *ITIL Change Enablement*, *COBIT management objective*, *ISO/IEC 27001 Annex A control*.

## 2. Why this tailoring (crítica ao material anterior)

O roadmap anterior tratava COBIT como lista de tasks e empurrava arquitetura, incidentes e CMDB em ondas “temáticas”. Isso falha em core bancário por três motivos:

1. **Evidência regulatória não pode esperar o dia 91.** A matriz de-para e a pasta de evidências nascem na Onda 1 (v0.1). A v1.0, já preenchida com controle operando, congela na Onda 3. COBIT MEA03 não é um episódio final; é o fio que atravessa os três *stages*.
2. **Scrum na Onda 1 é teatro.** Branch protection, MFA e RACI não são incrementos de produto. Kanban com DoD binário (feito / não feito, com evidência) é o método honesto. Scrum entra quando o squad passa a consumir RFC, ADR e threat model em demandas reais do core (Onda 2).
3. **PMBOK inteiro em cima de PRINCE2 duplica papel.** O Project Manager não mantém *project management plan* PMBOK **e** *PID* PRINCE2. O Brief (CGDS-CHR-002) + este tailoring + o Stage Plan (CGDS-PLN-005) **são** o plano. PMBOK 7 só empresta os domínios de incerteza e medição.

## 3. Method by stage (híbrido distinto por onda — isto é regra)

| Stage | Dias | Método dominante dentro do stage | Cerimônias que existem | Cerimônias proibidas neste stage |
|---|---|---|---|---|
| Starting up (SU) | −5 a 0 | PRINCE2 apenas | Brief, nomeação de papéis | Sprint, daily, CAB extraordinário sem mudança |
| Stage 1 — Regulatory Foundation | 1–45 | PRINCE2 + Kanban | Project Board, Highlight semanal, Stage Gate 1 | Sprint Planning, Retro, Daily Scrum |
| Stage 2 — Controlled Build and Resilience | 46–90 | PRINCE2 (stage) + Scrum (squad) + ITIL (run) | As de projeto **e** os 4 eventos Scrum **e** CAB, PIR, teste de restore | Misturar Retro com PIR. Misturar Sprint Review com Project Board |
| Stage 3 — Assurance and Handover | 91–150 | PRINCE2 + auditoria interna (estilo ISO 19011) | Board, Stage Gate 3, abertura/encerramento de auditoria, *Closing a Project* | Abrir Scrum para “fazer CMDB em story points” sem DoD de dado |
| BAU (após dia 150) | contínuo | ITIL 4 + COBIT + ISO (ISMS) | CAB, recertificação, PIR, comitê mensal | O Project Board do programa encerra. O comitê de governança de TI permanece |

## 4. PRINCE2 principles — how they bind this programme

| Princípio PRINCE2 | Aplicação aqui |
|---|---|
| Continued business justification | Justificativa = reduzir exposição regulatória e risco de mudança no core, não “entregar features”. Se um stage não reduz risco residual nomeado, para. |
| Learn from experience | Cada Stage Gate começa pelo que a onda anterior quebrou. |
| Defined roles and responsibilities | CGDS-ROL-003 e CGDS-RACI dentro de cada WP. Uma pessoa não é ao mesmo tempo autor do código e aprovador do deploy em produção (ISO A.5.3). |
| Manage by stages | Três stages. Não se inicia Stage 2 com Stage Gate 1 reprovado nos controles *must*. |
| Manage by exception | Tolerâncias em CGDS-PLN-005. Dentro da tolerância o PM decide. Fora, *Exception Report* ao Board. |
| Focus on products | Cada task tem **um** artefato e um DoD. Atividade sem produto não entra no plano. |
| Tailor to suit the project | Este documento é o registro de tailoring. Mudança de método = nova versão deste POL, aprovada pelo Board. |

## 5. What the Project Manager, Product Owner and Scrum Master are not allowed to merge

| Papel | É | Não é |
|---|---|---|
| **Project Manager** | Dono do Stage Plan, RAID, Highlight Report, Exception Report, integração entre equipes, tolerâncias | Não prioriza backlog de produto. Não facilita Daily. Não aprova mudança de produção no lugar do CAB. Não é o CISO. |
| **Product Owner** (sede única; se existir Product Manager de negócio do core, o PO deste programa **reporta** a ele e aceita os produtos de governança) | Dono do *Governance Backlog*: ordem das tasks de padrão (RFC, DoR, NFR, threat model). Aceita ou rejeita o artefato | Não gerencia cronograma do stage. Não é Scrum Master. Não concede acesso privilegiado. |
| **Scrum Master** | A partir do dia 46. Facilita os eventos Scrum do squad de engenharia, remove impedimento **do squad**, protege o DoD técnico | Não existe na Onda 1. Não preside Board, CAB, PIR nem comitê de acesso. Não assina GMUD. |

Detalhe operacional, agendas e o texto de nomeação: CGDS-ROL-003 e CGDS-MIN-050.

## 6. Control objectives in scope (COBIT 2019 — não são todos os 40)

Prioridade de capacidade neste programa (alvo, não fantasia de nível 5):

| Objetivo | Alvo no dia 150 | Fora de escopo deste programa |
|---|---|---|
| EDM01, APO01 | Comitê e papéis operando | Redesenho societário |
| APO03, APO14, BAI02 | Arquitetura e requisitos do core, incluindo dados | EA de toda a empresa |
| BAI03, BAI06, BAI07 | Esteira, mudança, transição | Reescrita do core |
| BAI09, BAI10 | CMDB dos componentes do core | Inventário de estações de trabalho |
| APO13, DSS05 | Política de segurança aplicada a acesso, pipeline e operação do core | SOC 24x7 completo, se não existir (fica como risco aceito ou demanda separada) |
| DSS02, DSS03, DSS04 | Incidente, problema, continuidade do core | BCP de agências físicas |
| DSS06 | Controles de lançamento, reconciliação e trilha no fluxo transacional tocado por mudança | Todos os processos manuais de backoffice |
| MEA01, MEA02, MEA03, MEA04 | KPI, controle interno, de-para regulatório, auditoria interna do escopo | Certificação ISO formal (só se o Board abrir projeto próprio) |

## 7. Mandatory engineering standards (decisão, não sugestão)

| Tema | Decisão | Onde está o como |
|---|---|---|
| Threat modelling | STRIDE sobre data-flow, mais abuse cases financeiros, **antes de codar**, para fluxo que move saldo, PIX, TED, boleto ou dado cadastral/pessoal. Ferramenta inicial: template em repositório (não comprar suíte no dia 1). OWASP Threat Dragon é opcional. | CGDS-STD-040 |
| Supply chain | **SLSA Build Level 2** até o fim do Stage 1 (build hospedado + proveniência). **SLSA Build Level 3** até o fim do Stage 2 para serviços Tier 1 (build isolado, proveniência não falsificável pelo desenvolvedor). Não prometer L4. | CGDS-STD-041 |
| ASVS | Nível 3 nos serviços Tier 1. Nível 2 nos demais do core. | WP-020 |
| SBOM | CycloneDX em toda promoção a produção, a partir do momento em que SCA entrar (Stage 2, no máximo dia 60). | STD-041 e WP-020 |

## 8. Document control rule (ISO/IEC 27001, 7.5)

Documento controlado tem ID, versão, dono, aprovador e estado. Cópia em chat, wiki pessoal ou slide **não** é a versão vigente. A vigente é a que está em `/evidence/CGDS/` com estado `Approved`.

## 9. Approval block

| Role (international) | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager (prepared) | | | | |
| Product Owner (accepted) | | | | |
| CISO (concurred) | | | | |
| Head of Engineering — Senior Supplier (concurred) | | | | |
| Compliance Lead (concurred) | | | | |
| Executive (approved) | | | | |
