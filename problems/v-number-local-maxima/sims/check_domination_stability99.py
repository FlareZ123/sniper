#!/usr/bin/env python3
"""Independent exact census for the exposed-component formula, Python 3 + NetworkX."""
from functools import lru_cache
from itertools import combinations
import networkx as nx

@lru_cache(None)
def weak(n, d):
    if n == 0:
        return ((),) if d == 0 else ()
    return tuple((x,) + tail for x in range(d + 1) for tail in weak(n-1,d-x))

def check(g):
    n=len(g); adj=[set(g[i]) for i in range(n)]
    square=nx.power(g,2)
    @lru_cache(None)
    def perfect(a):
        if not any(a): return True
        i=next(i for i,v in enumerate(a) if v)
        z=list(a); z[i]-=1
        for j in sorted(adj[i]|{i}):
            if z[j]:
                z[j]-=1
                ok=perfect(tuple(z))
                z[j]+=1
                if ok: return True
        return False
    def exposed(a):
        out=set()
        for i,v in enumerate(a):
            if v:
                z=list(a);z[i]-=1
                if perfect(tuple(z)): out.add(i)
        return out
    def dominates(s): return len(s.union(*(adj[i] for i in s)))==n
    def brute():
        for k in range(1,n+1):
            for a in weak(n,2*k-1):
                if dominates(exposed(a)): return k
        raise AssertionError('no witness')
    @lru_cache(None)
    def beta(s):
        for t in range(len(s)//2,len(s)):
            for w in weak(len(s),2*t+1-len(s)):
                a=[0]*n
                for i,x in zip(s,w): a[i]=x+1
                if exposed(tuple(a))==set(s): return t
        raise AssertionError('no factor-critical blowup')
    def formula():
        best=n
        for size in range(1,n+1):
            for ss in combinations(range(n),size):
                s=set(ss)
                if not dominates(s): continue
                if not nx.is_connected(square.subgraph(ss)): continue
                cs=[tuple(sorted(c)) for c in nx.connected_components(g.subgraph(ss))]
                if len(cs)+sum(len(c)//2 for c in cs)>=best: continue
                best=min(best,len(cs)+sum(beta(c) for c in cs))
        return best
    b=brute(); f=formula()
    assert b==f,(g.edges,b,f)
    split=0
    for r in range(1,n+1):
        for K in combinations(range(n),r):
            if g.subgraph(K).number_of_edges()!=r*(r-1)//2: continue
            if g.subgraph(set(range(n))-set(K)).number_of_edges(): continue
            cover=min(j for j in range(1,r+1) if any(dominates(set(S)) for S in combinations(K,j)))
            assert b==1+cover//2,(g.edges,K,b,cover)
            split+=1
    return b,split

if __name__=='__main__':
    count=0; hist={}; split=0
    for g in nx.graph_atlas_g():
        if len(g) and nx.is_connected(g):
            v,s=check(g);count+=1;split+=s
            hist[len(g),v]=hist.get((len(g),v),0)+1
    print('PASS',count,'connected atlas graphs,',split,'split partitions')
    for n in range(3,10):
        assert check(nx.cycle_graph(n))[0]==n//2
    print('PASS cycles 3..9')
    print(sorted(hist.items()))
