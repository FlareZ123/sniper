#!/usr/bin/env python3
"""Inspect the pinned A4 source for the exact singleton-center threshold routine."""
import ast
from pathlib import Path
import tarfile
import tempfile

ROOT = Path(__file__).resolve().parents[2]
ARCHIVE = ROOT / "sims" / "Six27A4.tar.gz"
with tempfile.TemporaryDirectory() as td:
    with tarfile.open(ARCHIVE, "r:gz") as tf:
        tf.extractall(td)
    for py in sorted(Path(td).rglob("*.py")):
        source = py.read_text()
        tree = ast.parse(source)
        for node in ast.walk(tree):
            if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)) and (
                "threshold" in node.name or "trace_bound" in node.name
            ):
                print(f"\n--- {py.name}:{node.name} lines {node.lineno}-{node.end_lineno} ---")
                print("\n".join(source.splitlines()[node.lineno-1:node.end_lineno]))
