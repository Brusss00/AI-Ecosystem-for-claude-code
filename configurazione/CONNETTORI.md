# Python, Basic Memory e Context7: a cosa servono e come usarli

L'installazione è in [INSTALLAZIONE.md](../INSTALLAZIONE.md). Qui trovi l'uso consigliato.

| Strumento | A cosa serve | Obbligatorio? | Chi lo usa |
|---|---|---|---|
| **Python** 3.9 o successivo | Fa funzionare il comando `eco` | Sì, per `eco`. No, se installi gli agenti dal marketplace | `eco`, `creatore-agenti`, `creatore-skill` |
| **Basic Memory** | Conserva decisioni e risultati tra una sessione e l'altra | No, ma consigliato | Solo `project-director` e le normali sessioni di Claude Code |
| **Context7** | Fornisce documentazione aggiornata delle librerie di programmazione | No, ma consigliato | I 5 agenti che usano il web e le normali sessioni di Claude Code |

## Python

- `eco` usa solo ciò che è già incluso in Python: non devi installare altri pacchetti con `pip`.
- Se un tuo progetto ha bisogno di pacchetti Python, installali in un ambiente separato dentro la cartella del progetto, così non tocchi il resto del computer. Su Windows (su macOS e Linux usa `python3` e `.venv/bin/python`):

```powershell
python -m venv .venv
```

```powershell
.\.venv\Scripts\python.exe -m pip install <pacchetto>
```

- Aggiungi `.venv/` al file `.gitignore` del progetto.

## Basic Memory

**Come si collega agli agenti.** `project-director` è l'unico agente con gli strumenti delle note. Legge quelle utili prima di fare il piano e passa agli altri agenti il contesto che serve. Gli altri non vedono le note: se avvii da solo, per esempio, `full-stack-developer`, scrivi tu nella richiesta le decisioni già prese.

**Tre condizioni perché funzioni bene:**

1. il connettore si chiama esattamente `basic-memory`: gli strumenti del director cercano quel nome;
2. esiste un progetto di note chiamato `note`;
3. le tue istruzioni personali dicono di usare `note`. Senza quella riga il director può partire dal progetto sbagliato, `main`, che viene creato in automatico. Il testo pronto è in [CLAUDE-personale.esempio.md](CLAUDE-personale.esempio.md).

**Abitudini utili:**

- all'inizio: "Cerca nelle note che cosa abbiamo già deciso su questo progetto";
- dopo una scelta importante: "Salva questa decisione nelle note, con il motivo";
- alla fine: "Aggiorna la nota del progetto con ciò che è fatto e ciò che manca";
- una nota per progetto, aggiornata, è meglio di tante note simili;
- non salvare password, chiavi o dati personali. Le note sono normali file di testo: chi usa il tuo PC può leggerle.

**Privacy.** Le note restano sul PC, in una cartella scelta da te. Quando Claude ne legge una, però, il testo entra nella conversazione e quindi viene inviato ad Anthropic come tutto il resto. Per spostarle su un altro PC copia la cartella e registrala di nuovo con il passo 8 della guida.

**Il plugin di Basic Memory** (`bm install claude-code`) è un'aggiunta facoltativa: mostra un riepilogo all'avvio e salva punti di ripresa. Per gli agenti non serve. Se lo installi, tieni la riga sul progetto `note`: il riepilogo può nominare `main`.

## Context7

**Come si collega agli agenti.** `full-stack-developer`, `ricercatore`, `art-director`, `creatore-agenti` e `creatore-skill` hanno gli strumenti di Context7. Per la documentazione tecnica (librerie, framework, API, strumenti) partono da lì; se Context7 non è collegato o non basta, lo dicono e passano alle fonti ufficiali sul web. Per notizie, norme, prezzi e riferimenti visivi usano direttamente il web: Context7 non è un motore di ricerca. Gli altri tre agenti non usano né Context7 né il web.

**Il nome conta.** Gli agenti riconoscono Context7 in due casi:

1. l'hai aggiunto con il nome esatto `context7`, come al [passo 10 dell'installazione](../INSTALLAZIONE.md#10-context7-documentazione-aggiornata-per-chi-scrive-codice);
2. usi Claude Code nel terminale e nel tuo account claude.ai c'è il connettore chiamato `Context7`.

Nell'app desktop il connettore di claude.ai può comparire con un codice al posto del nome: in quel caso gli agenti non lo vedono e usano il web. Per evitarlo, fai il passo 10.

Al primo uso Claude Code può chiederti il permesso di usare gli strumenti di Context7: leggi la richiesta e accetta.

Context7 è utile anche nelle normali sessioni di Claude Code, avviate con `claude`:

> Usa Context7 per leggere come si gestiscono i moduli nella versione di React di questo progetto.

- Indica nome e versione della libreria: la risposta è più precisa.
- La ricerca viene inviata a un servizio esterno: non scriverci codice riservato, chiavi o dati personali.
- Funziona anche senza chiave, con limiti di utilizzo più bassi. Se ne crei una, non salvarla nei file del progetto.

Fonti: [Basic Memory con Claude Code](https://docs.basicmemory.com/integrations/claude-code), [Context7 con Claude Code](https://context7.com/docs/clients/claude-code), [connettori MCP](https://code.claude.com/docs/it/mcp).
