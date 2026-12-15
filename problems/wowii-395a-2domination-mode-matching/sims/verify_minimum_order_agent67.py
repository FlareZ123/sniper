#!/usr/bin/env python3
"""Replay Agent49's exact finite SAT exclusion for the order-14 lower bound.

This invokes the committed incidence generators and checks every reported
formula count and every solver result. A timeout or unknown result is a failure.
"""
from concurrent.futures import ProcessPoolExecutor, as_completed
from time import monotonic
import z3
from independent_sat49 import incidence, leaf_assign, problem as independent_problem
from one_matching_sat49 import incidences, leaf_assign as one_leaf_assign, problem as one_problem
from z3ct49 import Solver

ROWS = [
    (11, 2, 2, 1, 7),
    (11, 2, 2, 2, 31),
    (12, 2, 2, 2, 16),
    (11, 3, 3, 1, 14),
    (11, 3, 3, 2, 77),
    (11, 3, 3, 3, 245),
]
TIMEOUT_MS = 600_000
WORKERS = 4

def solve_one(item):
    index, text = item
    solver = Solver(TIMEOUT_MS)
    solver.add(text)
    status, detail = solver.check()
    del solver
    return index, status, detail if status != "unsat" else ""

def check_independent(row):
    k, L, M, a, expected = row
    q = k // 2 + M - L
    texts = []
    for p in range(min(a, L) + 1):
        if a - p < 2 * (M - L + 1) - (k % 2):
            continue
        for rows, b in incidence(a, p):
            if b + (k - a - b) // 2 <= q or k - b <= q:
                continue
            c = k - a - b
            if c < 0:
                continue
            for lam in leaf_assign(rows, b, c, L, p):
                texts.append(independent_problem(k, L, M, rows, b, lam, q))
    assert len(texts) == expected, (row, len(texts), expected)
    return texts

def check_one_matching():
    k, L, M, a, q, expected = 11, 3, 3, 3, 6, 130
    texts = []
    skips = 0
    for low, la, rows, b in incidences():
        for lam in one_leaf_assign(la, b, k - a - b, L):
            text = one_problem(k, L, M, low, rows, b, lam, q)
            if text is None:
                skips += 1
            else:
                texts.append(text)
    assert len(texts) == expected, (len(texts), expected, skips)
    return texts

def run_batch(label, texts):
    started = monotonic()
    jobs = [(i + 1, text) for i, text in enumerate(texts)]
    counts = {"unsat": 0, "sat": 0, "unknown": 0}
    with ProcessPoolExecutor(max_workers=WORKERS) as pool:
        futures = [pool.submit(solve_one, job) for job in jobs]
        for future in as_completed(futures):
            i, status, detail = future.result()
            counts[status] = counts.get(status, 0) + 1
            if status != "unsat":
                raise AssertionError(f"{label} case {i}: {status}: {detail}")
            if i % 25 == 0:
                print(f"{label}: {i}/{len(jobs)} UNSAT", flush=True)
    assert counts == {"unsat": len(texts), "sat": 0, "unknown": 0}, counts
    print(f"{label}: {counts}; {monotonic()-started:.1f}s", flush=True)

def main():
    assert z3.get_version_string().startswith("4.13.3"), z3.get_version_string()
    print("Z3", z3.get_version_string(), flush=True)
    started = monotonic()
    for row in ROWS:
        run_batch(f"independent {row[:4]}", check_independent(row))
    run_batch("one-matching (11,3,3,3)", check_one_matching())
    print(f"PASS: all 520 exact formulas UNSAT in {monotonic()-started:.1f}s", flush=True)

if __name__ == "__main__":
    main()
