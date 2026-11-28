---
name: ask-skills
description: "Usa quando la scelta di una skill utile è incerta, manca una capability o occorre valutare un nuovo workflow."
disable-model-invocation: false
---

# Ask Skills

Le skill sono strumenti facoltativi al servizio della missione autorizzata. Se il lavoro è chiaro e nessuna skill aggiunge valore, procedi direttamente.

## Selezione proporzionata

- Parti dalle istruzioni attive del progetto e dalle skill effettivamente disponibili nel runtime. Leggi la candidata pertinente prima di usarla; disambigua gli omonimi con repository e percorso, non solo con il nome interno.
- Se manca una capacità utile, consulta `README.md` e `config/global-skill-upstreams.tsv`: distinguono le skill approvate e installabili da quelle realmente attive. Per un gap concreto puoi cercare negli upstream originali; una candidata non approvata resta una proposta, non una capacità già disponibile.
- Rispetta l'invocazione manuale, anche quando il runtime nasconde la skill dall'elenco del modello: usa la discovery nativa per cercarla e suggeriscila senza invocarla implicitamente. Non presumere che Codex e OMP offrano gli stessi strumenti.
- Adatta e combina le tecniche utili senza vincoli di famiglia né cicli duplicati. Scope, fonti autorevoli, sicurezza, autorizzazioni, licenze e limiti economici prevalgono sui metodi upstream. Non presentare come eseguiti subagenti, review o verifiche che il runtime non consente; scegli un'alternativa adeguata e prosegui il lavoro indipendente.

Quando serve una proposta, indica brevemente provenienza, utilità, disponibilità e prerequisiti materiali mancanti. La discovery o un'incertezza non sono di per sé motivi per fermare una missione eseguibile.

**Chief-of-staff (solo su invocazione esplicita):** è responsabile del completamento del risultato autorizzato, non dell'espansione del processo. Delega, wiki, schedule, retro e modifiche all'ambiente servono solo quando utili, proporzionati e autorizzati; riusa le fonti esistenti e le prove sufficienti. Se un mezzo è bloccato, cerca un'alternativa più semplice; richiedi soltanto l'intervento umano indispensabile e continua il resto. Questa è l'unica integrazione locale: lascia invariata la skill upstream.

## Installazione e contesto

La presenza di `AGENTS.global.md` nel catalogo non dimostra che sia caricato: verifica il contesto effettivo solo quando rilevante. Non sostituire automaticamente le istruzioni del progetto; le convenzioni di collegamento e propagazione sono nel README.

Non installare né aggiornare skill senza autorizzazione. Per le skill gestite confronta nome e sorgente con il manifest e usa `bash scripts/install-local.sh <nome>` oppure `bash scripts/install-project.sh --no-global-agents <progetto> <root> <nome>`: preservano i collegamenti ai pin approvati, a differenza di installer generici. La selezione parziale non risolve dipendenze transitive; includi quelle necessarie o usa l'installazione globale completa. Dopo l'installazione riavvia Codex e OMP.

## Provenienza

Derivato ridotto di `mattpocock/skills`, `skills/engineering/ask-matt/SKILL.md`, commit `9603c1cc8118d08bc1b3bf34cf714f62178dea3b`. Resta locale per selezionare tra più cataloghi e contesti di progetto, non per riscrivere i framework. Motivazione nell'audit del 2026-09-08.
