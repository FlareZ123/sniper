#!/usr/bin/env python3
"""Literal group-ring checks and the Lucas primary-type filter.
Run with baseline global-sieve output as the single argument."""
from itertools import product
from math import comb, isqrt
from random import Random
from collections import Counter
from functools import lru_cache
import sys

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def layers(labels, moduli, r, p):
    G=list(product(*(range(v) for v in moduli)))
    ix={g:i for i,g in enumerate(G)}
    D=[[0]*len(G) for _ in range(r+1)]
    D[0][ix[tuple(0 for _ in moduli)]]=1
    for i,x in enumerate(labels):
        targets=[ix[tuple((a+b)%v for a,b,v in zip(x,g,moduli))] for g in G]
        for k in range(min(r,i+1),0,-1):
            for a,b in enumerate(targets):
                D[k][b]=(D[k][b]+D[k-1][a])%p
    return G,ix,D

def check_case(labels, moduli, p, q, r):
    m=len(labels); M,c=divmod(m,q); R,d=divmod(r,q)
    assert M>=1 and q>sum(v-1 for v in moduli)
    G,ix,D=layers(labels,moduli,max(r,d,c-d),p)
    S=tuple(sum(x[i] for x in labels)%v for i,v in enumerate(moduli))
    A=C(M-1,R)%p; B=C(M-1,R-1)%p
    def reflect(g):
        return ix[tuple((s-g0)%v for s,g0,v in zip(S,g,moduli))]
    if c>=d:
        predicted=[(A*D[d][i]+B*D[c-d][reflect(g)])%p for i,g in enumerate(G)]
    else:
        predicted=[A*x%p for x in D[d]]
    assert D[r]==predicted
    if c<d:
        k=q+c-d
        _,_,D2=layers(labels,moduli,k,p)
        assert D[r]==[A*D2[k][reflect(g)]%p for g in G]

def check_identities():
    rng=Random(59); count=0
    for p,mods,qs in [(2,(2,),(2,4,8)),(2,(2,2),(4,8)),(2,(2,4),(8,)),(2,(4,),(4,8)),(2,(8,),(8,16)),(3,(3,),(3,9)),(3,(3,3),(9,)),(3,(9,),(9,)),(5,(5,),(5,25)),(5,(5,5),(25,))]:
        G=list(product(*(range(v) for v in mods)))
        for q in qs:
            for _ in range(120):
                m=rng.randrange(q,3*q+1); r=rng.randrange(m+1)
                check_case([rng.choice(G) for _ in range(m)],mods,p,q,r)
                count+=1
    assert count==2040
    print('Lucas layer compression finite checks:',count)

def vp_binom(m,r,p):
    b=m-r;v=0
    while m:
        m//=p;r//=p;b//=p;v+=m-r-b
    return v

def Jp(m,r,p):
    b=m-r;u=r;w=1;J=0
    while u or b:
        w*=p
        if u%p+b%p>=p:
            J=r%w+(m-r)%w+1-w
        u//=p;b//=p
    return J

def primes(n):
    a=bytearray(b'\x01')*(n+1);a[:2]=b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if a[p]:a[p*p::p]=b'\x00'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if a[p]]

@lru_cache(None)
def partitions(n,lo=1):
    if n==0:return ((),)
    return tuple((a,)+t for a in range(lo,n+1) for t in partitions(n-a,a))

def obstruction(m,r,p,v,D,N):
    h=p**v;u=N//h%p
    for a in range(1,v+1):
        q=p**a
        if q<=D or q>m:continue
        M,c=divmod(m,q);R,d=divmod(r,q)
        A=C(M-1,R)%p;B=C(M-1,R-1)%p
        if not A:return (q,'zero')
        mu=u*pow(A,-1,p)%p
        if c>=d:
            assert (A+B)%p==0
            k=c-d
            if d==k and p>2:return (q,'antisym')
            if d==k==0 and h>2:return (q,'support')
            if C(m,d)//mu+C(m,k)//(p-mu)<h:return (q,'mass')
        else:
            k=q+c-d
            if min(C(m,d),C(m,k))<mu*h:return (q,'mass')
    return None

EXPECTED=[(162,9),(324,9),(352,11),(726,21),(847,14),(891,18),(1008,29),(1276,29),(1302,39),(1302,41),(1352,41),(1456,25),(1458,27),(1518,34),(1740,37),(2002,47),(2160,37),(2256,53),(2760,39),(3003,48),(3250,59),(3268,59),(3381,53),(3472,53),(3876,57),(4060,67),(4216,64),(4602,66),(4602,71),(4698,72),(4941,72)]

def check_filter(path):
    with open(path) as f:
        pairs=[tuple(map(int,l.split())) for l in f if l.strip()]
    assert len(pairs)==1082 and len(set(pairs))==1082 and max(r for m,r,b in pairs)==81
    ps=primes(max(m for m,r,b in pairs))
    eliminated=[]; group_rows=[]; stats=Counter(); reasons=Counter()
    for m,r,_ in pairs:
        N=C(m,r);no=False
        for p in ps:
            if p>m:break
            v=vp_binom(m,r,p)
            if v==0:continue
            j=Jp(m,r,p)
            ts=[s for s in partitions(v) if j<=sum(p**a-1 for a in s)]
            assert ts and not(p>2 and v==1 and m%p==r%p==0)
            stats['old_types']+=len(ts)
            gone=[(s,why) for s in ts if (why:=obstruction(m,r,p,v,sum(p**a-1 for a in s),N))]
            stats['new_removed_types']+=len(gone)
            if gone:
                group_rows.append((m,r,p,v,ts,gone))
                for s,w in gone:reasons[w[1]]+=1
            if len(gone)==len(ts):no=True
        if no:eliminated.append((m,r))
    assert sorted(eliminated)==EXPECTED
    assert stats=={'old_types':41642,'new_removed_types':44}
    assert reasons=={'antisym':44}
    assert len(group_rows)==35
    print('Baseline necessary pairs:',len(pairs),'newly excluded:',len(eliminated),'remaining:',len(pairs)-len(eliminated))
    print('Local primary type records:',dict(stats),'reason counts:',dict(reasons))
    for m,r in sorted(eliminated):print(m,r)
    for m,r,p,v,ts,gone in group_rows:
        if len(ts)>len(gone):print('Type-only exclusion:',m,r,p,v,gone)

if __name__=='__main__':
    check_identities()
    if len(sys.argv)>1:check_filter(sys.argv[1])
