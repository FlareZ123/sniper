#!/usr/bin/env python3
"""Exact diagnostics for signed-cubic-quartic-agent39.md; stdlib only."""
from itertools import permutations, combinations
from fractions import Fraction as Q
from collections import defaultdict
from functools import lru_cache
import random
import math


def st(w):
    rank = {x: i for i, x in enumerate(sorted(w))}
    return tuple(rank[x] for x in w)


@lru_cache(None)
def adj(shape):
    ends = set()
    n = 0
    for b in shape[:-1]:
        n += b
        ends.add(n-1)
    return tuple(i for i in range(sum(shape)-1) if i not in ends)


def add(T, shape, p, c):
    T[shape, tuple(p)] += c


def span(T, E, W):
    if not W:
        return Q(0)
    n = len(W)
    out = Q(0)
    for shape in set(k[0] for k in T):
        k = sum(shape)
        if k > n:
            continue
        if k == 1:
            if n == 1:
                out += T.get((shape, st(E+W)), 0)
            continue
        if n < 2:
            continue
        for mid in combinations(range(1, n-1), k-2):
            ii = (0,) + mid + (n-1,)
            if all(ii[j+1] == ii[j]+1 for j in adj(shape)):
                out += T.get((shape, st(E+tuple(W[i] for i in ii))), 0)
    return out


def compile_graph(f, a, L, R, M):
    """f(E,W) is the span function, with a external anchors."""
    N = L+R+M-1

    def fv(w):
        return f(w[:a], w[a:])

    S = {p: fv(p) for p in permutations(range(a+N))}
    assert all(x.denominator == 1 for x in map(Q, S.values()))
    edges = {}
    for p in permutations(range(a+N+1)):
        k = a+L
        u = st(p[:k+M-1]+p[k+M:])
        v = st(p[:k]+p[k+1:])
        c = fv(p)-S[v]
        assert Q(c).denominator == 1
        edges[p] = (u, v, int(c))
    d = dict.fromkeys(S, 0)
    for _ in range(len(S)):
        changed = False
        for u, v, c in edges.values():
            if d[v] > d[u]+c:
                d[v] = d[u]+c
                changed = True
        if not changed:
            break
    else:
        raise ValueError("negative cycle")
    if min(S[v]+d[v] for v in S) < 0:
        raise ValueError("negative span path")
    T = defaultdict(int)
    for k in range(1, N):
        for p in permutations(range(a+k)):
            x = fv(p)
            assert x >= 0 and Q(x).denominator == 1
            if x:
                T[(k,), p] += int(x)
    for v in S:
        A = -d[v]
        B = int(S[v]+d[v])
        assert A >= 0 and B >= 0
        if A:
            T[(L+M-1, R), v] += A
        if B:
            T[(L, R+M-1), v] += B
    for p, (u, v, c) in edges.items():
        C = c+d[u]-d[v]
        assert C >= 0
        if C:
            T[(L, M, R), p] += C
    return T, len(S), len(edges)


def example(kind):
    T = defaultdict(Q)
    for p in permutations(range(2)):
        if kind != 'path':
            add(T, (1, 1), p, 2 if kind == 'cycle' else 1)
    for p in permutations(range(4)):
        v = -1 if kind == 'cycle' else int(p[1] > p[0])-int(p[2] > p[0])
        if v:
            add(T, (1, 2, 1), p, v)
    return T


def expand(T, p, shape, gap, coeff):
    """Positive exact split: empty gap or insert the first omitted letter."""
    i = sum(shape[:gap+1])
    a, b = shape[gap:gap+2]
    add(T, shape[:gap]+(a+b,)+shape[gap+2:], p, coeff)
    shp = shape[:gap]+(a+1,)+shape[gap+1:]
    for r in range(len(p)+1):
        pp = tuple(x+(x >= r) for x in p)
        add(T, shp, pp[:i]+(r,)+pp[i:], coeff)


def quartic():
    T = defaultdict(Q)
    p = (2, 0, 3, 1)
    s = (1, 1, 1, 1)
    add(T, s, p, Q(1, 3))
    expand(T, p, s, 0, Q(1, 3))
    expand(T, p, s, 2, Q(1, 3))
    p = (1, 2, 0)
    s = (2, 1)
    add(T, s, p, Q(1, 2))
    expand(T, p, s, 0, Q(1, 2))
    p = (2, 0, 1)
    s = (1, 1, 1)
    add(T, s, p, Q(1, 2))
    expand(T, p, s, 1, Q(1, 2))
    return T


@lru_cache(None)
def cut_positions(shape, a, n):
    k = sum(shape)
    N = a+n
    if n == 0 or k > N:
        return ()
    needed = {0, a, N-1}
    if k < len(needed):
        return ()
    free = [i for i in range(N) if i not in needed]
    out = []
    for extra in combinations(free, k-len(needed)):
        ii = tuple(sorted(needed | set(extra)))
        if all(ii[j+1] == ii[j]+1 for j in adj(shape)):
            cross = any(ii[j] == a-1 and ii[j+1] == a for j in adj(shape))
            out.append((ii, cross))
    return tuple(out)


def make_hj(T, a):
    shapes = tuple(set(s for s, p in T))

    @lru_cache(None)
    def calc(p):
        n = len(p)-a
        h = j = Q(0)
        if n == 0:
            return h, j
        for s in shapes:
            for ii, cross in cut_positions(s, a, n):
                c = T.get((s, st(tuple(p[i] for i in ii))), 0)
                if cross:
                    j += c
                else:
                    h += c
        return h, j

    return lambda E, W: calc(st(E+W))


def frac(x):
    return x-math.floor(x)


def lift_quartic(T, H, a, B, hj):
    out = defaultdict(int)
    for k in range(1, a+1):
        for p in permutations(range(k)):
            c = span(T, (), p)
            assert c >= 0 and Q(c).denominator == 1
            if c:
                out[(k,), p] += int(c)
    for (s, p), c in H.items():
        out[(a,)+s, p] += c
    for k in range(1, 2*B+1):
        for p in permutations(range(a+k)):
            j = hj(p[:a], p[a:])[1]
            c = math.floor(j)
            s = (k,) if k < 2*B else (B, B)
            if c:
                out[(a+s[0],)+s[1:], p] += c
    return out


def main():
    T = example("good")
    T2, ns, ne = compile_graph(lambda E, W: span(T, E, W), 0, 1, 1, 2)
    assert (ns, ne) == (6, 24)
    assert all(v >= 0 for v in T2.values())
    for kind in ['cycle', 'path']:
        t = example(kind)
        try:
            compile_graph(lambda E, W: span(t, E, W), 0, 1, 1, 2)
        except ValueError as ex:
            assert str(ex) == ("negative cycle" if kind == 'cycle'
                               else "negative span path")
        else:
            raise AssertionError("failed to reject "+kind)
    cnt2 = 0
    for k in range(1, 8):
        for p in permutations(range(k)):
            assert span(T, (), p) == span(T2, (), p)
            cnt2 += 1
    assert cnt2 == 5913
    print("signed literal", cnt2, "PASS; cycle and path obstructions PASS")

    T4 = quartic()
    assert len(T4) == 25
    assert all(len(s) <= 4 and (len(s) < 3 or s[0] <= 2)
               and (len(s) != 4 or s[0] == 2 or s[1] == 1)
               for s, p in T4)
    hj = make_hj(T4, 2)

    def round_h(E, W):
        h, j = hj(E, W)
        old = hj(E, W[1:])[1] if W else 0
        return h+frac(j)-frac(old)

    # In this specific fixture J has only singleton fragments and
    # H has end lengths <=2 and middle length <=2.
    H, ns, ne = compile_graph(round_h, 2, 2, 2, 2)
    R = lift_quartic(T4, H, 2, 1, hj)
    assert (ns, ne, len(R)) == (5040, 40320, 2912)
    assert all(v >= 0 and len(s) <= 4 and sum(s) <= 8
               for (s, p), v in R.items())
    print("quartic graph", ns, ne, "output terms", len(R))
    rng = random.Random(39)
    cnt = fr = 0
    for k in range(1, 7):
        for p in permutations(range(k)):
            v = span(T4, (), p)
            w = span(R, (), p)
            assert v == w and Q(v).denominator == 1 and v >= 0
            cnt += 1
            if k > 2:
                fr += frac(hj(p[:2], p[2:])[1]) != 0
    for k in range(7, 14):
        for _ in range(60):
            p = tuple(rng.sample(range(k), k))
            v = span(T4, (), p)
            w = span(R, (), p)
            assert v == w and Q(v).denominator == 1 and v >= 0
            cnt += 1
            fr += frac(hj(p[:2], p[2:])[1]) != 0
    assert (cnt, fr) == (1293, 424)
    print("quartic literal", cnt, "fractional boundary", fr, "PASS")


if __name__ == "__main__":
    main()
