"""Exact lower-bound certificates for WOWII 384b cut profiles.
SciPy proposes assignments; integer dual inequalities certify every bound.
Run: python3 strict_cut_director.py (requires scipy, numpy).
"""
from functools import lru_cache
from fractions import Fraction
from math import comb
import numpy as np
from scipy.optimize import linear_sum_assignment


def C(n, r):
    return comb(n, r) if 0 <= r <= n else 0


@lru_cache(None)
def edge_bound(c, s, z):
    # At most s unbounded internal degrees and z degrees at most two;
    # all remaining internal degrees at most one.
    result = 0
    for j in range(min(c,s)+1):
        for q in range(min(c-j,z)+1):
            n = c-j-q
            degree = 2*q+n
            cross = min(j,2)*q+min(j,1)*n
            result = max(result, min(C(c,2), C(j,2)+(degree+cross)//2))
    return result


@lru_cache(None)
def own_bound(c, s, z):
    # Every neighbor of the center already uses one internal edge.
    result = 0
    for j in range(min(c,s)+1):
        for q in range(min(c-j,z)+1):
            result = max(result, min(C(c,2), C(j,2)+(q+(q if j else 0))//2))
    return result

@lru_cache(None)
def options(K, J, s, t, zs, zt, kind, strict):
    h = K+J
    if kind == 'T':
        return ((3, 0, 3),) if strict else ((3, 0, 3), (4, 0, 6), (2, 1, 2))
    result = {(0, 2, h+1)} if kind == 'H' else set()
    for a in range(K):
        for c in range(a+strict, J+1):
            for l in range(2):
                if a+c+l < 3 or c+l < 3 or (a+l >= 2) != (kind == 'H'):
                    continue
                u = min(C(a+c,2), a*c+edge_bound(c,t,zt)+own_bound(a,max(0,s-(kind=='H')),zs))+l
                result.add((a+c, l, u))
    return tuple(sorted(result))


@lru_cache(None)
def weights(K, J, m, s, t, zs, zt, kind, strict, L, odd):
    h = K+J
    D = C(h-1, m)
    W = [(h+1)*D]*(h+2)
    for d, l, u in options(K, J, s, t, zs, zt, kind, strict):
        if l < L:
            continue
        w = D if l >= 2 else D-C(h-1-d, m)-(d*C(h-1-d, m-1) if l == 0 else 0)
        for i in range(min(h+1, u)+1):
            W[i] = min(W[i], w)
    labels = list(range(2, h+2)) if odd else [0]+list(range(2, h+1))
    return tuple(W[i] for i in labels)


def assignment_bound(columns):
    # Collapse repeated columns to category types and retain capacities.
    types = list(dict.fromkeys(columns))
    group = [types.index(col) for col in columns]
    h, g = len(columns), len(types)
    cost = np.array(columns, dtype=np.int64).T
    rows, cols = linear_sum_assignment(cost)
    assert list(rows) == list(range(h)) and len(set(cols)) == h
    chosen = [group[j] for j in cols]
    # Dual inequalities v[j]-v[c] <= w[i,j]-w[i,c] for assigned c.
    edges = [[min(types[j][i]-types[c][i] for i in range(h) if chosen[i] == c)
              for j in range(g)] for c in range(g)]
    v = [0]*g
    for _ in range(g):
        for c in range(g):
            for j in range(g):
                v[j] = min(v[j], v[c]+edges[c][j])
    u = [types[c][i]-v[c] for i, c in enumerate(chosen)]
    assert all(u[i]+v[j] <= types[j][i] for i in range(h) for j in range(g))
    lower = sum(u)+sum(v[c] for c in group)
    assert lower == sum(types[c][i] for i, c in enumerate(chosen))
    return lower


def max_adj(p):
    return max(min(p, C(p, 2)), 3*(p-1)//2 if p >= 2 else 0, 2*p-4 if p >= 2 else 0)


def prove(h, m):
    odd = h % 2
    K, J = (h+1)//2, h//2
    D = C(h-1, m)
    worst = None
    count = 0
    for a in range(5 if odd else 4):
        for b in range(3 if odd else 4-a):
            if odd and a+b > 5:
                continue
            extra = max(p for p in range(K+1) if C(p, 2)-max_adj(p) <= 3*(9-a-b)) if odd else 0
            for s in range(min(2*b+extra, K-a)+1):
                for t in range(min(2*a, J-b)+1):
                    sizes = [a,b,s,t,K-a-s,J-b-t]
                    z = min(a,3) if odd else 0
                    specs = [(K,J,0,0,0,0,'T',1-odd),(J,K,0,0,0,0,'T',1),
                             (K,J,s,t,z,0,'H',1-odd),(J,K,t,s,0,z,'H',1),
                             (K,J,s,t,z,0,'O',1-odd),(J,K,t,s,0,z,'O',1)]
                    if odd:
                        cases = []
                        if s <= 1+2*b:
                            cases.append([(2,2)])
                        if s <= 2+2*b:
                            cases += [[(2,1),(2,1)],[(0,1),(2,1)],[(0,1),(0,1)]]
                        cases += [[(i,1),(j,1)] for i in [0,2,4] for j in [3,5]]
                    else:
                        cases = [[]]
                    def col(i, L):
                        X,Y,S,T,ZS,ZT,kind,strict = specs[i]
                        return weights(X,Y,m,S,T,ZS,ZT,kind,strict,L,odd)
                    for mod in cases:
                        remaining = sizes[:]
                        for i, L in mod:
                            remaining[i] -= 1
                        if min(remaining) < 0:
                            continue
                        columns = [col(i,0) for i in range(6) for _ in range(remaining[i])]
                        columns += [col(i,L) for i,L in mod]
                        lower = assignment_bound(columns)
                        count += 1
                        if worst is None or lower < worst:
                            worst, profile = lower, (a,b,s,t,mod)
                        assert (h-m)*lower > K*h*D, (h,m,a,b,s,t,mod,lower)
    bound = Fraction((h-m)*worst, h*D)
    print(f'h={h} m={m} profiles={count} lower={bound} decimal={float(bound):.9f} worst={profile}', flush=True)


if __name__ == '__main__':
    for h,m in [(32,11),(34,11),(36,12),(38,12),(40,13),(42,13),(43,16)]:
        prove(h,m)
    print('PASS: all integer dual inequalities and strict expectation exclusions')
