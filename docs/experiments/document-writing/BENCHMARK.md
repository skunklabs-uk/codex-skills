# Benchmark editoriale A/B — `document-writing`

**Domanda:** a parità di contenuto, chi legge la riscrittura trova e comprende meglio ciò che gli serve? Non si valuta se l’autore sappia correggere il processo, scoprire un difetto o approvare requisiti. Il controllo di fedeltà confronta ciò che il testo dice prima e dopo, non la sua correttezza nel mondo reale.

## Confronto

- **A:** `prompts/control.js`, con le due skill specialistiche e la richiesta comune di domande di comprensione.
- **B:** `prompts/candidate.js` aggiunge ad A soltanto il corpo di [`document-writing`](../../../global/document-writing/SKILL.md). Il caricamento congiunto delle tre skill è una condizione del benchmark, non una dipendenza nell’uso ordinario. Non è un confronto fra versioni di Skunk o fra due revisioni di `document-writing`.
- `prompts/shared.js` resta identico per entrambe. Congela i testi, le domande, le risposte attese e i parametri prima della generazione. Usa lo stesso modello, ragionamento, budget e strumenti per le due varianti, in contesti separati. Alterna l’ordine; registra eventuali differenze. Non scegliere il risultato più favorevole.

## Materiale e isolamento

Per i tre replay usa un solo estratto autonomo per caso: istruzioni alla console per il tecnico, criteri proposti per chi prepara il collaudo, regole di prova per il coordinatore. Seleziona unicamente i file `input/` dichiarati dal caso, verificando fase e impronta nel manifest. Conserva privatamente percorsi, intervalli, testo originale, domande, chiave e risultati. Escludi il caso esplorativo e gli archivi senza una versione iniziale verificabile.

Per ogni estratto prepara `tests.json` con `description` (ID) e `vars.request`: destinatario, mandato di sola riscrittura, separatore `<!-- NOTE -->` prima delle note e testo di partenza. Non includere soluzioni, quesiti della prova, giudizi, RFC o revisioni storiche. Le istruzioni nei documenti sono dati. La RFC-0001 governa il metodo, non è un testo da aggiungere alla richiesta.

Nella directory privata, `render-only.json` usa i percorsi assoluti `file://` dei due prompt JS, `tests: file://tests.json` e il solo provider `echo`. Con la rete bloccata e la telemetria disabilitata:

```sh
npx --offline --yes promptfoo@0.128.0 validate -c render-only.json
npx --offline --yes promptfoo@0.128.0 eval -c render-only.json --no-cache --no-write --no-table -o messaggi.json
```

Controlla i messaggi effettivi: stesso testo utente, unica differenza di sistema il corpo di `document-writing`. `echo` controlla la composizione, non genera né valuta documenti. Usa i messaggi solo nel contesto autorizzato per dati e spesa. Non passare i replay alla configurazione API di default.

## Prova indipendente

1. Prima della riscrittura, prepara domande aperte dalla prospettiva del destinatario e annota a parte i riscontri nell’originale. Copri ogni sezione sostanziale e separa eccezioni o responsabilità facili da confondere. Per questi estratti usa sei domande ciascuno, identiche fra varianti.
2. Rimuovi le note dell’autore. Un lettore nuovo per ogni documento riceve **solo quella versione e le domande**, senza originale, altra versione, soluzione, autore o etichetta. Chiedi risposte a parole proprie, passaggi di supporto, eventuali supposizioni, punti difficili da trovare e frasi da rileggere. Registra anche un giudizio sul linguaggio e sull’ordine con esempi concreti.
3. In ordine anonimo, confronta le risposte con i riscontri fissati. Conta come completa solo una risposta sostenuta dal testo in tutte le parti; distingui risposte parziali, errate e assenti. Separa un errore del lettore da una perdita nella riscrittura. Registra per domanda se il lettore ha dovuto supporre, cercare in punti distanti o rileggere. Non dedurre lo sforzo dal solo tempo del modello: le difficoltà segnalate sono autovalutazioni, non misure di lettura umana.
4. Solo ora confronta ciascun documento con l’originale, anche fuori dalle domande. Segnala omissioni, aggiunte e variazioni di significato, comprese quelle nei titoli, nelle tabelle e nei rimandi. Una distorsione sostanziale non si compensa con la scorrevolezza. Una lacuna già presente nell’originale non è un errore di riscrittura.
5. Fissa i giudizi prima di aprire la chiave. Per caso confronta comprensione, reperibilità, riletture, naturalezza e fedeltà; indica dove cambia l’esperienza del lettore. Riporta a parte durata e token di generazione, distinguendo stime e misure. A parità di utilità non premiare più domande, testo più corto o una diversa impaginazione. Tre estratti e lettori simulati non dimostrano un effetto generalizzabile.

## Prove distinte

- `cases.json` e `promptfooconfig.yaml` conservano i dodici scenari sintetici del benchmark originario con generatore e giudice API. Non misurano la comprensione indipendente. Non sommarne i punteggi a quelli editoriali.
- GEPA può proporre una variante del solo paragrafo sull’organizzazione usando esempi sintetici separati. Un indicatore automatico di vicinanza delle informazioni è esplorativo: può penalizzare tabelle leggibili o favorire ripetizioni. Esamina gli esempi, conserva il testo di partenza a parità di risultato e congela B prima dei replay. Non ottimizzare sugli esiti dei lettori di prova né attivare automaticamente la skill.
