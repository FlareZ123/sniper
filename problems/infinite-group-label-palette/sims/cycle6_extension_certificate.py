#!/usr/bin/env python3
"""Generate exact LRAT certificates for the six-symbol 5-cycle extension.

Usage: python3 cycle6_extension_certificate.py CADICAL OUTPUT_DIR

A SAT model would be an unsatisfiable local cycle-CSP instance. The generator
fixes the first nearest-forbidden 4-set to one representative of each S_6
orbit; all other nearest sets and all far types are free. Far types are
'equality forbidden' or one ordered distinct pair. Omitting a far constraint
only weakens the instance, so it is enough to consider exactly one far type.
"""
from __future__ import annotations
import itertools
import subprocess
import sys
from pathlib import Path

A = range(6)
PAIRS = [(a, b) for a in A for b in range(a, 6)]
FAR = [None] + [(a, b) for a in A for b in A if a != b]
N_NEAR = len(PAIRS)
N_FAR = len(FAR)
VARS_PER_SITE = N_NEAR + N_FAR


def orbit_reps():
    perms = list(itertools.permutations(A))
    remaining = set(itertools.combinations(PAIRS, 4))
    assert len(remaining) == 5985
    reps = []
    while remaining:
        rep = min(remaining)
        reps.append(rep)
        orbit = {
            tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in rep))
            for p in perms
        }
        remaining -= orbit
    assert len(reps) == 35
    return reps


def cnf(rep):
    n = 5
    v = lambda i, k: 1 + VARS_PER_SITE * i + k
    clauses = []
    for i in range(n):
        near = [v(i, j) for j in range(N_NEAR)]
        far = [v(i, N_NEAR + j) for j in range(N_FAR)]
        # Exactly four nearest unordered pairs are forbidden.
        for omitted in itertools.combinations(near, 3):
            clauses.append([x for x in near if x not in omitted])
        for chosen in itertools.combinations(near, 5):
            clauses.append([-x for x in chosen])
        # Exactly one far type is forbidden.
        clauses.append(far)
        for x, y in itertools.combinations(far, 2):
            clauses.append([-x, -y])

    for X in itertools.product(A, repeat=n):
        clause = []
        for i in range(n):
            p = tuple(sorted((X[i - 1], X[i])))
            clause.append(v(i, PAIRS.index(p)))
            f = (X[i - 1], X[(i + 1) % n])
            ftype = None if f[0] == f[1] else f
            clause.append(v(i, N_NEAR + FAR.index(ftype)))
        clauses.append(clause)

    for pair in rep:
        clauses.append([v(0, PAIRS.index(pair))])

    expected = 5 * (1330 + 20349 + 1 + 465) + 6**5 + 4
    assert len(clauses) == expected == 118505, len(clauses)
    return (f"p cnf {VARS_PER_SITE*n} {len(clauses)}\n" +
            "".join(" ".join(map(str, c)) + " 0\n" for c in clauses))


def main(cadical, output_dir):
    out = Path(output_dir)
    out.mkdir(parents=True, exist_ok=True)
    (out / "orbit-representatives.txt").write_text(
        "\n".join(f"{i}: {rep}" for i, rep in enumerate(orbit_reps())) + "\n"
    )
    for i, rep in enumerate(orbit_reps()):
        stem = out / f"5-{i}"
        cnf_path = stem.with_suffix(".cnf")
        lrat_path = stem.with_suffix(".lrat")
        cnf_path.write_text(cnf(rep))
        result = subprocess.run(
            [cadical, "--lrat", str(cnf_path), str(lrat_path)],
            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True
        )
        stem.with_suffix(".log").write_text(result.stdout)
        if result.returncode != 20 or not lrat_path.exists():
            raise RuntimeError(
                f"expected UNSAT/LRAT for orbit {i}, got exit {result.returncode}\n{result.stdout[-4000:]}"
            )
        print(f"LRAT generated 5-{i}", flush=True)


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    main(sys.argv[1], sys.argv[2])
