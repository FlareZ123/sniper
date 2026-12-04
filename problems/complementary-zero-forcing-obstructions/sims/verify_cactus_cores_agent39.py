#!/usr/bin/env python3
"""Exact diagnostics for cactus minimality and the pendant-core theorem."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx


def literal(g):
    n = len(g); vs = list(g); idx = {v:i for i,v in enumerate(vs)}
    adj = [sum(1 << idx[w] for w in g[v]) for v in vs]; full = (1 << n)-1
    for k in range(n+1):
        for seed in combinations(range(n), k):
            b = sum(1 << i for i in seed)
            while True:
                c = b
                for i,a in enumerate(adj):
                    if (b >> i) & 1:
                        w = a & ~b
                        if w and not w & (w-1): c |= w
                if c == b: break
                b = c
            if b == full: return n-k
    raise AssertionError


def dp(g):
    """Block-incidence capacity messages; returns mz and all deletion losses."""
    blocks = [tuple(sorted(b)) for b in nx.biconnected_components(g)]
    inc = {v:[] for v in g}; cycles = {}
    for i,b in enumerate(blocks):
        for v in b: inc[v].append(i)
        if len(b) > 2:
            h = g.subgraph(b)
            assert all(h.degree(v) == 2 for v in b)
            order = [b[0]]; prev = None
            while len(order) < len(b):
                w = next(w for w in h[order[-1]] if w != prev and w not in order)
                prev = order[-1]; order.append(w)
            assert order[-1] in h[order[0]]
            cycles[i] = order

    @lru_cache(None)
    def vm(v,omit,k):
        f = [0]*3
        for i in inc[v]:
            if i == omit: continue
            f = [max(f[c-j]+bm(i,v,j) for j in range(c+1)) for c in range(3)]
        return f[k]

    @lru_cache(None)
    def bm(i,v,k):
        if i not in cycles:
            u = next(u for u in blocks[i] if u != v)
            return max(e+vm(u,i,2-e) for e in range(min(k,1)+1))
        order = cycles[i]; a = order.index(v); order = order[a:]+order[:a]
        ans = -10**9
        for first in (0,1):
            tab = {(first,0):0}
            for j,u in enumerate(order):
                new = {}
                for (prev,z),s in tab.items():
                    for e in (0,1):
                        if j == 0 and prev+e > k: continue
                        if j == len(order)-1 and e != first: continue
                        zz = min(2,z+1-e)
                        ss = s+e+(0 if j == 0 else vm(u,i,2-prev-e))
                        key = (e,zz)
                        new[key] = max(new.get(key,-10**9),ss)
                tab = new
            ans = max(ans,tab.get((first,2),-10**9))
        return ans

    t = sum(vm(next(iter(c)),-1,2) for c in nx.connected_components(g))
    return t,{v:vm(v,-1,2)-vm(v,-1,0) for v in g}


def pendants(g):
    arms = {}; triangles = {}
    for v in g:
        a = []; tr = []
        for x in g[v]:
            if g.degree(x) != 2: continue
            y = next(y for y in g[x] if y != v)
            if g.degree(y) == 1: a.append((x,y))
            elif g.degree(y) == 2 and y in g[v] and x < y: tr.append((x,y))
        if len(a) >= 2: arms[v] = sorted(a)
        if tr: triangles[v] = sorted(tr)
    return arms,triangles


def q(g): return g.number_of_edges()-len(g)+nx.number_connected_components(g)


def trim(g):
    a,b = pendants(g)
    removed = [w for pairs,keep in [(a,2),(b,1)] for p in pairs.values() for xy in p[keep:] for w in xy]
    assert len(set(removed)) == len(removed)
    h = g.copy(); h.remove_nodes_from(removed)
    return h


def check(g, exhaustive=True):
    t,loss = dp(g); n = len(g)
    if exhaustive:
        assert t == literal(g), ('value', nx.to_graph6_bytes(g,header=False),t)
        for v in g:
            h = g.copy(); h.remove_node(v)
            assert t-loss[v] == literal(h), ('deletion',g,v)
    if not all(loss.values()): return False
    d = 2*t-n; a,b = pendants(g)
    assert 3*len(a)+len(set(b)-set(a)) <= d
    h = trim(g); th,lh = dp(h); ah,bh = pendants(h)
    assert all(lh.values()) and 2*th-len(h) == d
    assert set(a)==set(ah) and set(b)==set(bh)
    assert all(len(x)==2 for x in ah.values()) and all(len(x)==1 for x in bh.values())
    for c in nx.connected_components(h):
        k=h.subgraph(c); tk,_=dp(k); dk=2*tk-len(k)
        if dk==0: assert len(k)==2
        else: assert len(k) <= min(13*dk-4,5*dk+2*q(k)-2)
    return True


def rooted_trees(N):
    by = {1:[()]}; alltypes = [(1,())]
    for n in range(2,N+1):
        out = []
        def forest(left,start,parts):
            if left==0: out.append(tuple(parts)); return
            for i in range(start,len(alltypes)):
                size,code=alltypes[i]
                if size>left: break
                forest(left-size,i,parts+[code])
        forest(n-1,0,[]); by[n]=out; alltypes += [(n,x) for x in out]
    return by


def unicyclic(N):
    by=rooted_trees(N-2)
    def word(left,k,prefix):
        if k==0:
            if left==0: yield tuple(prefix)
            return
        for size in range(1,left-k+2):
            for t in by[size]: yield from word(left-size,k-1,prefix+[t])
    def build(g,v,t):
        for s in t:
            w=len(g); g.add_edge(v,w); build(g,w,s)
    for n in range(3,N+1):
        for c in range(3,n+1):
            for w in word(n,c,[]):
                rev=w[::-1]
                if w != min([w[i:]+w[:i] for i in range(c)]+[rev[i:]+rev[:i] for i in range(c)]): continue
                g=nx.cycle_graph(c)
                for v,t in enumerate(w): build(g,v,t)
                assert len(g)==n
                yield g


def main():
    atlas=Counter(); mins=Counter()
    for g in nx.graph_atlas_g():
        if not len(g): continue
        if any(len(b)>2 and any(g.subgraph(b).degree(v)!=2 for v in b) for b in nx.biconnected_components(g)): continue
        atlas[len(g)]+=1
        if check(g): mins[len(g)]+=1
    print('atlas cactus:',sorted(atlas.items()),'minimal:',sorted(mins.items()),flush=True)
    totals=Counter(); counts=Counter(); low=[]
    for g in unicyclic(10):
        totals[len(g)]+=1
        # All degree-cap and deletion values are independently checked literally.
        if check(g):
            t,_=dp(g); d=2*t-len(g); counts[len(g),d]+=1
            if d<=2: low.append((d,t,nx.to_graph6_bytes(g,header=False).decode().strip()))
    print('unicyclic totals:',sorted(totals.items()),flush=True)
    print('unicyclic minimal (n,d):',sorted(counts.items()),flush=True)
    print('d<=2 witnesses:',sorted(low),flush=True)
    rng=random.Random(391204); rmin=0
    for _ in range(200):
        g=nx.Graph(); g.add_node(0)
        while len(g)<10:
            v=rng.randrange(len(g)); k=rng.randrange(1,min(4,11-len(g))+1)
            first=len(g); last=v
            for w in range(first,first+k): g.add_edge(last,w); last=w
            if k>1: g.add_edge(last,v)
        rmin+=check(g)
    print('random cactus diagnostics: 200, minimal:',rmin,flush=True)
    # Exact construction checks, independent of random rarity of minimal cacti.
    ex=0
    for d in range(1,9):
        g=nx.path_graph(d+2)
        for v in range(1,d+1):
            for _ in range(1+(v%3)):
                x=len(g); g.add_edges_from([(v,x),(x,x+1),(x+1,v)])
        assert check(g,False)
        t,_=dp(g); assert 2*t-len(g)==d and len(pendants(g)[1])==d
        ex+=1
    for d in range(3,10):
        for cycles in range(5):
            h,r=divmod(d,3); g=nx.Graph(); g.add_node(0)
            for _ in range(cycles):
                x=len(g);g.add_edges_from([(0,x),(0,x+1),(x,x+1)])
            if r:
                x=len(g);g.add_edge(0,x)
                for y in range(x+1,x+r+2):g.add_edge(y-1,y)
            for j in range(h):
                if j: v=len(g);g.add_edge(0,v)
                else:v=0
                for _ in range(3):
                    x=len(g);g.add_edges_from([(v,x),(x,x+1)])
            assert check(g,False)
            t,_=dp(g); assert 2*t-len(g)==d and q(g)==cycles and len(pendants(g)[0])==h
            ex+=1
    print('sharp constructions:',ex,'PASS',flush=True)

if __name__=='__main__': main()
