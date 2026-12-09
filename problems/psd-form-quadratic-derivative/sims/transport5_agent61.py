#!/usr/bin/env python3
"""Exact certificate: P0 >= (7/25)(sum a_i^3 - t^3/25) for 5-column Gram.

No numerical optimizer, numpy, sympy, or external data.  The manuscript proves
transport reduction, ray enumeration, pulling triangulation, bisection and
anchored copositivity tests. Fractions and Python integers are exact throughout.
"""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from math import gcd

R, N = 5, 9
EYES = tuple(tuple(int(i == j) for j in range(N)) for i in range(N))


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def primitive(v):
    g = gcd(*v)
    assert g > 0
    return tuple(x//g for x in v)


def extreme(H):
    # Add one halfspace at a time to the pointed nonnegative orthant.
    rays = list(EYES)
    masks = [((1 << N)-1) ^ (1 << i) for i in range(N)]
    for b, h in enumerate(H, N):
        vals = [dot(h, v) for v in rays]
        pos = [i for i, v in enumerate(vals) if v > 0]
        neg = [i for i, v in enumerate(vals) if v < 0]
        zero = [i for i, v in enumerate(vals) if v == 0]
        out = [rays[i] for i in pos+zero]
        om = [masks[i] for i in pos]+[masks[i] | 1 << b for i in zero]
        for i in pos:
            for j in neg:
                m = masks[i] & masks[j]
                # Common active face is an edge (2D cone) precisely when
                # its only extreme rays are i,j. At least N-2 actives necessary.
                if m.bit_count() < N-2:
                    continue
                if any(k not in (i, j) and masks[k] & m == m
                       for k in range(len(rays))):
                    continue
                out.append(primitive(tuple(vals[i]*y-vals[j]*x
                                           for x, y in zip(rays[i], rays[j]))))
                om.append(m | 1 << b)
        rays, masks = out, om
        HH = EYES+tuple(H[:b-N+1])
        assert len(set(rays)) == len(rays)
        assert all(all(dot(hh, v) >= 0 for hh in HH) for v in rays)
        assert masks == [sum(1 << k for k, hh in enumerate(HH) if dot(hh, v) == 0)
                         for v in rays]
    return sorted(rays)


def cell(c):
    a = l = 0
    al = []
    for i in range(N):
        al.append((a, l))
        if i < N-1:
            if i in c:
                a += 1
            else:
                l += 1
    assert (a, l) == (R-1, R-1)
    A = tuple(tuple(int(ai == i) for ai, li in al) for i in range(R))
    L = tuple(tuple(int(li == i) for ai, li in al) for i in range(R))
    H = tuple(tuple(y-x for x, y in zip(M[i], M[i+1]))
              for M in (A, L) for i in range(R-1))
    return al, A, L, H, extreme(H)


def values(v, al, A, L):
    av = tuple(dot(x, v) for x in A)
    lv = tuple(dot(x, v) for x in L)
    bv = tuple(2*lv[li]-5*av[ai] for ai, li in al)
    return v, av, bv, sum(v)


def T(u, v, w):
    # T(x,x,x) = 7500 times the desired transport inequality's LHS.
    xu, au, bu, tu = u
    xv, av, bv, tv = v
    xw, aw, bw, tw = w
    return (625*sum(x*y*z+y1*x1*z+z1*x1*y
                    for x, y, z, y1, x1, z1 in zip(xu, bv, bw, xv, bu, xw))
            -2100*sum(x*y*z for x, y, z in zip(au, av, aw))+84*tu*tv*tw)


def pulling(rays, H):
    # Triangulate the trace-one section by coning from the least vertex
    # over triangulations of the facets not containing it.
    faces = [sum(1 << j for j, v in enumerate(rays) if dot(h, v) == 0)
             for h in EYES+H]
    @lru_cache(None)
    def tri(mask):
        if mask.bit_count() == 1:
            return [(mask.bit_length()-1,)]
        v = (mask & -mask).bit_length()-1
        subs = set(f & mask for f in faces)-{0, mask}
        facets = sorted(m for m in subs if not any(m != n and m & n == m for n in subs))
        return [(v,)+t for f in facets if not f & (1 << v) for t in tri(f)]
    out = tri((1 << len(rays))-1)
    assert out and all(len(t) == N for t in out)
    return out


def pd(M):
    # Exact rational LDL^T/Sylvester test, no tolerance.
    a = [list(map(Q, row)) for row in M]
    for i in range(len(a)):
        d = a[i][i]
        if d <= 0:
            return False
        for j in range(i+1, len(a)):
            for k in range(i+1, len(a)):
                a[j][k] -= a[j][i]*a[i][k]/d
    return True


def local_at_zero(root, others, al, A, L):
    # Local Taylor certificate on 1/4 of the simplex from the zero vertex.
    z = values(tuple(Q(x, root[3]) for x in root[0]), al, A, L)
    D = [values(tuple(Q(x, v[3])-Q(y, root[3])
                      for x, y in zip(v[0], root[0])), al, A, L) for v in others]
    assert T(z, z, z) == 0
    g = [T(z, z, u) for u in D]
    assert all(x >= 0 for x in g)
    I = [i for i, x in enumerate(g) if x == 0]
    J = [i for i, x in enumerate(g) if x > 0]
    d = Q(1, 4)
    for u in [None]+D:
        K = [[3*T(z, v, w)+Q(3, 2)/d*(g[i]+g[j])
              + (0 if u is None else d*T(u, v, w))
              for j, w in enumerate(D)] for i, v in enumerate(D)]
        assert all(K[i][j] >= 0 for i in range(len(D)) for j in range(len(D))
                   if i in J or j in J)
        assert pd([[K[i][j] for j in I] for i in I])
    return d


def cut_zero(vv, al, A, L):
    zeros = [i for i, v in enumerate(vv) if T(v, v, v) == 0]
    if not zeros:
        return 0, [vv]
    assert len(zeros) == 1
    z = zeros[0]
    root = vv[z]
    d = local_at_zero(root, list(vv[:z])+list(vv[z+1:]), al, A, L)
    vv = list(vv)
    out = []
    # Repeated edge cuts leave one small simplex at root and disjoint outer pieces.
    for i, v in enumerate(vv):
        if i == z:
            continue
        w = values(primitive(tuple(x*v[3]*(d.denominator-d.numerator)
                                   + y*root[3]*d.numerator
                                   for x, y in zip(root[0], v[0]))), al, A, L)
        outer = vv.copy()
        outer[z] = w
        out.append(tuple(outer))
        vv[i] = w
    return 1, out


def bisect_check(vv, al, A, L):
    # Exact nonnegative mixed cubic coefficients suffice on a generated cone.
    cnt, leaves, depth, maxden = 0, 0, 0, 0
    stack = [(tuple(vv), 0)]
    @lru_cache(maxsize=200000)
    def cached(u, v, w):
        return T(u, v, w)
    while stack:
        vv, dep = stack.pop()
        cnt += 1
        depth = max(dep, depth)
        assert dep <= 100 and cnt <= 200000
        worst, worstq = None, Q(0)
        for i, j, k in combinations_with_replacement(range(len(vv)), 3):
            q = cached(*sorted((vv[i], vv[j], vv[k])))
            if q < 0:
                assert i != k, 'negative pure coefficient'
                sc = Q(q, vv[i][3]*vv[j][3]*vv[k][3])
                if sc < worstq:
                    worst, worstq = (i, j, k), sc
        if worst is None:
            leaves += 1
            continue
        # Heuristic choice only; both children checked exactly.
        def dist(ij):
            u, v = vv[ij[0]], vv[ij[1]]
            return sum((Q(x, u[3])-Q(y, v[3]))**2 for x, y in zip(u[0], v[0]))
        i, j = max(combinations(sorted(set(worst)), 2), key=dist)
        u, v = vv[i], vv[j]
        w = values(primitive(tuple(x*v[3]+y*u[3] for x, y in zip(u[0], v[0]))), al, A, L)
        maxden = max(maxden, w[3])
        stack.append((vv[:i]+(w,)+vv[i+1:], dep+1))
        stack.append((vv[:j]+(w,)+vv[j+1:], dep+1))
    return cnt, leaves, depth, maxden


def main():
    stats = Counter()
    for c in combinations(range(N-1), R-1):
        al, A, L, H, rays = cell(c)
        V = [values(v, al, A, L) for v in rays]
        stats['cells'] += 1
        stats['rays'] += len(rays)
        if all(T(u, v, w) >= 0 for u, v, w in combinations_with_replacement(V, 3)):
            stats['direct'] += 1
            continue
        tri = pulling(rays, H)
        stats['triangles'] += len(tri)
        for tr in tri:
            loc, pieces = cut_zero(tuple(V[i] for i in tr), al, A, L)
            stats['local'] += loc
            for vv in pieces:
                n, l, d, den = bisect_check(vv, al, A, L)
                stats['nodes'] += n
                stats['leaves'] += l
                stats['maxdepth'] = max(stats['maxdepth'], d)
                stats['maxden'] = max(stats['maxden'], den)
        print('checked', ''.join('a' if i in c else 'l' for i in range(N-1)), flush=True)
    assert stats['cells'] == 70
    assert stats['local'] == 5
    print('PASS', dict(stats), flush=True)


if __name__ == '__main__':
    main()
