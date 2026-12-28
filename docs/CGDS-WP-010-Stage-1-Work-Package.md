# CGDS-WP-010 — Stage 1 Work Package: Regulatory Foundation

| Field | Value |
|---|---|
| Document ID | CGDS-WP-010 |
| International title | Stage 1 Work Package — Regulatory Foundation |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 0.9 Draft for Approval |
| Days | 1–45 |
| Method | PRINCE2 stage + Kanban. Scrum Master inativo |
| Owner (Accountable) | Project Manager (integração). Cada task tem seu A |
| Exit approver | Executive, no Stage Gate 1 |

Como aplicar: a equipe lê só a task em que é **R**. Executa os passos. Grava a evidência. Para. Não antecipa task da Onda 2, exceto o piloto de threat model do dia 36–45, que é aprendizado e não torna o padrão obrigatório ainda.

Controle marcado **MUST** reprovado impede o Gate. **SHOULD** pode sair em *Go with exception*.

---

## WP-1.1 Comité and RACI — COBIT EDM01, APO01; ISO A.5.1, A.5.2, A.5.3; CMN 4.893 art. 7º e art. 9º

### Task 1.1.1.1 — Terms of Reference of the IT Governance Committee

- **Priority:** MUST. Dias 1–5.
- **A:** Executive. **R:** Project Manager. **C:** CISO, Compliance, Senior User. **I:** Auditoria interna.
- **Input:** CGDS-CHR-002 assinado ou em assinatura paralela.
- **Steps:**
  1. PM copia o texto padrão abaixo para `CGDS-TOR-011` (pode ser seção final deste WP assinada à parte, ou arquivo irmão). Não inventa outro comitê.
  2. Executive confirma frequência mensal, 60 minutos, quórum: Executive + (CISO ou Head of Engineering) + (Compliance ou Senior User). Sem quórum não há decisão, só informe.
  3. Pauta mínima travada: (1) controles *must* em vermelho, (2) mudanças normais recusadas ou emergenciais do mês, (3) incidentes P1 e P2, (4) risco residual aceito, (5) decisões pedidas.
  4. Primeira reunião ocorre até o dia 15, mesmo que curta, para aprovar o ToR. Ata no modelo CGDS-MIN-050.
- **Evidence path:** `/evidence/CGDS/00-board/CGDS-TOR-011_signed.pdf` e ata.
- **DoD:** ToR `Approved`; data da primeira sessão marcada no calendário dos nomeados; quórum escrito.
- **Do not:** transformar este comitê no CAB ou na daily.

**Default text — Terms of Reference**

> O IT Governance Committee supervisiona o core no que diz respeito a risco de tecnologia, mudança material e conformidade dos controles deste programa. Não desenha solução, não opera incidente e não substitui o Change Advisory Board.
>
> Decisões permitidas: aceitar risco residual nomeado, com prazo de revisão; autorizar exceção a controle não-*must*; mandatar o PM a abrir Exception; escalar ao conselho ou à diretoria o que a norma da instituição exigir.
>
> Decisões proibidas: aprovar deploy específico (isso é CAB ou pipeline); conceder acesso (isso é JML); reclassificar incidente para evitar PIR.
>
> Ata é evidência. Decisão sem ata não existe. Conflito de interesses: quem pede exceção não vota nela.

### Task 1.1.1.2 — RACI for the priority COBIT objectives

- **Priority:** MUST. Dias 1–5.
- **A:** Executive. **R:** PM. **C:** todos os Team Managers.
- **Steps:**
  1. PM preenche a matriz abaixo com **nomes**, não cargos genéricos. Uma letra A por linha. Se dois diretores quiserem o A, o Executive escolhe um e o outro vira C.
  2. Publicar no dia 5. Mudança de A só com versão nova e assinatura.
- **Evidence:** `/evidence/CGDS/00-board/RACI_v1_signed.pdf`
- **DoD:** cada linha com nome em A e em R; a pessoa A confirmou por escrito (e-mail arquivado vale como rubrica intermediária; a assinatura formal fecha no Gate).

| COBIT objective | A (one name) | R (does the work) |
|---|---|---|
| EDM01 / APO01 framework | Executive | PM |
| APO03 architecture | Head of Architecture | Arquitetos |
| APO13 security management | CISO | IAM + AppSec |
| APO14 data | CISO ou DPO se houver; se não houver DPO, CISO A e Compliance C | Arquitetura + Engenharia |
| BAI02 requirements | Product Owner | Arquitetura |
| BAI03 build | Head of Engineering | DevOps + squad |
| BAI06 / BAI07 change | CAB Chair (A da prática); Head of Engineering A da automação | DevOps + CAB |
| BAI09 / BAI10 assets & configuration | Head of Operations | Analistas de configuração |
| DSS02 / DSS03 incident & problem | Head of Operations | Plantão / SRE |
| DSS04 continuity | Head of Operations | SRE |
| DSS05 security operations | CISO | SOC se houver; senão IAM + plantão com playbook |
| DSS06 business process controls | Senior User | PO + Engenharia nas mudanças que tocam lançamento |
| MEA01 / MEA02 measurement & control | PM (durante o programa); depois o comitê | Compliance |
| MEA03 external compliance | Compliance Lead | Compliance |
| MEA04 assurance | Auditoria interna (independente) | Auditores |

### Task 1.1.1.3 — Name the Accountable per domain

Já está na tabela. Passo único adicional: PM confere que o diretor responsável pela política de segurança cibernética (CMN 4.893, art. 7º, quando a resolução se aplicar à instituição) está identificado no ToR como Executive ou como reportado pelo Executive. Se a instituição não for obrigada à 4.893, registrar a não aplicabilidade em uma linha, com o fundamento (tipo de instituição), assinada pelo Compliance. Não fingir obrigação que não existe; não ignorar se existir.

### Task 1.1.1.4 — Monthly reporting ritual

- **Priority:** MUST. Primeira execução até o dia 15; depois mensal.
- **R:** PM prepara o pacote em 5 páginas no máximo: RAG, *must* com/sem evidência, incidentes, exceções, decisões pedidas.
- **A:** Executive conduz a sessão.
- **DoD:** ata com decisões numeradas `DEC-001` em diante. Modelo em CGDS-MIN-050.

---

## WP-1.2 Pipeline minimum and segregation of duties — COBIT BAI03, BAI06; ISO A.8.4, A.8.25, A.8.28, A.8.31, A.8.32, A.5.3; NIST SSDF PW; SLSA L2

Equipe: **Head of Engineering (A)**, DevOps (R), AppSec (C), PM (I). Repositórios no escopo: todos os que geram artefato de serviço Tier 1, mais o repositório de plataforma/CI. Lista fechada no dia 5 com o PO.

### Task 2.2.1.1 — Branch protection (MUST, dias 6–12)

**Steps (aplicar em cada repositório da lista):**

1. Identificar o ramo que dispara produção (`main` ou o que for equivalente). Escrever o nome num inventário de 1 página.
2. Ligar proteção: proibir push direto; proibir force-push; exigir pull request; exigir no mínimo **2** aprovações de pessoas com papel de reviewer; exigir que as aprovações caiam se houver push novo; exigir status checks verdes antes do merge; incluir administradores na regra (sem “admin bypass” permanente).
3. Se a plataforma for GitHub: `Branch protection rule` ou `Ruleset` com `Require a pull request before merging`, `Required approvals = 2`, `Require status checks`, `Do not allow bypasses` para o grupo de desenvolvedores. Bypass de emergência fica num grupo de 2 pessoas de plataforma, com log, e cada uso vira mudança emergencial.
4. Se for GitLab: `Protected branch`, `Allowed to push = No one`, `Allowed to merge = Maintainers`, `Approvals required = 2`, pipeline `must succeed`.
5. Teste negativo no mesmo dia: um desenvolvedor tenta push direto e arquiva o erro. Um PR de uma linha (comentário ou changelog inócuo) só mergeia com 2 aprovações e check verde.
6. Arquivar print ou JSON da regra exportada.

**Evidence:** `/evidence/CGDS/01-stage-1/git/branch-protection/`
**DoD:** 100% dos repositórios Tier 1 com a regra; teste negativo arquivado; bypass residual nomeado e ligado a GMUD emergencial.
**Do not:** “proteger” um ramo que não é o que gera produção.

### Task 2.2.1.2 — SAST as a blocking gate (MUST, dias 12–20)

**Steps:**

1. No dia 12, escolher a ferramenta **já disponível**. Se não houver licença, usar motor OSS no CI (Semgrep com regras de segurança da linguagem do core, ou equivalente já aprovado pela engenharia). Comprar plataforma enterprise é *should*, não precondição.
2. Pipeline no pull request, não só na main depois do merge.
3. Regra de bloqueio: severidade **crítica e alta** do próprio motor falha o check. Média e baixa não bloqueiam nesta onda; viram débito visível.
4. Exceção: só AppSec, no ticket, com prazo máximo de 30 dias, nunca para um achado explorável em fluxo de autenticação ou de movimentação sem compensação. Exceção sem prazo é proibida.
5. Rodar em um PR real e arquivar o check vermelho (proposital, num fork ou num PR de teste que não mergeia) e um check verde.

**Evidence:** `/evidence/CGDS/01-stage-1/pipeline/sast/`
**DoD:** check obrigatório no ruleset; política de exceção de 1 página assinada pelo CISO; zero crítico/alto conhecido na default branch dos Tier 1, ou exceção vigente dentro do prazo.
**Reference:** ISO A.8.28, A.8.29; NIST SSDF PW.7 / PW.8; COBIT BAI03.

### Task 2.2.1.4 — Secret scanning (MUST, dias 10–18)

**Steps:**

1. Scanner no PR (bloqueante se achar segredo de alta confiança) **e** hook de pre-commit documentado para quem desenvolve (instalação obrigatória no README do repositório Tier 1).
2. Ferramenta: a nativa da plataforma (GitHub secret scanning + push protection, GitLab secret detection) ou `gitleaks` no CI se a nativa não existir.
3. Rotacionar qualquer segredo que o scanner achar no histórico. Achar e não rotacionar = task aberta, não descoberta “informativa”.
4. Proibir, por escrito, segredo em variável de repositório que desenvolvedor consiga ler. Segredo de CI fica em cofre ou em secret do CI com acesso restrito ao pipeline.

**Evidence:** config + 1 achado de teste (canary que o scanner pega e o PR bloqueia) + lista de rotações feitas ou “nenhum segredo real encontrado”, assinada pelo AppSec.
**DoD:** push protection ou equivalente ligado; canary bloqueado; rotações concluídas.

### Task 2.2.1.7 — Segregation of duties on production (MUST, dias 16–25)

**Steps:**

1. Listar, com IAM, todo principal (humano e não humano) que consegue alterar produção: console de nuvem, kubectl, SSH, usuário de banco DDL/DML, botão de deploy, painel do core.
2. Remover de desenvolvedores: escrita nesses caminhos. Leitura de log pode permanecer se for trilha só de leitura e sem dado de cliente desnecessário (minimização LGPD: log de depuração com dado pessoal não fica aberto ao time inteiro).
3. Deploy de aplicação passa a ser identidade do pipeline (OIDC para a nuvem, sem chave estática de longa duração no CI, sempre que a plataforma permitir). Se OIDC não for possível até o dia 25, chave estática com dono de plataforma, rotação documentada e nenhuma cópia na estação — e issue aberta para OIDC no Stage 2.
4. Teste: conta de desenvolvedor tenta deploy ou `kubectl apply` / equivalente e falha. Arquivar.
5. Conta break-glass: duas pessoas, senha/chave em cofre com retirada registrada, uso = mudança emergencial, revisão em 1 dia útil pelo CISO.

**Evidence:** `/evidence/CGDS/01-stage-1/sod/` (lista antes/depois, teste negativo, procedimento break-glass).
**A:** Head of Engineering da remoção técnica; CISO da decisão de quem permanece. Os dois assinam.
**DoD:** nenhum desenvolvedor de feature com write em produção; pipeline é o caminho normal; break-glass testado em ambiente não produtivo (ensaio de retirada, sem derrubar produção).

### Task 2.2.1.8 — GMUD three classes (MUST, dias 16–30)

ITIL 4 Change Enablement. CAB Chair (A), PM (R do texto), Head of Engineering (R do encaixe técnico), Operations (C).

**Default classification (publicar assim):**

| Class | International name | Quando | Aprovação | Janela |
|---|---|---|---|---|
| Standard | Standard change | Já foi normal com sucesso, repetível, rollback conhecido, sem mudança de esquema de saldo nem de permissão. Pré-autorizada pelo CAB uma vez. | Pipeline + checklist. Não volta ao CAB a cada vez. | Qualquer, se o serviço aguenta. Pagamento 24x7: preferir baixo tráfego, mas não inventar janela que o PIX não tem. |
| Normal | Normal change | Todo o resto que não é emergência: schema, regra de negócio financeira, permissão, integração, infra Tier 1. | CAB. Plano de teste e rollback escritos **antes**. | Definida no pedido. |
| Emergency | Emergency change | Incidente P1 ou P2 em curso, ou vulnerabilidade explorada. | Um aprovador executivo nomeado (não o autor) + registro. Regularização completa no CAB em **≤ 48 h**. | Imediata. |

**Steps:**

1. Publicar a política de 3 páginas com a tabela, o formulário mínimo e a regra “mudança sem registro não aconteceu — se aconteceu, é não conformidade”.
2. Formulário mínimo (normal): o que muda, por quê, serviço Tier, plano de teste, plano de rollback, impacto em dado pessoal (sim/não), impacto em saldo (sim/não), janela, solicitante, implementador (tem de ser diferente do aprovador).
3. Pilotar **uma** mudança normal real até o dia 35, do pedido à evidência, sem atalho.
4. Standard change: o CAB pré-aprova no máximo 5 tipos no Stage 1 (ex.: bump de dependência sem CVE alto, alteração de texto estático, escala horizontal já ensaiada). Lista fechada. Fora da lista é normal.

**Evidence:** política assinada + 1 pacote de mudança normal completo.
**DoD:** as três classes existem em procedimento; o piloto tem solicitante ≠ implementador ≠ aprovador quando forem pessoas; emergencial tem relógio de 48 h escrito.

### Task 2.2.1.10 — Evidence on the ticket (SHOULD no Stage 1, MUST a partir do piloto)

No piloto da mudança normal, o ticket recebe: ID do commit, URL do PR, nomes dos aprovadores, resultado do SAST, resultado do secret scan, quem o pipeline registrou como executor, data e hora. Pode ser colado pelo DevOps nesta onda. Automação completa é Stage 2. Sem esses campos o CAB não aprova o piloto.

### Task SLSA-L2 — Build Level 2 on the main CI (MUST, dias 26–40)

Aplicar CGDS-STD-041 seções “Level 2”. Resumo do que esta work package cobra:

1. Build de Tier 1 roda só no CI. Build na estação não é artefato promovível.
2. Proveniência gerada (SLSA provenance, in-toto) e guardada junto do artefato.
3. Actions/templates de CI pinados por digest, não por tag móvel.
4. Permissões do job de build mínimas.
5. Um artefato de teste tem arquivo de proveniência que aponta para o repositório, o commit e o workflow.

**A:** Head of Engineering. **R:** DevOps. **C:** AppSec.
**DoD:** STD-041 checklist L2 marcada com links. L3 **não** é critério deste Gate.

---

## WP-1.3 Access — COBIT APO13, DSS05; ISO A.5.15–A.5.18, A.8.2, A.8.5; CMN 4.893 controles de autenticação, acesso e rastreabilidade

**A:** CISO. **R:** IAM. **C:** RH, gestores, Head of Engineering, Head of Operations.

### Task 3.1.1.1 — RBAC profiles (MUST, dias 6–20)

**Steps:**

1. Não começar por ferramenta. Começar pela lista de **ações perigosas**: aprovar pagamento, alterar saldo, ver dado cadastral completo, alterar tarifa, DDL em produção, merge em main, operar break-glass, ler segredo, aprovar GMUD.
2. Para cada ação, um papel. Papel não é “time de engenharia”. Papel é verbo. Exemplos de nome internacional, para usar no IdP: `CORE_READ_LEDGER`, `CORE_ADJUST_LEDGER` (maker), `CORE_APPROVE_ADJUSTMENT` (checker), `GIT_REVIEWER`, `GIT_MAINTAINER`, `PROD_DEPLOY_PIPELINE` (não humano), `PROD_BREAK_GLASS`, `DB_PROD_READ`, `DB_PROD_ADMIN`.
3. Maker ≠ checker no ajuste de lançamento (DSS06 já nesta lista, mesmo com o processo fino só na Onda 2).
4. Conta humana nominal. Conta compartilhada de produção: inventariar e eliminar, ou aceitar por escrito como risco do Board com prazo de morte. Não deixar “provisório” sem data.
5. Conta de serviço: dono humano, propósito, onde a credencial vive, rotação. Sem dono = desligada ou risco vermelho.
6. Publicar a matriz papel × sistema × ação. Gestores recebem a matriz, não um convite para “pedir admin”.

**Evidence:** `/evidence/CGDS/01-stage-1/iam/rbac-matrix.xlsx` (ou csv) + decisão sobre contas compartilhadas.
**DoD:** toda ação perigosa da lista tem papel; todo admin de produção atual está mapeado a um papel ou removido.

### Task 3.1.1.2 — MFA (MUST, dias 6–18)

**Steps:**

1. MFA resistente a phishing onde já houver (chave de hardware ou equivalente) para: break-glass, admin de nuvem, admin de IdP, admin de Git. Se não houver chave, TOTP é o mínimo desta onda, com issue para hardware no Stage 2 para esse grupo pequeno.
2. MFA obrigatório, sem exceção de “usuário antigo”, para: VPN, Git, console de nuvem, acesso administrativo a banco, painel administrativo do core, e qualquer acesso administrativo a ambiente de PIX/STR se a instituição participa e a norma exigir.
3. Desligar MFA “opcional”. Reportar no dia 18: total de contas no escopo, quantas com MFA, quantas bloqueadas por não ter.
4. Serviço de emergência sem MFA não existe. Break-glass também usa MFA ou cofre com controle dual.

**Evidence:** política de 1 página + export do IdP (números, não dump de usuário com dado desnecessário) + print da regra condicional.
**DoD:** 100% das contas administrativas do escopo com MFA ou desativadas. Percentual menor não passa no Gate; vai a Exception e o recomendado ao Board é não aceitar.

### Task 3.1.1.3 — Joiner, mover, leaver (MUST, dias 16–28)

**Steps:**

1. Procedimento único, não um por sistema. Gatilho de entrada: RH ou gestor abre ticket `JML-IN` com papel da matriz, não com “acesso igual ao fulano” sem revisão. IAM concede o papel. Gestor confirma em 2 dias úteis.
2. Gatilho de movimento: mudança de área zera acessos privilegiados e refaz o pedido. Não herda admin.
3. Gatilho de saída: RH notifica no mesmo dia. IAM revoga IdP (o que derruba SSO) em até 4 horas úteis após o aviso, e no mesmo dia confere acessos locais que SSO não cobre (banco, chave de nuvem antiga, VPN separada).
4. Ensaio: escolher um acesso de teste ou um desligamento real do período e arquivar horário do aviso × horário da revogação.
5. Terceiro com acesso segue o mesmo trilho. Fim de contrato = leaver.

**Evidence:** procedimento assinado CISO + RH; 1 caso com timestamps.
**DoD:** relógio de 4 horas escrito e um caso dentro do relógio, ou não conformidade aberta com causa e correção datada — o Gate aceita um caso falho **somente** se a correção já estiver feita e um segundo caso tiver passado.

### Task 3.1.1.4 — Recertification (MUST, desenho dias 20–25, execução dias 26–40)

**Steps:**

1. Escopo da primeira campanha: somente privilegiados de produção e maintainers de Git. Não a empresa inteira. Campanha grande demais não termina e não serve de evidência.
2. Cada gestor recebe a lista dos seus e responde `maintain` ou `revoke` por pessoa, com data. Silêncio no dia 35 = IAM revoga o privilegiado (não o acesso básico, se houver separação) e registra.
3. IAM executa as revogações em 5 dias úteis e arquiva o antes/depois.
4. Campanha seguinte: trimestral. Colocar no calendário do CISO as quatro datas do ano.

**Evidence:** `/evidence/CGDS/01-stage-1/iam/recert-YYYYMM/`
**DoD:** 100% dos privilegiados de produção com decisão de gestor ou revogados por silêncio; nenhuma decisão dada pelo próprio titular.

### Task 3.1.1.5 — Privileged access log (SHOULD completar, MUST ligar a fonte)

**Steps:**

1. Garantir que admin de nuvem, IdP, Git e banco privilegiado geram log de quem fez o quê, com relógio sincronizado.
2. Destino: o SIEM, se existir. Se não existir, bucket ou índice com retenção, acesso só de leitura para segurança, e imutabilidade (retenção travada / WORM) pelo prazo definido pelo Compliance. Não deixar só no disco do servidor.
3. Detecção de anomalia fina (horário, impossível travel) é Stage 2 se não houver SOC. No Stage 1 o MUST é o log existir e não ser apagável pelo administrado.

**DoD:** uma consulta demonstrando as ações do teste de SoD e do ensaio de break-glass aparecem na trilha.

---

## WP-1.4 Evidence starter and crosswalk v0.1 — COBIT MEA03

**A:** Compliance Lead. **R:** Compliance, com PM. **C:** todas as equipes que produzem evidência.

### Task (dias 2–20) — MUST

1. Criar a árvore `/evidence/CGDS/` da CGDS-IDX-000.
2. Abrir CGDS-REG-042 e preencher a coluna “Stage 1 status” só das linhas que esta onda toca. Onde o controle ainda não existe, escrever `not in place`, não deixar em branco e não escrever `compliant`.
3. Uma página “como achar evidência”: ID do controle → pasta. Isso é o que o auditor pede. Não é o dashboard.

**DoD:** árvore criada; crosswalk v0.1 com status honesto; dono da pasta definido (Compliance).

---

## WP-1.5 Threat-model pilot (SHOULD, dias 36–45)

Não é o padrão ainda (o padrão é CGDS-STD-040, vigente no dia 46).

**A:** Head of Architecture. **R:** um arquiteto + um AppSec. **C:** PO.

**Steps:** escolher um fluxo **não** crítico (evitar estrear em PIX em produção na última sexta do stage). Aplicar o template do STD-040 inteiro. Medir quanto tempo levou. Ajustar o template com uma lista de “o que travou”. Levar o número ao Gate como fato, não como desculpa para adiar a obrigatoriedade.

**DoD:** 1 threat model completo arquivado em `/evidence/CGDS/threat-models/PILOT-001/`.

---

## Exit criteria — Stage Gate 1

O PM apresenta, e o Board só marca Go se **todos** os MUST abaixo tiverem caminho de evidência aberto na sessão (não “vai ficar pronto amanhã”):

1. Brief, ToR, RACI e nomeações assinados.
2. Branch protection com teste negativo nos Tier 1.
3. SAST bloqueante e secret scanning com canary.
4. SoD: desenvolvedor sem write em produção, teste negativo.
5. GMUD de três classes e um piloto normal completo.
6. RBAC das ações perigosas, MFA admin em 100%, JML com um caso, recertificação de privilegiados executada.
7. Log privilegiado retido fora do alcance de quem é logado.
8. SLSA Build L2 no CI principal dos Tier 1.
9. Crosswalk v0.1 honesto e árvore de evidências.
10. Nenhuma exceção de controle *must* vencida e abandonada.

Ata do Gate: modelo em CGDS-MIN-050, decisão `Go` / `Go with exception` / `Stop`.

## Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| Project Manager (prepared) | | | | |
| Head of Engineering | | | | |
| CISO | | | | |
| Compliance Lead | | | | |
| CAB Chair | | | | |
| Executive (approved) | | | | |
