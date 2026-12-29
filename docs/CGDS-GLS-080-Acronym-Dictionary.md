# CGDS-GLS-080 — Dicionário de siglas

| Field | Value |
|---|---|
| Document ID | CGDS-GLS-080 |
| International title | Acronym Dictionary |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 1.0 Draft for Approval |
| Owner (Accountable) | Project Manager |
| Status | Draft for Approval |

Sigla sem entrada aqui não deve ser usada em ata. Se o time precisar de uma nova, o PM acrescenta a linha neste documento antes de a sigla ir para o comitê.

Isto não prova controle. Prova que a palavra significa uma coisa só.


## Programa

### CGDS

**Core Governance and Delivery System.** Nome deste pacote. Não é um produto de mercado nem uma certificação. É o conjunto de management products que faz o core mudar com dono, evidência e gate.


## Documentos

### POL

**Policy (prefixo CGDS-POL).** Documento de decisão de método. CGDS-POL-001 escolhe PRINCE2 por fora e Scrum só na engenharia da Onda 2.

### CHR

**Charter / Brief (prefixo CGDS-CHR).** CGDS-CHR-002 é o Programme Brief. É o primeiro documento a ser assinado. Sem ele o Stage 1 não está autorizado.

### ROL

**Role charter (prefixo CGDS-ROL).** CGDS-ROL-003 separa Project Manager, Product Owner e Scrum Master. Um não assina pelo outro.

### PLN

**Plan (prefixo CGDS-PLN).** CGDS-PLN-005 é o roadmap de 150 dias, as tolerâncias e o que cada equipe faz em cada onda.

### WP

**Work Package (prefixo CGDS-WP).** Pacote de trabalho PRINCE2. WP-010 é a Onda 1, WP-020 a Onda 2, WP-030 a Onda 3. A equipe executa a task em que é R, não o pacote inteiro de uma vez.

### STD

**Standard (prefixo CGDS-STD).** Norma interna. STD-040 é o threat model STRIDE. STD-041 é a regra SLSA. O como está nos runbooks, não na norma.

### RUN

**Runbook (prefixo CGDS-RUN).** CGDS-RUN-044 é o que o DevOps aplica para chegar a SLSA L3 e ao proxy de dependência.

### TST

**Test procedure (prefixo CGDS-TST).** CGDS-TST-045 descreve os testes negativos N1–N10 e o vínculo do SBOM com a proveniência. O teste passa quando o deploy recusa.

### RSK

**Risk register (prefixo CGDS-RSK).** CGDS-RSK-043 é a análise de supply chain. Risco alto sem tratamento e sem Form C trava o Gate 2.

### EXE

**Execution card (prefixo CGDS-EXE).** CGDS-EXE-070 é o cartão semanal de cada papel. A pessoa lê a própria seção, não os treze documentos.

### REV

**Revision (prefixo CGDS-REV).** CGDS-REV-008 registra o que entrou no escopo e o que foi recusado. Se divergir de um parágrafo antigo, o REV vale até o parágrafo ser corrigido.

### REG

**Register / crosswalk (prefixo CGDS-REG).** CGDS-REG-042 é a matriz COBIT × ISO/IEC 27001 × CMN 4.893. Status permitido: not in place, partial, in place. A palavra compliant é proibida antes da auditoria.

### MIN

**Minutes (prefixo CGDS-MIN).** CGDS-MIN-050 traz pauta e ata padrão do Project Board, do CAB, do Scrum e do PIR.

### FRM

**Form (prefixo CGDS-FRM).** CGDS-FRM-060 é o pacote de assinatura. Form C é o aceite formal de risco ou de exceção.

### GLS

**Glossary (prefixo CGDS-GLS).** Este dicionário. CGDS-GLS-080. Não prova que um controle existe. Evita que duas pessoas usem a mesma sigla para coisas diferentes.

### IDX

**Index (prefixo CGDS-IDX).** CGDS-IDX-000 é o registro de documentos e a ordem em que uma equipe aplica uma task.


## Método

### PRINCE2

**PRojects IN Controlled Environments, version 2.** Método que governa o programa: brief, stage, tolerância, exception, gate, work package, handover. Não se usa para a daily do squad.

### PMBOK

**Project Management Body of Knowledge.** Guia do PMI. Neste programa entra só como princípio (valor, partes interessadas, incerteza). Não é o sistema de controle. O controle é PRINCE2.

### Scrum

**Scrum (não é sigla).** Framework empírico com Product Owner, Scrum Master e Developers, em sprints. Aqui só existe a partir do dia 46, e só no squad da esteira. A Onda 1 é Kanban.

### ITIL

**Information Technology Infrastructure Library.** Referência de Change Enablement, incidente, problema e continuidade. O CAB, a severidade P1–P4 e o PIR seguem essa lógica. A versão citada no pacote é a 4.

### Kanban

**Kanban (não é sigla).** Quadro da Onda 1: Ready, Doing, Evidence attached, Accepted by A. Sem story point. WIP de Doing: 5 itens por equipe.

### BAU

**Business as Usual.** A operação depois do dia 150. O Project Board do programa dissolve. O comitê de governança de TI permanece. O CAB permanece.

### SU

**Starting Up a Project.** Processo PRINCE2 anterior ao dia 1. Deixa o brief e as nomeações prontos para assinatura. Não é uma quarta onda de entrega.

### RAID

**Risks, Assumptions, Issues, Dependencies.** Log vivo do Project Manager. Premissa que cai, ou dependência que atrasa um must, vira issue no mesmo dia. Não se guarda isso só na ata.

### RACI

**Responsible, Accountable, Consulted, Informed.** Matriz de papel. R faz. A aprova e é um só. C é ouvido antes. I recebe o resultado. Quem executa não assina como A quando a task exige separação.

### WIP

**Work in Progress.** Limite de itens em Doing. Na Onda 1 são 5 por equipe. Sem limite, a onda enche de tarefa aberta e nenhuma evidência.

### DoR

**Definition of Ready.** Critério para uma demanda entrar em desenvolvimento, a partir do dia 46. Inclui negócio e arquitetura. Sem DoR o card não entra, mesmo com pressão.

### DoD

**Definition of Done.** Critério para um incremento ser aceito. No squad: pipeline verde, evidência no ticket, sem exceção crítica aberta. Não substitui o gate do stage.


## Papéis

### PM

**Project Manager.** Dono do plano, do RAID, do Highlight e da evidência no caminho certo. Não prioriza backlog, não facilita a daily e não preside o CAB.

### PO

**Product Owner.** Dono da ordem do que entra. Aceita ou recusa a demanda na review. Não move data de gate e não manda pular SAST.

### SM

**Scrum Master.** Facilita os quatro eventos Scrum a partir do dia 46. Antes disso está nomeado e inativo. Não negocia controle must para caber na sprint.

### CISO

**Chief Information Security Officer.** Accountable da política de exceção de vulnerabilidade, do Form C de risco alto e do registro de supply chain. Não opera o pipeline.

### AppSec

**Application Security.** Executa threat model com arquitetura e os testes negativos N1–N10. Quem escreveu o workflow não encerra o teste sozinho.

### SRE

**Site Reliability Engineering.** Na Onda 3, com Operações: conciliação do CMDB, drift de baseline e runbook ligado ao que realmente roda.

### CAB

**Change Advisory Board.** Fórum que classifica mudança em standard, normal ou emergency. Não é o Project Board. Autor da mudança não a aprova.

### IAM

**Identity and Access Management.** Prática, e a equipe, que corta e concede acesso: RBAC, MFA, JML, recertificação. O titular não recertifica a si mesmo.

### IdP

**Identity Provider.** Serviço que autentica a pessoa (o diretório e o MFA). Admin do IdP é privilegiado e entra na recertificação da Onda 1.


## COBIT

### COBIT

**Control Objectives for Information and Related Technologies.** Framework ISACA, edição 2019, usado aqui como mapa de objetivos de governança. Não se implementa os 40 objetivos. Implementam-se os que o core precisa para mudar, operar e prestar conta.

### EDM

**Evaluate, Direct and Monitor.** Domínio de governança, do conselho e do comitê. EDM01 é o objetivo que a Onda 1 materializa no termo do comitê.

### EDM01

**Ensured Governance Framework Setting and Maintenance.** Garantir que o framework de governança existe e é mantido. No pacote: termo de referência, quórum, pauta mínima e ata assinada.

### APO

**Align, Plan and Organise.** Domínio de gestão que alinha TI ao negócio. Aqui aparecem APO01, APO03, APO10, APO13 e APO14.

### APO01

**Managed I&T Management Framework.** O sistema de gestão de TI. No pacote é o RACI e o accountable nomeado por domínio, não um organograma novo.

### APO03

**Managed Enterprise Architecture.** Arquitetura gerida. No pacote: RFC, ADR e a lista Tier 1. Não é um projeto para redesenhar o core.

### APO10

**Managed Vendors.** Fornecedores. Entra na supply chain só onde o CI ou o proxy dependem de um terceiro. Contrato macro de nuvem não infla o RSK-043.

### APO13

**Managed Security.** Segurança gerida. Na Onda 1 sustenta RBAC, MFA e o log de privilegiado, junto com DSS05.

### APO14

**Managed Data.** Dados geridos. Na RFC da Onda 2 obriga classificação e o gancho de DSS06. Não é um programa de qualidade de dados à parte.

### BAI

**Build, Acquire and Implement.** Domínio de construir e mudar. É o centro da esteira: requisitos, build, mudança, aceite, ativo e configuração.

### BAI02

**Managed Requirements Definition.** Requisito gerido. Vira o template de RFC e o DoR. Demanda sem isso não entra a partir do dia 46.

### BAI03

**Managed Solutions Identification and Build.** Construção gerida. Cobre branch protection, SAST, SCA, SBOM, SLSA e o proxy. É o objetivo com mais evidência técnica do programa.

### BAI06

**Managed IT Changes.** Mudança gerida. As três classes standard, normal e emergency, e a regularização da emergência em 48 horas.

### BAI07

**Managed IT Change Acceptance and Transitioning.** Aceite e transição. A promoção pelo mesmo digest, de HML para produção, sem recompilar.

### BAI09

**Managed Assets.** Ativos geridos. Onda 3: o que é Tier 1 tem dono. Criticidade é pelo efeito no negócio, não pelo nome do time.

### BAI10

**Managed Configuration.** Configuração gerida. CMDB, baseline e a conciliação entre o que o inventário diz e o que está no ar.

### DSS

**Deliver, Service and Support.** Domínio de operar. Incidente, problema, continuidade, segurança operacional e controle do processo de negócio.

### DSS02

**Managed Service Requests and Incidents.** Incidente gerido. Severidade P1 a P4, playbook e o relógio de resposta da Onda 2.

### DSS03

**Managed Problems.** Problema gerido. O PIR de P1/P2 em até 48 horas depois do restabelecimento, com ação que vira card, não conselho.

### DSS04

**Managed Continuity.** Continuidade gerida. RTO, RPO, backup imutável e um restore de verdade. Backup que nunca voltou não conta.

### DSS05

**Managed Security Services.** Serviços de segurança operacional. MFA, recertificação e trilha de admin que o próprio admin não apaga.

### DSS06

**Managed Business Process Controls.** Controles do processo de negócio. No core: maker diferente de checker no ajuste de lançamento, conciliação e trilha entre pedido e lançamento.

### MEA

**Monitor, Evaluate and Assess.** Domínio de prestar conta. KPI, controle interno, conformidade externa e auditoria. Quase tudo isso é Onda 3, de propósito: só se mede controle que já opera.

### MEA01

**Managed Performance and Conformance Monitoring.** Desempenho monitorado. Os nove KPI oficiais. Proibido criar um índice único de governança que esconda um must vermelho.

### MEA02

**Managed System of Internal Control.** Sistema de controle interno. A auditoria olha se o controle descrito é o controle que rodou, não se o slide está bonito.

### MEA03

**Managed Compliance with External Requirements.** Conformidade externa. Crosswalk e, se a CMN 4.893 se aplicar, o capítulo do relatório. Onde não houver arquivo, o status é not in place.

### MEA04

**Managed Assurance.** Avaliação independente. Auditoria interna na Onda 3. Quem opera o controle não é quem dá o parecer.


## ISO e regulatório

### ISO

**International Organization for Standardization.** Publica, com a IEC, as normas 27001, 27002 e 27005. O pacote usa os controles como requisito de desenho. Não abre projeto de certificação nos 150 dias.

### IEC

**International Electrotechnical Commission.** Coautora da família ISO/IEC 27000. Quando o texto diz ISO 27001, o nome completo é ISO/IEC 27001.

### ISMS

**Information Security Management System.** O sistema de gestão de segurança da informação exigido pela 27001. Em português: SGSI. Este pacote produz informação documentada desse sistema, não o selo.

### SGSI

**Sistema de Gestão de Segurança da Informação.** Tradução de ISMS. Cláusulas usadas de fato: 7.5 (informação documentada), 9.2 (auditoria interna) e os controles do Anexo A citados em cada task.

### ABNT

**Associação Brasileira de Normas Técnicas.** Onde se compra a NBR ISO/IEC 27001 e 27002 em nome da instituição. O texto oficial é pago. O programa não copia a norma para dentro do repositório.

### NBR

**Norma Brasileira.** Prefixo ABNT. NBR ISO/IEC 27001:2022 é a adoção nacional. NBR 14724, de trabalho acadêmico, não se aplica a estes documentos.

### CMN

**Conselho Monetário Nacional.** Edita a Resolução 4.893, de 2021, sobre a política de segurança cibernética das instituições autorizadas. É a referência regulatória brasileira deste programa.

### BCB

**Banco Central do Brasil.** Supervisor que observa o cumprimento da política exigida pela CMN. Também chamado Bacen. O programa não envia relatório por conta própria: isso segue o calendário legal, se a resolução se aplicar.

### Bacen

**Banco Central do Brasil.** Nome de uso corrente do BCB. Não é uma segunda instituição. Se a 4.893 não se aplicar à instituição, Compliance escreve o fundamento. Não se inventa relatório.

### LGPD

**Lei Geral de Proteção de Dados (Lei 13.709/2018).** Lei brasileira de dados pessoais. No programa aparece como campo obrigatório no incidente e como minimização: SBOM e ata sem nome de pessoa física desnecessário.

### ANPD

**Autoridade Nacional de Proteção de Dados.** Autoridade da LGPD. Não é o público deste programa. O programa deixa o registro de incidente em condições de ser mostrado, se um dia for preciso.


## Supply chain

### SLSA

**Supply-chain Levels for Software Artifacts.** Modelo de maturidade do build. O programa adota a trilha Build. L2 no dia 45. L3 no dia 90 para Tier 1. L4 está fora e não entra em slide.

### L2

**SLSA Build Level 2.** O build que gera o artefato promovível roda no CI, com proveniência. O desenvolvedor ainda pode alterar o workflow. Por isso L2 não basta para Tier 1 depois do dia 90.

### L3

**SLSA Build Level 3.** O build é isolado, a proveniência não é forjável pelo desenvolvedor de feature, e o deploy verifica assinatura e digest. Sem essa verificação, não é L3.


## Fora do programa

### L4

**SLSA Build Level 4.** Build hermético e reproduzível. Recusado como meta dos 150 dias. Prometer L4 cria não conformidade contra a própria política.


## Supply chain

### SBOM

**Software Bill of Materials.** Lista dos componentes do artefato. Aqui é CycloneDX, do mesmo job, assinado pela chave do builder, com o digest em metadata.component.hashes e o serialNumber copiado para a proveniência como sbomSerial. Arquivo solto no bucket não conta.

### SCA

**Software Composition Analysis.** Análise de vulnerabilidade das dependências. Bloqueia CVE crítica. Alta bloqueia se a correção existe há mais de 7 dias, salvo política mais dura do CISO. Não substitui o SBOM nem o SLSA.

### SAST

**Static Application Security Testing.** Análise estática do código no pull request. Must da Onda 1. Uma ferramenta que bloqueia crítico e alto. A segunda ferramenta é ruído, não controle.

### DAST

**Dynamic Application Security Testing.** Teste dinâmico em homologação. Should na Onda 2, e must para um serviço Tier 1 que seja exposto. Não substitui threat model nem SAST.

### CVE

**Common Vulnerabilities and Exposures.** Identificador público de vulnerabilidade. Exceção de CVE tem dono, prazo e compensação. Exceção vencida é KPI-SEC-03, meta zero.

### CVSS

**Common Vulnerability Scoring System.** Nota de severidade de um CVE. O CISO pode apertar o limiar. Se não apertar a tempo, vale o default do WP-020, não a opinião do squad.


## Fora do must

### VEX

**Vulnerability Exploitability eXchange.** Documento que diz se um CVE é explorável naquele produto. Fica de fora do must. Só entra se a exceção viva passar de dez por mês. Não substitui o hash do SBOM.


## Supply chain

### CycloneDX

**CycloneDX (nome de padrão, não é sigla).** Formato de SBOM escolhido. Versão 1.5 ou mais nova. specVersion usada no exemplo do TST-045: 1.6. SPDX não é o formato deste programa.

### DSSE

**Dead Simple Signing Envelope.** Envelope do in-toto em que a attestation viaja. O verificador decodifica o payload e lê o predicate. Assinatura válida com a chave errada continua sendo recusa.

### OCI

**Open Container Initiative.** Padrão de imagem de contêiner. O digest OCI é o identificador que HML e produção têm de receber igual. Tag móvel não é identificador.

### OIDC

**OpenID Connect.** Identidade federada do job de CI perante o KMS e a nuvem. Substitui chave estática de longa duração. O subject tem de ser repositório e workflow, não a organização inteira.

### KMS

**Key Management Service.** Cofre de chaves. Caminho padrão da assinatura de build: chave assimétrica no KMS ou HSM, uso via OIDC, sem exportar a privada.

### HSM

**Hardware Security Module.** Hardware que guarda a chave de assinatura. Equivale ao KMS no requisito: a privada não sai e o desenvolvedor de feature não assina com ela.


## Fora do padrão

### Fulcio

**Fulcio (CA pública do Sigstore, nome próprio).** Autoridade certificadora pública usada em assinatura keyless. Não é o caminho padrão do core. Só com Form C do CISO, por causa do risco SC-10.


## Aplicação

### STRIDE

**Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege.** Modelo de ameaça do STD-040. Obrigatório antes do código quando a demanda toca valor ou dado. Não se repete o registro de supply chain dentro de cada sessão.

### OWASP

**Open Worldwide Application Security Project.** Comunidade cuja ASVS e SAMM são referência de requisito de aplicação. Não substitui a 27001 nem a CMN.

### ASVS

**Application Security Verification Standard.** Nível L3 da ASVS é a barra de requisito para função que move valor. Entra na RFC como critério de aceite, não como um PDF esquecido.

### SAMM

**Software Assurance Maturity Model.** Modelo de maturidade OWASP. Uso opcional para conversa de maturidade. Não é gate e não cria um segundo sistema de nota.

### NIST

**National Institute of Standards and Technology.** Fonte do SSDF (SP 800-218). Gratuito e usado como prática de build seguro ao lado do SLSA.

### SSDF

**Secure Software Development Framework (NIST SP 800-218).** Práticas PO, PS e PW citadas nas tasks de esteira: preparar a organização, proteger o software, produzir software bem protegido. Não é uma certificação.

### CIS

**Center for Internet Security.** Dono dos CIS Controls e dos benchmarks de baseline. Na Onda 3 o Tier 1 ganha baseline e relatório de drift, ou exceção assinada. Não se exige os 18 controles de uma vez.


## Esteira

### RFC

**Request for Change.** Neste programa é a especificação técnica obrigatória da demanda: impacto em dados, API, segurança e LGPD. Não é um RFC da IETF. Template na Onda 2, task 2.1.1.1.

### ADR

**Architecture Decision Record.** Registro curto de decisão estrutural: fila, idempotência, consistência, criptografia, autorização. Decisão trivial não ganha ADR. Fica no Git.

### NFR

**Non-Functional Requirement.** Requisito não funcional com número que o monitor consegue mostrar. A palavra rápido não é NFR. Must no fim da Onda 2.

### CI

**Continuous Integration.** O serviço que compila e testa a cada mudança. É o único lugar onde o artefato promovível pode nascer. Build de notebook não promove.

### CD

**Continuous Delivery.** A esteira que promove o artefato já construído. No programa, promover é copiar o mesmo digest, nunca recompilar em produção.

### CI/CD

**Continuous Integration / Continuous Delivery.** Nome de conjunto da esteira. Separar os dois importa: CI constrói e assina. CD só promove o que o verificador aceitou.

### GMUD

**Gestão de Mudanças.** Nome interno da prática de mudança. Três classes apenas: standard (pré-aprovada, lista fechada de no máximo 5 tipos na Onda 1), normal (CAB) e emergency (regularizar em 48 h).

### ITSM

**IT Service Management.** A ferramenta de ticket já existente. Fonte dos KPI de mudança e de incidente. Não se compra um ITSM novo para o programa. O CMDB mora nela se ela já tiver o módulo.

### PR

**Pull Request.** Pedido de merge. É onde SAST, secret scanning e a revisão de duas pessoas acontecem. Push direto na branch protegida tem de falhar, e o log dessa falha é evidência.

### HML

**Homologação.** Ambiente anterior à produção. Teste negativo, DAST e o primeiro digest aprovado acontecem aqui. Produção recebe esse digest, não um primo recompilado.


## Acesso

### SoD

**Segregation of Duties.** Quem escreve o código não promove a produção. No core, maker também não é checker de ajuste de lançamento. Acúmulo só com termo e com outra pessoa aprovando.

### RBAC

**Role-Based Access Control.** Acesso por papel, não por pessoa solta. Papéis nomeados CORE_, GIT_ e PROD_. Conta compartilhada de produção nasce com data de morte.

### MFA

**Multi-Factor Authentication.** Segundo fator obrigatório na Onda 1 para admin, VPN, Git, nuvem e banco. Chave de hardware onde já existir, para break-glass e admins. Senão TOTP, com issue para hardware.

### TOTP

**Time-based One-Time Password.** Código que muda com o tempo. É o piso do MFA desta onda, não o destino do grupo de break-glass.

### JML

**Joiner, Mover, Leaver.** Entrada, movimentação e saída de acesso por um único procedimento. Saída de quem tinha produção: em até 4 horas úteis. Um caso real tem de ser ensaiado na Onda 1.

### VPN

**Virtual Private Network.** Acesso remoto à rede de administração. Entra no MFA e na recertificação. Não é, por si, um controle de mudança.


## Continuidade

### RTO

**Recovery Time Objective.** Tempo máximo para o serviço voltar. Quem assina é o negócio. Tecnologia não inventa o número. Se o restore não aguenta o número, muda-se o número ou o mecanismo antes da assinatura.

### RPO

**Recovery Point Objective.** Quanto de dado se aceita perder. Backup diário não sustenta RPO de 15 minutos. O documento tem de dizer a verdade do mecanismo.

### MTTR

**Mean Time to Restore.** Média do tempo de restauração dos P1 no mês. É o KPI-INC-01. O teto inicial é o RTO do Tier 1. Sem fonte no ITSM, o número não entra no comitê.

### PIR

**Post-Incident Review.** Revisão depois de P1 ou P2, em até 48 horas do restabelecimento. Ação sai com dono. O Scrum Master não conduz. Dado pessoal tem campo próprio.

### P1

**Priority 1 / Severity 1.** Incidente de maior severidade, em geral serviço Tier 1 parado ou integridade de saldo em risco. Exige playbook, plantão e PIR. A matriz exata é a task 3.2.1.1, curta de propósito.

### P2

**Priority 2.** Severidade abaixo de P1, ainda com PIR obrigatório. Não se rebaixa um P1 para escapar do PIR.

### P3

**Priority 3.** Incidente sem o relógio de P1. Entra na fila normal. Não precisa do ritual completo de PIR, salvo se o CISO elevar.

### P4

**Priority 4.** O nível mais baixo da matriz. Existe para o time não chamar tudo de P2. Não é desculpa para não registrar.

### DRP

**Disaster Recovery Plan.** Plano de recuperação de desastre, ligado à continuidade de negócio. Na Onda 2 o cenário escrito é must. O teste de failover de site só é must se ficou datado e a data estourou.


## Ativos

### CMDB

**Configuration Management Database.** Inventário de configuração do core. Onda 3: esquema, carga do Tier 1, dono, dependência, runbook, e um ciclo de conciliação contra o que está no ar. Ferramenta nova é proibida se a atual já guarda isso.

### IaC

**Infrastructure as Code.** Infraestrutura descrita em código. Must onde ainda houver segredo em arquivo. Infra nova nasce assim. Não é um projeto para reescrever o parque inteiro.

### Tier 1

**Tier 1 (classe de criticidade, não é sigla).** Serviço cuja parada ou corrupção afeta liquidação, saldo ou dado de cliente em escala. Lista inicial com no máximo 15 nomes, assinada pelo PO. Se um apoio derruba a liquidação, ele é Tier 1.


## Medição

### KPI

**Key Performance Indicator.** Indicador com fórmula, meta e fonte. A lista fechada está no WP-030. Indicador sem fonte não entra. A primeira extração pode ser planilha, com data para automatizar.

### RAG

**Red, Amber, Green.** Cor do KPI contra a meta, na única página do comitê. Vermelho em must é pauta de decisão, não decoração.

### SOC

**Security Operations Center.** Monitoração contínua de segurança. Não é entregável dos 150 dias. Sem SOC, o must da Onda 1 é o log de privilegiado existir e não ser apagável por quem ele vigia.


## Fora do programa

### PCI-DSS

**Payment Card Industry Data Security Standard.** Norma de cartões. Não é eixo. Só entra numa linha do crosswalk se a instituição de fato processa cartão no escopo. Não se copia controle por precaução.

### DORA

**Digital Operational Resilience Act.** Regulamento europeu. Fora, salvo aplicabilidade real e escrita por Compliance. Não se soma jurisdição no slide.

### SOX

**Sarbanes-Oxley Act.** Lei americana de controle financeiro. Mesma regra da DORA: só se aplicável, numa linha, sem virar o método do programa.


## Supply chain

### SHA-256

**Secure Hash Algorithm, 256 bits.** Algoritmo do digest que amarra imagem, SBOM e deploy. Comparação em hexadecimal minúsculo, sem o prefixo sha256:. Tag não entra nessa comparação.


## Esteira

### API

**Application Programming Interface.** Interface entre sistemas. A RFC declara o impacto na API. Não é, sozinha, uma frente de trabalho deste programa.


## Supply chain

### JSON

**JavaScript Object Notation.** Formato do CycloneDX e das attestations. Guardar JSON sem assinatura do builder não satisfaz o TST-045.


## Fora do formato

### SPDX

**Software Package Data Exchange.** Outro formato de SBOM. Não é o escolhido. Se uma ferramenta só emite SPDX, converte-se para CycloneDX no mesmo job ou troca-se a ferramenta.

## Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager (prepared) | | | | |
| Compliance Lead (concurred: regulatory entries) | | | | |
| CISO (concurred: security entries) | | | | |
