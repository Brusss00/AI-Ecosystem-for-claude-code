# Changelog: art-director

## 0.2.4
- Documentazione tecnica: Context7 è il primo passo per la sola documentazione tecnica (riferimenti visivi, concorrenti e tendenze restano sul web); web su fonti ufficiali se Context7 manca o non basta; documentazione della versione usata, altrimenti attuale, e "non verificato" se non si può controllare.
- Aggiunti a `tools` i due strumenti di Context7, con i nomi del server `context7` e del connettore claude.ai.
- Solo l'agente; la skill è invariata.
- Garanzie: il blocco sull'esecuzione di comandi resta verificato, se `context7` è il servizio ufficiale: `eco.py garanzie` riconosce i due strumenti di Context7 come sola consultazione in rete.
- Riservatezza: il divieto di inviare dati privati vale per tutto ciò che esce dal PC (query di ricerca, indirizzi aperti, Context7); con dati privati si cerca in termini generici e, se non basta, si chiede all'utente.
- Agente accorciato: tolte le parti che ripetevano la skill; in breve in entrambi restano le regole di sicurezza e i limiti. Skill invariata.
- Casi di prova con file: dichiarano i propri materiali in `test/fixture.json`.
- Due casi nuovi. Non riprovata su questa copia: le prove sono state fatte sulla versione di sviluppo equivalente, vedi `test/REPORT.md`.

## 0.2.3
- Nuovo nome della libreria: AI-Ecosystem (for claude code). Comportamento invariato.

## 0.2.2
- Prima versione pubblicata.
- Istruzioni invariate rispetto alla versione di sviluppo; documenti e rapporto di test riscritti.
