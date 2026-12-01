#!/usr/bin/env python3
"""Exact Kruskal and uncolored certificates for twin preference and degree PGF."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
import random

def merge(state,i,j,value):
    return tuple(sorted(state[:i]+state[i+1:j]+state[j+1:]+(value,)))

def kruskal(n,N,rates,ext,direct,p):
    s=len(N);idx={v:i for i,v in enumerate(N)}
    E=[(1<<u,1<<v,r,1<<(u*s+idx[v]),2*(p if u==0 else 1-p)) for u in (0,1) for v,r in zip(N,rates)]
    E += [(1<<a,1<<b,r,0,Q(1)) for a,b,r in ext]
    if direct:E.append((1,2,direct,0,4*p*(1-p)))
    @lru_cache(None)
    def dp(P):
        if len(P)==1:return {0:Q(1)},Q(1)
        out={};pgf=Q(0);total=0
        for i,j in combinations(range(len(P)),2):
            a,b=P[i],P[j]
            cross=[(r,k,w) for u,v,r,k,w in E if (a&u and b&v) or (a&v and b&u)]
            if not cross:continue
            child,g=dp(merge(P,i,j,a|b))
            for r,k,w in cross:
                total+=r;pgf+=r*w*g
                for mask,z in child.items():out[mask|k]=out.get(mask|k,Q(0))+r*z
        return {k:z/total for k,z in out.items()},pgf/total
    dist,F=dp(tuple(1<<v for v in range(n)))
    moments=[Q(0)]*(1<<s)
    for mask,prob in dist.items():
        u=mask&((1<<s)-1);v=mask>>s
        diff=u^v;neg=v&diff
        a=diff
        while True:
            moments[a]+=prob*(-1 if (a&neg).bit_count()%2 else 1)
            if not a:break
            a=(a-1)&diff
    return tuple(moments),F/(4*p*(1-p))

def uncolored(n,N,rates,ext,direct,p):
    s=len(N);idx={v:i for i,v in enumerate(N)};q=1-p
    E=[(1<<a,1<<b,r) for a,b,r in ext]
    @lru_cache(None)
    def dp(P):
        total=direct;pay=Q(0);mom=[Q(0)]*(1<<s)
        groups=[H for A,H in P if H];w=[H.bit_count() for H in groups]
        births=0
        for H in groups:births|=H
        qmerges=sum(w)-len(w)
        QQ=Q(1)
        for k in w:QQ*=p**k+q**k
        if direct:pay+=direct*QQ
        for i,(A,H) in enumerate(P):
            for v,r in zip(N,rates):
                if not A>>v&1:continue
                b=1<<idx[v]
                if H:
                    total+=r;k=H.bit_count()
                    h=sum(p**(k-1-z)*q**z for z in range(k))
                    pay+=r*QQ*h/(p**k+q**k)
                    available=births&~b
                    C=available
                    while True:
                        if C.bit_count()%2 and all((C&G).bit_count()%2==int(G==H) for G in groups):
                            mom[C|b]-=Q(r,2**qmerges)
                        if not C:break
                        C=(C-1)&available
                else:
                    total+=2*r
                    sub,f=dp(tuple(sorted(P[:i]+P[i+1:]+((A,b),))))
                    pay+=2*r*f
                    for j,z in enumerate(sub):mom[j]+=2*r*z
        for i,j in combinations(range(len(P)),2):
            A,H=P[i];B,K=P[j]
            r=sum(r for a,b,r in E if (a&A and b&B) or (a&B and b&A))
            if r:
                total+=r;sub,f=dp(merge(P,i,j,(A|B,H|K)))
                pay+=r*f
                for k,z in enumerate(sub):mom[k]+=r*z
        return tuple(z/total for z in mom),pay/total
    mom,P=dp(tuple((1<<v,0) for v in range(2,n)))
    c=(p-q)**2/(4*p*q)
    return (Q(1),)+mom[1:],1+c*(1-P)

def check(n,N,rates,ext,direct,p):
    a,b=kruskal(n,N,rates,ext,direct,p)
    c,d=uncolored(n,N,rates,ext,direct,p)
    assert a==c,(n,N,ext,direct,a,c)
    assert b==d,(n,N,ext,direct,p,b,d)
    assert 1<=b<=1/(4*p*(1-p))
    assert all(v<=0 for v in a[1:])
    return a,b

def main():
    rng=random.Random(24365);count=0
    for mask in range(64):
        ext=[(a,b,1+i%3) for i,(a,b) in enumerate(combinations(range(2,6),2)) if mask>>i&1]
        for direct in (0,2):
            check(6,[2,3,4,5],[1,2,3,4],ext,direct,Q(1,5));count+=1
    for _ in range(35):
        n=7;N=[v for v in range(2,n) if rng.random()<.8]
        if not N:continue
        ext=[(a,b,rng.randrange(1,4)) for a,b in combinations(range(2,n),2) if rng.random()<.6]
        seen=set(N)
        while True:
            nxt=seen|{b for a,b,r in ext if a in seen}|{a for a,b,r in ext if b in seen}
            if nxt==seen:break
            seen=nxt
        if len(seen)!=n-2:continue
        check(n,N,[rng.randrange(1,4) for v in N],ext,rng.randrange(3),Q(rng.randrange(1,10),11));count+=1
    print('PASS',count,'exact weighted graphs, all distinct-label moments and degree PGF')
if __name__=='__main__':main()
