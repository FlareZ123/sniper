#!/usr/bin/env python3
"""Finite regressions for Agent 86's central-conjugation/radical lemma.

These checks are supporting evidence only; the general group implication is
proved analytically and its conjugation identity is kernel-checked in Lean.
"""
from itertools import combinations, product
from random import Random


def ut_group(n):
    slots = [(i, j) for i in range(n) for j in range(i + 1, n)]
    zero = (0,) * len(slots)
    pos = {p: q for q, p in enumerate(slots)}

    def mul(x, y):
        z = [0] * len(slots)
        for i, j in slots:
            v = x[pos[i, j]] + y[pos[i, j]]
            for k in range(i + 1, j):
                v += x[pos[i, k]] * y[pos[k, j]]
            z[pos[i, j]] = v % 3
        return tuple(z)

    elems = list(product(range(3), repeat=len(slots)))
    index = {x: i for i, x in enumerate(elems)}
    inv = []
    for x in elems:
        inv.append(next(y for y in elems
                        if mul(x, y) == zero and mul(y, x) == zero))

    def comm(x, y):
        return mul(mul(mul(x, y), inv[index[x]]), inv[index[y]])

    center = {x for x in elems
              if all(mul(x, y) == mul(y, x) for y in elems)}
    return elems, mul, comm, center


def check_group(n, exhaustive):
    elems, mul, comm, center = ut_group(n)
    checked = 0
    if exhaustive:
        triples = product(elems, repeat=3)
    else:
        rng = Random(860027 + n)
        triples = ((elems[rng.randrange(len(elems))],
                    elems[rng.randrange(len(elems))],
                    elems[rng.randrange(len(elems))]) for _ in range(250000))
    for a, b, k in triples:
        if comm(a, k) in center and comm(b, k) in center:
            c = comm(a, b)
            assert mul(c, k) == mul(k, c), (n, a, b, k)
        checked += 1
    return len(elems), len(center), checked


def rref_bases(n, r):
    for pivots in combinations(range(n), r):
        free = [(i, j) for i, p in enumerate(pivots)
                for j in range(p + 1, n) if j not in pivots]
        for values in product(range(3), repeat=len(free)):
            rows = [[0] * n for _ in range(r)]
            for i, p in enumerate(pivots):
                rows[i][p] = 1
            for (i, j), v in zip(free, values):
                rows[i][j] = v
            yield rows


def rank3(a):
    a = [row[:] for row in a]
    m = len(a)
    n = len(a[0]) if m else 0
    r = 0
    for c in range(n):
        pivot = next((i for i in range(r, m) if a[i][c] % 3), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        scale = 1 if a[r][c] % 3 == 1 else 2
        a[r] = [(scale * x) % 3 for x in a[r]]
        for i in range(m):
            if i != r and a[i][c] % 3:
                q = a[i][c] % 3
                a[i] = [(x - q * y) % 3 for x, y in zip(a[i], a[r])]
        r += 1
        if r == m:
            break
    return r


def check_symplectic(n):
    dim = 2 * n
    j = [[0] * dim for _ in range(dim)]
    for i in range(n):
        j[i][n + i] = 1
        j[n + i][i] = 2
    count = 0
    by_rank = [0] * (dim + 1)
    for r in range(dim + 1):
        for basis in rref_bases(dim, r):
            restricted = [
                [sum(u[a] * j[a][b] * v[b]
                     for a in range(dim) for b in range(dim)) % 3
                 for v in basis]
                for u in basis
            ]
            radical_dim = r - rank3(restricted)
            assert radical_dim <= dim - r, (n, basis, radical_dim)
            count += 1
            by_rank[r] += 1
    return count, by_rank


def main():
    print("UT(3,3): order, center, triples", check_group(3, True))
    print("UT(4,3): order, center, sampled triples", check_group(4, False))
    total = 0
    for n in (1, 2, 3):
        count, by_rank = check_symplectic(n)
        total += count
        print(f"Sp({2*n},3): subspaces={count}, by_dimension={by_rank}")
    assert total == 56850
    print("PASS: all finite regression checks")


if __name__ == "__main__":
    main()
