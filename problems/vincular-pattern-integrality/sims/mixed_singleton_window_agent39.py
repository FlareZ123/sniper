#!/usr/bin/env python3
"""Exact hybrid and higher-degree prefix-cut diagnostics, stdlib only."""
from itertools import permutations, combinations
from fractions import Fraction as Q
from collections import defaultdict
import random

from signed_cubic_quartic_agent39 import (
    st, adj, add, span, expand, frac, compile_graph, lift_quartic
)


def high_kernel(T, E, P, Z, S):
    w = P+Z+S
    n, q, l = len(w), len(Z), len(P)
    out = Q(0)
    for shape in set(k[0] for k in T):
        k = sum(shape)
        if k > n or k < q+2:
            continue
        required = (0,) + tuple(range(l, l+q)) + (n-1,)
        optional = tuple(i for i in range(1, n-1) if i not in required)
        for extra in combinations(optional, k-len(required)):
            ii = tuple(sorted(required+extra))
            if all(ii[j+1] == ii[j]+1 for j in adj(shape)):
                out += T.get((shape, st(E+tuple(w[i] for i in ii))), 0)
    return out


def mixed_input():
    T = defaultdict(Q)
    p, s = (2, 0, 4, 1, 3), (1, 1, 1, 1, 1)
    add(T, s, p, Q(1, 2))
    expand(T, p, s, 0, Q(1, 2))
    p, s = (2, 0, 1), (1, 1, 1)
    add(T, s, p, Q(1, 2))
    expand(T, p, s, 1, Q(1, 2))
    return T


def split_hybrid(T):
    high = {k: c for k, c in T.items() if len(k[0]) >= 4}
    low = {k: c for k, c in T.items() if len(k[0]) <= 3}
    assert all(all(b == 1 for b in k[0][1:-1]) for k in high)
    return low, high


def compile_high(T, a, L, R):
    low, high = split_hybrid(T)
    m = max((len(k[0])-2 for k in high), default=1)
    O, number = defaultdict(int), 0
    for q in range(2, m+1):
        for p in permutations(range(a+L+q+R)):
            E, P, Z, S = p[:a], p[a:a+L], p[a+L:a+L+q], p[a+L+q:]
            v = high_kernel(high, E, P, Z, S)
            assert v >= 0 and v.denominator == 1, (q, p, v)
            number += 1
            if v:
                O[(L,)+(1,)*q+(R,), p] += int(v)
    return O, number


def mixed_delete(f, E, P, Z, S, M):
    q = len(Z)
    base = set(E+P+Z+S)
    pool = [x for x in range(-1, -(q+1)*M-len(base)-10, -1) if x not in base]
    guard = [tuple(pool[i*M:(i+1)*M]) for i in range(q+1)]
    out = Q(0)
    for mask in range(1 << q):
        X = guard[0]
        for i, z in enumerate(Z):
            X += (z,) if mask >> i & 1 else ()
            X += guard[i+1]
        out += (-1)**(q-mask.bit_count())*f(E, P+X+S)
    return out


def cut_tables(T, a):
    H, J = defaultdict(Q), defaultdict(Q)
    for s in set(s for s, p in T):
        bds, b = set(), 0
        for z in s:
            b += z
            bds.add(b)
        for k in range(1, min(a, sum(s)-1)+1):
            cross = k not in bds
            i, r = 0, k
            while r >= s[i]:
                r -= s[i]
                i += 1
                if r == 0:
                    break
            residual = (s[i]-r,)+s[i+1:]
            assert sum(residual) == sum(s)-k
            n = sum(residual)
            for ii_tail in combinations(range(1, a), k-1):
                ii = (0,)+ii_tail
                if any(ii[j+1] != ii[j]+1 for j in adj(s) if j+1 < k):
                    continue
                if cross and ii[-1] != a-1:
                    continue
                for p in permutations(range(a+n)):
                    pp = st(tuple(p[j] for j in ii)+p[a:])
                    c = T.get((s, pp), 0)
                    if c:
                        (J if cross else H)[residual, p] += c
    return H, J


def one_sided_hybrid_input():
    T = defaultdict(Q)
    p, s = (2, 0, 4, 1, 3), (1, 1, 1, 1, 1)
    add(T, s, p, Q(1, 2))
    expand(T, p, s, 1, Q(1, 2))
    p, s = (2, 4, 0, 1, 3), (1, 1, 2, 1)
    add(T, s, p, Q(1, 2))
    expand(T, p, s, 1, Q(1, 2))
    p, s = (1, 0), (1, 1)
    add(T, s, p, Q(1, 3))
    expand(T, p, s, 0, Q(2, 3))
    return T


def combine(A, B):
    R = defaultdict(int, A)
    for k, c in B.items():
        R[k] += c
    return R


def comparisons(A, B, rng, J=None):
    count = crossings = 0
    def check(p):
        nonlocal count, crossings
        x = span(A, (), p)
        assert x == span(B, (), p) and x >= 0 and Q(x).denominator == 1
        count += 1
        if J is not None and len(p) > 1 and frac(span(J, p[:1], p[1:])):
            crossings += 1
    for n in range(1, 7):
        for p in permutations(range(n)):
            check(p)
    for n in range(7, 14):
        for _ in range(60):
            check(tuple(rng.sample(range(n), n)))
    return count, crossings


def main():
    T = mixed_input()
    H, hc = compile_high(T, 0, 2, 2)
    R, ns, ne = compile_graph(lambda E, W: span(T, E, W)-span(H, E, W),
                              0, 2, 2, 2)
    O = combine(R, H)
    assert (len(T), hc, len(H), ns, ne, len(R)) == (14, 5760, 54, 120, 720, 170)
    assert all(c >= 0 and sum(k[0]) <= 7 and len(k[0]) <= 5 for k, c in O.items())
    rng = random.Random(184)
    md = 0
    for q in (3, 2):
        above = {k: c for k, c in H.items() if len(k[0])-2 > q}
        for _ in range(30):
            p = tuple(rng.sample(range(4+q), 4+q))
            P, Z, S = p[:2], p[2:-2], p[-2:]
            assert mixed_delete(lambda E, W: span(T, E, W)-span(above, E, W),
                                (), P, Z, S, 2) == high_kernel(
                                    split_hybrid(T)[1], (), P, Z, S)
            md += 1
    assert md == 60 and comparisons(T, O, rng) == (1293, 0)
    print("hybrid", hc, "kernel tables;", ns, ne, "graph;", md,
          "mixed-deletion; 1293 literal PASS")

    T = one_sided_hybrid_input()
    H, J = cut_tables(T, 1)
    assert len(T) == 21 and len(H) == 17 and len(J) == 4
    K, kc = compile_high(H, 1, 3, 1)
    def residual(E, W):
        return (span(H, E, W)+frac(span(J, E, W))-
                frac(span(J, E, W[1:]))-span(K, E, W))
    R, ns, ne = compile_graph(residual, 1, 3, 1, 2)
    U = combine(R, K)
    O = lift_quartic(T, U, 1, 1, lambda E, W: (span(H, E, W), span(J, E, W)))
    assert (kc, len(K), ns, ne, len(R), len(O)) == (5040, 42, 720, 5040, 141, 183)
    assert all(c >= 0 and sum(k[0]) <= 7 and len(k[0]) <= 5 for k, c in O.items())
    assert comparisons(T, O, random.Random(23), J) == (1293, 656)
    print("one-sided higher degree", kc, "kernel tables;", ns, ne,
          "graph;", len(O), "output terms; 1293 literal, 656 fractional crossing PASS")


if __name__ == "__main__":
    main()
