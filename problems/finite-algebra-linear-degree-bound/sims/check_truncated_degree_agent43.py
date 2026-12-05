#!/usr/bin/env python3
"""Exact small F2 checks of the nilpotent monomial-degree theorem.
A ring element is a bitset of monomial coefficients. Each nonzero reachable
product stores the largest total exponent of a product of the given number
of independently chosen nilpotent elements. This is a diagnostic only.
"""
from functools import lru_cache
from itertools import product


def check(a):
    caps = tuple(2**k for k in a)
    mon = list(product(*(range(c) for c in caps)))
    loc = {m: i for i, m in enumerate(mon)}
    D = len(mon)
    table = [[0] * D for _ in range(D)]
    for i, u in enumerate(mon):
        for j, v in enumerate(mon):
            w = tuple(x + y for x, y in zip(u, v))
            if w in loc:
                table[i][j] = 1 << loc[w]

    @lru_cache(None)
    def mul(x, y):
        if x > y:
            return mul(y, x)
        z = 0
        while x:
            b = x & -x
            i = b.bit_length() - 1
            yy = y
            while yy:
                c = yy & -yy
                j = c.bit_length() - 1
                z ^= table[i][j]
                yy ^= c
            x ^= b
        return z

    # (largest exponent, value) over every z in the maximal ideal.
    pow_deg = {1: 0}
    for z in range(0, 1 << D, 2):
        x = z
        b = 1
        while x:
            pow_deg[x] = max(pow_deg.get(x, 0), b)
            x = mul(x, z)
            b += 1
            assert b <= sum(c - 1 for c in caps) + 1
    reach = {1: 0}
    out = []
    for n in range(1, len(a) + 2):
        nxt = {}
        for u, i in reach.items():
            for v, j in pow_deg.items():
                w = mul(u, v)
                if w:
                    nxt[w] = max(nxt.get(w, -1), i + j)
        reach = nxt
        got = max(reach.values())
        want = sum(sorted((c - 1 for c in caps), reverse=True)[:n])
        assert got == want, (a, n, got, want)
        out.append(got)
    print(f"a={a}, dim={D}, radical size={1 << (D-1)}, max degrees={out}, PASS")


if __name__ == '__main__':
    for a in [(1,), (2,), (3,), (1, 1), (2, 1), (1, 1, 1)]:
        check(a)
