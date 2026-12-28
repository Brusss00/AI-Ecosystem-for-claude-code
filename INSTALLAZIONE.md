# Installazione: da un computer vuoto agli agenti con la memoria

Vale per **Windows, macOS e Linux** e parte da un computer senza nulla di installato. Alla fine avrai gli agenti in Claude Code, il comando `eco` per avviarli e Basic Memory per ricordare le decisioni tra una sessione e l'altra.

**Come leggerla**

- Segui i passi in ordine. Ogni passo ha un comando, un controllo e, se qualcosa non va, un'alternativa.
- I comandi si incollano nel terminale, uno alla volta, premendo Invio dopo ognuno: **PowerShell** su Windows (non serve aprirlo come amministratore), **Terminale** su macOS e Linux.
- Dove il comando cambia trovi scritto il sistema. Se non c'è scritto nulla, vale per tutti.
- Le parti tra `< >` vanno sostituite, segni compresi.
- "Apri un terminale nuovo" significa chiudere il terminale e riaprirlo: i programmi appena installati si vedono solo dopo.

| Passo | Cosa installi | Serve? |
|---|---|---|
| 1 | Il terminale (c'è già) | Sì |
| 2 | Claude Code | Sì |
| 3 | Git | Consigliato |
| 4 | Python | Sì, per `eco` |
| 5-6 | La libreria e il comando `eco` | Sì |
| 7 | Primo avvio | Sì |
| 8-9 | Basic Memory e le tue istruzioni personali | Consigliato |
| 10 | Context7 | Facoltativo, consigliato: lo usano 5 agenti |
| 11 | Controllo finale | Sì |

Vuoi solo gli agenti dentro Claude Code, senza `eco` e senza Python? Fai i passi 1, 2 e 3, poi vai a [Marketplace](#in-alternativa-gli-agenti-sempre-installati).

**Prima di iniziare ti servono:**

- Windows 10 (versione 1809) o successivo a 64 bit, macOS 13 o successivo, oppure una delle principali distribuzioni Linux ([requisiti ufficiali](https://code.claude.com/docs/it/setup));
- una connessione a Internet;
- un account Claude con un piano che include Claude Code: Pro, Max, Ultra, Team o Enterprise, oppure un account Console a consumo. Il piano gratuito non basta ([prezzi](https://claude.com/pricing));
- se la libreria è in un repository privato, un account GitHub invitato a vederla.

---

## 1. Apri il terminale

**macOS:** premi Cmd+Spazio, scrivi `Terminale` e premi Invio. **Linux:** apri l'applicazione Terminale. Poi vai al passo 2.

**Windows:** premi il tasto **Windows**, scrivi `PowerShell` e apri **Windows PowerShell** (non la voce con "x86"). La riga deve cominciare con `PS`, per esempio `PS C:\Users\nome>`.

Controlla se hai `winget`, il programma di Windows che installa altri programmi:

```powershell
winget --version
```

**Se non funziona:** apri il Microsoft Store, cerca "Programma di installazione app" (App Installer) e aggiornalo. Se non puoi, usa le alternative senza `winget` indicate nei passi.

La prima volta `winget` può chiederti di accettare le condizioni d'uso: leggile e rispondi.

## 2. Claude Code

**Windows:**

```powershell
irm https://claude.ai/install.ps1 | iex
```

**macOS e Linux:**

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Apri un terminale nuovo e controlla:

```
claude --version
```

Poi avvia Claude Code e accedi con il tuo account. Si apre il browser:

```
claude
```

Quando l'accesso è riuscito scrivi `/exit` per uscire. Per cambiare account usa `/logout`. Dettagli: [autenticazione](https://code.claude.com/docs/it/authentication).

**Se non funziona:**

| Problema | Soluzione |
|---|---|
| `irm` non è riconosciuto | Sei nel Prompt dei comandi, non in PowerShell: torna al passo 1 |
| Errore su `TLS` o "canale sicuro" | Incolla `[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12`, poi ripeti l'installazione nella stessa finestra |
| L'installazione non parte, su Windows | Usa `winget install Anthropic.ClaudeCode`. In questo caso Claude Code non si aggiorna da solo: ogni tanto lancia `winget upgrade Anthropic.ClaudeCode` |
| `claude` non è riconosciuto, anche in un terminale nuovo | Vedi [Aggiungere una cartella al PATH](#aggiungere-una-cartella-al-path) con la cartella `.local/bin` del tuo utente |
| Il browser non si apre | Premi `c` per copiare l'indirizzo e incollalo nel browser |

## 3. Git

Serve per scaricare la libreria e aggiornarla con un comando.

**Windows:**

```powershell
winget install --id Git.Git -e --source winget
```

**macOS** (si apre una finestra: conferma l'installazione degli strumenti da riga di comando):

```bash
xcode-select --install
```

**Linux** (Ubuntu e Debian; altrove usa il gestore di pacchetti del tuo sistema):

```bash
sudo apt install git
```

Apri un terminale nuovo e controlla:

```
git --version
```

**Se non funziona:** scarica il programma da [git-scm.com](https://git-scm.com/downloads) e installalo lasciando le scelte proposte. Puoi anche farne a meno: al passo 5 c'è il download in ZIP.

## 4. Python

Serve al comando `eco`: va bene la versione 3.9 o una successiva.

**macOS:** scarica l'installatore da [python.org](https://www.python.org/downloads/). **Linux:** di solito c'è già; se manca, installa `python3` con il gestore di pacchetti. Su entrambi controlla così, poi vai al passo 5:

```bash
python3 --version
```

**Windows:** il metodo consigliato da Python è il suo gestore di installazione:

```powershell
winget install 9NQ7512CXL7T -e --accept-package-agreements
```

Apri un terminale nuovo e installa Python:

```powershell
py install default
```

Controlla:

```powershell
python --version
```

**Se non funziona:**

| Problema | Soluzione |
|---|---|
| Il primo comando dà errore | Installa la versione classica: `winget install --id Python.Python.3.14 -e --source winget` |
| `winget` non c'è | Scarica Python da [python.org](https://www.python.org/downloads/windows/). Se l'installatore mostra "Add python.exe to PATH", spuntala |
| `python` apre il Microsoft Store | Cerca "Gestisci alias di esecuzione app" nel menu Start. Con il gestore di Python, la voce `python.exe` deve essere "Python (default)". Con la versione classica, disattiva le voci `python.exe` e `python3.exe` del "Programma di installazione app" |
| `python` non va, ma `py --version` sì | Va bene lo stesso: al posto di `python` scrivi `py` |

## 5. Scarica la libreria

Scegli dove tenerla. Qui si usa la tua cartella utente:

```
cd $HOME
```

Al posto di `<proprietario>` scrivi il nome che vedi nell'indirizzo della pagina GitHub del progetto, subito dopo `github.com/`:

```
git clone https://github.com/<proprietario>/AI-Ecosystem-for-claude-code.git
```

Se il repository è privato, su Windows si apre una finestra per accedere a GitHub: usa l'account invitato. Su macOS e Linux installa prima [GitHub CLI](https://cli.github.com) e accedi con `gh auth login`.

```
cd AI-Ecosystem-for-claude-code
```

**Se non funziona:**

| Problema | Soluzione |
|---|---|
| "Repository not found" | L'indirizzo è sbagliato, oppure il tuo account GitHub non è stato invitato al repository privato |
| Git usa l'account GitHub sbagliato, su Windows | Apri "Gestione credenziali" dal menu Start, poi "Credenziali Windows", elimina `git:https://github.com` e ripeti il comando |
| Non hai Git | Nella pagina GitHub premi **Code**, poi **Download ZIP**. Estrai la cartella e apri il terminale al suo interno. Su Windows: in Esplora file scrivi `powershell` nella barra dell'indirizzo e premi Invio |

## 6. Attiva il comando `eco`

`eco` è il comando della libreria. Questo passo permette di usarlo da qualsiasi cartella. Lancialo **una volta sola, dalla cartella della libreria**:

**Windows:**

```powershell
[Environment]::SetEnvironmentVariable('Path', [Environment]::GetEnvironmentVariable('Path', 'User') + ";$PWD\strumenti", 'User')
```

**macOS:**

```bash
echo "export PATH=\"\$PATH:$PWD/strumenti\"" >> ~/.zshrc
```

**Linux:**

```bash
echo "export PATH=\"\$PATH:$PWD/strumenti\"" >> ~/.bashrc
```

Apri un terminale nuovo e controlla. È gratis e non usa Claude:

```
eco verifica
```

Deve rispondere "Tutto a posto".

**Se non funziona:** torna nella cartella della libreria e usa uno di questi, che fanno la stessa cosa senza il passo 6.

Windows:

```powershell
.\strumenti\eco.cmd verifica
```

```powershell
py strumenti\eco.py verifica
```

macOS e Linux:

```bash
sh strumenti/eco verifica
```

| Problema | Soluzione |
|---|---|
| "serve Python 3.9 o successivo" | Torna al passo 4, poi apri un terminale nuovo |
| "Claude Code non trovato" | Apri un terminale nuovo e prova `claude --version`. Se non risponde, torna al passo 2 |

Se sposti la cartella della libreria, ripeti il passo 6.

## 7. Primo avvio

Crea una cartella per il tuo progetto ed entraci. Gli agenti lavorano nella cartella in cui ti trovi:

```
mkdir "$HOME/progetto-di-prova"
```

```
cd "$HOME/progetto-di-prova"
```

Avvia il direttore di progetto:

```
eco chat project-director
```

`eco` mostra che cosa sta per aprire e chiede conferma: scrivi `s` e premi Invio. Se Claude Code chiede se ti fidi della cartella, conferma solo se è la tua.

Scrivi che cosa vuoi, con parole tue. Per esempio:

> Voglio una pagina web per un corso di ceramica, con orari, prezzi e contatti.

Il direttore fa qualche domanda, propone un piano e aspetta il tuo sì prima di far lavorare gli altri agenti. Per uscire scrivi `/exit`.

Da qui gli agenti funzionano già. I passi 8 e 9 aggiungono la memoria.

## 8. Basic Memory: la memoria tra le sessioni

Basic Memory salva le note come normali file di testo in una cartella del tuo PC. La usa `project-director`, che poi passa agli altri agenti il contesto che serve.

**8.1 Installa `uv`**, il programma che installa Basic Memory.

**Windows:**

```powershell
winget install --id astral-sh.uv -e --source winget
```

Alternativa senza `winget`:

```powershell
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

**macOS e Linux:**

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

**8.2 Installa Basic Memory.** Apri un terminale nuovo:

```
uv tool install --python 3.13 basic-memory
```

`--python 3.13` è importante: `uv` scarica quella versione solo per Basic Memory, senza toccare il Python del passo 4. Senza, con un Python molto recente può installare una versione vecchia di Basic Memory, che non ha gli strumenti usati dagli agenti. L'installazione occupa circa 300 MB e può richiedere qualche minuto.

```
uv tool update-shell
```

Apri un terminale nuovo e controlla:

```
basic-memory --version
```

Il numero deve essere **1.1.0 o successivo**, la versione con cui è stata provata la guida.

**8.3 Crea il progetto `note`** e rendilo quello predefinito. La cartella viene creata da sola:

```
basic-memory project add note "$HOME/note-ai" --default
```

Puoi scegliere un'altra cartella, ma lascia il nome `note`: è quello che useranno le tue istruzioni al passo 9. Controlla:

```
basic-memory config get default_project
```

Deve rispondere `default_project = note`.

**8.4 Collega Basic Memory a Claude Code.** Il nome `basic-memory` va scritto esattamente così, altrimenti gli agenti non lo trovano:

```
claude mcp add --scope user basic-memory -- basic-memory mcp
```

Controlla:

```
claude mcp get basic-memory
```

Deve comparire "User config". Se lo stato è "Not checked", apri `claude` nella cartella, conferma che ti fidi, esci e riprova.

**Se non funziona:**

| Problema | Soluzione |
|---|---|
| `uv` o `basic-memory` non è riconosciuto | Apri un terminale nuovo. Se non basta, vedi [Aggiungere una cartella al PATH](#aggiungere-una-cartella-al-path) con la cartella `.local/bin` del tuo utente |
| La versione è più vecchia della 1.1.0 | `uv tool install --python 3.13 --reinstall --upgrade basic-memory` |
| Il progetto `note` esiste già | Rendilo predefinito: `basic-memory project default note` |
| "Failed to connect" | Rimuovi il collegamento con `claude mcp remove --scope user basic-memory`, poi aggiungilo in quest'altro modo: `claude mcp add --scope user basic-memory -- uvx --python 3.13 basic-memory mcp` |
| "already exists" | È già collegato: controlla con `claude mcp get basic-memory` |
| La prima ricerca è lenta | È normale: la prima volta scarica un piccolo modello per la ricerca, che poi funziona sul tuo PC |
| Qualcos'altro | `basic-memory doctor` elenca i problemi e i comandi per risolverli |

## 9. Le tue istruzioni personali

Claude Code legge a ogni avvio il file `CLAUDE.md` nella cartella `.claude` del tuo utente. Qui va detto quale progetto di note usare. **Non saltare questo passo:** Basic Memory crea anche un progetto vuoto di nome `main` e, senza questa indicazione, il direttore può cercare lì e non trovare nulla.

La riga essenziale è questa:

```text
Basic Memory: le note dei progetti stanno nel progetto `note`; cerca e salva lì fin dalla prima chiamata, anche se riepiloghi automatici o plugin nominano `main`, salvo mia indicazione diversa.
```

Il file [configurazione/CLAUDE-personale.esempio.md](configurazione/CLAUDE-personale.esempio.md) contiene quella riga e poche altre regole utili. Per aggiungerlo alle tue istruzioni, senza cancellare quelle che hai già, vai nella cartella della libreria:

```
cd "$HOME/AI-Ecosystem-for-claude-code"
```

Poi lancia il comando del tuo sistema **una volta sola**.

**Windows:**

```powershell
[IO.Directory]::CreateDirectory("$HOME\.claude") | Out-Null; [IO.File]::AppendAllText("$HOME\.claude\CLAUDE.md", [IO.File]::ReadAllText("$PWD\configurazione\CLAUDE-personale.esempio.md"))
```

**macOS e Linux:**

```bash
mkdir -p ~/.claude && cat configurazione/CLAUDE-personale.esempio.md >> ~/.claude/CLAUDE.md
```

Rileggi il risultato e adattalo come vuoi. Su Windows:

```powershell
notepad "$HOME\.claude\CLAUDE.md"
```

Su macOS e Linux:

```bash
nano ~/.claude/CLAUDE.md
```

**Se non funziona:** apri il file con quest'ultimo comando, incolla la riga essenziale e salva. Se il Blocco note dice che il file non esiste, rispondi Sì per crearlo.

**Prova la memoria.** Dalla cartella del tuo progetto avvia `eco chat project-director` e scrivi:

> Cerca nelle note che cosa abbiamo già deciso su questo progetto e dimmi in quale progetto di note hai cercato.

La prima volta non troverà nulla: è giusto. Controlla solo che abbia cercato in `note`. Se Claude Code chiede il permesso di usare gli strumenti `basic-memory`, leggi la richiesta e accetta.

## 10. Context7: documentazione aggiornata per chi scrive codice

Facoltativo. Collega Claude Code a un servizio che fornisce la documentazione recente delle librerie di programmazione:

```
claude mcp add --scope user --transport http context7 https://mcp.context7.com/mcp
```

Controlla:

```
claude mcp get context7
```

Funziona anche senza account, con limiti di utilizzo più bassi. **Alternativa**, se hai [Node.js](https://nodejs.org) 22.13 o successivo: `npx ctx7 setup --claude` guida anche nell'accesso.

Lascia il nome `context7`: i 5 agenti che lo usano lo cercano con quel nome e lo consultano per primo quando serve documentazione tecnica. Senza Context7 funzionano lo stesso e usano le fonti ufficiali sul web. I dettagli sono in [configurazione/CONNETTORI.md](configurazione/CONNETTORI.md).

## 11. Controllo finale

**Windows:** dalla cartella della libreria, questo comando controlla tutto e dice a quale passo tornare. Legge soltanto, non modifica nulla:

```powershell
powershell -ExecutionPolicy Bypass -File .\configurazione\controlla-ambiente.ps1
```

`OK` va bene, `FACOLT.` è qualcosa di consigliato che non hai, `MANCA` è qualcosa di necessario.

**macOS e Linux:** lo script non c'è. Lancia questi comandi uno alla volta; se uno dà errore, torna al passo indicato:

| Comando | Passo |
|---|---|
| `claude --version` | 2 |
| `git --version` | 3 |
| `python3 --version` | 4 |
| `eco verifica` | 6 |
| `basic-memory --version` | 8 |
| `claude mcp get basic-memory` | 8 |
| `claude mcp get context7` | 10 |

---

## Uso quotidiano

Apri il terminale **nella cartella del tuo progetto**, poi:

| Voglio... | Comando |
|---|---|
| Realizzare un progetto con tutta la squadra | `eco chat project-director` |
| Fare una ricerca con fonti | `eco chat ricercatore` |
| Scrivere o correggere codice | `eco chat full-stack-developer` |
| Far controllare del codice | `eco chat revisore` |
| Curare grafica e interfacce | `eco chat art-director` |
| Migliorare un testo o un prompt | `eco chat prompt-engineer` |
| Vedere tutti gli agenti | `eco` |

Tutti i comandi sono in [COMANDI-ECO.txt](COMANDI-ECO.txt).

**Per usare bene la memoria:**

1. **All'inizio** chiedi al direttore di cercare nelle note le decisioni già prese.
2. **Durante il lavoro**, dopo una scelta importante, scrivi: "Salva questa decisione nelle note, con il motivo".
3. **Alla fine** scrivi: "Aggiorna la nota del progetto con ciò che è fatto e ciò che manca".

Solo `project-director` legge e scrive le note. Se avvii un altro agente da solo, scrivi tu nella richiesta le decisioni che deve conoscere. Altri consigli in [configurazione/CONNETTORI.md](configurazione/CONNETTORI.md).

**Permessi.** Claude Code chiede conferma prima di modificare file o eseguire comandi: leggi prima di accettare. Il file [settings.esempio.json](configurazione/settings.esempio.json) fa chiedere sempre conferma per i comandi più delicati e lascia leggere le note senza domande. Per usarlo in un progetto, dalla cartella del progetto.

Windows:

```powershell
if (Test-Path .claude\settings.json) { 'Esiste gia: aggiungi le regole a mano' } else { mkdir .claude -Force | Out-Null; Copy-Item "$HOME\AI-Ecosystem-for-claude-code\configurazione\settings.esempio.json" .claude\settings.json }
```

macOS e Linux (se il file esiste già non lo tocca: aggiungi le regole a mano):

```bash
mkdir -p .claude && cp -n "$HOME/AI-Ecosystem-for-claude-code/configurazione/settings.esempio.json" .claude/settings.json
```

**Consumi.** Ogni conversazione usa il tuo piano Claude, e una squadra di agenti consuma più di una chat semplice. Dentro Claude Code, `/usage` mostra il consumo.

## In alternativa: gli agenti sempre installati

Se preferisci avere gli agenti in ogni sessione di Claude Code, senza `eco` e senza Python, installali dal marketplace. Se il repository è privato completa prima il passo 5: Claude Code usa l'accesso a GitHub salvato lì.

```
claude plugin marketplace add <proprietario>/AI-Ecosystem-for-claude-code
```

Installa la squadra. Il direttore può chiamare solo gli agenti installati.

**Windows:**

```powershell
'project-director','art-director','full-stack-developer','revisore','ricercatore','prompt-engineer' | ForEach-Object { claude plugin install "$_@ai-ecosystem-for-claude-code" }
```

**macOS e Linux:**

```bash
for a in project-director art-director full-stack-developer revisore ricercatore prompt-engineer; do claude plugin install "$a@ai-ecosystem-for-claude-code"; done
```

Poi, dalla cartella del progetto:

```
claude --agent project-director:project-director
```

I passi 8, 9 e 10 valgono anche in questo caso. **Se il primo comando non funziona**, dalla cartella della libreria usa `claude plugin marketplace add ./`.

**I due creatori** servono solo a chi vuole creare agenti o skill. Lavorano sui file della libreria: installali insieme e usali dalla sua cartella.

```
claude plugin install creatore-agenti@ai-ecosystem-for-claude-code
```

```
claude plugin install creatore-skill@ai-ecosystem-for-claude-code
```

**Dall'account Claude.** In alternativa apri [claude.ai/customize/plugins](https://claude.ai/customize/plugins), scegli **Add**, poi **Add marketplace**, e scrivi `<proprietario>/AI-Ecosystem-for-claude-code`. Se il repository è privato, collega GitHub e autorizza la Claude GitHub App quando viene chiesto. Installa poi i plugin che vuoi: restano salvati nell'account. Per riceverne gli aggiornamenti attiva **Sync automatically** sul marketplace.

Guida ufficiale: [plugin](https://code.claude.com/docs/it/plugins/install).

## Altri ambienti (non provati)

La documentazione ufficiale dice che questi ambienti supportano i plugin. **Nessuno è stato provato con questa libreria.**

| Ambiente | Cosa serve e come si fa |
|---|---|
| [App desktop di Claude](https://code.claude.com/docs/it/desktop), scheda Code | Un abbonamento a pagamento; l'account Console non basta. Nelle sessioni locali: **+**, poi **Add plugins**. Vede anche i plugin già installati dal terminale sullo stesso computer |
| [Estensione VS Code](https://code.claude.com/docs/it/vs-code) | Stesso account di Claude Code. Scrivi `/plugins` nel riquadro dei messaggi. Vede anche i plugin già installati dal terminale |
| [Plugin JetBrains](https://code.claude.com/docs/it/jetbrains) | Claude Code installato: il plugin lo apre nel terminale dell'editor, quindi valgono gli stessi comandi |
| [Claude Code sul web](https://code.claude.com/docs/it/claude-code-on-the-web) | Pro, Max, Ultra, Team o Enterprise. I plugin installati sul computer non ci sono: vanno aggiunti all'account da [claude.ai/customize/plugins](https://claude.ai/customize/plugins) |
| [Cowork](https://claude.com/docs/plugins/overview) | I plugin si aggiungono all'account dalla stessa pagina. In alternativa si carica lo ZIP della cartella di un agente |

## Aggiornare

| Cosa | Comando |
|---|---|
| Libreria | `git pull`, dalla cartella della libreria, poi `eco verifica`. Con lo ZIP: scarica quello nuovo e sostituisci la cartella |
| Agenti installati dal marketplace | `claude plugin marketplace update ai-ecosystem-for-claude-code`, poi `claude plugin update <nome>@ai-ecosystem-for-claude-code` per ognuno |
| Claude Code | Si aggiorna da solo, oppure `claude update`. Con winget: `winget upgrade Anthropic.ClaudeCode` |
| Basic Memory | `uv tool upgrade basic-memory` |

## Disinstallare

- **Agenti del marketplace:** `claude plugin uninstall <nome>@ai-ecosystem-for-claude-code` per ognuno, poi `claude plugin marketplace remove ai-ecosystem-for-claude-code`.
- **Libreria:** elimina la cartella `AI-Ecosystem-for-claude-code` e togli `strumenti` dal PATH: su Windows in "Modifica le variabili di ambiente per l'account", su macOS e Linux cancellando la riga aggiunta a `~/.zshrc` o `~/.bashrc`.
- **Basic Memory:** `claude mcp remove --scope user basic-memory`, poi `uv tool uninstall basic-memory`. La cartella con le tue note resta.
- **Context7:** `claude mcp remove --scope user context7`.
- **Claude Code** si rimuove a parte: [guida ufficiale](https://code.claude.com/docs/it/setup).

## Aggiungere una cartella al PATH

Il PATH è l'elenco delle cartelle in cui il sistema cerca i comandi. Se un programma è installato ma "non è riconosciuto", aggiungi la sua cartella. Per `claude`, `uv` e `basic-memory` di solito è `.local/bin`, nella cartella del tuo utente.

**Windows:**

```powershell
[Environment]::SetEnvironmentVariable('Path', [Environment]::GetEnvironmentVariable('Path', 'User') + ";$HOME\.local\bin", 'User')
```

**macOS:**

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
```

**Linux:**

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
```

Apri un terminale nuovo e riprova. Su Windows, per farlo senza comandi, cerca "variabili di ambiente" nel menu Start, scegli "Modifica le variabili di ambiente per l'account", apri `Path` e premi **Nuovo**.

Se su Windows compare "l'esecuzione di script è disabilitata nel sistema", non serve cambiare le impostazioni del PC: usa il comando completo scritto in questa guida, che comincia con `powershell -ExecutionPolicy Bypass`.

## Che cosa è stato provato

Questa guida è stata scritta il 27 dicembre 2026 e riorganizzata il giorno dopo, quando sono stati aggiunti macOS e Linux.

- **Provato su Windows 11**, con cartelle di configurazione separate: installazione di Basic Memory con `uv` e Python scaricato da `uv`, creazione del progetto `note`, registrazione di Basic Memory in Claude Code, collegamento a Context7, installazione dal marketplace da una cartella locale, `eco verifica` e lo script di controllo.
- **Preso dalla documentazione ufficiale, non eseguito:** installazione da zero di Claude Code, Git, Python e `uv`, accesso agli account e quasi tutte le soluzioni nelle tabelle "Se non funziona".
- **Non provato:** l'intera guida, dall'inizio alla fine, su un PC davvero vuoto; Windows 10; i passi per macOS e Linux; i PC aziendali con blocchi sulle installazioni.

Documentazione ufficiale: [Claude Code](https://code.claude.com/docs/it/setup), [problemi di installazione](https://code.claude.com/docs/it/troubleshoot-install), [Python su Windows](https://docs.python.org/3/using/windows.html), [Git](https://git-scm.com/downloads), [uv](https://docs.astral.sh/uv/getting-started/installation/), [Basic Memory](https://docs.basicmemory.com/start-here/quickstart-local), [Context7](https://context7.com/docs/clients/claude-code).
