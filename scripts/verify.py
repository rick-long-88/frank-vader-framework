#!/usr/bin/env python3
"""Check that manifest.json matches the checked-out submodule commits."""

import json
import subprocess
from pathlib import Path

root = Path(__file__).resolve().parent.parent
manifest = json.loads((root / "manifest.json").read_text(encoding="utf-8"))

errors = []
for component in manifest["components"]:
    path = root / component["path"]
    if not path.is_dir():
        errors.append(f"missing checkout: {component['path']}")
        continue
    actual = subprocess.check_output(
        ["git", "-C", str(path), "rev-parse", "HEAD"], text=True
    ).strip()
    if actual != component["commit"]:
        errors.append(
            f"{component['path']}: manifest {component['commit']} != checkout {actual}"
        )

if errors:
    for error in errors:
        print(f"FAIL: {error}")
    raise SystemExit(1)

print(f"OK: {len(manifest['components'])} component commits match manifest.json")
