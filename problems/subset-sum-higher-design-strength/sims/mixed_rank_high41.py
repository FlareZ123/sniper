#!/usr/bin/env python3
"""Exact scalar and character certificate for mixed odd rank >= 2 high band.
The analytic proof supplies the complementary unbounded ranges and monotone
cutoffs; this script never assumes that testing a finite range proves a bound.
"""
from itertools import product
from math import comb, gcd, lcm, prod

PRIMES = (3, 5, 7, 11, 13)

def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0

def values(p, g, s, b):
    a = b*(b+1)//2 - (b == p)
    d = (p-b-1)*(p-b-2)//2 if b <= p-2 else 0
    gamma = p*(p-1)-a-d
    O = (-1)**s*(a*C(2*g-3,s)-gamma*C(2*g-3,s-1)+d*C(2*g-3,s-2))
    t = s//2
    w = (s*p+b)//2-t*p
    A = min(w,p-1)
    E = (-1)**t*(A*C(g-2,t)-(p-1-A)*C(g-2,t-1))
    return O,E

def safe(p,s,g):
    """True certifies every larger eligible g, not merely this g."""
    t,c = s//2,s//p
    u,v,z = s-1-t,s-1-c,t-c
    if g >= 32*p*p*(s+1):
        return True
    if u<1 or v<2 or z<2:
        return False
    return (C(g-1,u)>4*p*g*s and
            C(2*g-3-2*g//p,v)>16*p*p*g*g*s*(s+1) and
            C(g-2-2*g//p,z)>4*p*p*g*g*(s+1))

def nextg(p,g):
    a=(g+p-1)//p
    return p*(a if a%2 else a+1)

def cutoff(p,s):
    start=nextg(p,max(p*(p+2),s+1))
    lo=start//p
    if safe(p,s,start):
        return start,start
    hi=lo
    while not safe(p,s,p*hi):
        hi=2*hi+1
    while hi-lo>2:
        mid=((lo+hi)//2)|1
        if safe(p,s,p*mid):
            hi=mid
        else:
            lo=mid
    assert safe(p,s,p*hi)
    return start,p*hi

def primes_ok(p,g):
    x=g
    while x%p==0:
        x//=p
    return x!=1 and all(x%d for d in range(2,p))

def scalar_scan():
    count=0
    zero,nonzero,intervals=set(),set(),[]
    for p in PRIMES:
        for s in range(p,120):
            L,H=cutoff(p,s)
            if H>L:
                intervals.append((p,s,L,H))
            for g in range(L,H,2*p):
                if not primes_ok(p,g):
                    continue
                B=C(2*g//p,s//p)
                for b in range(1+(s%2==0),p+1,2):
                    k=p*s+b
                    if k>=p*g-1:
                        continue
                    count+=1
                    O,E=values(p,g,s,b)
                    R=(2*p*g*k+2*k*k)*B
                    if min(abs(O-E),abs(O+E))<=R:
                        zero.add((p,g,s,b))
                    if C(2*g-2,s)-C(g-1,k//(2*p))<=4*g*k*(p-1)*B:
                        nonzero.add((p,g,s,b))
    print('cutoff intervals',len(intervals),'max cutoff',max(H for p,s,L,H in intervals),'scalar profiles',count)
    assert (len(intervals),max(H for p,s,L,H in intervals),count)==(136,15687,34848)
    assert zero=={(3,g,3,1) for g in (15,21,33,39)}|{(3,15,5,1)}
    assert nonzero=={(3,g,3,b) for g in (15,21,33,39) for b in (1,3)}|{(3,45,3,3),(3,51,3,3)}
    print('coarse-bound residuals',len(zero),len(nonzero),'union',len(zero|nonzero))
    return zero,nonzero

def factors(n):
    f=[];d=2
    while d*d<=n:
        e=0
        while n%d==0:
            e+=1;n//=d
        if e:f.append((d,e))
        d+=1
    if n>1:f.append((n,1))
    return f

def partitions(n,lo=1):
    if n==0:
        yield ()
    else:
        for j in range(lo,n+1):
            for tail in partitions(n-j,j):
                yield (j,)+tail

def types(m,p):
    fs=factors(m)
    for parts in product(*(list(partitions(e)) for q,e in fs)):
        if len(parts[0])>=2:
            yield tuple(q**j for (q,e),part in zip(fs,parts) for j in part)

def order(t,ds):
    return lcm(*(d//gcd(x,d) for x,d in zip(t,ds)))

def term_bound(m,k,q,h):
    if h>k:
        return 0
    if q>k:
        return 2*(k-h+1)
    M=m//q
    return q*(C(2*M-2,(k-h)//q)+C(M-1,(k-h)//(2*q)))

def coeff(ds,k,xi,omit=None):
    m=prod(ds); out=0
    for th in product(*(range(d) for d in ds)):
        q=order(th,ds)
        if q==1 or q==omit:
            continue
        for h in range(1,min(q,k+1)):
            if tuple(h*x%d for x,d in zip(th,ds))==xi:
                out+=term_bound(m,k,q,h)
    return out

def terminal(zero,nonzero):
    n=0
    for p,g,s,b in sorted(zero|nonzero):
        k=p*s+b; O,E=values(p,g,s,b);C0=C(2*g-2,s);E0=C(g-1,k//(2*p))
        for ds in types(p*g,p):
            xi=tuple(1 for _ in ds)
            assert order(xi,ds)==lcm(*ds)>=p*p
            maxb=coeff(ds,k,xi)
            tail=max(coeff(ds,k,eta,p) for eta in product(*(range(d) for d in ds)) if order(eta,ds)==p)
            if (p,g,s,b) in zero:
                assert min(abs(O+E),abs(O-E))>tail+maxb
            if (p,g,s,b) in nonzero:
                assert p*(C0-E0)>2*(p-1)*tail
            print(ds,k,'tail',tail,'max',maxb,'zero margin',min(abs(O+E),abs(O-E)),'nonzero margin',C0-E0)
            n+=1
    assert n==12
    print('PASS all',n,'character-bound group/size cells; no subset-family enumeration')

if __name__=='__main__':
    terminal(*scalar_scan())
