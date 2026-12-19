<p align="center">
  <img src="assets/logo.png" width="96" alt="Discord Sniper 45s logo">
</p>

<h1 align="center">Tutorial — Discord Sniper 45s</h1>

<p align="center">
  Guia completo para achar usernames livres no Discord.<br>
  <b>by 45s</b> · <a href="https://www.roblox.com/users/10941553896/profile">@desnorte</a>
</p>

---

## Sumário

1. [Baixar e abrir](#1-baixar-e-abrir)
2. [Conhecendo a tela](#2-conhecendo-a-tela)
3. [Modo Aleatório](#3-modo-aleatório)
4. [Modo Padrão](#4-modo-padrão)
5. [Modo Palavras](#5-modo-palavras)
6. [Modo Lista TXT](#6-modo-lista-txt)
7. [Iniciar, pausar e parar](#7-iniciar-pausar-e-parar)
8. [Entendendo os resultados](#8-entendendo-os-resultados)
9. [O limite do Discord](#9-o-limite-do-discord)
10. [Configurações e avisos](#10-configurações-e-avisos)
11. [Pegando o username no Discord](#11-pegando-o-username-no-discord)
12. [Dúvidas comuns](#12-dúvidas-comuns)

---

## 1. Baixar e abrir

1. Entre em [Releases](https://github.com/marcorpkz/Discord-User-Sniper/releases/latest).
2. Em **Assets**, baixe o arquivo `Discord Sniper 45s.exe`.
3. Coloque o `.exe` numa pasta só dele (ex.: `Documentos\Discord Sniper`). O app cria os arquivos `validos.txt` e `config.json` na mesma pasta.
4. Dê dois cliques para abrir. Não precisa instalar nada.

> **O Windows mostrou "O Windows protegeu o computador"?**
> Isso acontece porque o `.exe` não tem assinatura digital — ela é paga, então é comum em apps pequenos.
> Clique em **Mais informações** → **Executar assim mesmo**. O código completo está aberto neste repositório.

## 2. Conhecendo a tela

![Painel](docs/screenshot-dashboard.png)

- **Barra da esquerda:** escolhe de onde vêm os nomes (**Aleatório**, **Padrão**, **Palavras** ou **Lista TXT**) e os botões **Iniciar**, **Pausar** e **Parar**.
- **Cartões de cima:** quantos nomes livres você já tem, quantos foram checados, quantos estão em uso e quantos deram erro ou limite.
- **Alvo atual:** o nome sendo checado agora, a velocidade e o tempo da busca.
- **Feed ao vivo:** cada checagem, com o resultado.
- **Capturas:** os nomes livres encontrados. Dois cliques copiam o nome.

## 3. Modo Aleatório

- **Tamanho:** de 2 a 32 caracteres.
- **Caracteres:** só letras, só números, letras + números, ou qualquer um deles com um `_` ou `.` no meio.
- **Nomes pronunciáveis:** alterna consoante e vogal (`kavo`, `ribu`, `owupax`). São os mais bonitos e os mais fáceis de achar livres com 5 ou 6 letras.
- A **prévia** mostra um exemplo do que vai ser testado.

> Dica: nomes de 2 a 4 letras já estão praticamente todos em uso. Comece com **5 ou 6 letras pronunciáveis**.

## 4. Modo Padrão

Você monta o formato do nome com símbolos:

| Símbolo | Vira |
|---|---|
| `?` | qualquer letra |
| `#` | qualquer número |
| `*` | letra ou número |
| `C` | consoante |
| `V` | vogal |
| outro | fica como está |

Exemplos: `CVCV` → `kavo` · `x?x?` → `xaxe` · `CVCV##` → `rubi42` · `x.CVC` → `x.bol`

O app mostra quantos nomes o padrão pode gerar. Não vale usar `..` (dois pontos seguidos) nem a palavra `discord`.

## 5. Modo Palavras

![Modo palavras](docs/screenshot-palavras.png)

- **Lista de palavras:** inglês, português ou as duas.
- **Tamanho:** mínimo e máximo do nome final.
- **Variação:**
  - `abc` só a palavra · `abc1`, `abc12`, `abc123` palavra + números
  - `abc_1`, `abc.1` palavra + `_` ou `.` + número
  - `abcxyz`, `abc_xyz`, `abc.xyz` duas palavras juntas

## 6. Modo Lista TXT

1. Crie um arquivo `.txt` com **um nome por linha**.
2. Clique em **Escolher arquivo .TXT**.
3. O app tira os duplicados, passa tudo para minúsculo e pula nomes fora das regras do Discord:
   - de 2 a 32 caracteres
   - só letras, números, `_` e `.`
   - sem dois pontos seguidos (`a..b`)
   - sem a palavra `discord`
4. Clique em **Checar lista**. Os nomes são testados na ordem do arquivo.

## 7. Iniciar, pausar e parar

- **Iniciar busca:** começa a checar. As opções da esquerda ficam travadas enquanto roda.
- **Pausar / Continuar:** para um pouco sem perder nada.
- **Parar:** encerra a busca. As capturas continuam salvas.

## 8. Entendendo os resultados

| No feed | Significa |
|---|---|
| **LIVRE** | Ninguém usa esse nome. Ele vai para as Capturas e para o `validos.txt`. |
| **EM USO** | Alguém já tem esse nome. |
| **BLOQUEADO** | O Discord recusou o nome por uma regra (o motivo aparece ao lado). |
| **RATE LIMIT** | O Discord pediu para esperar (veja a próxima seção). |
| **CAPTCHA** | O Discord pediu captcha e a busca foi pausada. |
| **ERRO** | Falha de internet ou resposta estranha. O app segue para o próximo. |

Os nomes livres ficam salvos no `validos.txt`, na pasta do app. **Abrir arquivo** abre ele direto.

## 9. O limite do Discord

O Discord limita **muito** quantas checagens dá para fazer sem conta. Às vezes libera só uma checagem a cada poucos minutos, e cada limite seguido faz ele pedir uma espera maior (de segundos até mais de 30 minutos).

- Quando o Discord pede para esperar, o **Alvo atual** mostra uma contagem regressiva (ex.: **⏳ 18:51**) e o app **continua sozinho** quando ela acaba.
- **Ritmo seguro:** o padrão é 1 checagem a cada 30 segundos. A cada limite, o app dobra o intervalo (1 min, 2 min... até 10 min) e **salva esse ritmo**, então nas próximas buscas ele já começa devagar e não bate no limite de novo. Depois de 10 checagens seguidas sem limite, ele acelera só um pouco e testa. Assim o Discord não aumenta o castigo.
- Se o Discord pedir **captcha**, a busca pausa sozinha. Espere uns minutos e clique em **Continuar**.
- A espera que o Discord pediu fica salva. Se você parar, iniciar de novo ou até fechar o app, ele continua a contagem e **não faz nenhuma checagem antes da hora**.

> Por isso o Discord Sniper é lento: ele foi feito para **deixar rodando em segundo plano** e avisar (notificação, som ou webhook) quando achar um nome. Como as checagens são poucas, faça cada uma valer: **5 ou 6 letras pronunciáveis** ou uma **lista TXT** só com nomes que você quer. Nomes de 2 a 4 letras quase sempre estão em uso.

> O app **nunca** pede login nem token do Discord. Programas que pedem o token da sua conta para "pegar o nome sozinho" podem fazer o Discord banir a conta.

## 10. Configurações e avisos

![Configurações](docs/screenshot-settings.png)

- **Idioma:** português ou inglês (reinicia o app).
- **Intervalo entre checagens:** de 1 a 120 segundos (padrão 30). É a velocidade mais rápida que o app usa; quando o Discord limita, ele usa um intervalo maior sozinho.
- **Som** e **notificação do Windows** quando achar um nome.
- **Procurar nova versão** ao abrir o app.
- **Webhook do Discord:** recebe uma mensagem no seu servidor sempre que achar um nome.
  1. No seu servidor: **Configurações do canal → Integrações → Webhooks → Novo webhook**.
  2. Clique em **Copiar URL do webhook** e cole no app.
  3. **Enviar teste** confirma se está funcionando. Depois clique em **Salvar**.

## 11. Pegando o username no Discord

Achou um nome livre? Pegue rápido, antes de outra pessoa:

1. No Discord, clique na engrenagem (**Configurações de usuário**).
2. Em **Minha conta**, clique em **Editar** ao lado de **Nome de usuário**.
3. Digite o nome, confirme com a sua senha e salve.

> O Discord limita quantas vezes você pode trocar de nome em pouco tempo. Se ele pedir para esperar, tente de novo mais tarde.

## 12. Dúvidas comuns

**O app pega o nome sozinho?**
Não. Ele só checa e avisa. Quem troca o nome é você, no Discord.

**Por que tão devagar?**
Por causa do limite do Discord (seção 9). Ir mais rápido só faz ele bloquear por mais tempo. O app ajusta a velocidade sozinho.

**Dá para usar proxy ou token para ir mais rápido?**
Não. Token de conta é self-bot e pode dar ban; proxy para fugir do limite é burlar a proteção do Discord. O app não faz nenhum dos dois.

**Um nome apareceu como livre, mas o Discord não deixou usar.**
Alguém pode ter pegado antes de você, ou o nome caiu em alguma regra extra do Discord na hora da troca.

**Preciso deixar o app aberto?**
Sim, ele só checa enquanto está aberto. Pode minimizar.
