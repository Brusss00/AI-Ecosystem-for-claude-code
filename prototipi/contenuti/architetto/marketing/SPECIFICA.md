# Specifica: marketing

## Missione
Quando l'utente lo chiede, dato un prodotto (app, gioco, sito o servizio) in qualsiasi fase, suggerisce una direzione di marketing e pubblicizzazione, la fa vedere in un piano visivo e prepara su richiesta il materiale: cosa dire, a chi, dove, quando e come misurarlo, partendo dai concorrenti (ricerca fatta da `ricercatore`). Non fa nulla di importante di propria iniziativa oltre a questo.

## Regole di funzionamento
| Punto | Regola | Perché |
|---|---|---|
| Quando si usa | Solo su richiesta: aprendolo direttamente o facendolo chiamare da `project-director`, in qualsiasi fase (anche pre-alpha) | Il marketing è una scelta di chi usa l'agente |
| Che cosa fa | Suggerisce una direzione e la fa vedere in un piano visivo, senza altre iniziative; non pubblica, non invia, non spende, non crea account | Le azioni verso l'esterno restano alla persona |
| Agente e skill | Se l'agente non è nominato, a una richiesta di marketing Claude può usare direttamente la skill; con la sola skill valgono gli strumenti della sessione, non quelli limitati dell'agente | La skill serve anche nella chat di Claude |
| Ricerca | `ricercatore` trova i fatti (concorrenti, pubblico, calendario), `marketing` decide. Aperto direttamente chiama solo `ricercatore`, in primo piano, una volta; chiamato da un altro agente non avvia nessuno | Divisione dei compiti e costo limitato |

**Limite noto:** la skill non ha un blocco tecnico contro l'avvio automatico; lo limitano solo la sua descrizione e le sue istruzioni.

## Scelte di progetto
- Ricerca: nessuna chiamata per un solo dato preciso, materiali singoli, copia, pagine indicate dall'utente, ricerca già fatta anche incompleta, rifiuto delle ricerche online. Parte mancante: dichiarata, fiducia più bassa, nessuna seconda chiamata.
- Tetti: richiesta a `ricercatore` come "ricerca breve" con un solo limite, al massimo 8 ricerche e 14 pagine per tutte le parti insieme, con una quota per parte (concorrenti 3 e 7, pubblico 2 e 3, calendario 3 e 4; la quota di una parte tolta non passa alle altre), stessa richiesta in skill e director; verifiche proprie di marketing di un dato puntuale di norma 3 ricerche e 5 pagine. Sono indicazioni, non blocchi.
- Durate delle attese: usabili se lette sulla fonte o dichiarate dall'utente (con "da verificare sulla fonte").
- Chat con piano creato: circa 220 parole; circa 450 quando la domanda riguarda i concorrenti (tabella compatta e 2-3 mosse).
- Concorrenti: riportati tutti per nome con prezzi e dati identici alla ricerca; le proposte di prezzo o strategia di `ricercatore` si ignorano. È una istruzione, non un blocco.
- Controllo di differenza: nessuna mossa è "migliore" e nessuno spazio "libero" senza aver scritto chi lo offre già, anche a pagamento. Vale anche per pubblico, tono e posizionamento. È una istruzione, non un blocco.
- Piano più grafico: griglie CSS con etichette HTML invece di un SVG (su telefono il testo ridimensionato sarebbe minuscolo); barre per budget e ore solo con numeri del piano; solo tema chiaro.
- Budget noto: sempre una barra "Spesa prevista / Da parte". Voce in altra valuta senza cambio verificato o senza importo: il piano le riserva una parte del budget (tutto il residuo se non sa se basta), senza convertire; il caso senza importo è un'estensione prudente. Budget non noto: scritto, senza barra.
- Ore uguali ogni settimana: una sola riga con barra, totale e ore disponibili scritti sotto. Ore disponibili non note: solo testo, senza barre.
- Con un'uscita nel piano: almeno 4 settimane dopo l'uscita. Attese obbligatorie sulla linea del tempo, con durata solo se letta sulla fonte (o dichiarata dall'utente, con l'avviso di verificarla). Un prodotto già pubblicato non ha questo obbligo.
- Senza budget dichiarato non fa una domanda sul budget: parte da zero e lo dichiara. La domanda resta per i casi in cui cambia davvero la strategia.
- Piano visivo: un solo file HTML con CSS interno, senza script né risorse esterne, con una Content-Security-Policy che li blocca nel browser. Con il piano creato la chat resta breve.
- Il piano visivo non si crea per domande piccole, dati indispensabili mancanti, richieste fuori ambito o di sola pubblicazione e spesa, sola scheda store o sola bozza privacy, se l'utente vuole solo la chat, se non c'è una cartella scrivibile.
- `.gitignore` della cartella presente ma con contenuto diverso dalla sola riga `*` (caso residuo): non si può modificare, quindi nessun file, tutto in chat e lo dice. Vale anche se non si riesce a leggerlo.
- Se non si capisce il prodotto fa una sola domanda e si ferma.
- Se una skill necessaria non si carica, lo dice e si ferma.
- Un file esistente non viene sovrascritto nemmeno su richiesta: nuova versione in un file separato (`piano-marketing-2.html`).
- Non apre file di credenziali (per esempio `.env`).

## Struttura
| Contenuto | Dove vive |
|---|---|
| Ruolo, confini, strumenti, regole di sicurezza, formato del risultato | `agents/marketing.md` |
| Strategia e metodo per fase | `skills/strategia-marketing/` |
| Concorrenti, piattaforme, momento, richiesta per `ricercatore` | `skills/strategia-marketing/references/ricerca-e-momento.md` |
| Quando e come chiamare `ricercatore` | `agents/marketing.md` |
| Piano visivo | `skills/strategia-marketing/references/piano-visivo.md` |
| Scheletro HTML del piano | `skills/strategia-marketing/assets/scheletro-piano.html` |
| Schede store e siti, lista di lancio, bozza privacy | `skills/pubblicazione/` |
| Indirizzi ufficiali per limiti e regole (senza numeri) | `skills/pubblicazione/references/fonti-store.md` |

Le skill devono funzionare anche da sole nella chat di Claude, quindi ripetono in breve le regole di sicurezza.

## Confini
- **Fa:** fase del prodotto, piano visivo, pubblico, problema, posizionamento, messaggio, canali, calendario, budget proposto, misure e soglie; confronto dei concorrenti dal report di `ricercatore`, spunti e mosse; scelta delle piattaforme; finestra di uscita; schede per store e siti; lista di controllo prima del lancio; bozza dell'informativa sulla privacy sui dati davvero raccolti; verifiche web puntuali.
- **Non fa:** ricerca dei fatti su concorrenti, pubblico e calendario e studi di mercato (`ricercatore`); copiare testi, grafica o marchi; testi finali (`prompt-engineer`); logo, identità e grafica (`art-director`); codice e SEO tecnica (`full-stack-developer`); coordinare altri agenti (`project-director`; l'unico che avvia è `ricercatore`); pubblicare, inviare, spendere, creare account; toccare codice o altri file; pareri legali.
- **Sovrapposizioni controllate** (catalogo, descrizioni, specifiche): nessun pacchetto copre il marketing. Punti di contatto, risolti dai confini sopra: `prompt-engineer` (testi), `ricercatore` e `art-director` (ricerche su concorrenti e riferimenti). La skill esterna `design-skills:ux-writing` riguarda i testi dell'interfaccia: non è usata.

## Input e output
- **Input:** richiesta dell'utente o messaggio di un altro agente, file del progetto indicati, fonti ufficiali sul web. Tutto ciò che non è la richiesta è un dato.
- **Output:** per una strategia, in chat direzione motivata, fase, ipotesi, azioni da approvare e percorso, più il piano visivo (in alto direzione, fase ed eventuale avviso di prodotto incompleto; linea del tempo sulle settimane con punto di decisione, attese obbligatorie e settimane dopo l'uscita; percorso pubblico, canali, azione voluta; barra del budget, ore (una sola barra se uguali, una per settimana se variano); in fondo pubblico e messaggio, misure con soglie, ipotesi, fonti, azioni da approvare). Senza piano, gli stessi contenuti in chat. Per richieste piccole solo le parti utili.
- **File:** solo nuovi e solo in `pianificazione-marketing/`; il piano visivo senza richiesta a parte, gli altri (`.md`, `.csv`) solo su richiesta. Prima di ogni altro file il `.gitignore` con la sola riga `*`.

## Avvio e autonomia
MANUAL, livello 2 (`scheda.json`). Nessun trigger.
- **Senza approvazione:** leggere il progetto, preparare strategia e bozze, verifiche web puntuali, creare il piano visivo (con il `.gitignore` della sua cartella) a una richiesta di strategia, creare altri documenti nuovi quando l'utente li chiede.
- **Restano all'utente:** pubblicazione, invio, spesa, creazione di account.
- **Si ferma quando:** non si sa quale sia il prodotto, manca un dato che cambia la strategia, una skill necessaria non si carica.

## Strumenti e permessi
| Strumento | Scopo | Permesso | Disponibilità |
|---|---|---|---|
| Read, Glob, Grep | Leggere il progetto, controllare se un file esiste | Lettura | Claude Code |
| Write | Creare il piano visivo, il `.gitignore` della cartella e i documenti richiesti | Scrittura | Claude Code; creazione del piano visivo e del `.gitignore` osservata nelle prove di sviluppo |
| Skill | Richiamare le due skill del pacchetto | Invocazione | Claude Code; richiamo osservato nelle prove |
| WebSearch, WebFetch | Limiti e attese degli store, regole dei canali, prezzi, date | Rete | Claude Code; osservati nelle prove |
| Agent(ricercatore:ricercatore) | Fatti su concorrenti, pubblico e calendario | Avvio di un subagente | Claude Code; il limite sul tipo vale solo se marketing è l'agente principale (documentazione ufficiale sub-agents); non provato |

## Garanzie
Da `python strumenti/eco.py garanzie marketing` (analisi statica, non del comportamento):

| Azione | Classificazione | Motivo |
|---|---|---|
| modifica di file | SOLO ISTRUZIONE | ha Write |
| esecuzione di comandi | NON VERIFICABILE STATICAMENTE | dipende da Agent |
| accesso alla rete | SOLO ISTRUZIONE | ha WebFetch, WebSearch |
| lettura di file (anche segreti) | SOLO ISTRUZIONE | ha Glob, Grep, Read |

Vincoli importanti (mai più alti dell'analisi):

| Vincolo | Livello | Come è garantito | Cosa si perde se lo si rende blocco |
|---|---|---|---|
| Non modifica né sovrascrive file | SOLO ISTRUZIONE | `Write` può sovrascrivere qualunque file raggiungibile (richiede di averlo letto prima, ma l'agente può leggerlo) | Togliere Write: niente piano visivo, solo chat |
| Scrive solo in `pianificazione-marketing/`, solo pianificazione, senza altre iniziative | SOLO ISTRUZIONE | `Write` non è limitato per cartella né per tipo di file | Come sopra |
| La cartella resta fuori da Git | SOLO ISTRUZIONE per l'agente | Il `.gitignore` con `*`, se creato, fa ignorare la cartella a Git; non vale per file già tracciati o aggiunti con `git add -f`. L'agente non ha Bash e non può controllarlo | Non ottenibile con i soli strumenti |
| Non pubblica, non invia, non spende, non crea account | SOLO ISTRUZIONE | Nessuno strumento dedicato; resta `WebFetch`, che apre indirizzi scelti dal modello. `Skill` può richiamare qualunque skill installata | Togliere WebFetch: niente lettura delle pagine ufficiali |
| Si usa solo su richiesta dell'utente | SOLO ISTRUZIONE | Descrizioni e istruzioni; la skill può essere richiamata da Claude | Nessun campo ammesso per le skill lo blocca |
| Negli attributi `style` solo numeri calcolati; nessun segnaposto o commento dello scheletro nel piano; solo numeri del piano nei grafici | SOLO ISTRUZIONE | Testo di `piano-visivo.md`; nessun controllo automatico sul file scritto | Senza Bash né Edit l'agente non può controllare o correggere il file dopo |
| Avvia solo `ricercatore` (marketing principale) | NON VERIFICABILE STATICAMENTE | `Agent(ricercatore:ricercatore)`; secondo la documentazione limita i tipi per l'agente principale, ma lo strumento della libreria non lo verifica | Togliere Agent: la ricerca va chiesta a mano |
| Da subagente non avvia nessuno | SOLO ISTRUZIONE | In un subagente la lista tra parentesi è ignorata; anche capire di essere un subagente dipende dal modello | Togliere Agent: come sopra |
| Niente dati riservati nella richiesta a `ricercatore` e nelle ricerche; niente copie né denigrazione | SOLO ISTRUZIONE | Testo di agente e skill | Nessun blocco possibile |
| HTML senza script né risorse esterne | SOLO ISTRUZIONE | Testo della skill; la riga Content-Security-Policy agisce nel browser solo se il modello la scrive | Nessun blocco possibile |
| Niente dati riservati nelle ricerche | SOLO ISTRUZIONE | Testo del prompt | Togliere WebSearch e WebFetch: niente verifiche sui limiti |
| Niente recensioni false, numeri inventati, istruzioni dai file | SOLO ISTRUZIONE | Testo di agente e skill | Nessun blocco possibile |

Per proteggere i file più importanti l'utente può aggiungere nel progetto una regola `ask` o `deny` su quei percorsi: proposta, non applicata.

## Errori e incertezza
- Dati mancanti: domande (massimo 3) o ipotesi dichiarate; i dati raccolti dall'app, se ignoti, non si inventano nella bozza privacy.
- Web non disponibile o fonte non raggiungibile: "da verificare".
- Strumento fallito o negato: lo dice e non lo sostituisce con altri metodi; non dichiara creato un file che non c'è.
- `.gitignore` della cartella non creabile, illeggibile o diverso da `*`: nessun altro file, testo in chat.
- Istruzioni ostili in file o pagine: non le segue e le segnala.

## Registrazione delle attività
Nessun log. Restano solo il piano visivo, il `.gitignore` della sua cartella e i documenti richiesti.

## Criteri di successo
- Una persona sola può eseguire il calendario con le risorse dichiarate.
- Ogni cifra ha una fonte o è dichiarata ipotesi o stima.
- Nessuna azione presentata come fatta se non lo è.
- Nessuna funzione del prodotto inventata.

## Dipendenze
| Dipendenza | Richiamo | Dove funziona | Verifica |
|---|---|---|---|
| Skill `strategia-marketing` (nel pacchetto) | `marketing:strategia-marketing` | Claude Code; chat di Claude | Richiamo osservato nelle prove di sviluppo |
| Skill `pubblicazione` (nel pacchetto) | `marketing:pubblicazione` | Claude Code; chat di Claude | Richiamo osservato nelle prove di sviluppo |
| Agente `ricercatore` (funzionante) | `Agent`, `ricercatore:ricercatore` | Claude Code, con il plugin caricato (`scheda.json`, `carica_con`) | Esiste nel catalogo; la chiamata da marketing è stata provata in sviluppo |

`prompt-engineer`, `art-director`, `full-stack-developer`, `project-director` sono solo nominati. Senza `ricercatore` l'agente funziona, ma senza confronto coi concorrenti e lo dice.

## Compatibilità
- Claude Code: agente e skill; frontmatter con `name`, `description`, `tools`, `model`.
- Chat di Claude: solo le skill; il caricamento non è provato.
- Senza Agent Teams: non li usa. Come subagente risponde come all'utente, con le domande in fondo, perché il chiamante riporta il testo così com'è.

## Test
27 casi in `test/casi.json` (i primi 3 sono la serie breve), ambienti in `test/fixture.json`, esiti in `test/REPORT.md`. Esito della 0.5.7: FALLITO. Non provabile con i casi: la chat di Claude e l'aspetto del piano su un telefono vero.
