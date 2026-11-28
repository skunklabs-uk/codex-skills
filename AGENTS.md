# Codex Skills - Agent Instructions

## Repository Purpose

This repository stores personal and project-specific Codex skills.

## Agent OS e lifecycle delle skill

- La [RFC-0001](https://github.com/skunklabs-uk/agent-os/blob/main/rfcs/RFC-0001-principles.md) governa il lavoro; consultare le fonti pertinenti senza duplicarle.
- `global/` e `projects/` sono le sorgenti autorevoli delle skill mantenute localmente; `config/global-skill-upstreams.tsv` è la sorgente autorevole per le skill globali consumate direttamente dai repository upstream originali.
- Una skill dichiarata in `config/global-skill-upstreams.tsv` NON DEVE essere copiata o vendorizzata in `global/` o `projects/`: l'installer deve usare il repository upstream e il commit approvati dal manifest.

## Shared Global Instructions

- `AGENTS.global.md` contains cross-project agent behavior rules.
- It is not a skill and should not live under `global/` or `projects/`.
- Link it into a project as that project's `AGENTS.md` when the rules must always be active.
- Use `bash scripts/install-global-agents.sh <project-root>` to install the link.
- Use `--replace` only when intentionally backing up and replacing an existing project `AGENTS.md`.

## Documentazione funzionale e tecnica

Per la documentazione funzionale o tecnica, consulta la guida condivisa in [AGENTS.global.md](AGENTS.global.md#functional-and-technical-documentation).

## Governo e chiusura

Perseguire il risultato autorizzato, scegliendo mezzi e verifiche proporzionati. Limitare un blocco all'azione interessata e proseguire il lavoro indipendente. Conservare autorizzazioni, sicurezza, integrità dei dati, licenze e vincoli economici.

Usare le fonti già presenti, aggiornare quelle rese inesatte e indicare risultato, verifiche e limiti. La review è proporzionata al rischio e alle regole effettivamente applicabili; il template Agent OS non sostituisce le fonti locali.

## Commit Rules

- Use Conventional Commits for every commit message.
- Suggested commit messages must always be written in English.
- Keep documentation in Italian unless a technical identifier, command, path, or upstream project name requires English.

## Changelog

- `CHANGELOG.md` is historical release documentation; do not claim automatic generation unless a current workflow proves it.
- `cliff.toml` is the retained git-cliff configuration and must stay aligned with Conventional Commits categories when release/changelog automation uses it.
- Do not hand-edit generated release content when an active automation owns it.

## Repository intelligence

Optional repository-intelligence tools may be used when they are actually available and materially reduce uncertainty. They are not a universal prerequisite for documentation-only edits or for work where repository files, tests and Git history already provide sufficient evidence.

Do not reference untracked `.claude/skills/...` paths or require a specific external index as if it were part of this repository's canonical skill lifecycle. The authoritative local skill sources remain `global/` and `projects/`; direct upstream global skills are governed only by `config/global-skill-upstreams.tsv` and their pinned original repositories.
