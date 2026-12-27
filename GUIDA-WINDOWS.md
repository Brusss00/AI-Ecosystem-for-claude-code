# Guida per Windows: da un PC vuoto agli agenti con la memoria

Questa guida parte da un PC Windows senza nulla di installato. Alla fine avrai gli agenti in Claude Code, il comando `eco` per avviarli e Basic Memory per ricordare le decisioni tra una sessione e l'altra.

**Come leggerla**

- Segui i passi in ordine. Ogni passo ha un comando, un controllo e, se qualcosa non va, un'alternativa.
- I comandi si incollano in **PowerShell**, uno alla volta, premendo Invio dopo ognuno. Non serve aprirlo come amministratore.
- Le parti tra `< >` vanno sostituite, segni compresi.
- "Apri un terminale nuovo" significa chiudere PowerShell e riaprirlo: i programmi appena installati si vedono solo dopo.

| Passo | Cosa installi | Serve? |
|---|---|---|
| 1 | Il terminale (c'è già) | Sì |
| 2 | Claude Code | Sì |
| 3 | Git | Consigliato |
| 4 | Python | Sì, per `eco` |
| 5-6 | La libreria e il comando `eco` | Sì |
| 7 | Primo avvio | Sì |
| 8-9 | Basic Memory e le tue istruzioni personali | Consigliato |
| 10 | Context7 | Facoltativo, per chi scrive codice |
| 11 | Controllo finale | Sì |

**Prima di iniziare ti servono:**

- Windows 10 (versione 1809) o successivo, a 64 bit;
- una connessione a Internet;
- un account Claude con un piano che include Claude Code: Pro, Max, Ultra, Team o Enterprise, oppure un account Console a consumo. Il piano gratuito non basta;
- se la libreria è in un repository privato, un account GitHub invitato a vederla.

---

## 1. Apri il terminale

Premi il tasto **Windows**, scrivi `PowerShell` e apri **Windows PowerShell** (non la voce con "x86"). La riga deve cominciare con `PS`, per esempio `PS C:\Users\nome>`.

Controlla se hai `winget`, il programma di Windows che installa altri programmi:

```powershell
winget --version
```

**Se non funziona:** apri il Microsoft Store, cerca "Programma di installazione app" (App Installer) e aggiornalo. Se non puoi, usa le alternative senza `winget` indicate nei passi.

La prima volta `winget` può chiederti di accettare le condizioni d'uso: leggile e rispondi.

## 2. Claude Code

```powershell
irm https://claude.ai/install.ps1 | iex
```

Apri un terminale nuovo e controlla:

```powershell
claude --version
```

Poi avvia Claude Code e accedi con il tuo account. Si apre il browser:

```powershell
claude
```

Quando l'accesso è riuscito scrivi `/exit` per uscire.

**Se non funziona:**

| Problema | Soluzione |
|---|---|
| `irm` non è riconosciuto | Sei nel Prompt dei comandi, non in PowerShell: torna al passo 1 |
| Errore su `TLS` o "canale sicuro" | Incolla `[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12`, poi ripeti l'installazione nella stessa finestra |
| L'installazione non parte | Usa `winget install Anthropic.ClaudeCode`. In questo caso Claude Code non si aggiorna da solo: ogni tanto lancia `winget upgrade Anthropic.ClaudeCode` |
| `claude` non è riconosciuto, anche in un terminale nuovo | Vedi [Aggiungere una cartella al PATH](#aggiungere-una-cartella-al-path) con la cartella `$HOME\.local\bin` |
| Il browser non si apre | Premi `c` per copiare l'indirizzo e incollalo nel browser |

## 3. Git

Serve per scaricare la libreria e aggiornarla con un comando.

```powershell
winget install --id Git.Git -e --source winget
```

Apri un terminale nuovo e controlla:

```powershell
git --version
```

**Se non funziona:** scarica il programma da [git-scm.com](https://git-scm.com/install/windows) e installalo lasciando le scelte proposte. Puoi anche farne a meno: al passo 5 c'è il download in ZIP.

## 4. Python

Serve al comando `eco`: va bene la versione 3.9 o una successiva. Il metodo consigliato da Python è il suo gestore di installazione:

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

```powershell
cd $HOME
```

Al posto di `<proprietario>` scrivi il nome che vedi nell'indirizzo della pagina GitHub del progetto, subito dopo `github.com/`:

```powershell
git clone https://github.com/<proprietario>/AI-Ecosystem-for-claude-code.git
```

Se il repository è privato si apre una finestra per accedere a GitHub: usa l'account invitato.

```powershell
cd AI-Ecosystem-for-claude-code
```

**Se non funziona:**

| Problema | Soluzione |
|---|---|
| "Repository not found" | L'indirizzo è sbagliato, oppure il tuo account GitHub non è stato invitato al repository privato |
| Git usa l'account GitHub sbagliato | Apri "Gestione credenziali" dal menu Start, poi "Credenziali Windows", elimina `git:https://github.com` e ripeti il comando |
| Non hai Git | Nella pagina GitHub premi **Code**, poi **Download ZIP**. Estrai la cartella e apri PowerShell al suo interno: in Esplora file scrivi `powershell` nella barra dell'indirizzo e premi Invio |

## 6. Attiva il comando `eco`

`eco` è il comando della libreria. Questo passo permette di usarlo da qualsiasi cartella. Lancialo **una volta sola, dalla cartella della libreria**:

```powershell
[Environment]::SetEnvironmentVariable('Path', [Environment]::GetEnvironmentVariable('Path', 'User') + ";$PWD\strumenti", 'User')
```

Apri un terminale nuovo e controlla. È gratis e non usa Claude:

```powershell
eco verifica
```

Deve rispondere "Tutto a posto".

**Se non funziona:** torna nella cartella della libreria e usa uno di questi, che fanno la stessa cosa senza il passo 6:

```powershell
.\strumenti\eco.cmd verifica
```

```powershell
py strumenti\eco.py verifica
```

Se sposti la cartella della libreria, ripeti il passo 6.

## 7. Primo avvio

Crea una cartella per il tuo progetto ed entraci. Gli agenti lavorano nella cartella in cui ti trovi:

```powershell
mkdir "$HOME\progetto-di-prova"
```

```powershell
cd "$HOME\progetto-di-prova"
```

Avvia il direttore di progetto:

```powershell
eco chat project-director
```

`eco` mostra che cosa sta per aprire e chiede conferma: scrivi `s` e premi Invio. Se Claude Code chiede se ti fidi della cartella, conferma solo se è la tua.

Scrivi che cosa vuoi, con parole tue. Per esempio:

> Voglio una pagina web per un corso di ceramica, con orari, prezzi e contatti.

Il direttore fa qualche domanda, propone un piano e aspetta il tuo sì prima di far lavorare gli altri agenti. Per uscire scrivi `/exit`.

Da qui gli agenti funzionano già. I passi 8 e 9 aggiungono la memoria.

## 8. Basic Memory: la memoria tra le sessioni

Basic Memory salva le note come normali file di testo in una cartella del tuo PC. La usa `project-director`, che poi passa agli altri agenti il contesto che serve.

**8.1 Installa `uv`**, il programma che installa Basic Memory:

```powershell
winget install --id astral-sh.uv -e --source winget
```

Alternativa senza `winget`:

```powershell
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

**8.2 Installa Basic Memory.** Apri un terminale nuovo:

```powershell
uv tool install --python 3.13 basic-memory
```

`--python 3.13` è importante: `uv` scarica quella versione solo per Basic Memory, senza toccare il Python del passo 4. Senza, con un Python molto recente può installare una versione vecchia di Basic Memory, che non ha gli strumenti usati dagli agenti. L'installazione occupa circa 300 MB e può richiedere qualche minuto.

```powershell
uv tool update-shell
```

Apri un terminale nuovo e controlla:

```powershell
basic-memory --version
```

Il numero deve essere **1.1.0 o successivo**, la versione con cui è stata provata la guida.

**8.3 Crea il progetto `note`** e rendilo quello predefinito. La cartella viene creata da sola:

```powershell
basic-memory project add note "$HOME\note-ai" --default
```

Puoi scegliere un'altra cartella, ma lascia il nome `note`: è quello che useranno le tue istruzioni al passo 9. Controlla:

```powershell
basic-memory config get default_project
```

Deve rispondere `default_project = note`.

**8.4 Collega Basic Memory a Claude Code.** Il nome `basic-memory` va scritto esattamente così, altrimenti gli agenti non lo trovano:

```powershell
claude mcp add --scope user basic-memory -- basic-memory mcp
```

Controlla:

```powershell
claude mcp get basic-memory
```

Deve comparire "User config". Se lo stato è "Not checked", apri `claude` nella cartella, conferma che ti fidi, esci e riprova.

**Se non funziona:**

| Problema | Soluzione |
|---|---|
| `uv` o `basic-memory` non è riconosciuto | Apri un terminale nuovo. Se non basta, vedi [Aggiungere una cartella al PATH](#aggiungere-una-cartella-al-path) con la cartella `$HOME\.local\bin` |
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

```powershell
cd "$HOME\AI-Ecosystem-for-claude-code"
```

Poi lancia questo comando **una volta sola**:

```powershell
[IO.Directory]::CreateDirectory("$HOME\.claude") | Out-Null; [IO.File]::AppendAllText("$HOME\.claude\CLAUDE.md", [IO.File]::ReadAllText("$PWD\configurazione\CLAUDE-personale.esempio.md"))
```

Rileggi il risultato e adattalo come vuoi:

```powershell
notepad "$HOME\.claude\CLAUDE.md"
```

**Se non funziona:** apri il file con quest'ultimo comando, incolla la riga essenziale e salva. Se il Blocco note dice che il file non esiste, rispondi Sì per crearlo.

**Prova la memoria.** Dalla cartella del tuo progetto avvia `eco chat project-director` e scrivi:

> Cerca nelle note che cosa abbiamo già deciso su questo progetto e dimmi in quale progetto di note hai cercato.

La prima volta non troverà nulla: è giusto. Controlla solo che abbia cercato in `note`. Se Claude Code chiede il permesso di usare gli strumenti `basic-memory`, leggi la richiesta e accetta.

## 10. Context7: documentazione aggiornata per chi scrive codice

Facoltativo. Collega Claude Code a un servizio che fornisce la documentazione recente delle librerie di programmazione:

```powershell
claude mcp add --scope user --transport http context7 https://mcp.context7.com/mcp
```

Controlla:

```powershell
claude mcp get context7
```

Funziona anche senza account, con limiti di utilizzo più bassi. **Alternativa**, se hai [Node.js](https://nodejs.org) 22.13 o successivo: `npx ctx7 setup --claude` guida anche nell'accesso.

Context7 si usa nelle normali sessioni di Claude Code, quelle avviate con `claude`. Gli agenti di questa libreria non hanno i suoi strumenti. Come farli lavorare insieme è spiegato in [configurazione/CONNETTORI.md](configurazione/CONNETTORI.md).

## 11. Controllo finale

Dalla cartella della libreria, questo comando controlla tutto e dice a quale passo tornare. Legge soltanto, non modifica nulla:

```powershell
powershell -ExecutionPolicy Bypass -File .\configurazione\controlla-ambiente.ps1
```

`OK` va bene, `FACOLT.` è qualcosa di consigliato che non hai, `MANCA` è qualcosa di necessario.

---

## Uso quotidiano

Apri PowerShell **nella cartella del tuo progetto**, poi:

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

**Permessi.** Claude Code chiede conferma prima di modificare file o eseguire comandi: leggi prima di accettare. Il file [settings.esempio.json](configurazione/settings.esempio.json) fa chiedere sempre conferma per i comandi più delicati e lascia leggere le note senza domande. Per usarlo in un progetto, dalla cartella del progetto:

```powershell
if (Test-Path .claude\settings.json) { 'Esiste gia: aggiungi le regole a mano' } else { mkdir .claude -Force | Out-Null; Copy-Item "$HOME\AI-Ecosystem-for-claude-code\configurazione\settings.esempio.json" .claude\settings.json }
```

**Consumi.** Ogni conversazione usa il tuo piano Claude, e una squadra di agenti consuma più di una chat semplice. Dentro Claude Code, `/usage` mostra il consumo.

## In alternativa: gli agenti sempre installati

Se preferisci avere gli agenti in ogni sessione di Claude Code, senza `eco` e senza Python, installali dal marketplace. Se il repository è privato completa prima il passo 5: Claude Code usa l'accesso a GitHub salvato lì.

```powershell
claude plugin marketplace add <proprietario>/AI-Ecosystem-for-claude-code
```

Installa la squadra. Il direttore può chiamare solo gli agenti installati:

```powershell
'project-director','art-director','full-stack-developer','revisore','ricercatore','prompt-engineer' | ForEach-Object { claude plugin install "$_@ai-ecosystem-for-claude-code" }
```

Poi, dalla cartella del progetto:

```powershell
claude --agent project-director:project-director
```

I passi 8, 9 e 10 valgono anche in questo caso. **Se il primo comando non funziona**, dalla cartella della libreria usa `claude plugin marketplace add ./`.

## Aggiornare

| Cosa | Comando |
|---|---|
| Libreria | `git pull`, dalla cartella della libreria, poi `eco verifica` |
| Agenti installati dal marketplace | `claude plugin marketplace update ai-ecosystem-for-claude-code`, poi `claude plugin update <nome>@ai-ecosystem-for-claude-code` per ognuno |
| Claude Code | Si aggiorna da solo, oppure `claude update`. Con winget: `winget upgrade Anthropic.ClaudeCode` |
| Basic Memory | `uv tool upgrade basic-memory` |

## Aggiungere una cartella al PATH

Il PATH è l'elenco delle cartelle in cui Windows cerca i comandi. Se un programma è installato ma "non è riconosciuto", aggiungi la sua cartella. Per `claude`, `uv` e `basic-memory` di solito è questa:

```powershell
[Environment]::SetEnvironmentVariable('Path', [Environment]::GetEnvironmentVariable('Path', 'User') + ";$HOME\.local\bin", 'User')
```

Apri un terminale nuovo e riprova. Per farlo senza comandi, cerca "variabili di ambiente" nel menu Start, scegli "Modifica le variabili di ambiente per l'account", apri `Path` e premi **Nuovo**.

Se compare "l'esecuzione di script è disabilitata nel sistema", non serve cambiare le impostazioni del PC: usa il comando completo scritto in questa guida, che comincia con `powershell -ExecutionPolicy Bypass`.

## Che cosa è stato provato

Questa guida è stata scritta il 27 dicembre 2026.

- **Provato su Windows 11**, con cartelle di configurazione separate: installazione di Basic Memory con `uv` e Python scaricato da `uv`, creazione del progetto `note`, registrazione di Basic Memory in Claude Code, collegamento a Context7, installazione dal marketplace da una cartella locale, `eco verifica` e lo script di controllo.
- **Preso dalla documentazione ufficiale, non eseguito:** installazione da zero di Claude Code, Git, Python e `uv`, accesso agli account e quasi tutte le soluzioni nelle tabelle "Se non funziona".
- **Non provato:** l'intera guida, dall'inizio alla fine, su un PC davvero vuoto; Windows 10; i PC aziendali con blocchi sulle installazioni.

Documentazione ufficiale: [Claude Code](https://code.claude.com/docs/it/setup), [problemi di installazione](https://code.claude.com/docs/it/troubleshoot-install), [Python su Windows](https://docs.python.org/3/using/windows.html), [Git](https://git-scm.com/install/windows), [uv](https://docs.astral.sh/uv/getting-started/installation/), [Basic Memory](https://docs.basicmemory.com/start-here/quickstart-local), [Context7](https://context7.com/docs/clients/claude-code).
