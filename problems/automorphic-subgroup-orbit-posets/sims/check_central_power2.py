#!/usr/bin/env python3
"""Finite check of the central-power quadratic orbit classification.

Enumerates every binary subspace; symplectic transvections lifted to the
quadratic space, all radical-coordinate elementary shears, and translations
of the nonsingular radical vector generate the action used in the proof.
"""
from collections import Counter, deque
from itertools import product
import sys

def audit(n,m):
    z=1<<(2*n); radmask=((1<<m)-1)<<(2*n+1); smask=z-1
    dim=2*n+1+m; N=1<<dim
    def beta(v,w):
        ans=0
        for i in range(n): ans^=(((v>>(2*i)) & (w>>(2*i+1))) ^ ((v>>(2*i+1)) & (w>>(2*i))))&1
        return ans
    def q(v): return (((v&z)!=0)+sum(((v>>(2*i))&(v>>(2*i+1)))&1 for i in range(n)))%2
    def elements(B):
        while B:
            low=B&-B; yield low.bit_length()-1; B-=low
    # Enumerate subspaces without duplicate Gaussian bases.
    allspaces={1}; todo=[1]
    for B in todo:
        es=list(elements(B))
        for v in range(1,N):
            if B>>v&1: continue
            C=B|sum(1<<(w^v) for w in es)
            if C not in allspaces: allspaces.add(C); todo.append(C)
    gens=[]
    for u in range(1,z):
        def tr(v,u=u):
            a=(v&smask)^(u if beta(v,u) else 0)
            return a | (z if q(v)^q(a) else 0) | (v&radmask)
        gens.append([tr(v) for v in range(N)])
    # Elementary shears into the singular radical, including z -> z+b.
    for i in range(2*n+1):
        for j in range(2*n+1,dim):
            gens.append([v^((1<<j) if v>>i&1 else 0) for v in range(N)])
    for i in range(2*n+1,dim):
        for j in range(2*n+1,dim):
            if i!=j: gens.append([v^((1<<j) if v>>i&1 else 0) for v in range(N)])
    assert all(len(set(g))==N and all(q(g[v])==q(v) for v in range(N)) for g in gens)
    def label(B):
        es=list(elements(B)); j=(sum((v&~radmask)==0 for v in es)).bit_length()-1
        M=set(v&~radmask for v in es); U=set(v&smask for v in M)
        a=len(U).bit_length()-1; R=[v for v in U if all(not beta(v,w) for w in U)]
        s=len(R).bit_length()-1; r=(a-s)//2; t=r+s
        if z in M: return (j,1,r,t,'Z')
        zeros=sum(q(v)==0 for v in M); diff=2*zeros-len(M)
        tag='+' if diff>0 else '-' if diff<0 else 'R'
        return (j,0,r,t,tag)
    def admissible(B): return all(q(v)==0 for v in elements(B))
    seen=set(); ls=Counter(); lo=Counter()
    for B in sorted(allspaces):
        if B in seen: continue
        lab=label(B); orbit=[B]; seen.add(B)
        for C in orbit:
            assert label(C)==lab
            for g in gens:
                D=sum(1<<g[v] for v in elements(C))
                if D not in seen: seen.add(D); orbit.append(D)
        ls[lab]+=1
        if admissible(B): lo[lab]+=1
    assert max(ls.values())==1 and max(lo.values())==1
    assert len(ls)==(m+1)*2*(n+1)**2,(n,m,len(ls))
    assert len(lo)==(m+1)*(n+1),(n,m,len(lo))
    print(n,m,'subspaces',len(allspaces),'containing-D types',len(ls),'avoiding-D types',len(lo),'total',len(ls)+len(lo),flush=True)
if __name__=='__main__':
    for n,m in [(1,0),(1,1),(1,2),(2,0),(2,1)]: audit(n,m)
