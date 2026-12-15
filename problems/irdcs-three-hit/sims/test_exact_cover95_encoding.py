#!/usr/bin/env python3
"""Exhaustive truth-table regression for the SAT cardinality encodings."""
import importlib.util
import itertools
import shutil
import subprocess
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
SPEC = importlib.util.spec_from_file_location("solver95", HERE / "solve_exact_2000_agent95.py")
MOD = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MOD)
CADICAL = shutil.which("cadical")
if not CADICAL:
    prefix = subprocess.run(["lean", "--print-prefix"], capture_output=True, text=True, check=True).stdout.strip()
    CADICAL = str(Path(prefix) / "bin" / "cadical")
assert Path(CADICAL).exists()


def solve_formula(build, assignment):
    with tempfile.TemporaryDirectory() as td:
        body = Path(td) / "body.cnf"
        full = Path(td) / "test.cnf"
        cnf = MOD.CNF(body)
        cnf.variables = 4
        build(cnf)
        for i, bit in enumerate(assignment, 1):
            cnf.add(i if bit else -i)
        cnf.close()
        full.write_text(f"p cnf {cnf.variables} {cnf.clauses}\n" + body.read_text())
        result = subprocess.run([CADICAL, "--sat", "-q", str(full)], capture_output=True, text=True)
        return result.returncode == 10


xs = [1, 2, 3, 4]
for bits in itertools.product((False, True), repeat=4):
    got = solve_formula(lambda c: c.amo(xs), bits)
    assert got == (sum(bits) <= 1), ("amo", bits, got)
    def exact_two(c):
        states = c.threshold(xs, 3)
        c.require(states[2], True)
        c.require(states[3], False)
    got = solve_formula(exact_two, bits)
    assert got == (sum(bits) == 2), ("threshold", bits, got)
print("PASS: AMO and exact-two threshold encodings agree on all 16 assignments")
