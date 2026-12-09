#!/usr/bin/env python3
"""Exhaustive classification of connected simple cubic graphs up to order 12.
Symmetry pruning only uses interchangeable unprocessed vertices.
No external packages."""
from collections import defaultdict, Counter, deque
from itertools import combinations, combinations_with_replacement, product
from pathlib import Path
from runpy import run_path
D=run_path(str(Path(__file__).with_name('review-a-agent50.py')))
ADJ,check_graph,divisor,rank_one,connected=(D[k] for k in
    ('ADJ','check_graph','divisor','rank_one','connected'))

def candidates(n):
    adj=[set() for _ in range(n)]
    def go(v):
        if v==n:
            yield tuple(tuple(sorted(a)) for a in adj); return
        k=3-len(adj[v]); groups=defaultdict(list)
        for w in range(v+1,n):
            if len(adj[w])<3: groups[tuple(sorted(adj[w]))].append(w)
        g=list(groups.values())
        if not 0<=k<=sum(map(len,g)): return
        for sizes in product(*(range(min(k,len(a))+1) for a in g)):
            if sum(sizes)!=k: continue
            ws=[w for a,s in zip(g,sizes) for w in a[:s]]
            for w in ws: adj[v].add(w); adj[w].add(v)
            if all(3-len(adj[w])<=n-v-2 for w in range(v+1,n)):
                yield from go(v+1)
            for w in ws: adj[v].remove(w); adj[w].remove(v)
    yield from go(0)

def signature(adj,v):
    dist={v:0}; q=deque([v])
    while q:
        w=q.popleft()
        for u in adj[w]:
            if u not in dist: dist[u]=dist[w]+1; q.append(u)
    return tuple(sorted(dist.values())),sum(w in adj[u] for u,w in combinations(adj[v],2))

def equivalent(A,B):
    n=len(A); ca=[signature(A,v) for v in range(n)]; cb=[signature(B,v) for v in range(n)]
    if Counter(ca)!=Counter(cb): return False
    mapv={}; used=set()
    def go():
        if len(mapv)==n: return True
        available=[]
        for v in range(n):
            if v in mapv: continue
            c=[w for w in range(n) if w not in used and ca[v]==cb[w]
                and all((u in A[v])==(z in B[w]) for u,z in mapv.items())]
            if not c: return False
            available.append((len(c),v,c))
        _,v,c=min(available)
        for w in c:
            mapv[v]=w; used.add(w)
            if go(): return True
            used.remove(w); del mapv[v]
        return False
    return go()

def representatives(n):
    buckets=defaultdict(list); raw=0; conn=0
    for G in candidates(n):
        raw+=1
        if not connected(G): continue
        conn+=1
        sig=tuple(sorted(signature(G,v) for v in range(n)))
        if not any(equivalent(G,H) for H in buckets[sig]): buckets[sig].append(G)
    reps=[G for bucket in buckets.values() for G in bucket]
    print('order',n,'covering candidates',raw,'connected',conn,'classes',len(reps),flush=True)
    return reps

def first_winner(adj,binary=False,lower=1):
    choose=combinations if binary else combinations_with_replacement
    n=len(adj)
    for d in range(lower,n+1):
        for vs in choose(range(n),d):
            if rank_one(adj,divisor(n,vs))[0]: return d,vs
    raise AssertionError('all vertices should give positive rank')

def study(n):
    dist=Counter(); gaps=[]
    for G in representatives(n):
        check_graph(G)
        g,W=first_winner(G); m,V=first_winner(G,True,g)
        dist[g,m]+=1
        if g<m:
            gaps.append((G,g,m,W,V))
            print('GAP',n,g,m,G,W,V,flush=True)
    print('order',n,'distribution',sorted(dist.items()),flush=True)
    return dist,gaps

if __name__=='__main__':
    expected={4:{(3,3):1},6:{(3,3):2},8:{(3,3):1,(4,4):4},
              10:{(3,3):2,(4,4):17},
              12:{(3,3):2,(4,4):73,(4,5):1,(5,5):9}}
    for n in (4,6,8,10,12):
        dist,gaps=study(n)
        assert dist==expected[n]
        if n<12: assert not gaps
        else: assert len(gaps)==1 and equivalent(gaps[0][0],ADJ)
