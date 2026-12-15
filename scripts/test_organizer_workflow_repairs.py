#!/usr/bin/env python3
"""Static, read-only checks for the eight workflow repairs.

Requires PyYAML and Bash. Does not execute workflow scripts or dispatch CI.
This check is not a claim that the mathematical computations succeed.
"""
import os
from pathlib import Path
import re
import subprocess
import sys
import yaml

class Loader(yaml.BaseLoader):
    pass

def unique_mapping(loader, node):
    result = {}
    for key, value in loader.construct_pairs(node, deep=True):
        if not isinstance(key, str) or key in result:
            raise ValueError(f"nonliteral or duplicate YAML key {key!r}")
        result[key] = value
    return result

Loader.add_constructor("tag:yaml.org,2002:map", unique_mapping)
FILES = [
    "agent130-cpdb11-review.yml",
    "agent20-clow-core9-hitting.yml",
    "agent40-invariant-three-rank3-shard.yml",
    "agent6-exterior-context-replay.yml",
    "agent74-rounding-fpt.yml",
    "au-rank7-width8-lean-agent94.yml",
    "k4-n10-lean-witness.yml",
    "agent113-forest-reverse-a41.yml",
]
EXPRESSION = re.compile(r"\$\{\{.*?\}\}", re.S)
ACTION = "./.github/actions/setup-pinned-lean"
ACTION_PATH = ".github/actions/setup-pinned-lean/action.yml"

def check(root):
    count = 0
    for name in FILES:
        obj = yaml.load((root / ".github/workflows" / name).read_text(), Loader=Loader)
        all_steps = [step for job in obj["jobs"].values() for step in job.get("steps", [])]
        for step in all_steps:
            assert step.get("uses") != "leanprover/lean4-action@v1", name
            if "run" not in step:
                continue
            assert isinstance(step["run"], str), name
            shell = step.get("shell", "bash")
            assert shell == "bash", (name, shell)
            proc = subprocess.run(
                ["bash", "--noprofile", "--norc", "-n"],
                input=EXPRESSION.sub("0", step["run"]),
                capture_output=True, text=True, timeout=5,
                env={"PATH": os.defpath, "LC_ALL": "C"},
            )
            assert proc.returncode == 0 and not proc.stderr, (name, proc.stderr)
            count += 1
        if name != "agent113-forest-reverse-a41.yml":
            assert sum(s.get("uses") == ACTION for s in all_steps) == 1, name
        if name in {"agent130-cpdb11-review.yml", "agent74-rounding-fpt.yml", "agent6-exterior-context-replay.yml"}:
            assert ACTION_PATH in obj["on"]["push"]["paths"], name
        if name == "agent130-cpdb11-review.yml":
            checkout = next(s for s in all_steps if s.get("uses") == "actions/checkout@v4")
            assert ".github/actions/setup-pinned-lean" in checkout["with"]["sparse-checkout"].splitlines()
        if name == "agent40-invariant-three-rank3-shard.yml":
            run = "\n".join(s["run"] for s in all_steps if "run" in s)
            assert "elan which lean" not in run and "command -v lean" in run
        if name == "agent113-forest-reverse-a41.yml":
            run = next(s["run"] for s in all_steps if s.get("name") == "Build and run the complete subset-norm sieve")
            body, remainder = run.split("python3 - <<'PY'\n", 1)[1].split("\nPY\n", 1)
            compile(body, "<inline Python in "+name+">", "exec")
            assert remainder.startswith("g++ ") and "\n./subsets75 " in remainder
    action = yaml.load((root / ACTION_PATH).read_text(), Loader=Loader)
    assert action["runs"]["using"] == "composite"
    assert "bin" in action["outputs"]
    print(f"PASS: {len(FILES)} workflows and {count} static Bash scripts; pinned action and heredoc wiring checked")

if __name__ == "__main__":
    check(Path(sys.argv[1]) if len(sys.argv) > 1 else Path("."))
