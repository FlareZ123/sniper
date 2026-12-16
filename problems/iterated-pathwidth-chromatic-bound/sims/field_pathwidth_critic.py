#!/usr/bin/env python3
"""Exact diagnostics for the finite-field multipartite witness (not rank proof)."""
from itertools import combinations
from random import Random


def poly_mod(a, b):
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a


def field(q):
    assert q >= 2 and q & (q - 1) == 0
    d = q.bit_length() - 1
    f = next(f for f in range(q + 1, 2 * q, 2)
             if all(poly_mod(f, g) for e in range(1, d // 2 + 1)
                    for g in range(1 << e, 1 << (e + 1))))

    def mul(a, b):
        c = 0
        while b:
            if b & 1:
                c ^= a
            b >>= 1
            a <<= 1
            if a & q:
                a ^= f
        return c

    assert all(len({mul(a, b) for b in range(q)}) == q for a in range(1, q))
    return mul


def nonneighbors(q, mul, i, j, c, d):
    # Vertex (c,d) in class j: b=j*a^2+c*a+i*c^2-d in class i.
    # Addition and subtraction coincide in characteristic two.
    const = mul(i, mul(c, c)) ^ d
    return {a * q + (mul(j, mul(a, a)) ^ mul(c, a) ^ const)
            for a in range(q)}


def main():
    rng = Random(20261205)
    pair_checks = history_checks = type_checks = transitions = 0
    for k in range(2, 9):
        q = 1 << (5 * k - 1).bit_length()
        mul = field(q)
        L = k + (k - 2) // 2
        assert 5*k <= q < 10*k
        assert q - 2*(k-2) - 2*(L-1) > 6
        for i in range(k):
            for j in range(k):
                if i == j:
                    continue
                if q <= 16:
                    pools = [nonneighbors(q, mul, i, j, c, d)
                             for c in range(q) for d in range(q)]
                    for x, y in combinations(pools, 2):
                        assert len(x & y) <= 1
                        pair_checks += 1
                for _ in range(10):
                    c, d = rng.randrange(q), rng.randrange(q)
                    pool = nonneighbors(q, mul, i, j, c, d)
                    assert len(pool) == q
                    for v in pool:
                        a, b = divmod(v, q)
                        assert c*q+d in nonneighbors(q, mul, j, i, a, b)
            for _ in range(100):
                js = [j for j in range(k) if j != i]
                rng.shuffle(js)
                js = js[:rng.randrange(k)]
                pools = [nonneighbors(q, mul, i, j, rng.randrange(q), rng.randrange(q))
                         for j in js]
                union = set().union(*pools)
                assert q*q-len(union) >= q*q-len(pools)*q
                for j, p in enumerate(pools):
                    assert len(p-set().union(*(pools[:j]+pools[j+1:]))) >= q-2*(len(pools)-1)
                    type_checks += 1
                history_checks += 1
    def F(r, u):
        return min(r, max(0, (r+u-2)//2))
    for r in range(101):
        for u in range(101):
            if u:
                assert 0 <= F(r,u)-F(r,u-1) <= 1
                transitions += 1
            if r and u <= 2:
                assert F(r-1,u+1) == F(r,u)
                transitions += 1
            if r and u >= 3:
                assert F(r-1,u-1) == F(r,u)-1
                transitions += 1
    print(f"PASS: {pair_checks} exhaustive same-source curve pairs, "
          f"{history_checks} seeded histories, {type_checks} private types, "
          f"{transitions} integer-potential checks")


if __name__ == '__main__':
    main()
