#!/usr/bin/env python3
"""Exact small-monoid regression for idempotent-action run stability.

Enumerates every labelled monoid of order <= 3 with a specified identity,
then checks eventual idempotent powers and every guarded split of each
idempotent letter-run. This is finite evidence for the algebraic lemma,
not a proof of the general factorization-forest theorem.
"""
from itertools import product


def monoids(n):
    # Fix 0 as the identity. The identity row and column are forced;
    # enumerate the remaining (n-1)^2 table entries.
    cells = [(i, j) for i in range(1, n) for j in range(1, n)]
    for vals in product(range(n), repeat=len(cells)):
        t = [[0] * n for _ in range(n)]
        for i in range(n):
            t[0][i] = i
            t[i][0] = i
        for (i, j), v in zip(cells, vals):
            t[i][j] = v
        if all(t[t[a][b]][c] == t[a][t[b][c]]
               for a in range(n) for b in range(n) for c in range(n)):
            yield t


def powers(t, x, count):
    out = [0]
    for _ in range(count):
        out.append(t[out[-1]][x])
    return out


def check_monoid(t):
    n = len(t)
    checked_idempotents = 0
    checked_splits = 0
    for x in range(n):
        p = powers(t, x, 3 * n * n + 3)
        # Every finite cyclic subsemigroup contains an idempotent power.
        eidx = next(i for i in range(1, len(p)) if t[p[i]][p[i]] == p[i])
        e = p[eidx]
        assert t[e][e] == e
        q = powers(t, e, 2 * n + 2)
        assert all(v == e for v in q[1:])
        assert all(p[eidx * m] == e for m in range(1, n + 2))
        checked_idempotents += 1
        for r in range(1, 2 * n + 2):
            for s in range(1, 2 * n + 2):
                assert t[powers(t, e, r)[r]][powers(t, e, s)[s]] == e
                checked_splits += 1
    return checked_idempotents, checked_splits


def main():
    total = idempotents = splits = 0
    by_order = {}
    for n in range(1, 4):
        count = 0
        for t in monoids(n):
            count += 1
            i, s = check_monoid(t)
            idempotents += i
            splits += s
        by_order[n] = count
        total += count
    print(f"labelled monoids by order with identity 0: {by_order}")
    print(f"total monoids: {total}")
    print(f"element idempotent-power checks: {idempotents}")
    print(f"positive guarded split checks: {splits}")
    print("PASS")


if __name__ == "__main__":
    main()
