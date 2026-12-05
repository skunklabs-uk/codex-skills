#!/usr/bin/env bash
set -euo pipefail

# Compatibility entry point: the archived workflow must no longer be installed.
if [[ "${1:-}" == "--help" && "$#" -eq 1 ]]; then
  cat <<'USAGE'
setup-workflow-guardrails.sh è ritirato e non modifica il progetto.
Per le installazioni correnti consultare README.md e gli installer in scripts/.
Preservare le istruzioni specifiche del progetto.
USAGE
  exit 0
fi

printf '%s\n' 'ERROR: workflow-guardrails è ritirato; nessun file modificato e nessun agente avviato. Consultare README.md.' >&2
exit 2
