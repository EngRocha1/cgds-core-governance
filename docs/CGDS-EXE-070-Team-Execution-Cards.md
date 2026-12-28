# CGDS-EXE-070 — Team Execution Cards

| Field | Value |
|---|---|
| Document ID | CGDS-EXE-070 |
| International title | Team Execution Cards |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 1.0 Draft for Approval |
| Owner (Accountable) | Project Manager |
| How to use | Cada pessoa lê **somente** a sua seção. O detalhe técnico continua na work package e no runbook citados. Este cartão diz o que fazer na semana, o que entregar e o que não fazer. |

Se o cartão e a work package divergirem no critério de Gate, vale a work package e o CGDS-REV-008. Avisar o PM no mesmo dia; não escolher sozinho.

---

## Card 1 — Executive (Project Board chair)

**Mission:** decidir só o que rompe tolerância, aceitar risco alto e fechar ou parar o stage.

**Do not:** entrar em daily, aprovar deploy, conceder acesso, reescrever threat model.

| When | Do this | Hand over |
|---|---|---|
| Dia 1–5 | Assinar CHR-002, POL-001, REV-008, nomeações do ROL-003 | PM publica |
| Dia 15 | Primeira sessão do comitê com a pauta do MIN-050. Sem quórum, sem decisão | Ata DEC-nnn |
| Fim de cada stage | Ler exit criteria um a um. Go, Go with exception ou Stop. Must falho não vira exceção | Form B |
| Quando pedirem Form C | Assinar só risco alto ou perda material. Exigir data de revisão | CISO guarda |
| Dia 150 | Dissolver o Board do programa. Manter o comitê. Assinar Form M | Próxima data do comitê já na ata |

---

## Card 2 — Project Manager

**Mission:** evidência no caminho, RAID, Highlight, Exception antes do estouro.

**Do not:** priorizar backlog, facilitar Daily, presidir CAB, declarar task feita sem arquivo.

| When | Do this |
|---|---|
| Dia 2 | Criar `/evidence/CGDS/` como no IDX. Calendário: Board, Highlight, CAB |
| Segundas | 20 min de RAID |
| Meio da semana | Highlight de uma página (texto no ROL-003) |
| 2x por semana no Stage 1 | Kanban 25 min. WIP 5 por equipe |
| Dia 46 | Confirmar que o SM acordou e que o PM saiu da facilitação do squad |
| Mesmo dia em que um must atrasar | Exception Report, Form D. Não esperar a sexta |
| Gate | Montar o pacote com o caminho de cada exit criterion. Não com slide |

---

## Card 3 — Product Owner

**Mission:** ordenar o Governance Backlog e recusar demanda sem DoR a partir do dia 46.

**Do not:** mover data de Gate, mandar pular SAST, aprovar o próprio ajuste de saldo.

| When | Do this |
|---|---|
| Dia 1–5 | Com arquitetura, fechar a lista Tier 1 (máximo 15 nomes na primeira leva) |
| Dia 6–45 | Não criar sprint. Ordenar o que a Onda 2 vai padronizar: RFC, DoR, threat model, NFR |
| Planning (dia 46+) | Trazer a ordem. Aceitar o Sprint Goal default do WP-020 ou mudar as palavras, não o resultado |
| Review | Frase de aceite do ROL-003, por escrito. Silêncio não aceita |
| Demanda que toca saldo ou dado | Comparecer aos 10 primeiros minutos do Threat Model Review. Confirmar o prejuízo de negócio |
| Fora do DoR | O card não entra. Se o negócio pressionar, o PO leva ao PM como issue, não fura o checklist |

---

## Card 4 — Scrum Master (inactive until day 46)

**Mission:** os quatro eventos Scrum acontecem e não viram comitê.

**Do not:** na Onda 1, criar sprint. Nunca presidir Board, CAB ou PIR. Nunca negociar controle must para caber na sprint.

| When | Do this |
|---|---|
| Dia 1 | Assinar a nomeação ciente de que a efetivação é o dia 46 |
| Dia 46 | Marcar Planning (máx. 4 h), Daily (15 min), Review (máx. 2 h), Retro (máx. 90 min) pelas 3 sprints |
| Planning | Recusar item sem DoR. Anotar o id recusado na ata curta do MIN-050 |
| Daily | PM não fala. Impedimento que dura mais de um dia vira issue, não ata |
| Retro | Uma melhoria com dono. Não reabrir incidente |
| Impedimento que exige furar must | Encaminhar ao PM. Parar. |

---

## Card 5 — Head of Engineering and DevOps

**Mission:** o artefato de Tier 1 só nasce no CI, só promove por digest, só com assinatura que o deploy confere, e a dependência só resolve no proxy.

**Do not:** manter push direto “até o fim do mês”, rebuild em produção, Fulcio público sem Form C, segundo CI.

| When | Do this | Done when |
|---|---|---|
| Dias 6–12 | Branch protection, 2 reviews, admin incluso, teste de push direto falho | Log do erro arquivado, 100% Tier 1 |
| Dias 10–20 | Secret scanning com canary; SAST bloqueando crítico/alto (OSS serve) | Check obrigatório no ruleset |
| Dias 16–25 | Tirar write de produção do desenvolvedor. Pipeline com OIDC. Break-glass no cofre | Teste negativo de deploy |
| Dias 16–30 | Ajudar o CAB a classificar standard/normal/emergency e pilotar uma normal | Ticket com commit, PR, SAST, executor |
| Dias 26–40 | SLSA L2: pin por digest, proveniência, build fora do notebook | STD-041 checklist L2 |
| Dias 60–74 | CGDS-RUN-044 partes A e B: admin do CI separado, CODEOWNERS do workflow, proxy, runner sem egresso ao registro público | Logs do build bom e do build barrado |
| Dias 75–88 | Parte C: chave no KMS, deploy que verifica, quatro testes negativos feitos pelo AppSec | Checklist L3 ou L3-interim com data |
| Dias 91–120 | Segredo que ainda estiver em arquivo sai do Git e é rotacionado. IaC no que for novo | Busca vazia ou rotações listadas |

Entrega de cada linha: caminho em `/evidence/CGDS/...`, não print solto em chat.

---

## Card 6 — CISO, IAM, AppSec

**Mission:** acesso mínimo com MFA, trilha que o admin não apaga, e risco de supply chain alto sem controle não passa do dia 74.

**Do not:** o titular recertificar a si mesmo. AppSec não assina sozinho o teste negativo que ele mesmo executou sem testemunha — quem escreveu o workflow não é quem dá o teste por encerrado. CISO não “aceita” Alto no slide sem Form C.

| When | IAM | AppSec |
|---|---|---|
| Dias 6–20 | Matriz papel × ação perigosa. Nomes `CORE_*`, `GIT_*`, `PROD_*`. Conta compartilhada com data de morte | Escolher o SAST que já existe ou Semgrep. Publicar a regra de exceção com prazo |
| Dias 6–18 | MFA em admin, VPN, Git, nuvem, banco. 100% ou conta desligada | Canary de segredo no PR |
| Dias 16–28 | JML único. Leaver em 4 horas úteis. Um caso com horário | — |
| Dias 26–40 | Recertificação só de privilegiados e maintainers. Silêncio revoga | Consultar o piloto de threat model |
| Dia 46 | — | Sessão de 2 h do RSK-043. Marcar cada risco in place ou não |
| Dia 46+ | — | Threat model com arquitetura, antes do código, STD-040 |
| Dias 75–88 | Incluir `CICD_PLATFORM_ADMIN` na campanha | Executar N1–N10 do CGDS-TST-045 no piloto. Nos outros Tier 1, N1, N5 e N6 |
| Dia 74 | — | Qualquer SC alto sem tratamento e sem Form C sobe ao PM como bloqueio de Gate |

CISO assina: política de exceção de vuln, Form C de SC-16 se concordar, break-glass, aceite de residual alto de threat model.

---

## Card 7 — Head of Architecture

**Mission:** nenhuma demanda no escopo começa sem RFC e, se tocar valor ou dado, sem TM accepted.

**Do not:** diagramar o core inteiro. Não fazer threat model depois do merge e chamar de “regularização”, salvo emergência de 48 h.

| When | Do this |
|---|---|
| Dia 1–5 | Lista Tier 1 com o PO |
| Dias 36–45 | Um piloto do STD-040 em fluxo **não** crítico. Medir as 2 horas. Ajustar o template |
| Dia 46 | STD-040 aprovado. Template de RFC e pasta de ADR no Git |
| Sprint 1 | RFC-0001 de uma demanda real. ADR só se a decisão for estrutural (fila, idempotência, consistência, cripto, autorização) |
| Cada demanda no escopo | Conduzir os 90 min do MIN-050. Status accepted antes do commit de implementação |
| Sprint 3 | NFR de duas páginas com número que o monitor consegue mostrar. “Rápido” não entra |
| Stage 3 | Cada serviço novo ganha CI-ID. ADR aponta o CI |

---

## Card 8 — Head of Operations and SRE

**Mission:** quando o core quebra, há severidade, playbook, PIR em 48 h, e o backup volta em ambiente isolado no tempo que o negócio assinou.

**Do not:** deixar o SM conduzir PIR. Não restaurar por cima da produção para “provar”. Não publicar RPO de 15 min se o backup é diário.

| When | Do this |
|---|---|
| Dias 1–15 | Lista de quem ainda acessa produção, para o IAM cortar |
| Sprint 1 (46–59) | Publicar P1–P4 com o relógio do WP-020. Plantão assina que leu |
| Sprint 2 | Três playbooks (pagamento real da instituição, banco, lentidão) + um de vazamento com o CISO. Ensaio de mesa de 30 min |
| Sempre que houver P1/P2 | PIR até 48 h depois do restabelecimento. Ação vira card com dono. Campo de dado pessoal preenchido |
| Até o dia 70 | Levar RTO/RPO ao Senior User. Se o mecanismo não aguenta o número, mudar o número ou o mecanismo antes de assinar |
| Sprint 3 | Backup criptografado e imutável, alarme testado, restore isolado com ata honesta (Form J) |
| Dias 91–120 | CMDB: esquema, 100% Tier 1 com dono, uma conciliação automática, baseline CIS ou exceção assinada, alarme de certificado em 30 dias |

---

## Card 9 — CAB Chair

**Mission:** três classes, e emergência regularizada em 48 h.

**Do not:** usar o Project Board como CAB. Não aprovar mudança de que é o autor.

| When | Do this |
|---|---|
| Dias 16–25 | Publicar a tabela standard/normal/emergency do WP-010. Pré-autorizar no máximo 5 standard changes |
| Dia 35 | Uma mudança normal real completa no arquivo |
| Semanal a partir daí | Pauta do MIN-050: primeiro as emergências estourando 48 h, depois as normais |
| Stage 3 | O CAB continua em BAU. Não acaba com o programa |

---

## Card 10 — Compliance Lead

**Mission:** achar a evidência em um caminho, e não escrever `compliant` antes do auditor testar.

**Do not:** operar o pipeline. Não ser o auditor e o dono do controle ao mesmo tempo.

| When | Do this |
|---|---|
| Dia 5 | Nota de aplicabilidade da CMN 4.893 no REG-042. Se não se aplica, escrever o fundamento. Não inventar relatório ao supervisor |
| Dia 2–20 | Árvore de evidência. Crosswalk v0.1 com `not in place` onde não há arquivo |
| Ao longo do Stage 2 | Trocar a linha para `partial` ou `in place` só com link |
| Dias 126–135 | Congelar v1.0 |
| Dias 130–145 | Apoiar a auditoria com o índice. Não editar achado |
| Se a 4.893 se aplica | Capítulo do relatório anual com o que este programa de fato operou, no calendário legal, não “quando der” |
| Dia 150 | Guardar retenção de 5 anos. Receber o RAID residual |

---

## Card 11 — Internal Audit

**Mission:** amostrar controle, não assistir apresentação.

**Do not:** implementar a correção. Não auditar e corrigir o mesmo item. Não avisar o achado só no closing se ele não foi lido.

| When | Do this |
|---|---|
| Stage 1 e 2 | Pode observar. Não assina o controle como feito |
| Dia 130 | Opening meeting, texto do MIN-050. Critério = work packages + STD-040 + STD-041 + RUN-044 + linhas do crosswalk |
| Amostra mínima | Um PR, um digest, uma conta de dev sem write, uma recertificação, uma mudança normal, um PIR, o restore, um CI, um TM com data anterior ao código, a folha N1–N10 do piloto |
| Closing | Major e minor lidos. Plano de ação em 10 dias úteis, Form K |

Se não houver auditoria interna com gente, o Executive nomeia dois avaliadores que não operam o controle e a limitação fica no relatório. Isso não autoriza o DevOps a se autoauditar.

---

## Card 12 — Senior User (business owner of the core)

**Mission:** o número de RTO e o prejuízo do fluxo são de negócio. Tecnologia não inventa os dois.

**Do not:** aceitar RTO que o restore acabou de desmentir.

| When | Do this |
|---|---|
| Dia 1–5 | Nomear business owner de cada Tier 1 |
| Threat model | Validar a frase de perda |
| Dia 70 | Assinar RTO/RPO ou devolver com outro número |
| Form J | Assinar ciência do número real do restore |
| Maker-checker | Ser o A de negócio do controle DSS06 |

---

## Self-check before saying “done”

A pessoa só move o card para Accepted quando consegue responder sim às três:

1. O arquivo está no caminho do IDX, com ID e data?
2. O teste negativo, quando a task pede, falhou do jeito certo e o log está guardado?
3. Quem é A assinou o formulário do FRM-060, e quem executou não é o aprovador quando a task exige separação?

Se uma resposta for não, a task continua aberta. Não se combina exceção no corredor.

## Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager (prepared) | | | | |
| Each Team Manager named above (concurred for their card) | | | | |
| Executive | | | | |
