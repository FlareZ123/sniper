#!/usr/bin/env python3
"""Exact finite diagnostics; the unbounded proofs are analytic."""
from fractions import Fraction as F
from itertools import product


def separated(a, b):
    x, y = a & ~b, b & ~a
    return (not x or not y or x.bit_length() <= (y & -y).bit_length() - 1
            or y.bit_length() <= (x & -x).bit_length() - 1)


def tail(q, h):
    return 1 + (q * (q + 1) - h * (h + 1)) // 2


def optimum(q, p):
    return sum(min(p, tail(q, h)) for h in range(1, q + 1))


def check_cliques(q):
    n = 1 << q
    adj = [sum(1 << b for b in range(n) if b != a and separated(a, b))
           for a in range(n)]
    count = 0
    max_tail = [0] * (q + 1)
    max_sum = [0] * (tail(q, 0) + 1)

    def visit(R, P, X):
        nonlocal count
        if not (P | X):
            count += 1
            sizes = sorted((a.bit_count() for a in R), reverse=True)
            acc = 0
            for h in range(q + 1):
                z = sum(s >= h for s in sizes)
                assert z <= tail(q, h)
                max_tail[h] = max(max_tail[h], z)
            for i, size in enumerate(sizes, 1):
                acc += size
                max_sum[i] = max(max_sum[i], acc)
            return
        u = max((i for i in range(n) if (P | X) >> i & 1),
                key=lambda i: (P & adj[i]).bit_count())
        todo = P & ~adj[u]
        while todo:
            bit = todo & -todo
            v = bit.bit_length() - 1
            visit(R + [v], P & adj[v], X & adj[v])
            P ^= bit
            X |= bit
            todo ^= bit

    visit([], (1 << n) - 1, 0)
    assert max_tail == [tail(q, h) for h in range(q + 1)]
    assert max_sum[1:] == [optimum(q, p) for p in range(1, len(max_sum))]
    return count


def check_construction(q):
    allbits = (1 << q) - 1
    rows = [allbits] + [allbits ^ (((1 << (r-l+1)) - 1) << l)
                        for l in range(q) for r in range(l, q)]
    assert len(set(rows)) == tail(q, 0)
    for i, a in enumerate(rows):
        for b in rows[i+1:]:
            x, y = a & ~b, b & ~a
            assert not x or not y or y.bit_length() <= (x & -x).bit_length()-1
    for h in range(q+1):
        assert sum(a.bit_count() >= h for a in rows) == tail(q,h)


def check_product():
    values = [F(i, 4) for i in range(5)]
    count = 0
    for n in range(1, 7):
        for f in product(values, repeat=n):
            right = F(1) + sum(f[i] * min(F(1), sum(f[i+1:]))
                               for i in range(n-1))
            assert sum(f) <= right
            count += 1
    return count


def check_schedule():
    count = 0
    for k in range(1, 101):
        beta = F(1, 2**k-1)
        avg = F(sum(i*2**(k-1-i) for i in range(k)), 2**k-1)
        assert avg == F(2**k-k-1, 2**k-1) and 0 <= avg < 1
        # All quantities here are exact base-two logarithms, D=1.
        for gap in (4, 5, 10):
            log0 = -gap*(2**k-1)
            loglam = -(1+beta)*log0-2*avg
            logs = [F(log0)]
            for i in range(k):
                logs.append(loglam+2*i+2*logs[-1])
                assert logs[-1]-logs[-2] >= 2
            assert logs[-1] == 0
            count += 1
        assert sum(F(1, 2**i) for i in range(k)) < 2
    return count


if __name__ == "__main__":
    counts = [check_cliques(q) for q in range(1, 8)]
    for q in range(1, 21):
        check_construction(q)
    print("maximal separated cliques:", counts, "total", sum(counts))
    print("product inequalities:", check_product())
    print("scale schedules:", check_schedule())
    print("PASS")
