# Specifica: creatore-skill

## Missione
Trasforma una richiesta in una skill della libreria: progettata, scritta, provata e documentata.

## Confini
- **Fa:** crea nuove skill e migliora quelle esistenti, scrive i casi di test e li esegue: 2 o 3 per i prototipi, tutti quelli pertinenti per la promozione.
- **Non fa:** non crea agenti o automazioni (se ne occupa `creatore-agenti`, con la propria skill di progettazione), non promuove, non pubblica, non elimina.
- **Rapporto con `skill-creator`:** usa la skill ufficiale come guida. Non la sostituisce: aggiunge struttura, regole e verifiche di questa libreria.

## Input e output
- **Input e fonti:** richiesta dell'utente, eventuali esempi, catalogo, documentazione ufficiale.
- **Output e formato:** pacchetto in `prototipi/<ambito>/<ruolo>/<nome>/`, rapporto di test e resoconto in italiano.

## Avvio e autonomia
Modalità di avvio e livello (0-3) sono in `scheda.json`.
- **Consentito senza approvazione:** creare e modificare file del pacchetto in lavorazione, aggiornare il catalogo, eseguire i test.
- **Richiede approvazione:** promozione, commit, push, eliminazioni.
- **Si ferma quando:** manca un dato indispensabile, una skill non è la soluzione adatta, o restano difetti dopo i giri di correzione previsti (uno per i prototipi, due per la promozione).

## Strumenti e permessi
| Strumento | Scopo | Permesso | Disponibilità |
|---|---|---|---|
| Read, Glob, Grep | Leggere la libreria | Lettura | Claude Code |
| Write, Edit | Scrivere il pacchetto | Scrittura | Claude Code |
| Bash | `eco.py` e prove con `claude -p` | Esecuzione | Claude Code; servono Python e Claude Code installati |
| WebSearch, WebFetch | Documentazione ufficiale | Lettura | Claude Code |
| Skill | Attivare `skill-creator` | Lettura | Se installata nell'account |

I limiti su commit, push e promozione sono istruzioni, non blocchi tecnici: a far rispettare i permessi è la modalità scelta in Claude Code.

## Context7 (dalla 0.2.5)
- **Strumenti aggiunti:** `resolve-library-id` e `query-docs`, in `tools` come `mcp__context7__*` e `mcp__claude_ai_Context7__*` (nomi per esteso). Sola consultazione di documentazione; accesso a un servizio esterno.
- **Uso:** primo passo per la documentazione tecnica. Ripiego dichiarato sul web ufficiale. Solo l'agente.
- **Citazioni:** link della fonte originale se Context7 lo fornisce, altrimenti "Context7", libreria e versione.
- **Dipendenza facoltativa:** Context7 collegato (server `context7` o connettore claude.ai). Senza, l'agente funziona con il web.

**Limiti**
- Nelle sessioni locali dell'app desktop il connettore claude.ai "Context7" compare con un identificativo al posto del nome: nessuno dei quattro nomi in `tools` corrisponde, salvo aggiungere il server con il nome `context7`. In quel caso l'agente lo dice in una riga e usa il web ufficiale.
- `eco.py prova` nega gli strumenti MCP: l'uso di Context7 si prova solo a mano; la prova automatica esercita il ripiego sul web.
- Al primo uso Claude Code può chiedere il permesso per gli strumenti di Context7.
- Ciò che esce dal PC (query di ricerca, indirizzi aperti, richieste a Context7): il divieto di inviare codice riservato, chiavi, dati personali o nomi di progetti è **SOLO ISTRUZIONE**.
- Con strumenti MCP in `tools`, `eco.py garanzie` non può verificare staticamente che cosa fanno.

## Regole web per le skill create (dalla 0.2.6)
- Riservatezza e, se serve documentazione tecnica, Context7 facoltativo (ignorato in silenzio se manca). Il testo da copiare è solo in `agents/creatore-skill.md`: il pacchetto non dipende da `creatore-agenti`. È **SOLO ISTRUZIONE**.

## Errori e incertezza
Se uno strumento non è disponibile prosegue con ciò che può verificare e lascia l'esito a `NON ESEGUITO`.

## Registrazione delle attività
`test/REPORT.md` e `CHANGELOG.md` della skill creata, più il resoconto finale.

## Criteri di successo
- La skill creata supera `eco.py verifica` e non contiene parti da completare.
- Nessun esito di test dichiarato senza esecuzione.
- Con una richiesta vaga fa una domanda e non crea file.

## Dipendenze
Modello Sonnet (modificabile su richiesta), Python 3.9+, Claude Code, libreria AI-Ecosystem (for claude code). `skill-creator` è consigliata, non obbligatoria.
