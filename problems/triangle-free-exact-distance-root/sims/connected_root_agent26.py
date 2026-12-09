"""Standard-library exact unrestricted triangle-free root search."""
from itertools import combinations
from functools import lru_cache

def graph(n, edges):
    g=[0]*n
    for u,v in edges: g[u]|=1<<v; g[v]|=1<<u
    return g

def bits(x):
    while x:
        b=x&-x; x^=b
        yield b.bit_length()-1

def edges(g):
    return [(u,v) for u in range(len(g)) for v in bits(g[u]) if u<v]

def square(g):
    return [sum(1<<j for j in range(len(g)) if i!=j and not(g[i]>>j&1) and g[i]&g[j]) for i in range(len(g))]

def distances(g,i,deleted=0):
    front=seen=1<<i; d=0
    while front:
        nxt=0
        for x in bits(front): nxt|=g[x]
        front=nxt&~seen&~deleted
        if front: seen|=front; d+=1
    return seen,d

def mincover(g):
    es=edges(g); opts=[]
    for C in range(1<<len(g)):
        if C.bit_count()>=2 and all(g[i]&C==C^(1<<i) for i in bits(C)):
            opts.append((sum(1<<j for j,(u,v) in enumerate(es) if C>>u&1 and C>>v&1),C))
    @lru_cache(None)
    def dp(M):
        if not M: return ()
        return min(((C,)+dp(M&~m) for m,C in opts if m&(M&-M)),key=len)
    return [list(bits(C)) for C in dp((1<<len(es))-1)]

def exact_solver(G):
    n=len(G)
    E=[(i,j) for i,j in combinations(range(n),2) if not G[i]>>j&1]
    idx={e:i for i,e in enumerate(E)}
    def bit(i,j): return 1<<idx[tuple(sorted((i,j)))]
    adj=[[] for _ in G]
    for h,(i,j) in enumerate(E): adj[i].append((j,h)); adj[j].append((i,h))
    conflicts=[0]*len(E)
    for i in range(n):
        for (u,p),(v,q) in combinations(adj[i],2):
            if not G[u]>>v&1: conflicts[p]|=1<<q; conflicts[q]|=1<<p
    req=[]
    for u,v in edges(G):
        req.append(tuple(bit(u,z)|bit(v,z) for z in range(n) if z not in (u,v) and not G[u]>>z&1 and not G[v]>>z&1))
    allmask=(1<<len(E))-1
    def solve(required=(),forbidden=()):
        chosen=0; avail=allmask
        for e in forbidden:
            if tuple(sorted(e)) in idx: avail&=~bit(*e)
        for e in required:
            if tuple(sorted(e)) not in idx: return None
            v=bit(*e)
            if not avail&v: return None
            chosen|=v; avail&=~conflicts[v.bit_length()-1]
        @lru_cache(None)
        def go(chosen,avail):
            best=None
            for options in req:
                if any(chosen&m==m for m in options): continue
                feasible=[m for m in options if avail&m==m]
                if not feasible: return None
                if best is None or len(feasible)<len(best): best=feasible
            if best is None: return chosen
            for m in best:
                forbid=0
                for h in bits(m): forbid|=conflicts[h]
                if forbid&(chosen|m): continue
                ans=go(chosen|m,avail&~forbid)
                if ans is not None: return ans
            return None
        ans=go(chosen,avail)
        if ans is None: return None
        H=graph(n,[E[h] for h in bits(ans)])
        assert square(H)==G and all(not(H[i]&H[j]) for i,j in edges(H))
        return H
    return solve
