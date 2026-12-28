# CGDS-RSK-043 — Supply-Chain Risk Analysis

| Field | Value |
|---|---|
| Document ID | CGDS-RSK-043 |
| International title | Supply-Chain Risk Analysis — Core Build and Dependencies |
| Programme | CGDS — Core Governance & Delivery System |
| Version | 1.0 Draft for Approval |
| Owner (Accountable) | CISO |
| Author (Responsible) | AppSec |
| Consulted | Head of Engineering, CAB Chair |
| Method | Registro qualitativo. Não é ISO 27005 completo e não substitui o threat model de aplicação (CGDS-STD-040). |
| When | Abrir no dia 46. Todo risco Alto está tratado pelo controle citado ou aceito em Form C até o dia 74. |

## 1. Scope and non-scope

**In:** o caminho pelo qual código de terceiro, imagem de base, action de CI e toolchain entram no artefato que vai a produção do core, e o caminho pelo qual esse artefato é assinado e promovido.

**Out:** risco de fraude de usuário final, risco de crédito, risco de fornecedor de facility, contrato macro de nuvem (APO10) salvo a identidade do builder. Esses têm dono fora deste registro. Se não tiverem, o CISO abre issue; não infla esta análise.

Escala usada de propósito, para não fingir precisão numérica:

| Level | Meaning in this register |
|---|---|
| Alto | Pode alterar artefato de Tier 1 ou roubar a identidade que assina, sem outro controle compensando |
| Médio | Exige condição a mais (acesso já privilegiado, ou janela curta) ou o dano é de disponibilidade do build, não de integridade do saldo |
| Baixo | Incômodo operacional com trilha |

Residual é o que sobra **depois** do controle da coluna Treatment, se o controle estiver em operação. Enquanto o controle não existe, o residual vigente é o inerente, e o Gate 2 não finge o contrário.

## 2. Risk register

| ID | Scenario | Inherent | Treatment (the control that must exist) | Residual when treatment is in place | Owner |
|---|---|---|---|---|---|
| SC-01 | Dependency confusion ou typosquat: o CI resolve pacote interno pelo registro público, ou um nome parecido | Alto | Proxy interno obrigatório; lockfile; CI sem rota de saída para o registro público (RUN-044 parte B) | Baixo | Head of Engineering |
| SC-02 | Maintainer upstream comprometido publica versão nova maliciosa já no lockfile depois de um bump | Alto | SCA bloqueante; bump de lib em fluxo de valor declarado na RFC; proxy pode segurar promoção da versão até o SCA passar | Médio | AppSec |
| SC-03 | Tag móvel (`latest`, `v1`) aponta para outro conteúdo entre HML e Prod | Alto | Digest pinado de imagem e de action; promoção do mesmo digest (WP-020) | Baixo | DevOps |
| SC-04 | PR malicioso altera o workflow para roubar segredo e emitir artefato “válido” | Alto | CODEOWNERS de plataforma no workflow; feature team não é admin do CI; permissão mínima do token; L3 (RUN-044 parte A e C) | Médio | Head of Engineering |
| SC-05 | Chave estática de nuvem ou token de CI vaza e publica artefato fora do builder | Alto | OIDC no lugar de chave estática; secret scanning já no Stage 1; chave de assinatura no KMS, não no repositório | Médio | CISO + DevOps |
| SC-06 | Build feito no notebook é o que sobe | Alto | Deploy só aceita digest com attestation da identidade do CI (RUN-044 parte C). Teste negativo | Baixo | DevOps |
| SC-07 | Imagem de base com backdoor ou CVE crítica | Alto | Base pinada por digest, mínima, no proxy; scan da imagem no mesmo pipeline, crítico bloqueia | Médio | DevOps |
| SC-08 | SBOM de um build é exibido como se fosse o do digest que está em produção | Alto | CycloneDX assinado pela chave do builder, `serialNumber` dentro da proveniência, hash do componente igual ao digest, recusa testada em N5, N6 e N9 (CGDS-TST-045) | Baixo | AppSec |
| SC-09 | Equipe declara L3 porque assinou no laptop com cosign | Alto | Verificação confia só na identidade do KMS/CI. Assinatura de desenvolvedor não satisfaz a policy | Baixo | AppSec |
| SC-10 | CA pública (Fulcio) ou issuer OIDC frouxo faz o deploy aceitar attestation de outro repositório | Alto | Fulcio não é padrão. Se um dia houver Form C, o subject tem de ser repositório+workflow+ref, não “qualquer job da org” | Baixo, se o padrão KMS for mantido | CISO |
| SC-11 | Build resolve “a versão mais nova” na hora, sem lockfile | Alto | Lockfile obrigatório; comando de CI falha se a resolução flutuar (STD-041 seção 5) | Baixo | DevOps |
| SC-12 | Log de build imprime token porque o comando foi verbose | Médio | `permissions` mínimas; máscara de segredo da plataforma; proibido `set -x` em volta de segredo. Amostra de log revista uma vez no piloto | Baixo | DevOps |
| SC-13 | Gradle wrapper, action ou instalador baixa binário não pinado durante o job | Alto | Pin por digest; wrapper commitado e verificado; proxy para esses downloads também, ou o download é proibido | Médio | DevOps |
| SC-14 | Protestware ou sabotagem em transitiva (código que apaga ambiente se achar certo hostname) | Médio | SCA não pega tudo. Proxy + revisão humana no bump que toca cálculo de valor. Não há controle técnico completo; o residual médio é honesto | Médio | AppSec |
| SC-15 | Registro público fora do ar impede deploy de correção P1 | Médio | Proxy com cache do que já foi aprovado. Emergência usa o que está em cache, não “libera a internet” | Baixo | DevOps |
| SC-16 | A própria plataforma de CI (SaaS) é o atacante ou sofre admin takeover | Médio | Aceite de plataforma, não eliminação. Admin do tenant no grupo recertificado; log de admin exportado; sem isso o risco fica Alto e não pode ser dado como aceito | Médio apenas com o aceite abaixo | CISO |

## 3. Platform risk acceptance (default text — Form C still required)

SC-16 não se mitiga com SLSA. SLSA assume que a plataforma de build é distinta do desenvolvedor, não que ela é incorruptível. Texto padrão, o CISO cola no Form C se concordar com o residual médio:

> Aceito que o CI SaaS nomeado `{plataforma}` pode, em tese, emitir um build que o controle L3 considera legítimo, porque a identidade do builder vive nessa plataforma. Compensação: administradores do tenant são nominais, com MFA, recertificados com os demais privilegiados, e a trilha de admin é retida fora do alcance deles. Revisão deste aceite: a cada 12 meses, ou na semana seguinte a um incidente público dessa plataforma que envolva roubo de identidade de build. Não aceito, por este texto, build em notebook nem Fulcio público.

Se o CISO não assinar, SC-16 permanece Alto e o Stage Gate 2 registra isso em aberto. Não se rebaixa no slide.

## 4. How AppSec runs this analysis (so it is not a workshop without end)

Dia 46, 2 horas, não mais:

1. Confirmar a plataforma de CI real e escrever o nome na linha SC-16.
2. Para cada risco, marcar `treatment not in place` ou `in place` com link de evidência. Proibido deixar em branco.
3. Alto + `not in place` vira card no sprint 2, dono da coluna Owner. Não vira “observação”.
4. Médio que o time queira adiar (SC-14 é o candidato) precisa de uma linha: o que não será feito e por quê. SC-14 **não** sobe para Form C de “aceito para sempre”; o tratamento parcial (proxy + revisão de bump) é o controle, e o residual médio fica explícito.
5. Revisão no dia 74: qualquer Alto ainda `not in place` e sem Form C impede o item de supply chain do Gate 2, mesmo que o restante da sprint esteja verde.

## 5. VEX (should, not must)

Se o SCA bloquear mais de dez exceções vivas, AppSec pode adotar VEX (Vulnerability Exploitability eXchange) para marcar “não explorável neste binário”. Enquanto isso não existe, vale a regra do WP-020: crítica bloqueia; alta bloqueia se a correção existe há mais de 7 dias; o resto é débito com dono. Não criar VEX no meio do incêndio do primeiro bloqueio.

## 6. Link to application threat modelling

Supply chain comprometida é, no STRIDE do serviço, tampering do artefato e elevation via pipeline. O TM de cada demanda **não** repete este registro. A RFC aponta `CGDS-RSK-043` e segue. Repetir SC-01 dentro de todo TM é desperdício e faz o time copiar texto em vez de olhar o fluxo de saldo.

## 7. Approval block

| Role | Name | Decision | Date | Signature |
|---|---|---|---|---|
| AppSec (prepared) | | | | |
| Head of Engineering (treatments SC-01, 03, 04, 06, 07, 11, 13, 15) | | | | |
| CISO (owner; SC-16 acceptance if signed) | | | | |
| Executive (informed; signs only if a Form C asks the Board) | | | | |
