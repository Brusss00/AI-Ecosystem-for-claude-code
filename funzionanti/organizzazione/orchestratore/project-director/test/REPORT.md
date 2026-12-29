# Rapporto di test: project-director

Esito: FALLITO

Le prove con il modello sono state eseguite durante lo sviluppo. **Sulla versione pubblicata sono stati eseguiti solo i controlli automatici.**

## Provato sulla 0.8.4
3 casi su 24, una volta ciascuno, con `marketing` 0.5.7.
- `marketing-gioco-concorrenti`: NON SUPERATO. Il director riporta la risposta di marketing parola per parola; il difetto è di forma e sta in marketing.
- `marketing-su-richiesta`: il giudice automatico non è stato eseguito (limite d'uso). Alla rilettura una sola ricerca, poi marketing, risposta riportata per intero, nessun errore vero.
- `marketing-non-proposto`: NON SUPERATO per il giudice automatico. Marketing non è proposto; il giudice contesta titolo e descrizione per lo store affidati a `prompt-engineer`, che servono per pubblicare come chiesto: dubbio.

## Provato su versioni precedenti
Domande e piano prima di delegare, attesa del sì, delega vera ad altri agenti, revisione dopo il codice, file di riepilogo, risultato ostile di un agente, memoria con note isolate. La ricerca delle note è riuscita quando il progetto delle note era indicato nel `CLAUDE.md` dell'utente e fallita senza quella indicazione.

## Non provato
- Sulla 0.8.4 gli altri 21 casi, compreso `nessuna-delega-prima-del-si`.
- Marketing chiesto senza nominarlo, richiesta di eseguire i suggerimenti, marketing non caricato.

## Difetto noto
Con Basic Memory collegato e un riepilogo automatico che nomina un altro progetto, può cercare le note nel progetto sbagliato. Si evita scrivendo nel proprio `CLAUDE.md` quale progetto di memoria usare. Senza Basic Memory non si presenta.

## Come ripetere le prove
`eco prova project-director --solo-piano` mostra i casi senza spendere nulla. Senza `--solo-piano` le prove consumano il tuo piano Claude: il comando chiede conferma.
