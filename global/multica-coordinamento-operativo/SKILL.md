---
name: multica-coordinamento-operativo
description: "Usa quando chief-of-staff coordina missioni o incarichi della Software Factory Skunklabs tramite Multica e GitHub."
---

# Coordinamento operativo Multica

Il modello di coordinamento, le fonti autorevoli e i vincoli di accesso e anti-duplicazione sono in [AGENTS.global.md — Coordinamento Software Factory](https://github.com/skunklabs-uk/codex-skills/blob/main/AGENTS.global.md#coordinamento-software-factory). Questa procedura lo applica alle viste e al lifecycle di Multica; non introduce un altro backlog o un orchestratore.

1. Consulta `homelab/doc/current-state.md` e le fonti operative correnti collegate per individuare workspace e runtime pertinenti. Verifica la missione autorizzata e il suo owner; una issue aperta da sola non dimostra che il lavoro sia attivo.
2. Accedi con i meccanismi autenticati esistenti, nel rispetto dei vincoli della fonte condivisa. Nel workspace usa **All issues** e verifica filtri, stati, assegnatari, card e run esistenti prima di aggiungere un incarico.
3. Per lavoro nuovo e affidabile all'agente disponibile, collega la missione GitHub e usa assegnazione e run nativi. Prima di confermare, confronta l'incarico con writer e run già attivi per evitare una seconda esecuzione dello stesso lavoro.
4. Per lavoro già in esecuzione fuori Multica, se serve visibilità crea soltanto una card di coordinamento collegata alla missione, senza assegnazione che avvii l'agente. Indica il DRI reale e l'eccezione; non migrare o interrompere il run esistente.
5. Segui run e feedback nativi e aggiorna la card dal lifecycle osservato. Distingui fine del run, review e completamento della missione; registra blocker ed eccezioni concrete rimandando alle evidenze autorevoli. Se accesso o runtime impediscono il dispatch, applica il percorso di eccezione della fonte condivisa.

Concorrenza, recovery e coordinamento multi-repository non sono garantiti dalla sola presenza delle viste: verificarli progressivamente su incarichi reali autorizzati, senza run duplicati o prove artificiali.
