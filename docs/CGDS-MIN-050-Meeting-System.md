# CGDS-MIN-050 — Meeting System: Agendas and Minutes

| Field | Value |
|---|---|
| Document ID | CGDS-MIN-050 |
| International title | Meeting System — Agendas and Minutes |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.9 Draft for Approval |
| Owner (Accountable) | Project Manager for project meetings; each chair for their own meeting |
| Rule | Meetings are not merged. A minute without a decision number is a note, not a record. |

## 1. Calendar (do not collapse these into one “status”)

| Meeting (international name) | Chair | When | Who must be there | Who must not run it |
|---|---|---|---|---|
| Starting Up Meeting | Executive | Once, days −5 to 0, 90 min. This is the meeting that births the project. | Executive, Project Manager, Senior User, Senior Supplier. CISO and Compliance attend if they will sign the brief. | Scrum Master, engineering squad |
| Project Board | Executive | Monthly, 60 min, and at each Stage Gate (90 min). First sitting is day 1 and only authorises Stage 1. | Executive, PM, Senior User, Senior Supplier. CISO and Compliance when a decision touches them | Scrum Master, squad |
| Highlight Review | Project Manager | Weekly, 30 min | PM + Team Managers who have a red or amber item | The whole company |
| Kanban standup (Stage 1 only) | Project Manager | Twice a week, 25 min | Teams with cards in Doing | Do not call it Daily Scrum |
| Sprint Planning | Scrum Master facilitates; Product Owner brings the order | Day 46, then every 2 weeks, max 4 h | Squad + PO | PM does not select the sprint items |
| Daily Scrum | Scrum Master ensures it happens; developers run it | Daily, 15 min, Stage 2+ | Squad only | PM, Executive, CAB |
| Sprint Review | Scrum Master facilitates | End of sprint, max 2 h | Squad + PO. PM may observe | Not a Project Board |
| Sprint Retrospective | Scrum Master | After the review, max 90 min | Squad only | Not a PIR |
| Change Advisory Board | CAB Chair | Weekly, 45 min, plus ad hoc for normal changes that cannot wait | CAB Chair, Engineering, Operations, Security as required by the change class | Not the Project Board |
| Threat Model Review | Head of Architecture | Per demand in scope, 90 min | Architect, AppSec, PO | Not a design-approval theatre after coding |
| Post-Incident Review | Head of Operations | Within 48 h of P1/P2 restoration | Operations, Engineering, CISO if security, Compliance if personal data | Not a sprint retro |
| Access Recertification Panel | CISO | Quarterly, 60 min, plus the first campaign in Stage 1 | CISO, IAM, the managers who decided | The account holder does not certify themselves |
| Internal Audit opening / closing | Internal Audit lead | Stage 3 | Auditors, PM (evidence), control owners | Control owner does not chair |

Horário e sala: PM coloca no calendário no dia 2 para Board, Highlight e CAB. SM coloca os quatro eventos Scrum no dia 46. Convite sem pauta não é reunião deste sistema; pode ser recusado.

## 2. Common minute header (every meeting)

```
Document: CGDS-MIN-{meeting}-{YYYYMMDD}
Meeting: {international name}
Chair:
Scribe:
Present:
Absent (required roles):
Quorum: met / not met
Classification: Internal — Controlled
```

Se o quórum não fechou: a ata diz `no decision`, e qualquer conversa foi informativa.

## 3. Starting Up Meeting — the project is born here

**Record name:** `CGDS-MIN-SU-{YYYYMMDD}`
**International name:** Starting Up Meeting
**Chair:** Executive. **Scribe:** Project Manager.

This meeting happens before day 1. It is not a stage gate and it does not authorise a deploy. It authorises people to spend the Stage 1 and it names who is Accountable.

**Agenda (90 min):**

1. 10 min — quorum. The four required roles are present, or the meeting stops.
2. 15 min — why the programme exists. Read CHR-002 section 2. Do not rewrite it in the room.
3. 10 min — what was refused. REV-008, read the rejected list so it does not return as a slide later.
4. 15 min — how the work will be run. POL-001. PRINCE2 outside, Kanban in Stage 1, Scrum only from day 46.
5. 20 min — appointments. ROL-003. Blank names are not an approval.
6. 15 min — tolerances. Which failures are Stop, not an exception.
7. 5 min — decision numbers read back.

**Decisions this meeting may take:**

- DEC-001: the Executive authorises Starting up and Stage 1 inside the tolerances of the brief.
- DEC-002: the named appointments are accepted. A missing name blocks DEC-002, not the conversation.

**Decisions this meeting may not take:** a production deploy, an access grant, a waiver of a must-control, a Stage Gate.

**Next meeting:** Project Board 1 — Authorize Stage 1, on day 1, same four people. The Project Manager brings the signed copies, the stage plan (PLN-005) and the document register (IDX-000).

## 4. Project Board — agenda and default minute

**Agenda (60 min):**

1. 5 min — quorum and conflicts of interest.
2. 10 min — PM: RAG and *must* controls only. No demonstration, no slides of architecture.
3. 15 min — decisions requested (Exception Reports and risk acceptances).
4. 15 min — P1/P2 since last board, and emergency changes not yet regularized.
5. 10 min — residual risks due for review.
6. 5 min — decision numbers read back.

**Default minute text:**

> The Project Board met with quorum. The Project Manager reported stage {n} as {Green/Amber/Red}. Must-controls with evidence: {n}/{n}. The Board made the decisions below. Items not listed were not decided.
>
> DEC-{nnn}: The Board {approves / rejects / defers to {date}} the {Exception Report / risk acceptance / stage exit} identified as {id}, under the condition {none or text}. Accountable for the condition: {name}.
>
> No decision in this minute authorises a production deploy, an access grant, or a waiver of a must-control unless the decision text says so explicitly.

**Stage Gate variant (90 min):** replace item 3 with “Exit criteria of CGDS-WP-0x0, read one by one, each evidenced or failed”. Decision text adds:

> DEC-{nnn}: Stage {n} is {Go / Go with exception / Stop}. Exceptions that are not must-controls: {list with dates}. Must-controls failed: {none or list}. The next stage {may / may not} start.

Signatures on the minute: Chair (Executive), PM (scribe accuracy), any member who dissented (dissent is written, not silent).

## 5. Highlight Review — agenda (30 min)

1. RAID changes since last week.
2. Products finished, with evidence path.
3. What will breach tolerance in five days.
4. Decisions the PM will take alone vs what needs the Board.
5. One-page Highlight Report confirmed (CGDS-ROL-003 section 4).

Ata de cinco linhas basta. Sem DEC, salvo se o PM registrar uma decisão que está dentro da tolerância e precisa de rastro: `PM-DEC-{nnn}`.

## 6. Scrum events — what the minute must contain

O Scrum Guide não exige ata longa. Este programa exige o mínimo para auditoria, sem transformar o evento em comitê.

**Sprint Planning minute (half page):**

> Sprint {n}, dates {from}–{to}. Sprint Goal: {one sentence}. Items selected: {ids}. Definition of Done recalled: pipeline green, evidence on the ticket, no open critical exception. Item refused for missing DoR: {ids or none}. Facilitator: Scrum Master. Product Owner accepted the goal.

**Daily Scrum:** no minute. Impediment that lasts more than a day is an issue on the board, not a memo.

**Sprint Review minute:**

> Increment demonstrated: {products}. Product Owner decision: accepted / returned. Acceptance text: {copy from CGDS-ROL-003}. Returned because: {criteria missing}. Attendees outside the squad did not add scope during the review. Scope proposals go to the Product Backlog.

**Retrospective minute (internal to the squad, not sent to the Board):**

> One improvement: {action}. Owner: {name}. Due: {date}. The retrospective did not reopen a post-incident review and did not waive a control.

## 7. Change Advisory Board — agenda and default minute

**Agenda (45 min):**

1. Emergency changes awaiting regularization inside 48 h. These go first.
2. Normal changes: for each, impact, test, rollback, requester ≠ approver, data-class flag.
3. Proposed additions to the standard-change list.
4. Failed changes and rollbacks.

**Default minute:**

> CAB-{YYYYMMDD}. Chair: {name}.
>
> EMERGENCY {id}: occurred on {time}. Regularization is {within 48 h / late}. Decision: {accepted as regularized / remains a nonconformity owned by {name}}.
>
> NORMAL {id}: The CAB {approves / rejects / asks for a new rollback plan}. Approver on record: {name}, who is not the author {name}. Window: {time}. Evidence to attach before implementation: {list}.
>
> STANDARD LIST: the CAB pre-authorizes only: {closed list}. Anything else remains a normal change.

Assinam: CAB Chair e o aprovador de cada normal. O autor não assina como aprovador.

## 8. Threat Model Review — agenda (90 min)

1. 10 — PO states the business outcome and the loss scenario.
2. 20 — architect walks the data-flow and trust boundaries.
3. 30 — STRIDE on the elements that cross a boundary, plus the ten abuse cases.
4. 20 — treatments that can be tested.
5. 10 — accept, or return with a list. Residual high risk is not accepted in the room unless the CISO is present.

Ata = o próprio arquivo `TM-YYYY-NNN` mudando para `accepted` ou a lista de retorno. Não criar uma segunda ata que discorde do TM.

## 9. Post-Incident Review — agenda and default minute

**Agenda (60 min, inside 48 h of restoration):**

1. Timeline, facts only.
2. What the control should have caught.
3. Cause.
4. What worked by luck.
5. Actions with owner and date.
6. Personal-data decision, if the field says yes (Compliance speaks).

**Default minute:**

> PIR-{id} for incident {id}, severity {P1/P2}, type {real / exercise}. Restoration: {timestamp}. This review: {timestamp}, which is {within / outside} 48 hours.
>
> Timeline: {bullets}.
> Cause: {one paragraph}.
> Control gap: {which CGDS control or “none identified”}.
> Actions: {id, owner, date} — each action is a backlog item.
> Personal data: {not involved / decision by Compliance: notify or not, basis}.
> This review does not assign blame in the personnel file and does not change the technical severity retroactively.

Signatures: Head of Operations, person who led the response, Compliance if personal data was involved, PM informed.

## 10. Access Recertification Panel — default minute

> Campaign {year-Qn}. Population: privileged production and Git maintainers, count {n}. Managers responded for {n}. Silence revocations: {n}. Revocations executed by {date}. The account holder did not certify their own access. Next campaign date: {date}.

Signatures: CISO, IAM lead.

## 11. Internal audit opening and closing

**Opening default:**

> Opening meeting of the internal audit of programme CGDS, scope Stage 1 to Stage 3 controls listed in the audit plan. Criteria: CGDS work packages, CGDS-STD-040, CGDS-STD-041, and the ISO/IEC 27001:2022 controls cited in CGDS-REG-042. Period: {dates}. The audit will sample, not accept a presentation as evidence. Findings will be major or minor. The control owner may explain facts and may not edit the finding.

**Closing default:**

> Findings read: {n} major, {n} minor. No finding was withheld. Action plans are due in 10 business days, with owner and date, on the board. The audit team does not implement the correction.

Signatures: Internal Audit lead, PM (receipt of findings, not agreement dressed as veto), Executive informed.

## 12. Approval block of this meeting system

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager | | | | |
| Executive (Board chair) | | | | |
| CAB Chair | | | | |
| Scrum Master (scrum events only) | | | | |
| Head of Operations (PIR chair) | | | | |
| CISO | | | | |
| Internal Audit lead (audit meetings only) | | | | |
