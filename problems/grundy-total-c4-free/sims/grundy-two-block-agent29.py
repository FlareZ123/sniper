#!/usr/bin/env python3
"""Exact local checks and full-subset legal constructions for two-block Grundy bound."""
from fractions import Fraction as F
from itertools import combinations, product

def plane(q):
    pts=[(1,y,z) for y in range(q) for z in range(q)]+[(0,1,z) for z in range(q)]+[(0,0,1)]
    return [{j for j,b in enumerate(pts) if sum(x*y for x,y in zip(a,b))%q==0} for a in pts]

def cycle(n):
    return [{i,(i-1)%n} for i in range(n)]

def transpose(adj):
    return [{i for i,a in enumerate(adj) if j in a} for j in range(len(adj))]

def check_local(adj,p,t):
    n=len(adj); rev=transpose(adj); d=len(adj[0]); q=(1-p)**(d-1)
    r=(1-t*q)**(d-1); qp=t*(1-p/(1-t*q))**(d-1)
    R=((1-qp)/(1-t*q))**(d-1)
    lower=1/(1/(d*r)+(1-F(1,d))*R)
    pairs=0
    for a in range(n):
        bs=sorted(adj[a]); free=sorted(set(range(n))-adj[a]); prob=[F(0)]*d
        joint={(i,j):F(0) for i,j in combinations(range(d),2)}; hit=F(0)
        for mask in range(1<<len(free)):
            S={x for k,x in enumerate(free) if mask>>k&1}; w=p**len(S)*(1-p)**(len(free)-len(S))
            v=[(1-t)**sum(not(adj[x]&S) for x in rev[b]-{a}) for b in bs]
            for i in range(d): prob[i]+=w*v[i]
            for i,j in joint: joint[i,j]+=w*v[i]*v[j]
            none=F(1)
            for x in v: none*=1-x
            hit+=w*(1-none)
        assert all(x==r for x in prob)
        assert all(x<=r*r*R for x in joint.values())
        assert hit>=lower
        pairs+=len(joint)
    return n,pairs

def integral(rivals):
    poly=[1]
    for r in rivals:
        out=poly+[0]*r
        for i,c in enumerate(poly): out[i+r]-=c
        poly=out
    return 1-sum((F(c,i+1) for i,c in enumerate(poly)),F(0))

def check_subsets(adj,p):
    rev=transpose(adj); n=len(adj); d=len(adj[0]); q=(1-p)**(d-1)
    EA=EB=F(0)
    for mask in range(1<<n):
        S={j for j in range(n) if mask>>j&1}; w=p**len(S)*(1-p)**(n-len(S))
        A0={i for i in range(n) if not adj[i]&S}
        Sgood=[b for b in S if any(adj[a]&S=={b} for a in rev[b])]
        EB+=w*len(Sgood)
        EA+=w*sum((integral([len(rev[b]&A0)-1 for b in adj[a]]) for a in A0),F(0))
        seen=set(); selected=[]; witnesses=[]
        for a in sorted(A0):
            fresh=adj[a]-seen
            if fresh: selected.append(a);witnesses.append(min(fresh));seen|=adj[a]
        for b in Sgood:
            a=min(a for a in rev[b] if adj[a]&S=={b})
            assert b not in seen and a not in selected
            selected.append(a);witnesses.append(b);seen|=adj[a]
        assert len(set(witnesses))==len(selected)
        assert all(witnesses[j] not in adj[selected[i]] for i in range(len(selected)) for j in range(i+1,len(selected)))
        # Reversed witnesses form a legal sequence on the other side.
        seen=set()
        for a,b in reversed(list(zip(selected,witnesses))):
            assert a not in seen
            seen|=rev[b]
    assert EB==n*p*(1-(1-q)**d)
    return 1<<n

if __name__=='__main__':
    graphs=[cycle(n) for n in range(3,8)]+[plane(2),plane(3)]
    vertices=pairs=subsets=0
    for adj in graphs:
        assert len(set(map(len,adj)))==1
        assert all(len(a&b)<=1 for a,b in combinations(adj,2))
        for p in (F(1,3),F(1,2),F(2,3)):
            for t in (F(0),F(1,4),F(1,2),F(3,4),F(1)):
                x,y=check_local(adj,p,t);vertices+=x;pairs+=y
            subsets+=check_subsets(adj,p)
    print(f'{vertices} exact local retention bounds, {pairs} pair bounds, {subsets} full-subset legal constructions; all pass')
