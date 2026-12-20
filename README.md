<p align="center">
  <img src="assets/logo.png" width="120" alt="Discord Sniper 45s logo">
</p>

<h1 align="center">Discord Sniper 45s</h1>

<p align="center">
  Find available Discord usernames — random, by pattern, from real words or from your own list.<br>
  <b>by 45s</b> · <a href="https://www.roblox.com/users/10941553896/profile">@desnorte</a>
</p>

<p align="center">
  <a href="https://github.com/marcorpkz/Discord-User-Sniper/releases/latest"><b>⬇ Download for Windows</b></a>
  &nbsp;·&nbsp;
  <a href="TUTORIAL.md">📖 Tutorial (PT-BR)</a>
  &nbsp;·&nbsp;
  <a href="#português">🇧🇷 Português</a>
</p>

![Discord Sniper 45s dashboard](docs/screenshot-dashboard.png)

## Features

- **Random Mode:** Usernames from 2 to 32 characters, using letters, numbers, or either with a `_` or `.`. Optional **pronounceable** names (`kavo`, `ribu`). Never checks the same name twice.
- **Pattern Mode:** Build names from a pattern — `?` any letter, `#` any number, `*` letter or number, `C` consonant, `V` vowel; anything else stays as typed (`CVCV`, `x?x?`, `CVCV##`, `x.CVC`).
- **Words Mode:** Real words in English, Portuguese or both, with a length range and variations: just the word, word + numbers, `word_1`, `word.1`, or two words together (`abcxyz`, `abc_xyz`, `abc.xyz`).
- **TXT Mode:** Check your own list (one name per line). Duplicates and names that break Discord's rules are skipped automatically.
- **Notifications:** Windows notification and sound when a name is found, plus optional **Discord webhook** messages.
- **Live dashboard:** Live feed of every check (available, taken, blocked with Discord's reason, rate limits), stats and progress.
- **Installer & auto-update:** optional installer with a Desktop + Start Menu shortcut and an uninstaller; the app updates itself in one click when a new version is released.
- **Settings:** English or Portuguese, delay between checks, sound, notifications and update check — all saved in `config.json`.
- **Results** are saved automatically to `validos.txt`.

![Words mode](docs/screenshot-palavras.png)

## Download

Grab either file from the **[latest release](https://github.com/marcorpkz/Discord-User-Sniper/releases/latest)**:

- **`Discord Sniper 45s Setup.exe`** (recommended) — installer that creates the program folder, a Desktop and Start Menu shortcut, and an uninstaller (it shows up in *Add/remove programs*). Installs per-user, no admin needed.
- **`Discord Sniper 45s.exe`** — portable version, runs directly without installing.

Either way the app **updates itself**: when a new version is out, an **Update** button appears in the header and installs it in one click, then restarts.

Step-by-step guide (in Portuguese): **[TUTORIAL.md](TUTORIAL.md)**.

> Windows Defender or SmartScreen may warn about the `.exe` because it is not code-signed — this is common for apps built with PyInstaller. The full source code is in this repository, so you can also run it with Python (below).

## Run from source

```bash
git clone https://github.com/marcorpkz/Discord-User-Sniper.git
cd Discord-User-Sniper
pip install -r requirements.txt
python sniper_dashboard.py
```

To build the `.exe` yourself: `pip install pyinstaller`, then run `build.bat`. The file is created in `dist/`.

## How it works

The app uses the same public check that Discord's sign-up page uses to tell whether a username is taken. **No account, login or token is needed — and the app never asks for one.** It only **checks** availability: when it finds a free name, you change your username yourself in Discord.

Discord limits these checks **a lot** — sometimes to one check every few minutes, with longer waits each time the limit is hit. The app shows a countdown while Discord asks it to wait and continues by itself. **Safe pace:** checks are 30 s apart by default. Every time Discord limits it, the app doubles the delay (1 min, 2 min… up to 10 min) and **saves it**, so it stops hitting the limit; it only speeds up a little after 10 checks in a row go through. Discord's wait is also saved, so stopping, restarting or closing the app doesn't send a check early and make the wait longer. If Discord asks for a captcha, the search pauses instead of retrying. It's meant to run in the background and notify you when it finds a name. Please use it responsibly and respect Discord's Terms of Service.

![Settings](docs/screenshot-settings.png)

## Discord username rules

- 2 to 32 characters
- Lowercase letters, numbers, `_` and `.` only
- No two dots in a row (`a..b`)
- Can't contain the word `discord`

## Word Lists

- `words/en.txt`: filtered from [dwyl/english-words](https://github.com/dwyl/english-words) (public domain / Unlicense).
- `words/pt.txt`: Portuguese word list written for this project.

## Built With

Python · [CustomTkinter](https://github.com/TomSchimansky/CustomTkinter) · Requests · Pillow

## License

[MIT](LICENSE) © 45s

---

## Português

**Discord Sniper 45s** procura usernames disponíveis no Discord — aleatórios, por padrão, a partir de palavras reais ou da sua própria lista.

**[⬇ Baixar para Windows](https://github.com/marcorpkz/Discord-User-Sniper/releases/latest)** · **[📖 Tutorial completo](TUTORIAL.md)**

- **Aleatório:** nomes de 2 a 32 caracteres, com letras, números, ou com `_` ou `.`. Opção de nomes **pronunciáveis**. Nunca checa o mesmo nome duas vezes.
- **Padrão:** monte o formato do nome — `?` letra, `#` número, `*` letra ou número, `C` consoante, `V` vogal (`CVCV`, `x?x?`, `x.CVC`).
- **Palavras:** palavras reais em inglês, português ou nas duas, com variações (`abc1`, `abc_1`, `abc.1`, `abc.xyz`...).
- **Lista TXT:** checa a sua própria lista (um nome por linha).
- **Avisos:** notificação do Windows, som e mensagem no Discord por **webhook** quando acha um nome.
- **Instalador e auto-update:** instalador opcional com atalho na área de trabalho e menu Iniciar, e desinstalador; o app se atualiza sozinho com um clique quando sai versão nova.

**Como funciona:** o app usa a mesma checagem pública da tela de cadastro do Discord. **Não precisa de conta, login nem token — e o app nunca pede.** Ele só **checa** se o nome está livre; quem troca o nome é você, no Discord.

O Discord limita **muito** essas checagens (às vezes uma a cada poucos minutos). O app mostra uma contagem regressiva enquanto espera e continua sozinho. **Ritmo seguro:** o padrão é 1 checagem a cada 30 s. A cada limite, o app dobra o intervalo (1 min, 2 min... até 10 min) e **salva**, pra não bater no limite de novo; só acelera um pouco depois de 10 checagens sem limite. A espera do Discord também fica salva: parar, reiniciar ou fechar o app não faz checagem antes da hora. Se o Discord pedir captcha, a busca pausa. A ideia é deixar rodando em segundo plano e receber o aviso quando achar um nome.
