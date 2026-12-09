#!/usr/bin/env python3
"""Check fixed-inside-cover completion theorem for bipartite UR matching.
All masks use 0..n-1 local vertex IDs; graph bipartition left/right.
"""
from itertools import combinations, permutations
from collections import defaultdict
from random import Random
import time

def bits(s):
    while s:
        x=s&-s;s^=x;yield x.bit_length()-1

def completion(n,edges,L,K,T,F):
    """F ordered internal matching, T unmatched cover. Return witness or None."""
    R=((1<<n)-1)^L; I=((1<<n)-1)^K
    adj=[0]*n
    for u,v in edges:adj[u]|=1<<v;adj[v]|=1<<u
    used=0
    for u,v in F:
        assert (L>>u)&1 and (R>>v)&1 and adj[u]>>v&1
        assert not used&((1<<u)|(1<<v));used|=(1<<u)|(1<<v)
    assert (used|T)&~K==0 and not (used&T)
    A=K&L&~(T|used);B=K&R&~(T|used)
    a=len(F);pa=[[] for _ in range(a+1)];pb=[[] for _ in range(a+1)]
    rem=(K&L)&~T;alive=A
    for j in range(a+1):
        while True:
            cand=next(((v,u) for u in bits(I&R) if (s:=adj[u]&rem) and not s&(s-1) and s&alive for v in bits(s)),None)
            if cand is None:break
            v,u=cand;pa[j].append((v,u));rem^=1<<v;alive^=1<<v
        if j<a:rem^=1<<F[j][0]
    if alive:return None
    rem=(K&R)&~T;alive=B
    for j in range(a,-1,-1):
        while True:
            cand=next(((u,v) for u in bits(I&L) if (s:=adj[u]&rem) and not s&(s-1) and s&alive for v in bits(s)),None)
            if cand is None:break
            u,v=cand;pb[j].append((u,v));rem^=1<<v;alive^=1<<v
        if j:rem^=1<<F[j-1][1]
    if alive:return None
    seq=[]
    for j in range(a+1):
        seq.extend(pa[j]);seq.extend(reversed(pb[j]))
        if j<a:seq.append(F[j])
    # Verify topological order (all nonmatching edges go forward).
    for j,(u,v) in enumerate(seq):
        for x,y in seq[:j]:
            if adj[u]>>y&1:return None
    return tuple(seq)

def brute_completions(n,edges,L,K):
    """Enumerate all matchings, and all their topological pair orders.
    Index feasible by unmatched cover set and internal pair order.
    """
    adj=[0]*n
    for u,v in edges:adj[u]|=1<<v;adj[v]|=1<<u
    R=((1<<n)-1)^L
    left=list(bits(L));ans=set()
    def rec(i,used,M):
        if i==len(left):
            # Enumerate feasible topological orders directly, independently.
            sel=sum((1<<u)|(1<<v) for u,v in M)
            T=K&~sel
            for order in permutations(M):
                if all(not adj[u]>>y&1 for j,(u,v) in enumerate(order) for x,y in order[:j]):
                    F=tuple((u,v) for u,v in order if K>>u&1 and K>>v&1)
                    ans.add((T,F))
            return
        u=left[i];rec(i+1,used,M)
        for v in bits(adj[u]&R&~used):rec(i+1,used|1<<v,M+[(u,v)])
    rec(0,0,[]);return ans

def patterns(n,edges,L,K):
    inner=[(u,v) if L>>u&1 else (v,u) for u,v in edges if K>>u&1 and K>>v&1]
    for a in range(K.bit_count()//2+1):
        for F in permutations(inner,a):
            used=0
            for u,v in F:
                z=(1<<u)|(1<<v)
                if used&z:break
                used|=z
            else:
                rem=K&~used;T=rem
                while True:
                    yield T,F
                    if not T:break
                    T=(T-1)&rem

def mincovers(n,edges):
    for k in range(n+1):
        out=[]
        for V in combinations(range(n),k):
            K=sum(1<<v for v in V)
            if all(K>>u&1 or K>>v&1 for u,v in edges):out.append(K)
        if out:return out

def test():
    start=time.monotonic();cases=0;checks=0
    for l,r in [(1,4),(2,3),(3,3),(3,4)]:
        n=l+r;L=(1<<l)-1;possible=[(u,v) for u in range(l) for v in range(l,n)]
        for z in range(1<<len(possible)):
            es=[e for i,e in enumerate(possible) if z>>i&1]
            for K in mincovers(n,es):
                ans=brute_completions(n,es,L,K)
                for T,F in patterns(n,es,L,K):
                    w=completion(n,es,L,K,T,F)
                    assert (w is not None)==((T,F) in ans),(n,es,K,T,F,w,ans)
                    checks+=1
                cases+=1
        print('finished',l,r,'cover instances',cases,'patterns',checks,'seconds',round(time.monotonic()-start,2),flush=True)
    print('PASS',cases,checks,round(time.monotonic()-start,2))
if __name__=='__main__':test()
