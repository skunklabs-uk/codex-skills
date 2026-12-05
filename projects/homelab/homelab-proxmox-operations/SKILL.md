---
name: homelab-proxmox-operations
description: "Usa quando un’operazione Homelab interessa nodi Proxmox, PBS, Ceph, VM o rete di management."
---

# Proxmox Homelab

Leggi la [policy applicativa](https://github.com/skunklabs-uk/homelab/blob/main/doc/application-criticality.md) e i runbook pertinenti sotto `doc/`: manutenzione, installazione nodi, rete Proxmox, cluster, Ceph/RBD, VM K3s e PBS/offsite. La policy governa le tolleranze; runbook e codice descrivono l'implementazione effettiva. Verifica i percorsi correnti dall'indice, non da un titolo storico.

Prima di interventi identifica nodo e VM/LXC/disco senza ambiguità, quorum, capacità dei nodi residui, stato Ceph e dipendenze delle VM K3s. Usa le evidenze di backup/recupero pertinenti al cambiamento, senza imporre un nuovo drill a ogni reboot. L'assenza di un warning in documentazione non è prova di salute live.

Non modificare rete da remoto senza console/rollback. Non cancellare dischi, pool, VM o snapshot PBS senza richiesta esplicita. Reboot e manutenzione devono preservare quorum, accesso ai dati e recuperabilità, applicando le tolleranze delle classi ai workload coinvolti. Non trasformare disponibilità continua di ogni applicazione, salute non degradata durante un fermo previsto o preservazione di ogni processo in prerequisiti generali.

Riporta osservazioni reali e condizioni residue. Ferma il passo dipendente se manca una condizione necessaria a identificare il target, preservare quorum e dati o recuperare il nodo; un disservizio ammesso dalla policy non è un blocco. Per rete usa `homelab-network-readiness`; per backup e storage i rispettivi runbook.
