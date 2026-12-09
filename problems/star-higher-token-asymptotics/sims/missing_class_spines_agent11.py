#!/usr/bin/env python3
"""Finite diagnostics and exact fixed-r coefficients for missing-class spines."""
from fractions import Fraction
from itertools import combinations
from math import factorial

def compositions(s,q):
    if q==1: yield (s,)
    else:
        for k in range(s+1):
            for rest in compositions(s-k,q-1):yield (k,)+rest

def rankone(c,j):
    q=len(c);d=c.count(0);s=(sum(i*k for i,k in enumerate(c))+j)%q
    support=None
    for h,k in enumerate(c):
        if k==0:continue
        df=d+(k==1)
        if (s-h)%q>df:continue
        T={-a%q for a in range(df+1)}
        if h not in T and k>=2:return None
        S=frozenset(i for i,ci in enumerate(c) if i not in T and ci-(i==h)>0)
        if not S:return None
        if support is None:support=S
        elif S!=support:return None
    return support

def coeff(r,q,j):
    n=r+1;fact=[factorial(i) for i in range(n+1)];covered=set();count=0
    for c in compositions(n,q):
        S=rankone(c,j)
        if S is None:continue
        denom=1
        for k in c:denom*=fact[k]
        count+=fact[n]//denom
        for h in S:
            a=list(c);a[h]-=1;a=tuple(a)
            if (sum(i*k for i,k in enumerate(a))+j)%q>a.count(0):covered.add(a)
    cv=0
    for a in covered:
        denom=1
        for k in a:denom*=fact[k]
        cv+=fact[r]//denom
    return 1-Fraction(cv,q**r)+Fraction(count,(r+1)*q**r)

def check(r,q,m):
    n=q*m
    A=list(combinations(range(n),r));C=list(combinations(range(n),r+1))
    def data(e):
        c=[0]*q
        for v in e:c[v//m]+=1
        return c,c.count(0),sum(i*k for i,k in enumerate(c))%q
    Ad={e:data(e) for e in A};Cd={c:data(c) for c in C}
    for j in range(q):
        H0=set();good=set()
        for e,(c,d,s) in Ad.items():
            dense=(s+j)%q>d;T={-a%q for a in range(d+1)}
            outside=[v%m for v in e if v//m not in T]
            if dense or (outside and sum(outside)%m==0):H0.add(e)
            if dense and all(c[-a%q]!=1 for a in range(d+2)):
                i=-(s+j)%q;dc=d-(c[i]==0);Tc={-a%q for a in range(dc+1)}
                assert i not in Tc
                x=-sum(v%m for v in e if v//m not in Tc)%m+i*m
                if x not in e:
                    good.add(e);C0=tuple(sorted(e+(x,)))
                    assert (Cd[C0][2]+j)%q==0
        cliques=[]
        for e,(c,d,s) in Cd.items():
            ss=(s+j)%q
            clique=all(e[:h]+e[h+1:] in H0 for h in range(r+1))
            if clique:
                if d*2<q and ss:
                    T={-a%q for a in range(d+1)}
                    i=ss if ss not in T else (ss-d)%q
                    assert i not in T and c[i]<=1
                cliques.append(e)
            S=rankone(tuple(c),j)
            if S is not None:
                expected=sum(v%m for v in e if v//m in S)%m==0
                assert clique==expected,(e,c,S,j,expected,clique)
        H={c[:i]+c[i+1:] for c in cliques for i in range(r+1)}
        assert good<=H,(r,q,m,j,good-H)
        assert all(any(e[:i]+e[i+1:] not in H for i in range(r+1)) or e in cliques for e in C)
    return len(A),len(C)

if __name__=='__main__':
    for r,q,m in [(3,2,4),(4,2,5),(5,2,5),(6,2,6),(7,2,6),(3,3,3),(4,3,3),(5,3,4),(6,3,4),(7,3,4),(4,4,3),(5,4,3),(6,4,3),(7,4,3),(8,4,3)]:
        print('finite',r,q,m,check(r,q,m),flush=True)
    for r in range(3,31):
        ans,q,j=min((coeff(r,q,j),q,j) for q in range(2,min(6,r+1)) for j in range(q))
        print('coefficient',r,q,j,str(ans),float(ans),flush=True)
