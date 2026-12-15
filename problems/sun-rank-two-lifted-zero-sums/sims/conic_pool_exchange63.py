#!/usr/bin/env python3
"""Exact regressions for the translated-conic cubic/quadratic exchange theorem.
No external dependencies. The manuscript proves all primes; these are finite
checks of its moment, rank, coefficient-isolation and descent identities.
"""
from itertools import combinations, product
from random import Random


def rank(rows, p):
    a = [list(r) for r in rows]
    if not a:
        return 0
    n = len(a[0])
    j = 0
    for k in range(n):
        i = next((i for i in range(j, len(a)) if a[i][k] % p), None)
        if i is None:
            continue
        a[i], a[j] = a[j], a[i]
        inv = pow(a[j][k] % p, -1, p)
        a[j] = [v * inv % p for v in a[j]]
        for i in range(len(a)):
            if i != j:
                c = a[i][k] % p
                a[i] = [(u - c*v) % p for u,v in zip(a[i],a[j])]
        j += 1
        if j == len(a):
            break
    return j


def ev(a, d):
    x,y = a
    return [x**i*y**(k-i) for k in range(d+1) for i in range(k+1)]


def poly_mul(a,b,p):
    c = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] = (c[i+j]+x*y) % p
    return c


def coeff(a,k):
    return a[k] if 0 <= k < len(a) else 0


def product_poly(factors,p):
    a=[1]
    for f in factors:
        a=poly_mul(a,f,p)
    return a


def coefficient_checks():
    total=0
    for p in (5,7,11,13,17,19,23,29,31):
        h=p//3
        qs=[(1,b,c) for b in range(p) for c in range(p)]
        qs += [(0,1,c) for c in range(p)] + [(0,0,1)]
        for q in qs:
            rows=[]
            for i in range(3):
                f=[0]*3
                f[i]=1
                prod=poly_mul(f,q,p)
                r=(prod[0],prod[3]) if p%3==1 else (prod[1],prod[4])
                rows.append(r)
            assert any((u==0) != (v==0) for u,v in rows),(p,q,rows)
            total+=1
    print('PASS coefficient-isolation forms',total)


def descent_checks():
    rng=Random(6320261215)
    profiles=0
    for p in (5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        m=p-1
        h=p//3
        cases=[[(b,1) for b in range(1,p)],[(1,1)]*m]
        cases += [[(rng.randrange(1,p),rng.randrange(1,p)) for _ in range(m)] for _ in range(12)]
        for fs in cases:
            pref=[[1]]
            for f in fs: pref.append(poly_mul(pref[-1],f,p))
            suf=[[1] for _ in range(m+1)]
            for j in range(m-1,-1,-1): suf[j]=poly_mul(fs[j],suf[j+1],p)
            P=pref[-1]
            Qs=[poly_mul(pref[j],suf[j+1],p) for j in range(m)]
            for k in range(m):
                assert sum(fs[j][0]*Qs[j][k] for j in range(m))%p == (m-k)*P[k]%p
            assert P[h] or any(Q[h-1] for Q in Qs)
            profiles+=1
    print('PASS leave-one-out descent profiles',profiles)


def geometry_checks():
    rng=Random(63)
    checked=0
    for p in (5,7,11,13,17,19,23):
        d=next(i for i in range(2,p) if pow(i,(p-1)//2,p)==p-1)
        curves=[[(x,y) for x in range(p) for y in range(p) if (x*y-1)%p==0],
                [(x,y) for x in range(p) for y in range(p) if (x*x-d*y*y-1)%p==0]]
        for curve in curves:
            if len(curve)<6: continue
            outside=[(x,y) for x in range(p) for y in range(p)
                     if (x,y)!=(0,0) and (x,y) not in curve]
            sixes=list(combinations(curve,6)) if len(curve)<=12 else [tuple(rng.sample(curve,6)) for _ in range(50)]
            for six in sixes:
                assert rank([ev(a,2) for a in six],p)==5
                for five in combinations(six,5):
                    assert rank([ev(a,2) for a in five+((0,0),)],p)==6
                sample=outside if p<=7 else rng.sample(outside,min(6,len(outside)))
                for v in sample:
                    good=False
                    for four in combinations(six,4):
                        if rank([ev(a,2) for a in four+(v,(0,0))],p)!=6: continue
                        pair=tuple(a for a in six if a not in four)
                        pts=pair+(v,(0,0))
                        assert rank([ev(a,2) for a in pts],p)>rank([ev(a,1) for a in pts],p)
                        good=True; break
                    assert good,(p,six,v)
                    checked+=1
                if curve is curves[0]:
                    ts=[x for x,y in six]
                    def row(k): return [pow(t,k,p) for t in ts]
                    base=[row(k) for k in range(-2,3)]
                    assert rank(base,p)==5
                    assert rank(base+[row(-3)],p)==rank(base+[row(3)],p)==6
    print('PASS quadratic reserve exchanges',checked)


if __name__=='__main__':
    coefficient_checks()
    descent_checks()
    geometry_checks()
