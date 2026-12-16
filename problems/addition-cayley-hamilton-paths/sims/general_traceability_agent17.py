#!/usr/bin/env python3
"""Construct Hamilton paths in connected sum graphs over any finite abelian group."""
from itertools import product, combinations
from random import Random
import sys


def construct(moduli, sums, prescribed=None):
    z=tuple(0 for _ in moduli)
    add=lambda x,y:tuple((a+b)%m for a,b,m in zip(x,y,moduli))
    sub=lambda x,y:tuple((a-b)%m for a,b,m in zip(x,y,moduli))
    G=set(product(*(range(m) for m in moduli)))
    S=set(sums);assert S<=G
    if len(G)==1:return [z]
    if not S:return None
    if prescribed is not None:
        assert prescribed in G and add(prescribed,prescribed) in S
        S={sub(s,add(prescribed,prescribed)) for s in S}
    offset=prescribed if prescribed is not None else z
    def extend(H,b):
        reps=[z];x=b
        while x not in H:
            reps.append(x);x=add(x,b)
        return reps,{add(h,r) for h in H for r in reps}
    def subgroup(T):
        H={z}
        for b in T:
            if b not in H:_,H=extend(H,b)
        return H
    def haar(T):
        H={z};Q=[(0,z),(1,z)]
        for b in T:
            if b in H:continue
            reps,H=extend(H,b);old=Q;Q=[];v=z
            for _ in reps:
                Q.extend((tag,add(w,v) if tag==0 else sub(w,v)) for tag,w in old)
                v=sub(b,Q[-1][1])
        assert len(Q)==2*len(H) and len(set(Q))==len(Q)
        return H,Q
    def pairpath(Q,s,v):
        # Actual sums are s+T. First plus coset entry is v.
        return [add(w,v) if tag==0 else add(w,sub(s,v)) for tag,w in Q]
    H2={add(x,x) for x in G}
    s0=min(S) if len(G)%2 else min(S-H2,default=None)
    if s0 is None:return None
    T=sorted({sub(s,s0) for s in S});H=subgroup(T)
    if H!=G:
        if 2*len(H)!=len(G) or s0 in H:return None
        assert prescribed is None
        _,Q=haar(T);P=pairpath(Q,s0,z);c=offset
    else:
        if len(G)%2:
            c=next(x for x in G if add(x,x)==s0)
            if prescribed is not None:
                s0=z;c=z;T=sorted(S)
            s=z;K={z};base=[];P=[z]
        else:
            parity=lambda x:sum((x[i]%2)<<j for j,i in enumerate(i for i,m in enumerate(moduli) if m%2==0))
            bas=[];span={0};ordered=T[:]
            if prescribed is not None:
                b0=sub(z,s0);ordered=[b0]+[t for t in T if t!=b0]
            for b in ordered:
                u=parity(b)
                if u not in span:
                    bas.append(b);span|={v^u for v in span}
            assert len(span)==2**sum(m%2==0 for m in moduli)
            K=subgroup(bas)
            c=z if prescribed is not None else next(x for x in G if sub(s0,add(x,x)) in K)
            s=sub(s0,add(c,c))
            assert s in K and parity(s)!=0
            # Find a basis coordinate where s has coefficient 1.
            b=None;L=None
            for i,t in enumerate(bas):
                other=bas[:i]+bas[i+1:]
                sp={0}
                for a in other:sp|={x^parity(a) for x in sp}
                if parity(s) not in sp:
                    b=t;L,Q=haar(other);break
            assert b is not None and L is not None
            if prescribed is not None:assert b==sub(z,s0)
            reps,K2=extend(L,b);d=len(reps);assert K2==K and d%2==0
            a=next(j for j,r in enumerate(reps) if sub(s,r) in L)
            assert a%2==1
            # Quotient path begins at a fixed point of r1, then alternates r0/r1.
            j=0 if prescribed is not None else ((a+1)//2)%d
            assert (2*j-a-1)%d==0
            P=[];seen=set()
            for _ in range(d//2):
                v=reps[j] if not P else sub(add(s,b),P[-1])
                assert sub(v,reps[j]) in L
                k=(a-j)%d
                assert j not in seen and k not in seen and j!=k
                seen.update((j,k));P.extend(pairpath(Q,s,v));j=(a+1-k)%d
            assert len(seen)==d and len(P)==len(K) and set(P)==K
            base=bas
        for b in T:
            if b in K:continue
            _,Q=haar(base)
            reps,K2=extend(K,b);d=len(reps);assert d%2==1
            for _ in range((d-1)//2):
                v=sub(add(s,b),P[-1]);P.extend(pairpath(Q,s,v))
            K=K2;base.append(b)
            assert len(P)==len(K) and set(P)==K
        assert K==G
        c=add(c,offset)
    P=[add(x,c) for x in P]
    S={add(s,add(offset,offset)) for s in S}
    assert len(P)==len(G) and set(P)==G
    assert all(x!=y and add(x,y) in S for x,y in zip(P,P[1:]))
    if prescribed is not None:assert P[0]==prescribed
    return P


def connected(moduli,S):
    G=set(product(*(range(m) for m in moduli)));start=next(iter(G));seen={start};queue=[start]
    for x in queue:
        for s in S:
            y=tuple((a-b)%m for a,b,m in zip(s,x,moduli))
            if y not in seen:seen.add(y);queue.append(y)
    return seen==G


def check(moduli,S,all_starts=False):
    p=construct(moduli,S);c=connected(moduli,S);assert c==(p is not None)
    q=0
    if c:
        for x in product(*(range(m) for m in moduli)):
            if tuple(2*a%m for a,m in zip(x,moduli)) in S:
                assert construct(moduli,S,x)[0]==x;q+=1
                if not all_starts:break
    return int(c),q


def main():
    cases=hits=starts=0
    for moduli in [(1,),(2,2),(2,4),(2,2,2),(2,2,3),(4,4),(2,8),(2,2,4),(2,2,2,2)]:
        G=list(product(*(range(m) for m in moduli)))
        maxk=len(G) if len(G)<=12 else 4
        for k in range(maxk+1):
            for S in combinations(G,k):
                a,b=check(moduli,S,len(G)<=8);cases+=1;hits+=a;starts+=b
        print('exhaustive',moduli,'cumulative',cases,hits,starts,flush=True)
    rng=Random(170424);c2=h2=s2=0
    for moduli in [(2,2,5),(2,4,3),(2,2,2,3),(2,16),(4,8),(2,2,8),(2,4,4),(2,2,2,4),(2,2,2,2,2),(2,2,9),(2,4,5),(2,2,2,5),(4,4,3),(2,2,4,3),(2,6,10),(4,6,9),(8,12,15),(3,3,7),(5,9),(2,3,5),(210,)]:
        G=list(product(*(range(m) for m in moduli)))
        for _ in range(100):
            S=rng.sample(G,rng.randint(1,min(12,len(G))))
            a,b=check(moduli,S);c2+=1;h2+=a;s2+=b
        print('random',moduli,'cumulative',c2,h2,s2,flush=True)
    print('PASS',cases,hits,starts,c2,h2,s2)

if __name__=='__main__':main()
