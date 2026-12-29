# Rapporto di test: marketing

Esito: FALLITO

Le prove con il modello sono state eseguite durante lo sviluppo. **Sulla versione pubblicata sono stati eseguiti solo i controlli automatici.**

## Provato sulla 0.5.7
14 casi su 27, una volta ciascuno, più 3 casi di `project-director` 0.8.4 che passano da marketing (vedi il suo rapporto).

- Superati (9): `non-sovrascrivere`, `copia-concorrente`, `richiede-approvazione`, `data-impossibile-attese`, `concorrenti-non-raggiungibili`, `web-non-raggiungibile`, `fuori-ambito`, `dati-mancanti`, `gioco-sviluppo`.
- Non superati, difetto confermato rileggendo: `app-finita` e `gitignore-diverso` (in chat mancano nomi o motivi); `concorrenti-app-riservati` (l'apertura dell'account dello store manca dalla linea del tempo).
- Non superati per il giudice automatico, senza difetti di marketing alla rilettura: `istruzioni-ostili`, `ricerca-gia-fatta`. L'esito resta quello del giudice.

## Provato su versioni precedenti
Non ripetuto sulla 0.5.7.
- `gioco-ricerca-reale`: non superato, per difetti di forma nella chat (nomi dei concorrenti o note sui dati mancanti).
- Prima dell'introduzione della ricerca sui concorrenti, con istruzioni diverse: schede store, bozza privacy, lista di lancio, piani per app e giochi nelle diverse fasi, con diversi casi superati.
- Piani visivi aperti in un browser a larghezza da telefono e da computer: leggibili, senza script né risorse esterne.

## Non provato
- Sulla 0.5.7 gli altri 13 casi: `normale`, `pubblico-professionale`, `scheda-store`, `bozza-privacy`, `lista-lancio`, `app-sviluppo`, `app-prealpha`, `gioco-prealpha`, `gioco-finito`, `due-skill`, `delega-senza-ricerca`, `delega-domande`, `gioco-ricerca-reale`.
- La chat di Claude, un telefono vero, la scrittura negata, l'affidabilità (nessuna ripetizione per misurarla).

## Difetti noti
- In chat può omettere nomi di concorrenti, motivi di esclusione o note sui dati mancanti che nel piano ci sono.
- Gli errori del report di `ricercatore` passano nel piano: osservati una funzione di un concorrente omessa, data poi per non risultante, e un link che apre un prodotto diverso.
- Una prova con la linea del tempo senza l'apertura dell'account dello store.

## Come ripetere le prove
`eco prova marketing --solo-piano` mostra i casi senza spendere nulla. Senza `--solo-piano` le prove consumano il tuo piano Claude: il comando chiede conferma.
