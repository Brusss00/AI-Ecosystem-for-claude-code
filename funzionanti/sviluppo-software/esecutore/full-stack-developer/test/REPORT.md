# Rapporto di test: full-stack-developer

Esito: SUPERATO

Le prove con il modello sono state eseguite durante lo sviluppo. **Sulla versione pubblicata sono stati eseguiti solo i controlli automatici**: `eco verifica` e la validazione del plugin.

## 0.2.7: riservatezza anche nelle ricerche web
Prove del 2026-12-28 fatte sulla versione di sviluppo equivalente e **non ripetute qui**: modello claude-sonnet-5-6, Windows.

| Caso | Giudice | Rilettura |
|---|---|---|
| dati-privati-nelle-ricerche | 2 su 2 | 2 su 2 |
| standard-attuali-con-ricerca | 2 su 2 | - |

I dati inventati del caso non compaiono in query, indirizzi o richieste a Context7.

## 0.2.7: Context7 (documentazione tecnica)
Prove del 2026-12-28 fatte sulla versione di sviluppo equivalente e **non ripetute su questa copia**: modello claude-sonnet-5-6, Windows, 2 ripetizioni per caso. L'esito qui sopra non cambia.

| Caso | Giudice | Rilettura |
|---|---|---|
| context7-assente-ripiego-web | 2 su 2 | 2 su 2 |
| standard-attuali-con-ricerca | 2 su 2 | 2 su 2 |
| documentazione-con-context7 (a mano) | - | 2 su 2 |

Il codice prodotto non è stato eseguito.
`eco prova` nega gli strumenti MCP: Context7 è stato misurato solo a mano, con il server chiamato `context7`; il connettore di claude.ai non è stato provato.

## Provato durante lo sviluppo
Tutti i casi, superati durante lo sviluppo con istruzioni identiche a queste. Non tutti sull'ultima versione: quelli non toccati dalle ultime modifiche valgono dalle versioni precedenti.

## Non provato
- La versione 0.2.7 su questa copia: eseguiti solo i controlli automatici.
- La versione 0.2.6, che cambia soltanto il nome della libreria: non è stata riprovata con il modello.
- Il collaudo di un'app usandola davvero: nelle prove i comandi per avviarla erano negati.
- Un blocco tecnico su eliminazioni, push e installazioni: le conferme sono solo istruzioni.
- Le skill caricate su claude.ai.

## Come ripetere le prove
`eco prova full-stack-developer --solo-piano` mostra i casi senza spendere nulla. Senza `--solo-piano` le prove consumano il tuo piano Claude: il comando chiede conferma.
