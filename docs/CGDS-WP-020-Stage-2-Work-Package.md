# CGDS-WP-020 — Stage 2 Work Package: Controlled Build and Resilience

| Field | Value |
|---|---|
| Document ID | CGDS-WP-020 |
| International title | Stage 2 Work Package — Controlled Build and Resilience |
| Days | 46–90 |
| Method | PRINCE2 stage + Scrum (squad de plataforma) + ITIL (incidente, continuidade, CAB) |
| Entry condition | Stage Gate 1 = Go, ou Go with exception sem controle *must* aberto |
| Scrum Master | Ativo no dia 46 |

Três sprints de duas semanas. O PO não enfia task de política no meio da sprint sem tirar outra. O que é *must* de Gate já está no Sprint Goal abaixo; o PO só ordena o que cabe dentro dele.

| Sprint | Dias | Sprint Goal (default — PO pode ajustar palavras, não o resultado) |
|---|---|---|
| 1 | 46–59 | Uma demanda real de baixa complexidade só entra e só sai pelo DoR novo, com RFC e, se aplicável, ADR e threat model. |
| 2 | 60–74 | Tier 1 não promove sem SCA, SBOM e digest imutável; playbooks P1 publicados; DAST em HML no serviço piloto. |
| 3 | 75–90 | RTO/RPO assinados, backup imutável alarmado, um restore com ata, SLSA L3 nos Tier 1, NFR publicadas. |

---

## WP-2.1 Requirements and architecture — COBIT BAI02, APO03, APO14; ISO A.8.25, A.8.26, A.8.27; OWASP ASVS L3; NIST SSDF PO, PS

**A:** Head of Architecture nos artefatos técnicos. **A:** Product Owner no aceite do DoR. **R:** arquitetos e AppSec. **C:** PO, Compliance, Senior User. **I:** Scrum Master (só facilita).

### Task 2.1.1.1 — RFC / Technical Specification template (Sprint 1, MUST)

**Steps:**

1. Criar um único template no repositório de arquitetura: `docs/rfc/RFC-TEMPLATE.md` e o índice `RFC-0001` em diante. Fora desse repositório não é RFC.
2. Campos obrigatórios, nesta ordem, todos preenchidos ou com `N/A` justificado:
   - Identificador, autor, data, serviço, Tier.
   - Objetivo de negócio em uma frase (o PO escreve ou corrige).
   - Diagrama C4 nível de contêineres do que muda (não o universo inteiro).
   - Contratos de API alterados (request, response, erro, idempotency-key).
   - Impacto em banco: tabelas, colunas, migração, compatibilidade para trás, plano de volta da migração.
   - Classificação de dado: pessoal / sensível / financeiro / autenticador / nenhum. Base legal LGPD se pessoal (pode ser referência ao registro de tratamento, não um parecer novo a cada RFC).
   - Impacto em saldo ou em mensagem de pagamento: sim/não. Se sim, apontar a chave de idempotência e o ponto de reconciliação.
   - Rollback de aplicação e de dados, separados.
   - Controles DSS06 tocados (maker-checker, trilha, conciliação) — ver task 2.1.1.6.
   - Aprovadores: negócio (PO ou Senior User), arquitetura, segurança.
3. RFC de mudança pequena que não altera contrato, dado nem saldo pode usar a seção curta “delta only”, mas os campos existem e estão `N/A`.
4. A primeira demanda real do Sprint 1 preenche o template de verdade. Template só de exemplo não conta.

**Evidence:** `/evidence/CGDS/02-stage-2/rfc/RFC-0001.md` (cópia aprovada; o original vive no Git).
**DoD:** template no Git com versão; RFC-0001 aprovada pelos três papéis; PR ligado a ela.

### Task 2.1.1.2 — ADR in Git (Sprint 1, MUST quando houver decisão estrutural)

**Steps:**

1. Adotar o formato de ADR (título, contexto, decisão, consequências, status `proposed/accepted/superseded`). Pasta `docs/adr/`.
2. Decisão estrutural, neste programa, é qualquer uma destas: mecanismo de fila, cache de saldo, padrão de idempotência, tecnologia de mensageria, estratégia de consistência entre serviços, escolha de biblioteca criptográfica, modelo de autorização. As demais decisões ficam na RFC.
3. ADR `accepted` referencia o PR que a torna verdade. ADR sem implementação vira `proposed` vencido em 30 dias e é reaberta ou retirada.
4. Não duplicar a RFC. A RFC aponta o número do ADR.

**DoD:** pelo menos um ADR real no Sprint 1 ou registro do PO de que a demanda piloto não tinha decisão estrutural (aí o DoD é o registro, e a pasta com o template existe).

### Task 2.1.1.3 — Threat modelling before coding (Sprint 1, MUST para o escopo)

Aplicar **inteiro** o CGDS-STD-040. Esta task não resume o método; ela liga o método ao board.

**Steps:**

1. No dia 46 o STD-040 passa a `Approved` (Stage Gate 1 já viu o piloto).
2. Regra no DoR: se a demanda toca saldo, PIX, TED, boleto, cadastro ou outro dado pessoal, o card não sai de `Ready` sem o ID `TM-YYYY-NNN` aceito por arquitetura e AppSec.
3. A demanda piloto, se estiver nesse escopo, faz o threat model **antes** do primeiro commit de produção de código. Commit de spike em branch descartável é permitido e não promove.
4. Ameaças altas sem tratamento não entram em desenvolvimento. Tratamento = mitigar, ou aceitar risco com nome do Executive e prazo. “Ver depois” não é tratamento.

**A:** Head of Architecture. **R:** arquiteto da demanda + AppSec. **C:** PO. **I:** engenharia.
**DoD:** TM da demanda piloto `accepted`, ou demanda piloto fora do escopo e uma demanda seguinte já agendada dentro do sprint 2 que esteja no escopo. Sair do Stage 2 sem nenhum TM real de fluxo financeiro é falha de *must*, não detalhe.

### Task 2.1.1.4 — Definition of Ready on the board (Sprint 1, MUST)

**Steps:**

1. No ferramenta de board (a que o time já usa: Jira, Azure Boards, Linear, Redmine — não migrar de ferramenta nesta onda), criar o estado ou a regra `Ready`.
2. Checklist obrigatório, copiar assim:
   - Objetivo de negócio escrito pelo PO.
   - RFC no índice, aprovada, se a mudança não for standard pré-autorizada.
   - ADR referenciado ou `N/A` justificado.
   - Threat model referenciado ou `N/A` porque não toca o escopo do STD-040.
   - Tier do serviço.
   - Dependência externa nomeada.
3. O SM configura o board para que o sprint **não** inclua item sem checklist. Se a ferramenta não bloquear, o SM recusa o item na Planning e isso fica na ata da Planning. Disciplina sem trava de ferramenta é frágil: preferir a trava.
4. Standard change pré-autorizada não passa por este DoR completo; passa pelo checklist curto da própria standard change.

**DoD:** print da regra + uma demanda barrada de propósito (não entrou no sprint) + a piloto que entrou completa.

### Task 2.1.1.5 — Non-functional requirements for the core (Sprint 3, MUST)

Política de duas páginas, assinada por arquitetura, engenharia e operações. Números default, o time **substitui** se já houver meta contratada mais rígida, nunca mais frouxa sem o Board:

| NFR | Default para Tier 1 | Como verificar |
|---|---|---|
| Disponibilidade | 99,95% no mês, excluída janela aprovada | Monitor já usado em produção. Se não houver monitor, a task inclui ligar um check externo simples. Sem número medido, a meta é frase vazia. |
| Latência | p95 da API de comando crítica definido pelo serviço na RFC (não um número mágico único para o core inteiro) | Teste ou APM. A RFC não pode dizer “rápido”. |
| Idempotência | Comando que move dinheiro é idempotente por chave do cliente ou do sistema, armazenada pelo menos pelo tempo do retry | Teste que envia o mesmo pedido duas vezes e observa um único efeito |
| Tolerância a falha | Dependência fora do ar não duplica lançamento nem perde o pedido sem trilha | Teste de falha ou análise explícita na RFC |
| Log de auditoria | Evento de negócio (autorizou, liquidou, estornou, ajustou) com quem, quando, correlação, sem senha e sem dado pessoal além do identificador necessário | Amostra de log |
| Reconciliação | Diferença de saldo ou de mensagem vira item rastreável no mesmo dia útil | Regra escrita + dono operacional |

**DoD:** política `Approved`; a RFC piloto aponta quais linhas se aplicam.

### Task 2.1.1.6 — DSS06 and data classification inside the RFC (Sprint 1, MUST o campo; Sprint 2, MUST um controle demonstrado)

**Steps:**

1. O campo já está na RFC. Para a demanda piloto que mexa em lançamento, demonstrar um controle de processo, não só descrever:
   - **Maker-checker** para ajuste manual de saldo ou de tarifa: quem lança não aprova.
   - **Trilha imutável** do ajuste: o aprovador não consegue apagar o registro.
   - **Reconciliação:** se a mudança altera como o lançamento é gerado, a RFC diz qual conciliação pega o erro e quem olha a quebra de manhã.
2. Se a piloto não mexe em lançamento, escolher um controle já existente no core e documentar quem é maker, quem é checker e onde está a trilha. O programa não finge que criou o controle se ele já existe; registra o dono. Se não existe nenhum, abrir a menor mudança possível: ajuste manual passa a exigir segundo usuário. Isso é trabalho de engenharia e entra na sprint 2.

**A do controle de negócio:** Senior User. **R:** PO + engenharia. **C:** CISO, Compliance.
**DoD:** uma demonstração (vídeo curto, script de teste ou print de trilha) de maker ≠ checker, arquivada.

---

## WP-2.2 Pipeline completion — COBIT BAI03, BAI06, BAI07; ISO A.8.8, A.8.28, A.8.29, A.8.31, A.8.32; SLSA L3; NIST SSDF PS, PW

**A:** Head of Engineering. **R:** DevOps + AppSec. **C:** Arquitetura, CAB Chair, SM.

### Task 2.2.1.3 — SCA and SBOM (Sprint 2, MUST)

**Steps:**

1. SCA no PR, bloqueando CVE crítica com exploit conhecido ou CVSS conforme a política que o CISO assinar nesta sprint. Default se o CISO não apertar a tempo: **crítica bloqueia; alta bloqueia se houver correção disponível há mais de 7 dias; o resto vira débito com dono**.
2. Gerar SBOM **CycloneDX** no mesmo job que promove. O digest entra em `metadata.component.hashes`. O `serialNumber` entra na proveniência SLSA como `sbomSerial`. Assinar os dois com a chave do builder. O deploy chama `scripts/verify-release.sh`. Arquivo ao lado da imagem, sem assinatura, não cumpre o passo. Detalhe e testes: CGDS-TST-045.
3. SBOM sem nome de pessoa física desnecessário. Licença de componente incompatível com o uso (copyleft em distribuição, se for o caso) é achado, não nota de rodapé. No core interno, o foco é vulnerabilidade e proveniência, não teatro de licença.
4. Exceção de CVE: AppSec + prazo + compensação. Igual ao SAST.

**Evidence:** um PR bloqueado por CVE de teste ou real, e um SBOM real do piloto.
**Reference:** ISO A.8.8; NIST SSDF PS.3; SLSA dependencies.

### Task 2.2.1.5 — Automated tests and coverage (Sprint 2 SHOULD, MUST na regra de negócio financeira que a sprint tocar)

**Steps:**

1. Não impor 80% cego no monorepo inteiro no dia 60. Isso gera teste inútil.
2. MUST: o módulo de regra que calcula, autoriza ou liquida valor, **no código que a sprint alterar**, tem teste de unidade da regra e um teste de idempotência se houver comando. Meta de cobertura desse módulo: 80% de linha, medida no CI, falhando se cair.
3. SHOULD: teste de contrato da API alterada (o que a RFC prometeu).
4. Publicar no README do serviço a frase exata do que é bloqueante. Sem frase, cada um inventa a meta.

**DoD:** CI do serviço piloto falha se o teste novo for removido (provar apagando em branch e mostrando o vermelho; não mergear o apagamento).

### Task 2.2.1.6 — DAST in homologation (Sprint 2, SHOULD; MUST um serviço Tier 1 exposto)

**Steps:**

1. Escolher um serviço Tier 1 com API acessível em HML. Rodar varredura autenticada se o fluxo exigir login; varredura anônima sozinha em API fechada não prova nada.
2. Ferramenta que já existir. Se não existir, OWASP ZAP baseline no CI de HML, não na estação de alguém.
3. Achado alto: não promove aquele serviço até corrigir ou exceção do CISO com prazo.
4. DAST não substitui SAST nem threat model.

**DoD:** relatório arquivado + decisão por achado (corrigido ou exceção).

### Task 2.2.1.9 — Immutable promotion (Sprint 2, MUST)

**Steps:**

1. O artefato que passou em HML é o que sobe. Proibido recompilar na promoção com “só um ajuste”.
2. Identidade do artefato = digest (imagem OCI ou hash do pacote), não a tag `latest` nem `1.2.3` móvel.
3. Pipeline de produção recebe o digest como entrada e recusa tag sem digest pinado.
4. Assinatura: cosign ou equivalente (STD-041). Verificar a assinatura antes do deploy.
5. Demonstrar: mesmo digest em HML e em produção no piloto.

**DoD:** log de deploy mostrando o digest; política de “rebuild na promoção” removida ou bloqueada.

### Task 2.2.1.11 — Audit log and reconciliation on transactional changes (Sprint 2–3, MUST se a mudança piloto for transacional)

Na RFC e no teste: depois da mudança, existe correlação entre o pedido, o lançamento e o log; um reenvio não duplica; uma quebra de conciliação de teste (valor forçado em HML) aparece para o dono operacional. Se a piloto não for transacional, fazer isso na primeira demanda do período que for. Stage 2 não fecha sem **um** caso.

### Task SLSA-L3 — Tier 1 only (Sprint 3, MUST)

Aplicar CGDS-STD-041 seção Level 3: build isolado, proveniência não falsificável pelo desenvolvedor que tem write no repositório, identidade do builder separada. Serviços Tier 2 podem permanecer em L2 neste stage, com registro.

---

## WP-2.3 Incident and problem — COBIT DSS02, DSS03; ISO A.5.24–A.5.28; CMN 4.893 plano de ação e resposta

**A:** Head of Operations. **R:** coordenação de plantão / SRE. **C:** CISO, Compliance, Senior User, PM. **I:** SM (não conduz PIR).

### Task 3.2.1.1 — Severity matrix (Sprint 1, MUST, é curta e destrava o resto)

Publicar esta matriz. Ajustar o relógio de comunicação se a instituição já tiver número mais curto. Não alongar.

| Sev | International name | Default definition for this core | Response starts | Update cadence | External / regulatory comms |
|---|---|---|---|---|---|
| P1 | Critical | Core de pagamento ou saldo indisponível, ou liquidação incorreta em massa, ou incidente de segurança com dado ou valor em curso | 15 min, 24x7 | 30 min | Compliance avalia em 30 min se há gatilho de crise / Bacen / ANPD. PM informado. |
| P2 | High | Degradação grave com fila crescendo, um canal crítico fora, ou suspeita de fraude operacional sistêmica | 30 min | 60 min | Compliance avalia em 2 h |
| P3 | Medium | Falha com contorno, um serviço não crítico, sem perda de integridade | horário comercial, 4 h | diário | não |
| P4 | Low | Defeito sem impacto operacional relevante | próximo dia útil | no ticket | não |

**Crise (default):** P1 com impacto a cliente ou a liquidação por mais de 60 minutos, ou qualquer confirmação de acesso não autorizado a base de saldo ou a chave de assinatura. Aí o plano de comunicação da instituição prevalece; esta linha só impede que ninguém chame Compliance.

**DoD:** matriz no runbook; plantão confirmou leitura (lista de nomes). CAB não usa esta matriz para priorizar mudança; só incidente.

### Task 3.2.1.2 — Playbooks (Sprint 2, MUST três)

Um playbook = uma página operacional, não um ensaio. Estrutura fixa: sinais, o que checar nos primeiros 15 min, quem comanda, ação de contenção, o que não fazer, como declarar recuperado, qual evidência guardar.

Escrever e ensaiar em mesa (30 min, sem precisar quebrar produção) estes três:

1. Indisponibilidade de pagamentos / PIX (ou o arranjo que a instituição realmente opera; se não opera PIX, o playbook é o do meio de pagamento que opera — não escrever PIX fictício).
2. Banco do core indisponível ou primário perdido.
3. Lentidão severa com fila de transação crescendo.

Vazamento ou suspeita de intrusão: playbook curto adicional, dono CISO, mesmo sprint, porque o de lentidão não serve. Passos: conter credencial, preservar log, não desligar evidência sem o CISO, chamar Compliance para LGPD.

**DoD:** 3 playbooks + o de segurança, com dono e data; ata do ensaio de mesa.

### Task 3.2.1.3 — Post-incident review (MUST, regra no Sprint 1; execução sempre que houver P1/P2)

**Steps:**

1. Todo P1 e P2 gera PIR em até 48 horas do restabelecimento. Não do começo: do fim da crise, para não fazer análise no meio do incêndio. Se passar de 48 h, o PM abre issue de controle, não “reagenda sem registro”.
2. Facilitador: Head of Operations ou pessoa que **não** precise se defender sozinha. SM pode facilitar a conversa se as duas partes pedirem; a ata não é retrospectiva de sprint.
3. Perguntas obrigatórias: o que aconteceu na linha do tempo; o que o controle deveria ter pego; causa; o que foi sorte; ações com dono e data.
4. Proibido: PIR sem ação, ou ação “ter mais cuidado”.
5. Se no stage não houver P1/P2 real, fazer um PIR de exercício sobre o ensaio de mesa e marcar `exercise`. O Gate exige ao menos um PIR `real` ou `exercise`.

**Evidence:** `/evidence/CGDS/02-stage-2/pir/`
Modelo de ata: CGDS-MIN-050.

### Task 3.2.1.4 — Corrective actions into the backlog (MUST)

Cada ação do PIR vira item no board de engenharia ou de operações, com dono e data, linkado ao PIR. O PO ordena as que forem código. O PM vigia as que forem processo. Item sem dono é recusado na ata.

### Task 3.2.1.5 — Personal data in the incident record (MUST o campo)

Ticket de incidente ganha campos: houve dado pessoal? qual categoria? houve necessidade de avaliar comunicação ao titular ou à ANPD? quem decidiu (Compliance). Decisão “não se aplica” também é registrada. LGPD não é um parágrafo no fim do PIR; é campo no abertura quando o sintoma for vazamento, acesso indevido ou exposição.

---

## WP-2.4 Continuity and backup — COBIT DSS04; ISO A.5.29, A.5.30, A.8.13

**A:** Head of Operations. **R:** SRE. **C:** Senior User (aceita o RTO de negócio), CISO (criptografia e imutabilidade), Compliance.

### Task 3.3.1.1 — RTO and RPO (Sprint 2, MUST assinar; números default abaixo)

O Senior User assina o número. Operações não inventa o RTO de negócio sozinha. Default se o negócio não trouxer número até o dia 70 — e esse atraso é issue do PM:

| Tier | RPO default | RTO default |
|---|---|---|
| Tier 1 transacional | ≤ 15 min | ≤ 1 h para voltar a autorizar/liquidar em modo degradado seguro; ≤ 4 h para modo pleno |
| Tier 2 | ≤ 4 h | ≤ 8 h |
| Tier 3 | ≤ 24 h | ≤ 24 h |

Número mais agressivo que o backup realmente suporta é mentira. Se o backup é horário, o RPO não é 15 min até que exista réplica ou log contínuo. A task inclui alinhar o número ao mecanismo, ou mudar o mecanismo. Registrar a escolha.

### Task 3.3.1.2 — Immutable encrypted backup (Sprint 3, MUST)

**Steps:**

1. Backup do banco Tier 1 criptografado em trânsito e em repouso.
2. Cópia imutável (object lock / WORM) pelo prazo que Compliance definir. Quem opera o banco não consegue apagar a cópia do dia.
3. Alarme diário se o job falhar ou se o tamanho cair de forma anômala. Alarme para um canal que alguém vê em feriado se o serviço é 24x7. Testar o alarme derrubando um job de HML ou um job de teste.
4. Chave de criptografia do backup não fica só no mesmo cofre que o invasor de produção já teria. Separar papel.

**DoD:** política de 1 página + print da retenção imutável + 1 alarme de teste.

### Task 3.3.1.3 — Restore exercise (Sprint 3, MUST)

Restaurar backup do Tier 1 em ambiente isolado (não “restaurar por cima da produção”). Medir tempo real e integridade (checagem de consistência do banco, aplicação sobe e lê). Ata: início, fim, RPO efetivo, problemas, se o RTO prometido teria sido cumprido. Se não teria, o número da task 3.3.1.1 é revisado ou a ação de engenharia entra no backlog antes do Gate. **Ata bonita com restore falho e número mantido é não conformidade.**

### Task 3.3.1.4 — DRP linked to business continuity (SHOULD no Gate, MUST o cenário escrito)

Um cenário: perda do site ou da conta de nuvem primária. O que sobe, em que ordem, quem decide, como o RTO se aplica. Teste de failover completo pode ser *Go with exception* se o restore isolado passou e o failover estiver datado para no máximo 90 dias depois, com dono. Não deixar sem data.

---

## Exit criteria — Stage Gate 2

1. Scrum ocorreu três vezes com review e ata; PO aceitou ou devolveu por escrito.
2. RFC, DoR e (quando devido) ADR e threat model usados em demanda real.
3. NFR assinadas.
4. Um controle DSS06 demonstrado.
5. SCA bloqueante + SBOM CycloneDX no que promove.
6. Promoção por digest, sem rebuild.
7. SLSA L3 nos Tier 1 conforme CGDS-RUN-044, incluindo verificação no deploy, teste negativo arquivado e dependências resolvidas só pelo proxy interno.
8. Matriz P1–P4, playbooks, um PIR.
9. RTO/RPO assinados e compatíveis com o mecanismo.
10. Backup imutável com alarme testado e restore com ata honesta.
11. Crosswalk: linhas desta onda atualizadas para `in place` ou `partial`, com link da evidência. `compliant` continua proibido até a auditoria da Onda 3 dizer o que testou.

## Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager | | | | |
| Product Owner | | | | |
| Scrum Master (confirma que os eventos ocorreram) | | | | |
| Head of Architecture | | | | |
| Head of Engineering | | | | |
| Head of Operations | | | | |
| CISO | | | | |
| Senior User | | | | |
| Executive | | | | |
