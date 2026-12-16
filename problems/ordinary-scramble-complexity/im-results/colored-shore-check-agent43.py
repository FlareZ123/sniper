"""Finite regression for colored maximal-forbidden-shore encoding."""
from itertools import combinations
from pathlib import Path
from random import Random
import runpy

base = runpy.run_path(str(Path(__file__).with_name('crossing-cluster-check-agent43.py')))
components, brute, minimal = (base[x] for x in ('components','brute','minimal'))


def decomposition(adj):
    n = len(adj)
    remain = (1<<n)-1
    fill = adj[:]
    bags, parent_vertex, order = [], [], []
    while remain:
        v = min((i for i in range(n) if remain>>i&1), key=lambda i:((fill[i]&remain).bit_count(),i))
        nbr = fill[v]&remain
        bags.append(nbr|1<<v)
        parent_vertex.append(nbr)
        order.append(v)
        for u in range(n):
            if nbr>>u&1:
                fill[u] |= nbr&~(1<<u)
        remain ^= 1<<v
    index = {v:i for i,v in enumerate(order)}
    parent = [min((index[v] for v in range(n) if p>>v&1),default=-1) for p in parent_vertex]
    depth = [0]*n
    for i in reversed(range(n)):
        if parent[i]>=0:
            depth[i] = depth[parent[i]]+1
    return bags,parent,depth


def color_regions(forbidden, adj, bags, parent, depth):
    n = len(adj)
    supports = [{i for i,b in enumerate(bags) if b&f} for f in forbidden]
    tops = [min(t,key=lambda i:depth[i]) for t in supports]
    for t,top in zip(supports,tops):
        assert all(i==top or parent[i] in t for i in t)
    colors = {}
    for i in sorted(range(len(forbidden)),key=lambda i:(depth[tops[i]],i)):
        bad = {colors[j] for j in colors if supports[i]&supports[j]}
        assert all(tops[i] in supports[j] for j in colors if supports[i]&supports[j])
        colors[i] = next(c for c in range(len(forbidden)) if c not in bad)
    h = max((sum(bool(f>>v&1) for f in forbidden) for v in range(n)),default=0)
    assert len(set(colors.values())) <= max(b.bit_count() for b in bags)*h
    result = []
    for color in sorted(set(colors.values())):
        V = 0
        A = [0]*n
        for i,c in colors.items():
            if c != color: continue
            f = forbidden[i]
            assert not V&f
            V |= f
            for v in range(n):
                if f>>v&1: A[v] |= adj[v]&f
        result.extend(components(V,A))
    assert set(result)==set(forbidden)
    return result


def check(n,edges):
    full = (1<<n)-1
    adj = [0]*n
    for u,v,w in edges:
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    if len(components(full,adj))!=1: return (0,0,0,0)
    bags,parent,depth = decomposition(adj)
    cuts = [(s,sum(w for u,v,w in edges if bool(s>>u&1)!=bool(s>>v&1))) for s in range(2,full,2) if len(components(s,adj))==len(components(full^s,adj))==1]
    configs = orients = regions = 0
    for k in range(1,n+1):
        cheap = [s for s,w in cuts if w<k]
        for size in (0,1,2):
            configs+=1
            large=[s for s in cheap if min(s.bit_count(),(full^s).bit_count())>size]
            os=brute(large,full)
            omega=max((len(minimal(tuple(t for t in a if not t&1))) for a in os),default=0)
            for a in os:
                orients+=1
                F=[full^t for t in minimal(a)]
                assert max(sum(bool(f>>v&1) for f in F) for v in range(n))<=omega
                reconstructed=color_regions(F,adj,bags,parent,depth)
                regions+=len(reconstructed)
                assert all(any(s&~f==0 or (full^s)&~f==0 for f in reconstructed) for s in large)
                for E in range(1,full+1):
                    if len(components(E,adj))==1:
                        assert all(E&t for t in a)==all(E&~f for f in reconstructed)
    return 1,configs,orients,regions


def main():
    rng=Random(433032)
    totals=[0]*4
    def add(x):
        for i,v in enumerate(x): totals[i]+=v
    for n in range(1,6):
        pairs=list(combinations(range(n),2))
        for bits in range(1<<len(pairs)):
            add(check(n,[(u,v,1) for i,(u,v) in enumerate(pairs) if bits>>i&1]))
    for _ in range(100):
        n=rng.randrange(3,8)
        add(check(n,[(u,v,rng.randrange(1,4)) for u,v in combinations(range(n),2) if rng.random()<0.45]))
    print('PASS graphs=%d configurations=%d orientations=%d reconstructed_regions=%d'%tuple(totals))

if __name__=='__main__': main()
