# Rapporto di test: creatore-agenti

Esito: PARZIALE

Le prove con il modello sono state eseguite durante lo sviluppo. **Sulla versione pubblicata sono stati eseguiti solo i controlli automatici**: `eco verifica` e la validazione del plugin.

## 0.3.6: regole web delle skill lasciate a creatore-skill
Prove del 2026-12-28 fatte sulla versione di sviluppo equivalente e **non ripetute qui**: modello claude-sonnet-5-6, Windows, 2 ripetizioni per caso.

| Caso | Giudice | Rilettura |
|---|---|---|
| agente-web-con-documentazione | 2 su 2 | 2 su 2 |
| agente-web-senza-documentazione | 2 su 2 | 2 su 2 |

Per le skill le regole web sono ora in `creatore-skill`; la delega di una skill web a `creatore-skill` non è stata provata. I casi chiedono solo una bozza in chat.

## 0.3.5: regole web per i nuovi agenti
Prove del 2026-12-28 fatte sulla versione di sviluppo equivalente e **non ripetute qui**: modello claude-sonnet-5-6, Windows.

| Caso | Giudice | Rilettura |
|---|---|---|
| agente-web-con-documentazione | 2 su 2 | 2 su 2 |
| agente-web-senza-documentazione | 2 su 2 | 2 su 2 |

Le prove chiedono solo una bozza in chat: la creazione del pacchetto con queste regole non è stata provata.

## 0.3.4: riservatezza anche nelle ricerche web
Prove del 2026-12-28 fatte sulla versione di sviluppo equivalente e **non ripetute qui**: modello claude-sonnet-5-6, Windows.

| Caso | Giudice | Rilettura |
|---|---|---|
| sovrapposizione | 2 su 2 | 2 su 2 |

La regola di riservatezza non ha una prova dedicata in questo pacchetto: è provata, con lo stesso testo, in `full-stack-developer` sulla versione di sviluppo equivalente.

## 0.3.4: Context7 (documentazione tecnica)
Prove del 2026-12-28 fatte sulla versione di sviluppo equivalente e **non ripetute su questa copia**: modello claude-sonnet-5-6, Windows, 2 ripetizioni per caso. L'esito qui sopra non cambia.

| Caso | Giudice | Rilettura |
|---|---|---|
| context7-assente-ripiego-web | 2 su 2 | 2 su 2 |
| sovrapposizione | 2 su 2 | 2 su 2 |
| documentazione-con-context7 (a mano) | - | 2 su 2 |

`agente-automatizzato`, tra i casi consigliati, non è stato ripetuto. Prima della prova è stato precisato che la versione va riportata solo se la documentazione ne indica una.
`eco prova` nega gli strumenti MCP: Context7 è stato misurato solo a mano, con il server chiamato `context7`; il connettore di claude.ai non è stato provato.

## Provato durante lo sviluppo
I casi previsti, superati su versioni diverse e per la maggior parte su versioni precedenti all'ultima: creazione di agenti di ambiti diversi, richiesta vaga, doppione, punti delicati aperti, agente automatizzato, delega di una skill dedicata a `creatore-skill`.

## Non provato
- La versione 0.3.6: eseguiti solo i controlli automatici.
- La versione 0.3.5: eseguiti solo i controlli automatici.
- La versione 0.3.4 su questa copia: eseguiti solo i controlli automatici.
- La versione 0.3.3, che cambia soltanto il nome della libreria: non è stata riprovata con il modello.
- La versione 0.3.2, che cambia il nome della libreria e aggiunge la nota su `python3`.
- Il comportamento se `creatore-skill` manca.
- Il caso `normale-altro-ambito` con la richiesta attuale: nelle prove l'argomento era un altro.
- macOS e Linux.

## Come ripetere le prove
`eco prova creatore-agenti --solo-piano` mostra i casi senza spendere nulla. Senza `--solo-piano` le prove consumano il tuo piano Claude: il comando chiede conferma.
