# CGDS-FRM-060 — Approval and Signature Pack

| Field | Value |
|---|---|
| Document ID | CGDS-FRM-060 |
| International title | Approval and Signature Pack |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.9 Draft for Approval |
| Owner (Accountable) | Project Manager |
| How to use | Copy the block that matches the decision. Do not invent a new approval sentence. Strike the options that do not apply. |

Assinatura física ou eletrônica qualificada, conforme a prática já válida na instituição. E-mail arquivado só sustenta rascunho. O Gate exige o bloco fechado.

---

## Form A — Document approval (generic)

> I approve {Document ID} version {x.y} as {Approved}. I have read the obligations that fall on my role. This approval does not waive a must-control and does not authorise production change by itself.
>
> Name:
> International role:
> Decision: Approve / Reject
> Date:
> Signature:

Reject text, if used:

> I reject {Document ID} version {x.y} because {one paragraph}. The author revises and resubmits. The previous version remains not approved.

## Form B — Stage Gate decision

> At the Project Board on {date}, quorum met, the Board decides:
>
> Stage {1|2|3} exit: Go / Go with exception / Stop.
>
> Must-controls failed: none / {list}.
>
> Exceptions that are not must-controls, with owner and date: {list or none}.
>
> The next stage may start: yes / no.
>
> Executive:
> Project Manager (accuracy of the record):
> Senior User:
> Senior Supplier:

## Form C — Risk acceptance

> I accept residual risk {id}: {one sentence}.
> Effect if it materialises: {one sentence}.
> Why it is not mitigated now: {one sentence}.
> Compensation in the meantime: {one sentence}.
> Review date: {date}. On that date the risk returns to the Board even if nothing happened.
> This acceptance expires on the review date.
>
> Executive (required if the risk is high or touches integrity of balances):
> CISO (required if the risk is a security control):
> Senior User (required if the loss is operational or customer-facing):

## Form D — Exception Report (PRINCE2)

> Exception Report {EX-nnn}.
> Tolerance breached or about to be breached: time / scope / quality / risk / cost.
> Cause:
> Options: (1) {text} (2) {text}.
> Project Manager recommendation: option {n}.
> Impact on must-controls: none / {text}. If the impact is not none, the recommendation cannot be to continue silently.
>
> Board decision: option {n} / other: {text}.
> Executive:
> Project Manager:

## Form E — Normal change approval (CAB)

> Change {id}, class Normal.
> I am not the author of this change. Author is {name}.
> I approve implementation in window {start–end}, provided test evidence {ref} and rollback {ref} stay attached, and the artifact digest is {digest or “not applicable”}.
> If the window passes without implementation, this approval expires.
>
> CAB approver:
> Date:
> CAB Chair (if different):

## Form F — Emergency change regularization

> Emergency change {id} was implemented at {timestamp} by {name} during incident {id}.
> I am not the person who implemented it.
> I {confirm the regularization is complete / declare it late and open a nonconformity}.
> Hours between implementation and this regularization: {n}. The limit is 48.
>
> Executive approver:
> CAB Chair:
> Date:

## Form G — Threat model acceptance

> TM-{id} status accepted.
> High threats without mitigation: none / {list, covered by Form C dated ___}.
> Coding of this flow may start.
>
> Head of Architecture:
> AppSec:
> CISO (only if Form C is attached):
> Product Owner (business loss scenario is correct):

## Form H — Joiner / mover / leaver

> JML-{id}, type joiner / mover / leaver.
> Person or third party:
> Roles granted or revoked (international role ids from the RBAC matrix):
> For a leaver: IdP revocation timestamp {____}, which is within 4 business hours of notice {yes/no}.
> Local credentials checked (database, cloud key, VPN): yes, by {name}.
>
> IAM (prepared):
> Manager (confirm grant) or HR notice (leaver):
> CISO (monthly sample, not every ticket):

## Form I — Recertification decision (one line per account, manager signs the sheet)

> I decide Maintain or Revoke for each privileged access below. I am not certifying my own account. Silence after {date} is a revoke of the privilege, executed by IAM.
>
> Manager:
> IAM execution date:
> CISO:

## Form J — Restore exercise result

> Restore exercise {id}, Tier {1}, isolated environment, date {____}.
> Start: End: Data timestamp restored (effective RPO): {____}.
> Integrity check: passed / failed.
> Would the signed RTO have been met: yes / no.
> If no, the RTO is revised or an action is opened before Stage Gate: {action id}.
>
> SRE (prepared):
> Head of Operations:
> Senior User (informed of the real number):

## Form K — Internal audit finding response

> Finding {id}, class major / minor.
> The action plan is: {text}. Owner: {name}. Due: {date}. Evidence will be filed at {path}.
> This response does not edit the finding.
>
> Control owner:
> Compliance Lead (tracking):
> Internal Audit (receipt only):

## Form L — BAU handover (one form per Team Manager at closing)

> I take ownership, in business as usual, of the controls listed below, at the stated frequency, with evidence stored at the stated path. I will not wait for the closed programme to run them. I will bring a red must-control to the IT Governance Committee.
>
> Controls:
> - {id} — frequency — path
>
> Team Manager:
> Project Manager (transfers):
> Executive (releases the programme role):
> Date:

## Form M — End Project Report approval

> I approve the End Project Report {version}. Benefits claimed are those with evidence paths. Benefits not achieved are stated as not achieved. The Project Board of CGDS is dissolved. The IT Governance Committee continues on {date of next meeting}.
>
> Executive:
> Project Manager:
> Senior User:
> Compliance Lead:

## Approval of this pack

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager | | | | |
| Executive | | | | |
| CAB Chair | | | | |
| CISO | | | | |
| Compliance Lead | | | | |
