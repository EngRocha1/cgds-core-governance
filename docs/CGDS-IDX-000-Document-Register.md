# CGDS-IDX-000 — Document Register and How to Apply

| Field | Value |
|---|---|
| Document ID | CGDS-IDX-000 |
| International title | Document Register and Application Guide |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.9 Draft for Approval |
| Status | Draft for Approval |
| Classification | Internal — Controlled |
| Owner (Accountable) | Project Manager |
| Author (Responsible) | Project Manager |
| Approver | Executive (Project Board) |
| Effective date | ____ / ____ / ________ |
| Review | At each Stage Gate |
| Standard language of IDs | English (ISO / PRINCE2 / COBIT / Scrum Guide). Body: Portuguese. |

## 1. Purpose

Este registro é a porta de entrada do programa. Cada equipe usa **somente o documento da sua work package**, na ordem da onda, e devolve o artefato nomeado com evidência. Não se reinterpreta o método no squad.

## 2. What this pack is — and is not

Isto **não** é tese, TCC nem relatório ABNT. São *management products* (PRINCE2) e *documented information* (ISO/IEC 27001:2022, cláusula 7.5). NBR 14724:2024 aplica-se apenas se, depois, alguém escrever um artigo acadêmico sobre o programa. Esse artigo não substitui estes documentos e não é evidência de auditoria.

## 3. How a team applies a task (sempre nesta ordem)

1. Abrir o próprio cartão em CGDS-EXE-070. Não ler o pacote inteiro.
2. Executar a linha da semana. O detalhe está na work package ou no runbook que o cartão cita.
3. Gravar a evidência no caminho indicado.
4. Se a task pedir teste negativo, o log da recusa é a evidência, não um print de sucesso.
5. Quem é **A** assina o formulário em CGDS-FRM-060. Quem executou não assina como aprovador quando o cartão exige separação.

## 4. Document register

| ID | International title | Quem usa | Quando |
|---|---|---|---|
| CGDS-POL-001 | Delivery System and Tailoring Decision | Project Board, PM, PO, SM | Antes do dia 1. Assinar. |
| CGDS-CHR-002 | Programme Brief | Executive, PM, PO, Senior Supplier, CISO, Compliance | Dia 1–5. Assinar. |
| CGDS-ROL-003 | Role Charters — PM, Product Owner, Scrum Master | Os três papéis e o Executive | Dia 1–5. Assinar o termo de nomeação. |
| CGDS-PLN-005 | Stage Roadmap, Tolerances and Team Swimlanes | PM e Team Managers | Plano vivo. Rebaseline só em Exception. |
| CGDS-WP-010 | Stage 1 Work Package — Regulatory Foundation | Todas as equipes da Onda 1 | Dias 1–45 |
| CGDS-WP-020 | Stage 2 Work Package — Controlled Build and Resilience | Arquitetura, Engenharia, Operações, Segurança, SM | Dias 46–90 |
| CGDS-WP-030 | Stage 3 Work Package — Assurance and Handover to BAU | Compliance, SRE, PM, Auditoria | Dias 91–150 |
| CGDS-STD-040 | Threat Modelling Procedure (STRIDE for Core) | Arquitetura + AppSec + PO | Obrigatório a partir do dia 46; piloto no dia 40 |
| CGDS-STD-041 | Software Supply-Chain Standard (SLSA) | Engenharia / DevOps | Nível 2 até o dia 45; nível 3 até o dia 90 nos Tier 1. Regra. O como está no RUN-044. |
| CGDS-RSK-043 | Supply-Chain Risk Analysis | CISO (A), AppSec (R), Engenharia (C) | Dia 46 abre; riscos altos tratados ou aceitos até o dia 74 |
| CGDS-RUN-044 | SLSA Build L3 Runbook and Dependency Proxy | DevOps aplica; AppSec testa o negativo | Dias 60–90, depois de L2 pronto |
| CGDS-TST-045 | SLSA Negative Tests and SBOM Binding | AppSec executa; DevOps testemunha | Piloto nos dias 82–88. Regressão N1/N5/N6 nos outros Tier 1 antes do Gate 2 |
| CGDS-EXE-070 | Team Execution Cards | Cada equipe, só a sua seção | Do dia 1 ao dia 150. É o “o que eu faço na segunda”. |
| CGDS-REV-008 | Critical Revision — what entered and what was rejected | Project Board, uma leitura | Junto com o Brief. Não é work package. |
| CGDS-GLS-080 | Acronym Dictionary | Qualquer leitor do pacote, antes de aplicar | Consulta. Não é evidência de controle. |
| CGDS-REG-042 | Crosswalk COBIT 2019 × ISO/IEC 27001:2022 × CMN 4.893 | Compliance (dono), todos consultados | v0.1 no dia 20; v1.0 no Stage Gate 3 |
| CGDS-MIN-050 | Meeting System — Agendas and Minutes | PM (cadência de projeto), SM (Scrum), CAB Chair, Incident Manager | Conforme calendário |
| CGDS-FRM-060 | Approval and Signature Pack | Todos os aprovadores | Cada artefato controlado |

## 5. Evidence root (criar no dia 2)

```
/evidence/CGDS/
  00-board/
  01-stage-1/
  02-stage-2/
  03-stage-3/
  threat-models/
  supply-chain/
  cab/
  iam/
  incidents/
  continuity/
  audit/
```

Nome de arquivo: `{DocumentID}_v{major}.{minor}_{YYYYMMDD}_{short-name}.ext`

Exemplo: `CGDS-CHR-002_v0.9_20260302_programme-brief-signed.pdf`

Retenção: **5 anos** após o encerramento do programa, alinhado à guarda documental da Resolução CMN nº 4.893/2021. Logs de acesso privilegiado e de mudança em produção: reter conforme a política de trilha de auditoria da instituição, nunca menos que o prazo regulatório aplicável.

## 6. Status values (usar só estes)

`Draft` → `Draft for Approval` → `Approved` → `Superseded` → `Withdrawn`

Documento sem assinatura do Accountable permanece `Draft for Approval` e **não** é evidência.

## 7. Approval block

| Role (international) | Name | Decision (Approve / Reject) | Date | Signature |
|---|---|---|---|---|
| Project Manager (prepared) | | | | |
| Executive (Project Board) | | | | |
