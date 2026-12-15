#!/usr/bin/env python3
"""Exact diagnostics for the interval-CRT circulant Smith theorem (Agent 21).
The proof is integral, not extrapolated from these finite tests.
"""
from math import gcd


def reduced(p, q):
    m = (p-1)//2
    cols = []
    for k in range(p+q-1):
        r = [int(i == k) for i in range(p)]
        c = [0] + [int(p+j-1 == k) for j in range(1, q)]
        c[0] = sum(r)-sum(c)
        z = [c[0]-sum(r[(i+s)%p] for s in range(1, m+1)) for i in range(p)]
        z.extend(c[j]-c[0] for j in range(1, q))
        cols.append(z)
    return list(map(list, zip(*cols)))


def smith(a):
    """Integer Smith reduction by row/column Euclidean operations."""
    a = [row[:] for row in a]
    h, w = len(a), len(a[0])
    for k in range(min(h,w)):
        pivot = min(((abs(a[i][j]),i,j) for i in range(k,h)
                     for j in range(k,w) if a[i][j]), default=None)
        if pivot is None:
            break
        _,i,j = pivot
        a[i],a[k] = a[k],a[i]
        for row in a:
            row[j],row[k] = row[k],row[j]
        while True:
            if a[k][k] < 0:
                a[k] = [-x for x in a[k]]
            v = a[k][k]
            for i in range(k+1,h):
                t = a[i][k]//v
                if t:
                    for j in range(k,w):
                        a[i][j] -= t*a[k][j]
                if a[i][k]:
                    a[i],a[k] = a[k],a[i]
                    break
            else:
                for j in range(k+1,w):
                    t = a[k][j]//v
                    if t:
                        for i in range(k,h):
                            a[i][j] -= t*a[i][k]
                    if a[k][j]:
                        for row in a:
                            row[k],row[j] = row[j],row[k]
                        break
                else:
                    bad = next(((i,j) for i in range(k+1,h) for j in range(k+1,w)
                                if a[i][j]%v),None)
                    if bad is None:
                        break
                    i,_ = bad
                    a[k] = [x+y for x,y in zip(a[k],a[i])]
    assert all(x == 0 for i,row in enumerate(a) for j,x in enumerate(row) if i != j)
    d = [a[i][i] for i in range(min(h,w))]
    assert all(x >= 0 for x in d)
    assert all(not x or y%x == 0 for x,y in zip(d,d[1:]))
    return d


def matrix(p,q):
    n = p*q
    f = [int(d%q == 0)-int(1 <= d%p <= (p-1)//2) for d in range(n)]
    assert f[0] == 1 and all(f[d]*f[-d] == 0 for d in range(1,n))
    return [[f[(j-i)%n] for j in range(n)] for i in range(n)]


def rank_mod(a, ell):
    a = [[x%ell for x in row] for row in a]
    h,w = len(a),len(a[0])
    k = 0
    for j in range(w):
        i = next((i for i in range(k,h) if a[i][j]),None)
        if i is None:
            continue
        a[k],a[i] = a[i],a[k]
        inv = pow(a[k][j],-1,ell)
        for i in range(k+1,h):
            v = a[i][j]*inv%ell
            if v:
                for s in range(j,w):
                    a[i][s] = (a[i][s]-v*a[k][s])%ell
        k += 1
        if k == h:
            break
    return k


def check_reduction(a, p, q, full=False):
    s = abs(p-q*((p-1)//2))
    n = p+q-1
    d = smith(a)
    assert d == [1]*(n-1)+[s]+[0]*(len(d)-n), (p,q,d)
    if full:
        assert len(a) == p*q


def main():
    count=0
    for p in range(3,52,2):
        for q in range(2,52):
            if gcd(p,q) == 1:
                check_reduction(reduced(p,q),p,q)
                count+=1
    full_count=0
    rank_count=0
    drops=[]
    for p in range(3,16,2):
        for q in range(2,17):
            if gcd(p,q) != 1 or p*q>120:
                continue
            a=matrix(p,q)
            check_reduction(a,p,q,True)
            full_count+=1
            for ell in (2,3,5,7,11,13,17,19,23,29,31):
                delta = (p-q*((p-1)//2))%ell == 0
                rank=rank_mod(a,ell)
                assert rank == p+q-1-int(delta),(p,q,ell,rank)
                rank_count+=1
                if delta:
                    drops.append((p,q,ell))
    assert (5,6,7) in drops and (7,8,17) in drops
    print(f'PASS: {count} reduced integer Smith forms, {full_count} literal circulant Smith forms, {rank_count} prime-field ranks, {len(drops)} characteristic drops')


if __name__ == '__main__':
    main()
