"""Exact small-graph checks (diagnostics, not proof premises).
Python 3 + NetworkX graph atlas. No odd-minor oracle.
"""
from functools import lru_cache
from collections import Counter
import networkx as nx

def bits(s):
    while s:
        v=s&-s; s-=v; yield v

def verify(G):
    A=[sum(1<<j for j in G[i]) for i in G]
    n=len(A); full=(1<<n)-1
    def adj(s):
        a=0
        for b in bits(s): a|=A[b.bit_length()-1]
        return a
    @lru_cache(None)
    def layers(m,b):
        out=[]; rem=m
        while b:
            out.append(b); rem^=b; b=adj(b)&rem
        return tuple(out)
    @lru_cache(None)
    def comps(m):
        out=[]
        while m:
            c=sum(layers(m,m&-m)); out.append(c); m^=c
        return tuple(out)
    @lru_cache(None)
    def ranks(m):
        if not m: return (0,0)
        cs=comps(m)
        if len(cs)>1:
            rs=[ranks(c) for c in cs]; return tuple(max(x[i] for x in rs) for i in (0,1))
        if all((A[b.bit_length()-1]&m)==m^b for b in bits(m)): return (0,m.bit_count())
        opts=[ranks(m^b) for b in bits(m)]
        for b in bits(m):
            rs=[ranks(L) for L in layers(m,b)]
            opts.append(tuple(max(x[i] for x in rs) for i in (0,1)))
        return tuple(1+min(x[i] for x in opts) for i in (0,1))
    # A branch is a subset with a two-colouring whose cross-colour subgraph
    # is connected; a spanning tree gives exactly the required branch tree.
    candidates=[[] for _ in A]
    for m in range(1,full+1):
        root=m&-m
        a=m
        while True:
            b=m^a
            if m==root or (a and b):
                seen=root; q=root
                while q:
                    p=0
                    for x in bits(q): p|=A[x.bit_length()-1]&(b if x&a else a)
                    q=p&~seen; seen|=q
                if seen==m: candidates[root.bit_length()-1].append((m,a,b,adj(a),adj(b)))
            if not a: break
            a=(a-1)&m
    for C in candidates: C.sort(key=lambda t:t[0].bit_count())
    @lru_cache(None)
    def odd_h(m):
        best=0
        def dfs(rem,chosen):
            nonlocal best
            if len(chosen)+rem.bit_count()<=best:return
            if not rem:
                best=max(best,len(chosen));return
            root=rem&-rem
            for s,a,b,na,nb in candidates[root.bit_length()-1]:
                if s&rem!=s or len(chosen)+1+(rem^s).bit_count()<=best:continue
                if all((a&y[3]) or (b&y[4]) for y in chosen):
                    dfs(rem^s,chosen+[(s,a,b,na,nb)])
            dfs(rem^root,chosen)
        dfs(m,[]);return best
    star,unstar=ranks(full); h=odd_h(full)
    assert star<=max(0,h-1) and unstar<=h
    assert star<=max(0,(n-1)//2)
    if n:
        assert star<=(n-1)//2
        for c in comps(full):
            for b in bits(c):
                for L in layers(c,b)[1:]: assert odd_h(L)+1<=odd_h(c)
    return star,unstar,h

if __name__=='__main__':
    stats=Counter(); extremizers=Counter(); odd_extremizers=[]
    for G in nx.graph_atlas_g():
        n=len(G); s,u,h=verify(G)
        stats[n]+=1
        if n>=3 and s==(n-1)//2:
            extremizers[n]+=1
            if n%2:
                assert sorted(dict(G.degree()).values())==[n-2]*(n-1)+[n-1]
                odd_extremizers.append(n)
    assert odd_extremizers==[3,5,7]
    print('PASS atlas orders:',dict(stats),'extremizers:',dict(extremizers))
