#!/usr/bin/env python3
"""Exact finite diagnostics for fixed-q lower endpoint and spread pattern."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import sqrt, log, log1p
from random import Random
from two_hub_full_endpoint64 import edge, powerset, forced


def mandatory(M,y,z,ps):
    if len(set(ps))!=len(ps):return 0
    return forced(M,*edge(y,z),tuple(sorted(ps)))


def projected_paths(M,S,y,z):
    """Ordinary paths with optional independent virtual-hub routes."""
    ans=0
    for I in powerset(tuple(range(len(S)))):
        for ps in product(*(tuple(combinations(sorted(S[i]),2)) for i in I)):
            ans+=mandatory(M,y,z,ps)
    return ans


def hub(M,S,i,y):
    return sum(projected_paths(M,[s for j,s in enumerate(S) if j!=i],y,z)
               for z in S[i]-{y})


def exact_cap(M,S):
    A=set().union(*S)
    A|=set([u for u in range(M+1) if u not in A][:2])
    values=[projected_paths(M,S,y,z)-1 for y,z in combinations(sorted(A),2)]
    values += [hub(M,S,i,y) for i in range(len(S)) for y in S[i]]
    return max(values,default=0)


def literal_cap(M,S):
    m=M+1; n=m+len(S)
    E=set(combinations(range(m),2))
    for i,s in enumerate(S):E|={edge(m+i,u) for u in s}
    A=[0]*n
    for y,z in E:A[y]|=1<<z; A[z]|=1<<y
    vals=[]
    for y,z in E:
        @lru_cache(None)
        def go(w,seen):
            cand=A[w]&~seen
            ans=int(bool(cand&(1<<z)));cand&=~(1<<z)
            while cand:
                b=cand&-cand;cand^=b
                ans+=go(b.bit_length()-1,seen|b)
            return ans
        vals.append(go(y,1<<y)-1)
    return max(vals,default=0)


def test_counts():
    rng=Random(6403);t=0;c=0
    for q in (2,3,4):
        for M in (4,5,6):
            for _ in range(25):
                S=[set(rng.sample(range(M+1),rng.randrange(1,5))) for _ in range(q)]
                assert exact_cap(M,S)==literal_cap(M,S),(M,S)
                t+=1
                for i in range(q):
                    for j in range(q):
                        if i==j:continue
                        for y in S[i]:
                            # Direct coefficient 2 for internal,1 for boundary,0 for full pair.
                            ans=sum(2-len({y,z}&set(p)) for z in S[i]-{y}
                                    for p in combinations(S[j],2))
                            d=len(S[i]);s=len(S[j]);inter=len(S[i]&S[j])
                            expected=(s-1)*(s*(d-1)-inter-(d-2)*int(y in S[j]))
                            assert ans==expected
                            c+=1
                forced.cache_clear()
    print('literal generic independent-hub graphs:',t)
    print('single-other-hub coefficient comparisons:',c)


def comps(a,q):
    if q==1:
        yield (a,);return
    for t in range(a+1):
        for r in comps(a-t,q-1):yield (t,)+r


def ideal(q,d,a):
    B0=(d-2)*((q-1)*(d-1)**2-2*(d-1)*a+a)
    return B0 if a==0 else B0+(d-2)**2


def coef_types(deg,types):
    """Exact maximum Q2 coefficient for all maximal hub anchors."""
    q=len(deg);d=max(deg);vals=[]
    for i in range(q):
        if deg[i]!=d:continue
        inter=[sum(c for A,c in types.items() if A>>i&1 and A>>j&1) for j in range(q)]
        for A,c in types.items():
            if not c or not A>>i&1:continue
            vals.append(sum((deg[j]-1)*(deg[j]*(d-1)-inter[j]-(d-2)*int(bool(A>>j&1)))
                            for j in range(q) if j!=i))
    return max(vals)


def is_spread(deg,types):
    q=len(deg);d=max(deg);a=q*d-sum(deg)
    if any(v not in (d,d-1) for v in deg):return False
    allmask=(1<<q)-1
    target={allmask:d-a}
    for i,v in enumerate(deg):
        if v==d-1:target[allmask^(1<<i)]=1
    return {A:c for A,c in types.items() if c}==target


def types3(deg):
    u,v,w=deg
    for xyz in range(min(deg)+1):
        U,V,W=u-xyz,v-xyz,w-xyz
        for xy in range(min(U,V)+1):
            for xz in range(min(U-xy,W)+1):
                for yz in range(min(V-xy,W-xz)+1):
                    yield {7:xyz,3:xy,5:xz,6:yz,1:U-xy-xz,2:V-xy-yz,4:W-xz-yz}


def test_placements():
    t=0;leastgap=None
    for d in range(6,17):
        for a in range(3):
            for deficit in comps(a,3):
                deg=tuple(d-x for x in deficit);ref=ideal(3,d,a)
                for types in types3(deg):
                    B=coef_types(deg,types)
                    assert B>=ref,(d,deg,types,B,ref)
                    assert (B==ref)==is_spread(deg,types),(d,deg,types,B,ref)
                    if B>ref:leastgap=B-ref if leastgap is None else min(leastgap,B-ref)
                    t+=1
    print('exhaustive q=3 incidence-type placements:',t,'minimum positive coefficient gap:',leastgap)
    rng=Random(6404);t=0
    for q in range(4,9):
        for d in (2*q,3*q,5*q):
            for _ in range(500):
                a=rng.randrange(q);deficit=[0]*q
                for z in range(a):deficit[rng.randrange(q)]+=1
                deg=[d-x for x in deficit]
                # Include near-overlap patterns and dispersed supports.
                universe=rng.randrange(d,q*d+1)
                S=[set(rng.sample(range(universe),v)) for v in deg]
                T=Counter(sum(1<<i for i in range(q) if u in S[i]) for u in set().union(*S))
                B=coef_types(deg,T);ref=ideal(q,d,a)
                assert B>=ref
                assert (B==ref)==is_spread(deg,T)
                t+=1
    print('seeded higher-q incidence-type placements:',t)


def branches(q,lam):
    lB=log(lam/q)+(q-1)*log1p((lam/q)**2)
    if lam*lam<2*q-1:return lB,float('inf')
    y=1/(lam+sqrt(max(0,lam*lam-(2*q-1))));x=lam-(q-1)*y
    return lB,log(x)+(q-1)*log1p(y*y)


def threshold(q):
    lo=sqrt(2*q-1);hi=float(q)
    for _ in range(70):
        mid=(lo+hi)/2;b,a=branches(q,mid)
        if b<a:lo=mid
        else:hi=mid
    return (lo+hi)/2


def test_continuous():
    rng=Random(6405);t=0
    assert abs(threshold(2)-4/sqrt(5))<1e-12
    for q in range(2,17):
        h=threshold(q);assert sqrt(2*q-1)<h<q
        for _ in range(5000):
            lam=10**rng.uniform(-1,1.3)
            x=[rng.expovariate(1) for _ in range(q)];total=sum(x)
            x=[lam*v/total for v in x];T=max(x)
            G=log(T)+sum(log1p(v*v) for v in x)-log1p(T*T)
            b,a=branches(q,lam)
            assert G>=min(b,a)-1e-11,(q,lam,x,G,b,a)
            t+=1
        print('continuous threshold q,lambda:',q,format(h,'.10f'))
    print('seeded continuous lower-bound diagnostics:',t)


def main():
    test_counts();test_placements();test_continuous()

if __name__=='__main__':main()
