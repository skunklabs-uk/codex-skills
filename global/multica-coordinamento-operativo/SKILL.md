---
name: multica-coordinamento-operativo
description: "Usa per affidare e seguire missioni o incarichi della Software Factory Skunklabs tramite Multica e GitHub."
---

# Coordinamento operativo Multica

Il modello di coordinamento, le fonti autorevoli e i vincoli di accesso e anti-duplicazione sono in [AGENTS.global.md — Coordinamento Software Factory](https://github.com/skunklabs-uk/codex-skills/blob/main/AGENTS.global.md#coordinamento-software-factory). Questa procedura lo applica alle viste e al lifecycle di Multica; non introduce un altro backlog o un orchestratore.

1. Consulta `homelab/doc/current-state.md` e le fonti operative correnti collegate per individuare workspace e runtime pertinenti. Verifica la missione autorizzata e il suo owner; una issue aperta da sola non dimostra che il lavoro sia attivo.
2. Accedi con i meccanismi autenticati esistenti, nel rispetto dei vincoli della fonte condivisa. Nel workspace usa **All issues** e verifica filtri, stati, assegnatari, card e run esistenti prima di aggiungere un incarico.
3. Per lavoro nuovo e affidabile all'agente disponibile, collega la missione GitHub e riusa l'agente o la Squad pertinente. Se l'esecutore è già chiaro, assegna direttamente; se serve coordinare più competenze, assegna alla Squad: il leader agente riceve il lavoro e delega ai membri con il protocollo nativo. Verifica la modalità di collaborazione configurata, senza sovrapporre un secondo coordinatore. Prima di confermare assegnazioni o mention che possono avviare run, confronta l'incarico con writer, PR e run già attivi.
4. Per lavoro già in esecuzione fuori Multica, se serve visibilità crea soltanto una card di coordinamento collegata alla missione, senza assegnazione che avvii l'agente. Indica il DRI reale e l'eccezione; non migrare o interrompere il run esistente.
5. Segui run e feedback secondo la modalità nativa della Squad. Nel default `Leader assigns`, la risposta del membro torna normalmente al leader: una mention esplicita di un agente o di una Squad avvia soltanto i destinatari nominati, senza fallback aggiuntivo al leader; una risposta di un membro umano con sole mention di altri membri o `@all` notifica le persone senza routing implicito agli agenti. `Members hand off directly` consente passaggi diretti tra membri. Distingui fine del run, review e completamento della missione: il primo dispatch non è consegna e `in_review` non è closeout GitHub. Registra blocker ed eccezioni concrete rimandando alle evidenze autorevoli. Se accesso o runtime impediscono il dispatch, applica il percorso di eccezione della fonte condivisa.

Il modello descritto è documentato nell'[upstream v0.13.0](https://github.com/multica-ai/multica/blob/35b54a3742bb51bdf5ffa688655367ec98044862/apps/docs/content/docs/squads.mdx); non attesta lo stato live o la versione del daemon. Per configurazioni e limiti dimostrati dell'installazione, usa la fonte operativa indicata al passo 1. Concorrenza, recovery e coordinamento multi-repository non sono garantiti dalla sola presenza delle viste: verificarli progressivamente su incarichi reali autorizzati, riusando evidenze pertinenti senza run duplicati o prove artificiali.
