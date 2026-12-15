#!/usr/bin/env python3
"""Exact finite diagnostics for Agent 13's marked-phase and affine-weight lemmas."""
from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random

def parity(x):
    return x.bit_count() & 1

def extend(span, x):
    return span | frozenset(y ^ x for y in span)

def rank_spaces(n, rmax):
    level = {frozenset([0])}
    yield from level
    for _ in range(rmax):
        level = {extend(c, x) for c in level for x in range(1, 1 << n) if x not in c}
        yield from level

def mul(a,b):
    return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])

def check_dual(n,c):
    r = len(c).bit_length()-1
    d=n-2*r
    if d<=0:
        return 0
    ortho = [x for x in range(1<<n) if all(not parity(x & y) for y in c)]
    remaining = set(range(1<<n))
    checked = 0
    # Rational unit circle phases with |cos(t/2)|,|sin(t/2)|=3/5,4/5.
    powers = []
    for z in [(-7,24),(7,24),(-7,-24),(7,-24)]:
        row=[(1,0)]
        for _ in range(n):
            row.append(mul(row[-1], z))
        powers.append([(a*25**(n-w), b*25**(n-w)) for w,(a,b) in enumerate(row)])
    while remaining:
        x=min(remaining)
        A=[x^y for y in ortho]
        remaining.difference_update(A)
        counts=[0]*(n+1)
        for y in A:
            counts[y.bit_count()]+=1
        assert max(counts)**2*d<=4*len(A)**2
        for row in powers:
            re=sum(k*a for k,(a,b) in zip(counts,row))
            im=sum(k*b for k,(a,b) in zip(counts,row))
            assert (re*re+im*im)*5**(2*d)<=(25**n*len(A))**2*4**(2*d), (n,c,x,counts)
        checked+=1
    return checked

def affine_checks():
    checks=0
    for n in range(1,7):
        for c in rank_spaces(n,(n-1)//2):
            checks+=check_dual(n,c)
    rng=Random(13)
    for n in range(7,12):
        for _ in range(20):
            c=frozenset([0])
            r=rng.randrange((n+1)//2)
            while len(c)<1<<r:
                c=extend(c,rng.randrange(1<<n))
            checks+=check_dual(n,c)
    for r in range(1,7):
        assert len({sum((x>>i)&1 for i in range(r))+sum(1-((x>>i)&1) for i in range(r)) for x in range(1<<r)})==1
    return checks

def seq_law(p,n):
    for seq in product(range(len(p)),repeat=n):
        w=F(1)
        for i in seq:
            w*=p[i]
        yield seq,w

def direct_coefficient(p,s,chi,n):
    # Within each type arcs are independent fair; between types deterministic.
    # A fair k-tournament has uniform parity vector on the forced total parity.
    total=F(0)
    for seq,w in seq_law(p,n):
        counts=[seq.count(i) for i in range(len(p))]
        val=w*2**n
        for i,k in enumerate(counts):
            if k==0: continue
            sign=chi[i]
            for j,h in enumerate(counts):
                if i!=j: sign*=s[i][j]**h
            if sign**k != (-1)**comb(k,2):
                val=0
                break
            val*=F(1,2**(k-1))
        total+=val
    return total

def expanded_coefficient(p,s,chi,n,sign=False):
    total=F(0)
    for a in range(n+1):
        for seq,w in seq_law(p,n-a):
            moment=F(0)
            for i,pi in enumerate(p):
                t=pi*chi[i]
                for j in seq:
                    t*=s[i][j]
                moment+=t
            total+=comb(n,a)*(-1)**comb(a,2)*w*moment**a*((-1)**(n-a)*(-1)**a if sign else 1)
    return total

def marked_checks():
    checks=0
    p=[F(1,6),F(2,6),F(3,6)]
    for edges in product([-1,1],repeat=3):
        a,b,c=edges
        s=[[0,a,b],[-a,0,c],[-b,-c,0]]
        for chi in product([-1,1],repeat=3):
            for n in range(7):
                direct=direct_coefficient(p,s,chi,n)
                assert direct==expanded_coefficient(p,s,chi,n)
                assert (-1)**n*direct==expanded_coefficient(p,s,chi,n,True)
                checks+=2
    return checks

if __name__=="__main__":
    print("affine cosets checked:",affine_checks())
    print("marked coefficient equalities checked:",marked_checks())
    print("PASS")
