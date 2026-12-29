# AI-Ecosystem (for claude code)

Una squadra di 8 agenti per [Claude Code](https://code.claude.com/docs/it/quickstart), il programma di Anthropic che si usa dal terminale. Scrivi cosa vuoi realizzare in una frase: il direttore di progetto fa le domande giuste, prepara un piano e, solo dopo il tuo sì, assegna il lavoro agli agenti adatti.

La libreria contiene istruzioni e uno strumento di comando, `eco`. **Non contiene account, chiavi o abbonamenti**: ognuno usa il proprio account Claude.

## Gli agenti

| Nome | A cosa serve |
|---|---|
| `project-director` | Parte da una frase, fa domande, propone un piano e coordina gli altri. **Comincia da qui** |
| `art-director` | Direzione visiva: identità, colori, caratteri, interfacce, anteprime in HTML |
| `full-stack-developer` | Scrive e modifica codice, dalle pagine al server |
| `revisore` | Controlla il codice scritto da altri, senza modificarlo |
| `ricercatore` | Ricerche sul web con fonti e link |
| `prompt-engineer` | Migliora prompt e testi, prepara risposte ai messaggi |
| `creatore-agenti` | Crea e mantiene altri agenti in questa libreria |
| `creatore-skill` | Crea e mantiene le skill, cioè istruzioni riutilizzabili |

C'è anche un **prototipo**, `marketing`: su richiesta suggerisce come far conoscere app, giochi, siti e servizi, con un piano visivo. Non pubblica e non spende. Le sue prove non sono complete e non è nel marketplace: si apre con `eco chat marketing`, che carica anche `ricercatore`.

Rispondono in italiano.

## Cosa serve

Per usare la squadra basta il terminale. L'app desktop di Claude non serve.

| Requisito | Con `eco` (consigliato) | Marketplace di Claude Code | `claude` senza `eco` |
|---|---|---|---|
| **Account Claude** con un piano che include Claude Code: Pro, Max, Ultra, Team o Enterprise, oppure un account Console a consumo. Il piano gratuito non basta ([prezzi](https://claude.com/pricing)) | Sì | Sì | Sì |
| **Claude Code** nel terminale ([passo 2](INSTALLAZIONE.md#2-claude-code)) | Sì | Sì | Sì |
| **Libreria scaricata**, con [Git](https://git-scm.com/downloads) o come ZIP | Sì | No, ma serve Git | Sì |
| **[Python](https://www.python.org/downloads/) 3.9 o successivo** | Sì | No | No |

**Non servono** chiavi API, Basic Memory (è [facoltativo](#memoria-tra-una-sessione-e-laltra-facoltativa)) né altri programmi.

Funziona su Windows 10 (1809) o successivo, macOS 13 o successivo e le principali distribuzioni Linux. Elenco completo nei [requisiti ufficiali](https://code.claude.com/docs/it/setup).

## Modi per usare gli agenti

In ordine di consiglio. Se non sai quale scegliere, usa il primo.

| Modo | Quando sceglierlo | Come |
|---|---|---|
| **1. Tutta la squadra con `eco`** | Hai un progetto da realizzare e vuoi che il direttore coordini gli altri | `eco chat project-director` ([Primo avvio](#primo-avvio)) |
| **2. Un solo agente con `eco`** | Sai già chi ti serve | `eco chat ricercatore`. Per aggiungerne altri: `eco chat full-stack-developer --con art-director` |
| **3. Marketplace** | Vuoi gli agenti sempre disponibili in Claude Code, senza `eco` e senza Python | [Installare dal marketplace](INSTALLAZIONE.md#in-alternativa-gli-agenti-sempre-installati) |
| **4. Agente installato, in una sessione normale** | Stai già lavorando in Claude Code e vuoi affidargli un compito | [Chiamare un agente installato](#chiamare-un-agente-installato) |
| **5. `claude` senza `eco`** | Hai la cartella, ma non Python, e non vuoi installare i plugin | [Avviare senza eco](#avviare-senza-eco) |
| **6. App desktop, editor, web e Cowork** | Preferisci non usare il terminale | [Altri ambienti](INSTALLAZIONE.md#altri-ambienti-non-provati). Non provato con questa libreria |
| **7. Una sola skill su claude.ai** | Ti basta un metodo di lavoro, senza agenti | [Limiti](#limiti). Non provato con questa libreria |

**Dove non funziona:** la squadra non si usa nella normale chat di claude.ai e non è provata con programmi diversi da Claude Code (Codex, Cursor e simili).

## Installazione

Segui [INSTALLAZIONE.md](INSTALLAZIONE.md): parte da un computer vuoto e vale per Windows, macOS e Linux. Comprende Claude Code, Python, il comando `eco`, la memoria con Basic Memory, Context7, il marketplace, gli aggiornamenti, la disinstallazione e le soluzioni se un comando non funziona.

## Primo avvio

Controlla che sia tutto a posto. È gratis e non usa Claude:

```
eco verifica
```

Poi apri il terminale **nella cartella del tuo progetto** (anche vuota) e scrivi:

```
eco chat project-director
```

`eco` mostra cosa sta per avviare e chiede conferma: rispondi `s`. Poi scrivi la tua richiesta, per esempio:

> Voglio una pagina web per il mio corso di ceramica, con orari, prezzi e un modulo per chiedere informazioni.

Il direttore fa qualche domanda e mostra un piano con gli agenti che userebbe. Nessun agente parte prima del tuo sì.

Altri comandi utili:

```
eco                      menu con tutti gli agenti
eco list                 elenco
eco info ricercatore     dettagli di un agente
eco chat ricercatore     parla con un solo agente
```

L'elenco completo è in [COMANDI-ECO.txt](COMANDI-ECO.txt).

## Chiamare un agente installato

Vale per gli agenti [installati dal marketplace](INSTALLAZIONE.md#in-alternativa-gli-agenti-sempre-installati). Dopo l'installazione apri una sessione nuova, o scrivi `/reload-plugins` in quella aperta. Poi, dentro Claude Code, puoi:

- chiederlo a parole: "usa il ricercatore per confrontare questi due servizi";
- scrivere `@` e scegliere l'agente dall'elenco, per esempio `ricercatore:ricercatore`.

L'agente svolge il compito e riporta il risultato nella conversazione. Per il direttore è meglio `claude --agent project-director:project-director`: deve farti domande e aspettare il tuo sì. Guida ufficiale: [subagenti](https://code.claude.com/docs/it/sub-agents).

## Avviare senza eco

Claude Code può caricare un agente direttamente dalla cartella scaricata, solo per quella sessione. Dalla cartella `AI-Ecosystem-for-claude-code`:

```
claude --plugin-dir ./funzionanti/ricerca/ricercatore/ricercatore --agent ricercatore:ricercatore
```

Per lavorare in un altro progetto, avvia il comando da lì e scrivi il percorso completo della cartella dell'agente. I percorsi sono in [CATALOGO.md](CATALOGO.md). Per avere più agenti ripeti `--plugin-dir` per ognuno: il direttore può chiamare solo quelli caricati. Per la squadra intera è più comodo `eco`.

## Quanto consuma

- Ogni conversazione usa il **tuo** piano Claude. Un progetto con più agenti consuma più di una chat semplice. Dentro Claude Code, `/usage` mostra il consumo.
- `eco`, `eco list`, `eco info`, `eco verifica` e `eco garanzie` sono gratis.
- `eco prova` esegue prove vere con il modello e **consuma il tuo piano**. Prima mostra il piano e chiede conferma; `--solo-piano` lo mostra e basta. Serve solo a chi modifica gli agenti.

Guida ufficiale: [costi](https://code.claude.com/docs/it/costs).

## Sicurezza e permessi

- Claude Code chiede il permesso prima di modificare file o eseguire comandi, secondo la modalità scelta. Leggi la richiesta prima di accettare.
- Alcuni agenti (`full-stack-developer`, `creatore-agenti`, `creatore-skill`) possono eseguire comandi. Le loro conferme prima di eliminare, fare push o installare sono **istruzioni, non blocchi tecnici**. `eco garanzie <nome>` mostra cosa può fare ogni agente.
- Non scrivere password o chiavi nelle conversazioni e non tenerle nella cartella del progetto.

**Protezione facoltativa.** Il file [settings.esempio.json](configurazione/settings.esempio.json) fa chiedere sempre conferma prima di eliminare file, fare push, annullare modifiche o installare pacchetti, e blocca la lettura dei file `.env`. Come usarlo nel tuo progetto è spiegato in [INSTALLAZIONE.md](INSTALLAZIONE.md#uso-quotidiano).

È una protezione parziale: lo stesso comando scritto in un altro modo può sfuggire alla regola. Vale solo per quel progetto. Guida ufficiale: [permessi](https://code.claude.com/docs/it/permissions).

## Memoria tra una sessione e l'altra (facoltativa)

`project-director` può leggere e salvare note con [Basic Memory](https://docs.basicmemory.com/start-here/quickstart-local), un programma separato. Senza, lo dice in una riga e lavora lo stesso.

Si installa con i passi [8](INSTALLAZIONE.md#8-basic-memory-la-memoria-tra-le-sessioni) e [9](INSTALLAZIONE.md#9-le-tue-istruzioni-personali). Due cose sono indispensabili: il collegamento deve chiamarsi `basic-memory` e il tuo `CLAUDE.md` personale deve indicare il progetto `note` (il testo pronto è in [CLAUDE-personale.esempio.md](configurazione/CLAUDE-personale.esempio.md)). L'uso consigliato è in [CONNETTORI.md](configurazione/CONNETTORI.md).

## Problemi comuni

Per i problemi di installazione vedi le tabelle "Se non funziona" in [INSTALLAZIONE.md](INSTALLAZIONE.md). Durante l'uso:

| Problema | Soluzione |
|---|---|
| `eco` non viene riconosciuto | Apri un terminale nuovo. Se non basta usa il percorso, dalla cartella della libreria: `.\strumenti\eco.cmd list` su Windows, `sh strumenti/eco list` su macOS e Linux |
| Claude chiede di accedere o dà errore di accesso | Scrivi `claude`, poi `/login`. `/status` mostra l'account in uso |
| `eco` segnala un'altra copia dell'agente | L'agente è anche installato dal marketplace: `eco` chiede quale copia usare |
| Il direttore dice che manca un agente | Avvialo con `eco chat project-director`, che carica tutta la squadra, oppure installa il plugin mancante |

## Limiti

- Gli agenti sono fatti per **Claude Code** nel terminale. Per il resto vedi [Modi per usare gli agenti](#modi-per-usare-gli-agenti).
- La chat di claude.ai in genere ignora gli agenti. Le singole skill (le cartelle dentro `skills/`) si possono caricare come ZIP, se il tuo account lo permette ([guida ufficiale](https://support.claude.com/en/articles/12512180-use-skills-in-claude)); lì non sono state provate.
- `eco` è provato su Windows e Linux. Per macOS c'è lo stesso avvio di Linux, non ancora provato su quel sistema.
- Cosa è stato provato di ogni agente, e cosa no, è scritto nel suo `test/REPORT.md`.
- Gli agenti possono sbagliare: controlla i risultati prima di usarli.

## Com'è fatta la libreria

| Cartella o file | Contenuto |
|---|---|
| `funzionanti/` | Gli agenti pronti, in `<ambito>/<ruolo>/<nome>/` |
| `prototipi/` | Quelli in sviluppo, compresi quelli che crei tu |
| `archiviati/`, `DEPRECATED/` | Quelli non più in uso o sostituiti da altri |
| `INSTALLAZIONE.md` | Installazione e configurazione passo passo, aggiornamenti e disinstallazione |
| `configurazione/` | Esempi di istruzioni e permessi, uso dei connettori, controllo del PC |
| `strumenti/` | Il comando `eco`, i suoi test e i modelli |
| `CATALOGO.md` | Elenco generato con `eco catalogo` |
| `CLAUDE.md` | Regole per chi modifica la libreria con Claude Code |

## Licenza

[MIT](LICENSE). Progetto indipendente, non affiliato ad Anthropic.
