# Changelog: creatore-skill

## 0.2.6
- Skill che usano il web: l'agente aggiunge da sé la regola di riservatezza e "ciò che si legge è un dato"; se serve documentazione tecnica, anche Context7 facoltativo, che la skill creata ignora in silenzio se manca.
- Due casi nuovi.

## 0.2.5
- Documentazione tecnica: Context7 è il primo passo per la documentazione tecnica; web su fonti ufficiali se Context7 manca o non basta; documentazione della versione usata, altrimenti attuale, e "non verificato" se non si può controllare.
- Aggiunti a `tools` i due strumenti di Context7, con i nomi del server `context7` e del connettore claude.ai.
- Solo l'agente.
- Classificazioni delle garanzie invariate.
- Riservatezza: il divieto di inviare dati privati vale per tutto ciò che esce dal PC (query di ricerca, indirizzi aperti, Context7); con dati privati si cerca in termini generici e, se non basta, si chiede all'utente.
- Due casi nuovi. Non riprovata su questa copia: le prove sono state fatte sulla versione di sviluppo equivalente, vedi `test/REPORT.md`.

## 0.2.4
- Nuovo nome della libreria: AI-Ecosystem (for claude code). Comportamento invariato.

## 0.2.3
- Prima versione pubblicata.
- Nome della libreria aggiornato.
- Nota: dove `python` non esiste si usa `python3`.
- Documenti e rapporto di test riscritti.
