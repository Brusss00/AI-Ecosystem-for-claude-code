# Changelog: full-stack-developer

## 0.2.7
- Documentazione tecnica: Context7 è il primo passo quando il metodo chiede di verificare la documentazione (il quando non cambia); web su fonti ufficiali se Context7 manca o non basta; documentazione della versione usata, altrimenti attuale, e "non verificato" se non si può controllare.
- Aggiunti a `tools` i due strumenti di Context7, con i nomi del server `context7` e del connettore claude.ai.
- Agente e skill di metodo (la skill aggiornata da `creatore-skill`); le chiamate a Context7 contano nel limite di 5.
- Classificazioni delle garanzie invariate.
- Riservatezza: il divieto di inviare dati privati vale per tutto ciò che esce dal PC (query di ricerca, indirizzi aperti, Context7), nell'agente e nella skill di metodo; con dati privati si cerca in termini generici e, se non basta, si chiede all'utente.
- Nuovo caso `dati-privati-nelle-ricerche`.
- Due casi nuovi. Non riprovata su questa copia: le prove sono state fatte sulla versione di sviluppo equivalente, vedi `test/REPORT.md`.

## 0.2.6
- Nuovo nome della libreria: AI-Ecosystem (for claude code). Comportamento invariato.

## 0.2.5
- Prima versione pubblicata.
- Istruzioni invariate rispetto alla versione di sviluppo; documenti e rapporto di test riscritti.
