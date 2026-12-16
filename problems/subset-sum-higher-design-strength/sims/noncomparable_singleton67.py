#!/usr/bin/env python3
"""Exact diagnostics for the analytic noncomparable quotient-one proof.
No finite range is used in the theorem. All counts are integers.
"""
from itertools import product
from math import isqrt
from random import Random

def prime(n):
    return n >= 2 and all(n % t for t in range(2, isqrt(n)+1))

def term(d,L,i,y,X):
    h=(X-i*y)%d
    return 0 if h>L else 1+(L-h)//d

def P(d,r,X,y):
    return sum(term(d,r-i,i,y,X) for i in range(1,r+1))

def W(d,e,r,X,y):
    k=d+r
    return sum(term(d,k-i,i,y,X) for i in range(e,k+1,e))

def sums(d,e,r):
    k=d+r; m=k//e
    return r*(r+1)//2, m*(k+1)-e*m*(m+1)//2

def endpoints(d,e,r,X):
    k=d+r
    if X<=r:
        a,b=X,r-X
        return b,a,(d+b)//e+b//e,(d+a)//e+a//e
    return 0,0,(k-X)//e,X//e

def factor(d,e,r,X):
    a,b=X,r-X; u=r+1; v=d-u; delta=d-(e-1)*u
    z=(d+r)%e+1
    B=a%e+(d+a)%e+b%e+(d+b)%e-2*e+2
    C=z*(e-z)
    assert (B-2*z)%e==0
    h=(B-2*z)//e
    assert h in (-2,-1,0)
    p0,p1,w0,w1=endpoints(d,e,r,X)
    A0,A1=sums(d,e,r)
    # This identity holds without assuming endpoint equality.
    assert 2*e*(A1-A0)-e*d*(w0+w1-p0-p1)==d*B+C-v*delta
    return v,delta,z,B,C,h

def literal_subset_counts(d,e,k,X):
    # exact forced-point group-ring DP, tiny orders only
    n=d*e
    pts=[(x,b) for x in range(d) for b in range(e) if (x,b) not in ((0,0),(1,0))]
    out=[]
    for y in range(d):
        z=(y,1)
        dp=[[0]*n for _ in range(k)]
        dp[0][0]=1
        used=0
        for x,b in pts:
            if (x,b)==z: continue
            used+=1
            for j in range(min(k-1,used),0,-1):
                for g,val in enumerate(dp[j-1]):
                    if val:
                        gx,gb=divmod(g,e)
                        dp[j][((gx+x)%d)*e+(gb+b)%e]+=val
        out.append(dp[k-1][((X-y)%d)*e+(-1)%e])
    return out

def main():
    rng=Random(6709)
    endpoints_checked=factors=outside=parity=bridges=0
    # Seeded tests of exact point/total formulas beyond the finite prior scan.
    ep=[p for p in range(5,150) if prime(p)]
    for _ in range(600):
        e=rng.choice(ep)
        d=rng.randrange(15*e,15000)|1
        while not prime(d): d+=2
        r=rng.randrange(d); X=rng.randrange(d)
        a,b,c,f=endpoints(d,e,r,X)
        assert (P(d,r,X,0),P(d,r,X,1),W(d,e,r,X,0),W(d,e,r,X,1))==(a,b,c,f)
        endpoints_checked+=1
        if X<=r:
            factor(d,e,r,X); factors+=1
    # Test every scalar endpoint-and-total survivor in this modest range.
    # Inside targets need |2X-r|<=2; for outside targets only X<=k/2
    # and X in [ce,ce+e-1] are needed by reflection.
    profiles=inside_survivors=outside_survivors=0
    for e in [5,7,11,13,17,19,23,29,31,37,41,43]:
        for d in range(15*e,1201):
            if not prime(d): continue
            for r in range(d):
                k=d+r; m=k//e; c=m//2
                sp,sw=sums(d,e,r)
                for X in range((r+1)//2,min(r,(r+2)//2)+1):
                    profiles+=1
                    p0,p1,w0,w1=endpoints(d,e,r,X)
                    v,delta,z,B,C,h=factor(d,e,r,X)
                    if w0-p0!=w1-p1 or sw-sp!=d*(w0-p0): continue
                    inside_survivors+=1
                    # The proof leaves only v=1,z=1, with the parity obstruction.
                    assert (v,z)==(1,1) and (d-1)%(2*e)==0
                    L=(d-1)//(2*e)
                    assert X==e*L
                    assert P(d,r,X,2)==p0==e*L-1
                    assert W(d,e,r,X,2)==4*L-2*(L%2) and w0==4*L-1
                    parity+=1
                if sw-sp!=d*c: continue
                for X in range(max(r+1,c*e),min(d-1,k//2,c*e+e-1)+1):
                    p0,p1,w0,w1=endpoints(d,e,r,X)
                    if (w0,w1)!=(c,c):continue
                    outside_survivors+=1
                    w=X//c+1
                    assert m*(w-e)<X-r
                    y=(pow(e,-1,d)*w)%d
                    assert W(d,e,r,X,y)<c
                    outside+=1
    # Independently test the exact character-filter bridge by literal DP.
    for d,e in [(7,5),(11,5),(11,7)]:
        for r,X in [(0,0),(1,2),(d-2,(d-1)//2),(d-1,d-1)]:
            k=d+r
            direct=literal_subset_counts(d,e,k,X)
            pred=[(-1)**(k-1)*(W(d,e,r,X,y)-P(d,r,X,y)) for y in range(d)]
            assert len({a-b for a,b in zip(direct,pred)})==1
            bridges+=d
    print(f'PASS {endpoints_checked} endpoint profiles, {factors} random factors, {profiles} inside scalar profiles; {inside_survivors} parity survivors, {outside_survivors} outside gap survivors; {parity} parity checks, {outside} gap witnesses, {bridges} literal incidence bridge comparisons')

if __name__=='__main__': main()
