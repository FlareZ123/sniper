"""Independent finite diagnostic for the balanced-complement upper envelope.
Not used as an assumption in the analytic proof. Python 3, stdlib only.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb


def point(n, p, r):
    k, t = divmod(n, r)
    sizes = [k] * (r - t) + [k + 1] * t
    a = sum(comb(s, 2) for s in sizes)
    es = [1] + [0] * p
    for s in sizes:
        for j in range(p, 0, -1):
            es[j] += s * es[j - 1]
    return a, comb(n, p) - es[p]


def upper_hull(n, p):
    hull = []
    for r in range(n, 0, -1):
        x, y = point(n, p, r)
        while len(hull) >= 2:
            a, b = hull[-2]
            c, d = hull[-1]
            if (d - b) * (x - c) > (y - d) * (c - a):
                break
            hull.pop()
        hull.append((x, y))
    return hull


def optimum(n, p, lam):
    N, M = comb(n, 2), comb(n, p)
    pts = [(F(N, a), F(N*h, M*a)) for r in range(1, n)
           for a, h in [point(n, p, r)]]
    candidates = [A for A, B in pts if B >= lam]
    for A, B in pts:
        for C, D in pts:
            if B < lam < D:
                candidates.append(((D-lam)*A+(lam-B)*C)/(D-B))
    return min(candidates)


def main():
    count = 0
    for n in range(3, 7):
        edges = list(combinations(range(n), 2))
        N = len(edges)
        index = {e: i for i, e in enumerate(edges)}
        for p in range(3, n+1):
            masks = [sum(1 << index[e] for e in combinations(P, 2))
                     for P in combinations(range(n), p)]
            hull = upper_hull(n, p)
            for g in range(1 << N):
                a = g.bit_count()
                h = sum(bool(g & mask) for mask in masks)
                j = next(j for j in range(len(hull)-1)
                         if hull[j][0] <= a <= hull[j+1][0])
                x, y = hull[j]
                z, w = hull[j+1]
                assert h*(z-x) <= y*(z-a)+w*(a-x), (n,p,g)
                count += 1
            vals = [optimum(n, p, F(i, 2))
                    for i in range(2, 2*comb(p, 2)+1)]
            assert vals[0] == 1 and vals[-1] == (F(N, n//2) if p == 3 else N)
            assert all(a <= b for a,b in zip(vals, vals[1:]))
            print(n, p, 'hull=', hull, 'half-step values=', list(map(str, vals)))
    print('PASS graph/p pairs:', count)

if __name__ == '__main__':
    main()
