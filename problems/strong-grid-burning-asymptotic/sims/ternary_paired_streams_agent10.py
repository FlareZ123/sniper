#!/usr/bin/env python3
"""Finite diagnostics for the paired-stream ternary covering theorem.
The theorem is analytic; these tests check the exact rank partition,
nearby-quantile estimates, the abstract two-equal-capacity repair rule, and
monotone fixed-point construction. No extrapolation is used in the proof.
"""
from fractions import Fraction as F
from itertools import product
from math import comb
import random

def rank_streams(d):
    M = 3**d
    N = M//3
    a = [5*(j//2)+2*(j%2) for j in range(N)]
    b = [v+1 for v in a]
    used = set(a+b)
    c = [j for j in range(M-1,-1,-1) if j not in used]
    assert len(used)==2*N and len(c)==N
    assert sorted(a+b+c)==list(range(M))
    return a,b,c

def A(z):
    return 5*z/6

def C(z):
    return 1-z/3 if z<=F(1,2) else 5*(1-z)/3

def repair(p,q,c0,signs,ts):
    """Base symbols already choose endpoint iff t<=p; return flips."""
    if p==q:
        return ()
    if p<q:
        inter=[i for i,t in enumerate(ts) if p<t<=q]
        if c0==2 or not inter:
            return ()
        if len(inter)==1:
            i=inter[0]
            return (i,) if (c0-signs[i])%3==2 else ()
        i,j=inter[:2]
        for flips in [(),(i,),(j,),(i,j)]:
            if (c0-sum(signs[k] for k in flips))%3==2:
                return flips
        raise AssertionError('two switches must realize all residues')
    inter=[i for i,t in enumerate(ts) if q<t<=p]
    return (inter[0],) if c0==2 and inter else ()

def check_repair(p,q,c0,signs,ts):
    flips=repair(p,q,c0,signs,ts)
    assert len(flips)<=2
    c=c0
    mid=[t>p for t in ts]
    for i in flips:
        c += -signs[i] if mid[i] else signs[i]
        mid[i]=not mid[i]
    c%=3
    h=(p,p,q)
    for t,s,m in zip(ts,signs,mid):
        if m:
            assert t>=h[(c-s)%3], (p,q,c0,signs,ts,flips,c)
        else:
            assert t<=h[c], (p,q,c0,signs,ts,flips,c)

def test_abstract():
    checked=0
    for p,q in [(F(1,3),F(2,3)),(F(2,3),F(1,3)),(F(1,2),F(1,2))]:
        ts=sorted(set([F(1,6),p,(p+q)/2,q,F(5,6)]))
        types=list(product((-1,1),ts))
        for k in range(6):
            for pat in product(types,repeat=k):
                ss=tuple(s for s,_ in pat); tt=tuple(t for _,t in pat)
                for c0 in range(3):
                    check_repair(p,q,c0,ss,tt)
                    checked+=1
    return checked

def test_ranks():
    checked=0
    for d in range(1,12):
        streams=rank_streams(d); M=3**d; N=M//3
        for j in range(N):
            z=F(j,N)
            assert abs(F(streams[0][j],M)-A(z))<=F(4,M)
            assert abs(F(streams[1][j],M)-A(z))<=F(4,M)
            assert abs(F(streams[2][j],M)-C(z))<=F(6,M)
            assert 2*A(z)+C(z)<=F(5,3)
            checked+=1
    return checked

def test_fixed_points():
    rng=random.Random(104729)
    checked=0
    for d in range(1,61):
        M=3**d
        pref=[0]
        for m in range(d+1):
            pref.append(pref[-1]+comb(d,m)*2**(d-m))
        for _ in range(70):
            coords=[]
            for i in range(d):
                if rng.randrange(3)==0:
                    coords.append(('core',rng.randrange(3),None))
                else:
                    coords.append(('gap',rng.choice((-1,1)),F(rng.randrange(1,101),101)))
            x=F(7,4); delta=F(1,200)
            def h(z): return 1-A(z)/x-2*delta,1-C(z)/x-2*delta
            z=F(0)
            for step in range(d+2):
                p,q=h(z)
                symbols=[a if k=='core' else (1 if t>p else (0 if a==1 else 2)) for k,a,t in coords]
                nz=F(pref[symbols.count(1)],M)
                assert nz>=z
                if nz==z: break
                z=nz
            else: raise AssertionError('finite monotone map must stabilize')
            check_repair(p,q,sum(symbols)%3,
                         [a for k,a,t in coords if k=='gap'],
                         [t for k,a,t in coords if k=='gap'])
            checked+=1
    return checked

if __name__=='__main__':
    print('rank quantiles:',test_ranks())
    print('abstract repair cases:',test_abstract())
    print('fixed-point cases:',test_fixed_points())
