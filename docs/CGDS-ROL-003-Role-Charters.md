# CGDS-ROL-003 — Role Charters: Project Manager, Product Owner, Scrum Master

| Field | Value |
|---|---|
| Document ID | CGDS-ROL-003 |
| International title | Role Charters — Project Manager, Product Owner, Scrum Master |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.9 Draft for Approval |
| Status | Draft for Approval |
| Owner (Accountable) | Executive |
| Author (Responsible) | Project Manager |
| Standards named | PRINCE2 7 Project Manager; Scrum Guide 2020 Product Owner and Scrum Master; PMBOK 7 Project Manager performance domains (measurement and stakeholders only) |

Três sedes. Três pessoas, salvo autorização escrita do Executive na seção 5. A separação é controle, não organograma decorativo (ISO/IEC 27001:2022 A.5.2 e A.5.3; COBIT APO01 e EDM01).

## 1. Project Manager

**International name:** Project Manager (PRINCE2). Não usar “GP/PO/SM” na mesma assinatura.

**Accountable for:** Stage Plan vigente, RAID, tolerâncias, Highlight Report, Exception Report, integração entre Team Managers, arquivo de evidências completo no Stage Gate.

**Does every week (Stage 1 em diante):**

1. Segunda, 20 min: atualizar RAID (risco, issue, dependência, exceção).
2. Verificar, por amostragem de 3 tasks em progresso, se a evidência existe no caminho — não se o card está “doing”.
3. Quarta ou quinta: emitir Highlight Report de uma página (modelo na seção 4) e conduzir a Highlight Review (CGDS-MIN-050).
4. Se uma tolerância for romper em até 5 dias, escrever Exception Report **antes** do estouro, não depois.

**Decide sozinho:** sequência de tasks dentro do stage, desde que não afroxe controle *must* nem mova task de stage.

**Must escalate:** qualquer pedido para push direto em produção, pular MFA, adiar PIR de P1, ou declarer task feita sem arquivo.

**Does not:** priorizar demanda de negócio; facilitar Daily Scrum; presidir CAB; aprovar acesso; editar o threat model no lugar do arquiteto; fechar não conformidade de auditoria sem plano do Compliance Lead.

**PMBOK 7 usage (limitado):** no Highlight, o PM informa incerteza (o que pode falhar na semana) e medição (quantas tasks *must* têm evidência). Não produz *WBS dictionary* paralelo.

**Cadência de agenda do PM (já separada):**

| Reunião que o PM conduz | Reunião em que o PM só informa |
|---|---|
| Highlight Review (semanal) | Project Board (mensal) — Executive conduz |
| Stage Gate (fim de stage) — PM apresenta, Board decide | CAB — CAB Chair conduz |
| Exception Review (ad hoc) | PIR — Incident Manager conduz |
| | Sprint events — Scrum Master facilita |

## 2. Product Owner (Governance Backlog)

**International name:** Product Owner. Se a instituição já tem Product Manager do core, o título completo neste programa é **Product Owner, Governance Backlog**, e o Product Manager de negócio é o Senior User ou o chefe do PO. Não criar um terceiro backlog.

**Accountable for:** ordem de valor do que o squad padroniza; aceite formal dos produtos de governança (template de RFC, política de NFR, DoR, checklist de threat model); recusa de demanda que não cumpre DoR a partir do dia 46.

**Does:**

1. Manter o Governance Backlog ordenado: primeiro o que desbloqueia controle *must*, depois o que reduz defeito em produção, por último cosmética de template.
2. Escrever, em linguagem de negócio, o critério de aceite de cada produto (não o cronograma).
3. Na Sprint Review (só Stage 2+), aceitar ou devolver o incremento de padrão. Silêncio não é aceite.
4. Participar do Threat Model Review quando o fluxo mexe em cliente, saldo ou obrigação regulatória. O PO confirma o impacto de negócio; não “aprova o desenho técnico” sozinho.

**Does not:** alterar data de Stage Gate; mandar o time pular SAST; ser o Scrum Master da própria review; assinar GMUD de emergência no lugar do CAB, salvo se também for o aprovador nomeado **e** não for o autor da mudança.

**Definition of acceptance (texto padrão, usar na Sprint Review):**

> Aceito o produto `{nome}` versão `{x.y}` porque os critérios `{lista}` foram demonstrados com a evidência `{caminho}`. Pendências `{nenhuma / lista}` não bloqueiam o uso / bloqueiam o uso até `{data}`.

## 3. Scrum Master

**International name:** Scrum Master (Scrum Guide 2020).

**Effective date:** dia 46, ou a data do Stage Gate 1 se o Gate escorregar. Antes disso a sede está nomeada e **inativa**. A pessoa pode apoiar o PM como facilitador de workshop, sem criar Sprint.

**Accountable for:** que os quatro eventos Scrum ocorram, durem o que o Guide permite, e produzam o resultado do Guide — não um status report para diretoria.

| Event | Time-box | Resultado obrigatório |
|---|---|---|
| Sprint | 2 semanas. Não 1, não 3, neste programa | Incremento de padrão utilizável |
| Sprint Planning | máximo 4 h para sprint de 2 semanas | Sprint Goal + itens selecionados com DoD compreendido |
| Daily Scrum | 15 min, mesmo horário | Plano das próximas 24 h do squad. PM não fala, salvo se for membro do squad (não deve ser) |
| Sprint Review | máximo 2 h | PO aceita ou devolve |
| Sprint Retrospective | máximo 90 min | Uma melhoria acionável no processo do squad, com dono |

**Does not:** remover controle de segurança “para caber na sprint”; escrever a ata do Project Board; transformar impedimento regulatório em débito técnico silencioso. Impedimento que exige furar controle *must* vai ao PM como issue, e o PM escala.

**First sprint goal (default, Stage 2, dias 46–59):**

> Deixar uma demanda real de baixa complexidade passar pelo DoR novo (RFC + ADR se houver decisão estrutural + threat model se tocar dado ou saldo) sem furar o pipeline do Stage 1.

## 4. Highlight Report — default text (PM preenche toda semana)

```
CGDS Highlight Report — Week of ____
Stage: 1 | 2 | 3
RAG this week: Green / Amber / Red
Must-controls with evidence / Must-controls due: __ / __
Completed products this week:
1.
Blocked (issue id):
Tolerance watch (what may breach in 5 days):
Decisions needed from the Board: none / the following
Next week:
```

Verde: todos os *must* da semana com evidência. Âmbar: atraso recuperável dentro de +5 dias. Vermelho: controle *must* violado ou tolerância rompida — o Highlight acompanha Exception Report, não o substitui.

## 5. Appointment letter (assinar uma via por pessoa)

Texto padrão:

> Eu, `{Executive}`, nomeio `{Nome}` como `{Project Manager | Product Owner | Scrum Master}` do programa CGDS, a partir de `{data}`, com os limites do CGDS-ROL-003 versão `{0.9}` e do Programme Brief CGDS-CHR-002. A nomeação não confere poder de afrouxar controle *must* nem de acumular outra sede deste programa, salvo o registrado abaixo.
>
> Acúmulo autorizado: nenhum / `{qual}` , porque `{motivo}`. Compensação de segregação: `{quem aprova no lugar}`.
>
> Nomeado ciente: ________________ Data: ________
> Executive: ________________ Data: ________

Acúmulo tolerável sem compensação extra: nenhum entre PM, PO e SM. Acúmulo proibido mesmo com compensação: autor da mudança e aprovador do deploy dessa mudança; concedente e beneficiário do mesmo acesso privilegiado.

## 6. Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager | | Prepared / Accepted | | |
| Product Owner | | Accepted | | |
| Scrum Master (ciente, efetivo no dia 46) | | Accepted | | |
| Executive | | Approved | | |
