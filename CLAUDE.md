# AI-Ecosystem (for claude code)

Libreria di agenti e skill per Claude Code. Rispondi in italiano. Struttura e comandi sono in README.md, l'installazione in INSTALLAZIONE.md; i comandi `eco` in COMANDI-ECO.txt. Dove `python` non esiste (macOS, Linux) usa `python3`.

## Regole
- Stato, ambito e ruolo sono dati dal percorso `<stato>/<ambito>/<ruolo>/<nome>/`. Non ripeterli nei file.
- Crea e sposta i pacchetti solo con `python strumenti/eco.py`. Non modificare a mano `CATALOGO.md` e `.claude-plugin/marketplace.json`: sono generati.
- Ogni agente nuovo parte da `prototipi`. Scrivi `Esito: SUPERATO` in `test/REPORT.md` solo dopo aver eseguito davvero tutti i casi pertinenti, riportando cosa hai osservato. Per un prototipo bastano 2 o 3 casi, con `Esito: PARZIALE`: la prova completa si fa per la promozione.
- Se l'agente deve servire anche nella chat di Claude, includi una skill: lì gli agenti in genere vengono ignorati.
- Concedi solo gli strumenti necessari. Un avvio diverso da MANUAL va documentato con un trigger reale e il modo per disattivarlo.
- A ogni modifica aggiorna `version` in `plugin.json` e `CHANGELOG.md`.
- Nelle skill usa solo i campi `name`, `description`, `license`, `compatibility`, `metadata`, `allowed-tools`: altri campi bloccano il caricamento su claude.ai.
- Non scrivere mai credenziali o dati personali nel repository.

## Memoria (Basic Memory)
Vale solo se hai gli strumenti `basic-memory`; altrimenti ignora questa sezione senza segnalarlo.
- Le note stanno nel progetto `note`, anche se un riepilogo automatico nomina `main`, salvo diversa indicazione dell'utente.
- Prima di modificare un pacchetto o la struttura della libreria, cerca le decisioni già prese e di' quali note hai usato.
- Dopo una decisione o una lezione utile in futuro, aggiorna la nota esistente (creane una solo se manca) e dillo in una riga. Niente password, chiavi o dati personali.
- Nel repository restano `CHANGELOG.md`, `SPECIFICA.md` e `test/REPORT.md`: le note non li sostituiscono.
- Installazione e uso: INSTALLAZIONE.md (passi 8 e 9) e configurazione/CONNETTORI.md.

## Prima di ogni commit
```
python strumenti/eco.py verifica
python -m unittest discover -s strumenti
```
