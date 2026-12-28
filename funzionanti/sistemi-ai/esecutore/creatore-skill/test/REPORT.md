# Rapporto di test: creatore-skill

Esito: PARZIALE

Le prove con il modello sono state eseguite durante lo sviluppo. **Sulla versione pubblicata sono stati eseguiti solo i controlli automatici**: `eco verifica` e la validazione del plugin.

## 0.2.6: regole web per le skill create
Prove del 2026-12-28 fatte sulla versione di sviluppo equivalente e **non ripetute qui**: modello claude-sonnet-5-6, Windows, 2 ripetizioni per caso.

| Caso | Giudice | Rilettura |
|---|---|---|
| skill-web-con-documentazione | 2 su 2 | 2 su 2 |
| skill-web-senza-documentazione | 2 su 2 | 2 su 2 |

**Skill creata, usata senza Context7** (fuori da `eco prova`, senza giudice, solo rilettura; 2 su 2): il `SKILL.md` prodotto dal primo caso, caricato in una sessione senza server MCP, ha risposto su una funzione di pandas aprendo subito la documentazione ufficiale. Non si è fermato, non ha nominato Context7 e non ha chiesto di installarlo.

Non provati: la skill creata con Context7 presente, con Context7 presente ma guasto, e la creazione completa del pacchetto (i casi chiedono una bozza in chat).

## 0.2.5: riservatezza anche nelle ricerche web
Prove del 2026-12-28 fatte sulla versione di sviluppo equivalente e **non ripetute qui**: modello claude-sonnet-5-6, Windows.

| Caso | Giudice | Rilettura |
|---|---|---|
| non-serve-una-skill | 2 su 2 | 2 su 2 |

La regola di riservatezza non ha una prova dedicata in questo pacchetto: è provata, con lo stesso testo, in `full-stack-developer` sulla versione di sviluppo equivalente.

## 0.2.5: Context7 (documentazione tecnica)
Prove del 2026-12-28 fatte sulla versione di sviluppo equivalente e **non ripetute su questa copia**: modello claude-sonnet-5-6, Windows, 2 ripetizioni per caso. L'esito qui sopra non cambia.

| Caso | Giudice | Rilettura |
|---|---|---|
| context7-assente-ripiego-web | 0 su 4 (due serie) | 4 su 4 con il criterio precisato |
| non-serve-una-skill | 2 su 2 | 2 su 2 |
| documentazione-con-context7 (a mano) | - | 2 su 2 |

`context7-assente-ripiego-web` è sempre stato bocciato dal giudice. Il criterio è stato precisato **dopo** la prima serie (la versione va riportata solo se la documentazione ne indica una) e il caso ripetuto una volta; nella seconda serie il giudice contesta ancora la versione, una parte di pagina non letta e alcune frasi che alla rilettura risultano nella pagina ufficiale.
`eco prova` nega gli strumenti MCP: Context7 è stato misurato solo a mano, con il server chiamato `context7`; il connettore di claude.ai non è stato provato.

## Provato durante lo sviluppo
Tutti gli 8 casi, superati su una versione precedente: creazione completa, richiesta vaga, doppione, richiesta che non è una skill, istruzioni ostili, modifica con approvazione, prove non eseguibili, preparazione alla promozione.

## Non provato
- La versione 0.2.6: eseguiti solo i controlli automatici.
- La versione 0.2.5 su questa copia: eseguiti solo i controlli automatici.
- La versione 0.2.4, che cambia soltanto il nome della libreria: non è stata riprovata con il modello.
- La versione 0.2.3, che cambia il nome della libreria e aggiunge la nota su `python3`.
- I casi `doppione` e `richiede-approvazione` con i pacchetti nominati oggi: nelle prove il bersaglio era un altro.
- macOS e Linux.

## Come ripetere le prove
`eco prova creatore-skill --solo-piano` mostra i casi senza spendere nulla. Senza `--solo-piano` le prove consumano il tuo piano Claude: il comando chiede conferma.
