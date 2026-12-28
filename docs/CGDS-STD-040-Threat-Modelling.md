# CGDS-STD-040 — Threat Modelling Procedure (STRIDE for the Core)

| Field | Value |
|---|---|
| Document ID | CGDS-STD-040 |
| International title | Threat Modelling Procedure — STRIDE for Core Banking Flows |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.9 Draft for Approval |
| Status | Draft for Approval until Stage Gate 1; mandatory from day 46 |
| Owner (Accountable) | Head of Architecture |
| Co-owner | CISO (acceptance of residual risk above the team) |
| Author | AppSec + Architecture |
| Standards | OWASP ASVS Level 3; NIST SP 800-218 (PO, PS); ISO/IEC 27001:2022 A.8.26, A.8.27; COBIT BAI02, APO13 |

## 1. Decision

O método é **STRIDE sobre data-flow diagram**, mais uma lista fechada de **abuse cases financeiros**. Não é PASTA, não é ISO 27005 inteiro, não é pentest.

ISO 27005 (ou a análise de risco da instituição) continua valendo para risco empresarial. Este padrão é o que a demanda faz **antes de codar**. Pentest e DAST verificam depois; não substituem esta conversa.

Ferramenta obrigatória: o template deste documento, versionado em `docs/threat-models/TM-YYYY-NNN.md` no repositório de arquitetura. OWASP Threat Dragon é permitido como desenho, desde que o markdown espelhe as ameaças e os tratamentos. Comprar suíte não é precondição.

## 2. When it is mandatory

Obrigatório se a mudança cria ou altera fluxo que:

- move, reserva, liquida, estorna ou ajusta valor;
- envia ou recebe mensagem de arranjo de pagamento (PIX ou o arranjo real da instituição);
- emite ou baixa boleto, ou instrução equivalente;
- lê ou grava dado cadastral de cliente, credencial, chave de assinatura ou dado pessoal.

Não é obrigatório para: texto de tela sem dado, pipeline interna que não toca esses fluxos, teste que não promove, standard change da lista fechada do CAB que explicitamente não altera o fluxo.

Na dúvida, faz. A dúvida não é atalho.

## 3. Who does it, and how long

| Role | Action |
|---|---|
| Product Owner | Diz o que o fluxo pode fazer em negócio e o que seria um prejuízo. Não desenha ameaça técnica sozinho. |
| Author (architect of the demand) | Desenha o DFD e escreve o rascunho. **R** |
| AppSec | Completa ameaças, desafia confiança, não deixa tratamento vago. **R** |
| Head of Architecture | Aceita o modelo como completo. **A** da técnica |
| CISO | Aceita risco residual alto que não será mitigado agora. Sem essa assinatura, risco alto não segue |
| Engineering | Não participa para “defender o desenho”. Pode esclarecer fato. Implementa o tratamento |

Time-box: **90 minutos** de sessão + o texto fechado em 2 dias úteis. Se não cabe em 90 minutos, o fluxo está grande demais: quebrar a demanda.

## 4. Steps (aplicar nesta ordem, sem pular)

1. **Nomear o fluxo** em uma frase: quem inicia, o que atravessa, onde o valor ou o dado para.
2. **DFD de uma página.** Elementos permitidos: entidade externa, processo, depósito de dado, fluxo de dado, fronteira de confiança. Numerar cada fluxo `F1`, `F2`. Se não há fronteira de confiança desenhada, o modelo está inválido.
3. **Marcar ativos:** saldo, mensagem de pagamento, credencial, trilha, dado pessoal, chave.
4. **Aplicar STRIDE em cada elemento**, não no sistema inteiro. Usar as perguntas da seção 5. Resposta “não se aplica” exige uma linha de porquê.
5. **Aplicar os abuse cases financeiros** da seção 6. São obrigatórios mesmo que o STRIDE “já tenha coberto”, porque o time esquece integridade de negócio e lembra só de hacker externo.
6. **Classificar** cada ameaça: alto / médio / baixo, pelo efeito (integridade de saldo e não-repúdio pesam mais que confidencialidade de dado já público).
7. **Tratar:** mitigar (controle na RFC, com teste), transferir (não é opção para saldo próprio), evitar (tirar a função), ou aceitar (só médio/baixo pelo Head of Architecture; alto só pelo CISO e, se o impacto for de perda material relevante, o Executive).
8. **Ligar** cada mitigação a um item verificável: teste, regra de pipeline, controle DSS06, ou log. Mitigação “o desenvolvedor vai ter cuidado” é inválida.
9. **Aceite.** Status `accepted` antes do primeiro commit que implementa o fluxo. O ID entra no DoR.

## 5. STRIDE questions (usar estas, não uma lista genérica de internet)

| Letter | International name | Ask this on a core flow |
|---|---|---|
| S | Spoofing | Quem garante que a ponta é o serviço, o usuário ou o arranjo, e não um replay de identidade? Token roubado de desenvolvedor chega neste fluxo? |
| T | Tampering | Onde um campo de valor, conta destino, idempotency key ou status pode ser alterado em trânsito, na fila ou no banco, por alguém que não deveria? |
| R | Repudiation | Se amanhã disputarem, a trilha mostra quem autorizou, com qual correlação, e essa trilha é apagável por quem operou? |
| I | Information disclosure | O log, o erro de API, a fila ou o HML com cópia de produção mostram dado pessoal ou saldo além de quem tem papel? |
| D | Denial of service | Uma rajada ou uma dependência lenta duplica débito, trava saldo ou só degrada? Os dois primeiros são o problema; lentidão sozinha é playbook de incidente. |
| E | Elevation of privilege | O papel de leitura consegue lançar? O maker consegue aprovar? O pipeline de HML consegue promover? A conta de serviço tem ação de cliente? |

## 6. Financial abuse cases (obrigatórios)

Para cada um: `applies` / `does not apply` + uma linha.

| ID | Abuse case | Typical mitigation (adapt, do not copy blindly) |
|---|---|---|
| AB-01 | Replay do mesmo pedido de débito | Chave de idempotência persistida; segundo pedido devolve o mesmo resultado e não lança de novo |
| AB-02 | Corrida de dois débitos acima do saldo | Trava ou condição atômica no saldo; teste concorrente |
| AB-03 | Troca do destino depois da autorização | Destino faz parte do que foi assinado ou autorizado; mudança gera nova autorização |
| AB-04 | Estorno em duplicidade | Estorno idempotente e ligado ao lançamento original |
| AB-05 | Ajuste manual sem segundo pessoa | Maker-checker (DSS06) |
| AB-06 | Operador apaga o log do próprio ajuste | Trilha em armazenamento que o papel operacional não apaga |
| AB-07 | Mensagem de pagamento reprocessada pela fila | Consumidor idempotente; poison message não reentra em loop infinito |
| AB-08 | HML com dado real de cliente | Mascaramento ou proibição; ISO A.8.33 e LGPD, minimização |
| AB-09 | Credencial de CI usada como se fosse cliente | Identidade do pipeline sem papel de negócio |
| AB-10 | Falha no meio deixa um lado liquidado e o outro não, sem alarme | Estado explícito + conciliação que quebra visível no mesmo dia útil |

## 7. Template (copiar para cada TM)

```
# TM-YYYY-NNN — {flow name}
Status: draft | accepted | superseded
RFC: RFC-____
Services / CI-IDs:
Author:
AppSec:
Date of session:

## 1. Flow in one sentence

## 2. Data-flow (trust boundaries)
F1: ...
Assets: ...

## 3. STRIDE
| Element | S | T | R | I | D | E | Notes |

## 4. Abuse cases
| ID | Applies? | How | Treatment | Test or control |

## 5. Threats retained
| ID | Threat | Level | Treatment | Owner | Evidence that it exists |

## 6. Residual risk accepted
None. / {text, approver, review date}

## 7. Acceptance
Architecture: accepted / returned — name, date
AppSec: accepted / returned — name, date
CISO (only if high residual): name, date
```

## 8. Worked example (EXAMPLE — not an approved model of any real system)

**TM-EXAMPLE-PIX-OUT** — débito interno seguido de mensagem de pagamento para fora.

Fluxo: canal autenticado chama o core; o core reserva saldo; um conector envia a mensagem; o retorno liquida ou desfaz a reserva.

Confianças: canal ↛ core; core ↛ banco; core ↛ conector; conector ↛ arranjo. Quatro fronteiras. Se o desenho tiver uma caixa só, está errado.

Ameaças que este exemplo **não deixa passar**:

- AB-01 no `F` de débito e de novo no conector (os dois lados idempotentes; senão o retry do conector paga duas vezes).
- AB-02 na reserva, não “na tela”.
- R no log de liquidação, com correlação igual à da mensagem.
- E: papel de suporte enxerga status, não reenvia mensagem.
- Segredo de assinatura da mensagem não está no repositório e não está no log.

Tratamento de exemplo para AB-01: coluna de idempotência única no comando de débito; teste automatizado de reenvio; o conector persiste o ID da mensagem externa antes de retry. Isso entra na RFC como critério de teste, não como desejo.

Este exemplo não se assina. Ele existe para o piloto não partir do zero.

## 9. Definition of Done

- DFD com fronteira.
- STRIDE por elemento.
- Dez abuse cases respondidos.
- Toda ameaça alta mitigada ou aceita por quem este padrão manda.
- ID no card e na RFC.
- Status `accepted` datado antes do código de implementação.

## 10. What auditors should be able to sample

Uma demanda Tier 1 do trimestre: data do `accepted` anterior à data do primeiro commit de implementação (o spike descartável não conta). Se a data for posterior, o DoR falhou, e o achado é de processo, não “documentação incompleta”.

## 11. Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Head of Architecture (owner) | | | | |
| CISO | | | | |
| Product Owner (concurred: DoR will require the ID) | | | | |
| Head of Engineering (concurred: team will not start without it) | | | | |
| Executive | | | | |
