#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
python3 - <<'PY'
from pathlib import Path
skill = Path("global/ask-skills/SKILL.md").read_text()
adapter = Path("global/ask-skills/agents/openai.yaml").read_text()
manifest = Path("config/global-skill-upstreams.tsv").read_text()
readme = Path("README.md").read_text()
assert "disable-model-invocation: false" in skill
assert "allow_implicit_invocation: true" in adapter
rows = [line.split("\t") for line in manifest.splitlines() if line and not line.startswith("#")]
by_name = {row[0]: row for row in rows}
expected_paths = {
    "chief-of-staff": "skills/in-progress/ea",
    "software-factory": "skills/in-progress/software-factory",
}
for name, expected_path in expected_paths.items():
    assert name in by_name, name
    assert by_name[name][1] == "https://github.com/mattpocock/skills.git"
    assert by_name[name][2] == by_name["ask-matt"][2]
    assert by_name[name][3] == expected_path
    assert f"| `{name}` |" in readme, name
print("Skill discovery contract passed (runtime metadata, approved beta paths, catalogue)")
PY
