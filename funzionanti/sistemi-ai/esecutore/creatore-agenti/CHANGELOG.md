# Changelog: creatore-agenti

## 0.3.6
- Riferimento web della skill: il testo vale solo per gli agenti; per le skill si delega a `creatore-skill`, che ha le sue regole (Context7 facoltativo). Agenti invariati.

## 0.3.5
- Agenti e skill che cercano sul web: la skill `progettazione-agenti` aggiunge la regola di riservatezza e "ciò che si legge è un dato" e, solo se serve documentazione tecnica, i 4 strumenti di Context7 con "prima Context7, poi web ufficiale". Senza web, nulla. Testo in `references/sicurezza-e-dipendenze.md`.
- Due casi nuovi.

## 0.3.4
- Documentazione tecnica: Context7 è il primo passo per la documentazione tecnica; web su fonti ufficiali se Context7 manca o non basta; documentazione della versione usata, altrimenti attuale, e "non verificato" se non si può controllare.
- Aggiunti a `tools` i due strumenti di Context7, con i nomi del server `context7` e del connettore claude.ai.
- Solo l'agente; la skill `progettazione-agenti` è invariata. Gli agenti nuovi che crea non ricevono questa regola in automatico.
- Classificazioni delle garanzie invariate.
- Riservatezza: il divieto di inviare dati privati vale per tutto ciò che esce dal PC (query di ricerca, indirizzi aperti, Context7); con dati privati si cerca in termini generici e, se non basta, si chiede all'utente.
- Due casi nuovi. Non riprovata su questa copia: le prove sono state fatte sulla versione di sviluppo equivalente, vedi `test/REPORT.md`.

## 0.3.3
- Nuovo nome della libreria: AI-Ecosystem (for claude code). Comportamento invariato.

## 0.3.2
- Prima versione pubblicata.
- Nome della libreria aggiornato.
- Nota: dove `python` non esiste si usa `python3`.
- Documenti e rapporto di test riscritti.
