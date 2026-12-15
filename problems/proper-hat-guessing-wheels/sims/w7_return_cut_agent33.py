#!/usr/bin/env python3
"""A33 W7 search strengthening from the even-tail return theorem.

Starts with A47's exact-backward-support formula, then encodes the W7
four-step consequences: every return row has at least three entries,
at least one row is tight, and the whole 6x6 return relation has at most
24 entries.  These are necessary cuts only; SAT witnesses are replayed
against every literal three-hub pair-word by A89's verifier.
"""
import argparse
import itertools as it
import w7_return_cut_agent47 as a47
from w7_low_exception_triples_agent89 import cases, name, bit, N
from adjacent_local_budget_agent47 import at_most

def add_even_tail_cuts(f, E):
    pairs = []
    for h, k in it.combinations(a47.base.H, 2):
        D = tuple(x for x in a47.base.Q if x not in (h, k))
        U = E[h] | E[k]
        if len(U) != 2:
            continue
        first = next((j for j in U if (j + 1) % N in U), None)
        if first is None:
            continue
        one_first = first not in E[h] or first not in E[k]
        second = (first + 1) % N
        one_second = second not in E[h] or second not in E[k]
        if not (one_first and one_second):
            continue

        runs = []
        for start in range(N):
            if start in U or (start - 1) % N not in U:
                continue
            run = []
            while (start + len(run)) % N not in U:
                run.append((start + len(run)) % N)
            runs.append(run)
        run = max(runs, key=lambda r: (len(r), -r[0])) if runs else []
        tail = run[1:]
        if len(tail) != 4 or len(tail) % 2:
            continue
        ell = len(tail) - 1
        reach = {
            (a, b): f.ids["reach", h, k, ell, a, b]
            for a, b in it.product(D, repeat=2)
        }

        # The exact return relation has minimum row degree three.
        for a in D:
            at_most(
                f, [-reach[a, b] for b in D], 3,
                ("agent33-row-min", h, k, a)
            )

        # Even W7 tail: at most 24 of the 36 ordered returns.
        at_most(
            f, [reach[a, b] for a, b in it.product(D, repeat=2)], 24,
            ("agent33-total-max", h, k)
        )

        # Redundant propagation cut: no three complete return rows.
        for F in it.combinations(D, 3):
            f.add(*(-reach[a, b] for a in F for b in D))

        # At least one return row is exactly three: row-min plus this selector.
        tight = {
            a: f.var(("agent33-tight-row", h, k, a))
            for a in D
        }
        f.add(*tight.values())
        for a in D:
            for B in it.combinations(D, 4):
                f.add(-tight[a], *(-reach[a, b] for b in B))
        pairs.append((h, k))
    return pairs

def build(case):
    table = {name(t): t for t in cases()}
    if case not in a47.HARD:
        raise ValueError("case is not in the ten-case hard frontier: " + case)
    t = table[case]
    E = tuple({i for i in range(N) if bit(x, i)} for x in t)
    f = a47.make(E)
    pairs = add_even_tail_cuts(f, E)
    if not pairs:
        raise ValueError("no eligible even-tail pair in " + case)
    return f, E, pairs

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--list", action="store_true")
    p.add_argument("--check-all", action="store_true")
    p.add_argument("case", nargs="?")
    p.add_argument("cnf", nargs="?")
    p.add_argument("--verify", nargs=2)
    a = p.parse_args()
    if a.list:
        print("\n".join(a47.HARD))
        return
    if a.check_all:
        for case in a47.HARD:
            f, E, pairs = build(case)
            print(case, "pairs", pairs, "vars", len(f.ids),
                  "clauses", len(f.clauses), flush=True)
        return
    if not a.case:
        p.error("case required")
    f, E, pairs = build(a.case)
    if a.cnf:
        f.write(a.cnf)
    print(a.case, "pairs", pairs, "vars", len(f.ids),
          "clauses", len(f.clauses), "even-tail-cuts", len(pairs),
          flush=True)
    if a.verify:
        a47.base.verify(f, E, *a.verify)

if __name__ == "__main__":
    main()
