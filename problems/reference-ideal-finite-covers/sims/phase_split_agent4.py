#!/usr/bin/env python3
"""Exact polynomial checks for the anchored phase splitting identity.

All polynomials are finite integer coefficient dictionaries. This script
checks identities after clearing denominators, not truncated power series.
"""
from collections import Counter
from itertools import combinations_with_replacement


def clean(p):
    return {i: v for i, v in p.items() if v}


def add(*ps):
    out = Counter()
    for p in ps:
        out.update(p)
    return clean(out)


def neg(p):
    return {i: -v for i, v in p.items()}


def mul(p, q):
    out = Counter()
    for i, a in p.items():
        for j, b in q.items():
            out[i+j] += a*b
    return clean(out)


def mon(i):
    return {i: 1}


def one_minus(i):
    return add(mon(0), neg(mon(i)))


def costs(A, N):
    A = tuple(sorted(a for a in A if a))
    c = [sum(N-a for a in A)]
    for a in A:
        c.append(c[-1]+2*a-N)
    return A, c


def g_num(A, N):
    """Independent original formula: (1-z^N)*G_A."""
    A, c = costs(A, N)
    return add(mul(one_minus(N), add(*(mon(x) for x in c))),
               mon(c[0]+N), mon(c[-1]+N))


def q_num(A, N):
    A, c = costs(A, N)
    return add(*(mon(x) for x in c),
               *(neg(mon(c[i]+a)) for i, a in enumerate(A)))


def split_rhs(A, B, N):
    """Exact grid formula for Q_A Q_B - Q_(A union B)."""
    A, c = costs(A, N)
    B, d = costs(B, N)
    terms = []
    for i, a in enumerate(A):
        for j, b in enumerate(B):
            if a <= b:
                terms.append(mul(mon(c[i]+d[j+1]),
                                 mul(one_minus(a), one_minus(N-b))))
            else:
                terms.append(mul(mon(c[i+1]+d[j]),
                                 mul(one_minus(N-a), one_minus(b))))
    return add(*terms)


def split_pos(A, B, N):
    """Positive quotient by (1-z)^2, using finite q-integers."""
    A, c = costs(A, N)
    B, d = costs(B, N)
    out = Counter()
    for i, a in enumerate(A):
        for j, b in enumerate(B):
            if a <= b:
                e, m, n = c[i]+d[j+1], a, N-b
            else:
                e, m, n = c[i+1]+d[j], N-a, b
            for u in range(m):
                for v in range(n):
                    out[e+u+v] += 1
    return clean(out)


def main():
    anchor_count = split_count = 0
    for N in range(2, 10):
        lists = [A for p in range(4)
                 for A in combinations_with_replacement(range(1, N), p)]
        # Also check many longer and zero-containing multisets for anchor identity.
        for p in range(5):
            for A in combinations_with_replacement(range(N), p):
                raw = add(*(g_num(A+(a,), N) for a in range(N)))
                # (1-z^N) F_A = (1+z)*(1+...+z^(N-1))*Q_A
                target = mul(mul({0: 1, 1: 1}, {i: 1 for i in range(N)}),
                             q_num(A, N))
                assert raw == target, (N, A, raw, target)
                anchor_count += 1
        for i, A in enumerate(lists):
            qa = q_num(A, N)
            for B in lists[i:]:
                lhs = add(mul(qa, q_num(B, N)), neg(q_num(A+B, N)))
                pos = split_pos(A, B, N)
                assert lhs == split_rhs(A, B, N), (N, A, B)
                assert lhs == mul(mul(one_minus(1), one_minus(1)), pos), (N, A, B)
                assert all(v > 0 for v in pos.values())
                assert bool(pos) == bool(A and B)
                split_count += 1
    print(f'PASS: {anchor_count} anchor identities, {split_count} split identities')


if __name__ == '__main__':
    main()
