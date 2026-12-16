#!/usr/bin/env python3
"""Certify six-coordinate downsets via monotone signed zero-signature moves.
Usage: ./ncpd_n6_orbits | python ncpd_n6_scan.py
"""
from ncpd_signature_agent16 import quotient
from ncpd_2decomp_construct_agent16 import mobius
from collections import Counter
import sys

def monotone(I,keys,lo,hi,G,target,max_nodes=50000):
    mu=mobius(I)
    raw=[y for y,v in mu.items() if v and y in keys]
    assert len(raw)==len(G)
    W=[tuple((1 if mu[y]>0 else -1)*x for x in g) for y,g in zip(raw,G)]
    C=tuple(abs(mu[y]) for y in raw)
    assert tuple(sum(c*g[i] for c,g in zip(C,W)) for i in range(len(keys)))==target
    seen=set();nodes=0;path=[]
    def dfs(c,x):
        nonlocal nodes
        if not any(c):assert x==target;return True
        if c in seen:return False
        seen.add(c);nodes+=1
        if nodes>max_nodes:return False
        for i,k in enumerate(c):
            if not k:continue
            v=tuple(a+b for a,b in zip(x,W[i]))
            if all(a<=y<=b for a,y,b in zip(lo,v,hi)):
                path.append(i)
                if dfs(c[:i]+(k-1,)+c[i+1:],v):return True
                path.pop()
            if nodes>max_nodes:return False
        return False
    ans=dfs(C,(0,)*len(keys))
    if ans:
        assert Counter(path)==Counter({i:k for i,k in enumerate(C)})
        x=[0]*len(keys)
        for i in path:
            x=[a+b for a,b in zip(x,W[i])]
            assert all(a<=y<=b for a,y,b in zip(lo,x,hi))
        assert tuple(x)==target
    return ans,nodes

if __name__=='__main__':
    N=0;worst=0;seen=set()
    for mask in map(int,sys.stdin):
        assert mask not in seen;seen.add(mask)
        I=frozenset(i for i in range(64) if mask>>i&1)
        assert all(all((x^b) in I for b in (1<<j for j in range(6) if x>>j&1)) for x in I)
        keys,R,lo,hi,G,target=quotient(I)
        ans,n=monotone(I,keys,lo,hi,G,target,max_nodes=5000)
        assert ans,('uncertified',mask,n)
        worst=max(worst,n);N+=1
    assert N==16353
    print('all reps',N,'PASS, max search nodes',worst)
