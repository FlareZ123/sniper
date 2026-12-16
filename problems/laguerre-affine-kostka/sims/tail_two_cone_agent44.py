#!/usr/bin/env python3
"""Exact bounded diagnostic for the Agent44 mixed cone theorem, no proof cutoff."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb
import sys

@lru_cache(None)
def partitions(n, cap=None):
    if n == 0:
        return ((),)
    cap = n if cap is None else min(n, cap)
    return tuple((a,) + p for a in range(cap, 0, -1) for p in partitions(n-a, a))

def conj(p):
    return tuple(sum(a >= j for a in p) for j in range(1, (p[0] if p else 0)+1))

@lru_cache(None)
def allocation(mu, cols):
    """Count 0-1 matrices with given ordered row/column sums."""
    if sum(mu) != sum(cols):
        return 0
    if not cols:
        return int(not mu)
    if not mu or cols[0] > len(mu):
        return 0
    if any(sum(mu[:i]) > sum(min(i,k) for k in cols) for i in range(1,len(mu)+1)):
        return 0
    groups = tuple(Counter(mu).items())
    total = 0
    for take in product(*(range(v+1) for _,v in groups)):
        if sum(take) != cols[0]:
            continue
        rem, weight = [], 1
        for (x,v),q in zip(groups,take):
            weight *= comb(v,q)
            rem.extend([x]*(v-q))
            if x > 1:
                rem.extend([x-1]*q)
        total += weight*allocation(tuple(sorted(rem,reverse=True)),cols[1:])
    return total

@lru_cache(None)
def elementary_at_parts(mu):
    z = [1]
    for k in mu:
        z.append(0)
        for i in range(len(z)-1,0,-1):
            z[i] += k*z[i-1]
    return tuple(z+[0]*(sum(mu)+1-len(z)))

def data(n):
    # The monomial support ideal exactly corresponds to e_delta with tail <=2.
    ps = tuple(mu for mu in partitions(n) if sum(max(0,x-2) for x in mu) <= 2)
    es = tuple(conj(mu) for mu in ps)
    A = tuple(tuple(allocation(mu,e) for e in es) for mu in ps)
    assert all(A[i][i] == 1 and all(A[i][j] == 0 for j in range(i+1,len(ps))) for i in range(len(ps)))
    return ps, es, A

def operator(n, r, ps, es, A):
    d = len(es)
    out = []
    for i in range(d):
        v = [elementary_at_parts(mu)[r]*A[j][i] for j,mu in enumerate(ps)]
        for j in range(d):
            c = v[j]
            if c:
                for k in range(j+1,d):
                    v[k] -= c*A[k][j]
        out.append(tuple(v))
    return tuple(out)

def mixed(n, es, mat):
    d = len(es)
    low = [i for i,e in enumerate(es) if len(e) <= 2]
    nexts = {i:j for i,j in zip(low,low[1:])}
    lookup = {e:i for i,e in enumerate(es)}
    adj = None
    if n >= 4 and n%2 == 0:
        m = n//2
        adj = (lookup[(m,m-1,1)],lookup[(m,m)],lookup[(m+1,m-1)])
    for i,e in enumerate(es):
        v = list(mat[i])
        if i in nexts:
            for j in range(d):
                v[j] -= mat[nexts[i]][j]
        if adj and i == adj[0]:
            _,a,b = adj
            for j in range(d):
                v[j] -= mat[a][j]-mat[b][j]
        if adj:
            u,a,b = adj
            v[a] += v[u]
            v[b] -= v[u]
        cumulative = 0
        for j in low:
            cumulative += v[j]
            v[j] = cumulative
        yield e,v

def main(N=32):
    slots = cols = profiles = elementary_negative = 0
    for n in range(N+1):
        ps,es,A = data(n)
        for r in range(n+1):
            mat = operator(n,r,ps,es,A)
            elementary_negative += sum(c<0 for v in mat for c in v)
            for e,v in mixed(n,es,mat):
                assert min(v) >= 0,(n,r,e,[(es[j],c) for j,c in enumerate(v) if c<0])
                slots += len(v)
                cols += 1
            profiles += 1
        if n == 6:
            mat = operator(n,3,ps,es,A)
            assert mat[es.index((2,2,2))][es.index((3,3))] == -6
    print(f'PASS degree 0..{N}: {profiles} (degree,mark) matrices; {cols} generator images; {slots} exact mixed-basis coefficients; {elementary_negative} negative unadjusted e-basis entries (expected).')

if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 32)
