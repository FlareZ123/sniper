#!/usr/bin/env python3
"""Exact scalar and character certificate for inactive cyclic least-primary.
The manuscript proves the unbounded regions and monotone cutoff tests.
Only g with all prime factors > p and a repeated prime need be scanned:
A_p=C_p and a noncyclic foreign primary require precisely those conditions
on the possible orders. No incidence-vector or subset-family enumeration.
"""
from fractions import Fraction
from math import factorial, isqrt, prod
from mixed_rank_high41 import C, values, factors, coeff, PRIMES


def eligible(p, g):
    fs = factors(g)
    return bool(fs) and fs[0][0] > p and any(e >= 2 for q,e in fs)


def ratC(num, den, k):
    # Falling-factorial binomial with rational upper argument num/den.
    if k < 0 or num < den*(k-1):
        return Fraction(0)
    return Fraction(prod(num-den*i for i in range(k)), den**k*factorial(k))


def high_safe(p, s, g):
    t,c = s//2,s//p
    u,v,z = s-1-t,s-1-c,t-c
    if g >= 32*p*p*(s+1):
        return True
    if u<1 or v<2 or z<2:
        return False
    return (C(g-1,u)>4*p*g*s and
        ratC((2*p-2)*g-3*p,p,v)>16*p*p*g*g*s*(s+1) and
        ratC((p-2)*g-2*p,p,z)>4*p*p*g*g*(s+1))


def low_safe(p, s, g):
    t=s//2;u=s-1-t
    return (C(g-1,u)>4*p*g*s and
        C(2*g-3,s-1)>4*p*g*g*s*(s+1)**2 and
        C(g-2,t)>2*p*g*(s+1)**2)


def cutoff(p, s, safe):
    start=max((p+2)**2,s+1)|1
    lo=start
    if safe(p,s,start):
        return start,start
    hi=lo
    while not safe(p,s,hi):
        hi=2*hi+1
    while hi-lo>2:
        mid=((lo+hi)//2)|1
        if safe(p,s,mid):hi=mid
        else:lo=mid
    assert safe(p,s,hi)
    return start,hi


def high_scan():
    count=0;z=set();nz=set();intervals=[]
    for p in PRIMES:
        for s in range(p,120):
            L,H=cutoff(p,s,high_safe)
            if H>L:intervals.append((p,s,L,H))
            for g in range(L,H,2):
                if not eligible(p,g):continue
                B=C(2*g//p,s//p)
                for r in range(1+(s%2==0),p+1,2):
                    k=p*s+r
                    if k>=p*g-1:continue
                    count+=1
                    O,E=values(p,g,s,r)
                    R=(2*p*g*k+2*k*k)*B
                    if min(abs(O-E),abs(O+E))<=R:z.add((p,g,s,r))
                    if C(2*g-2,s)-C(g-1,k//(2*p))<=4*g*k*(p-1)*B:
                        nz.add((p,g,s,r))
    assert (len(intervals),max(x[-1] for x in intervals),count)==(121,15681,6483)
    assert z=={(3,25,3,1)}
    assert nz=={(3,25,3,1),(3,25,3,3),(3,49,3,3)}
    print('high',len(intervals),'intervals, max cutoff',max(x[-1] for x in intervals),
          '; scalar profiles',count,'; zero/nonzero residuals',len(z),len(nz))
    # The possible noncyclic foreign groups at orders 25 and 49 are C_q^2.
    for p,g,s,r in sorted(z|nz):
        q=isqrt(g);assert q*q==g
        ds=(p,q,q);k=p*s+r
        L=coeff(ds,k,(1,0,0),p)
        J=coeff(ds,k,(1,1,1))
        O,E=values(p,g,s,r)
        if (p,g,s,r) in z:assert min(abs(O+E),abs(O-E))>L+J
        if (p,g,s,r) in nz:
            assert p*(C(2*g-2,s)-C(g-1,k//(2*p)))>2*(p-1)*L
        print(ds,k,'tail',L,'maximum-frequency bound',J)
    return intervals


def V(q,k):
    n=k//q
    return n*(k+2)-q*n*(n+1)//2


def primes_upto(n):
    return [p for p in range(3,n+1,2) if all(p%d for d in range(3,isqrt(p)+1,2))]


def low_scan():
    intervals=[];count=0
    for p in primes_upto(149):
        for s in range(5,p):
            L,H=cutoff(p,s,low_safe)
            if H>L:intervals.append((p,s,L,H))
            for g in range(L,H,2):
                if not eligible(p,g):continue
                for r in range(1+(s%2==0),p+1,2):
                    k=p*s+r
                    O,E=values(p,g,s,r)
                    R=(g-1)*V(p+2,k)+k*(k+3)//2
                    assert min(abs(O-E),abs(O+E))>R,(p,g,s,r)
                    count+=1
    assert (len(intervals),max(x[-1] for x in intervals),count)==(42,20021,4365)
    print('low',len(intervals),'intervals, max cutoff',max(x[-1] for x in intervals),
          '; scalar profiles',count,'; no residual')
    return intervals


if __name__=='__main__':
    high_scan();low_scan()
