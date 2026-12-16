"""Finite diagnostics for the high-girth uniform-corona constructions.
Requires NetworkX (only graph diagnostics/matching, no counting oracle).
Run: python high_girth_corona98.py
All-order tight-set and embedding proofs are in high-girth-agent98.md.
"""
from collections import Counter, deque
from itertools import combinations, product
import networkx as nx


def fib(n):
    a, b = 0, 1
    for _ in range(n):
        a, b = b, a+b
    return a


def dodeca():
    edges = [(i,(i+1)%10) for i in range(10)]
    edges += [(10+i,10+(i+2)%10) for i in range(10)]
    edges += [(i,10+i) for i in range(10)]
    core = nx.Graph(edges)
    left = {0,2,5,6,9,11,13,14,17,18}
    lengths = {tuple(sorted((u,v))): 2 if (u in left)==(v in left) else 3
               for u,v in core.edges}
    marked = {v: min(core[v]) for v in core}
    marked[0], marked[9] = 9,0
    return core, lengths, marked, (0,9), (0,1)


def tutte():
    # Duads/synthemes: the cubic girth-eight Tutte-Coxeter graph.
    duads = list(combinations(range(6),2))
    synthemes = [s for s in combinations(range(15),3)
                 if len({v for i in s for v in duads[i]}) == 6]
    assert len(synthemes)==15
    core = nx.Graph((i,15+j) for j,s in enumerate(synthemes) for i in s)
    matching = nx.bipartite.maximum_matching(core, top_nodes=set(range(15)))
    lengths = {tuple(sorted(e)):2 for e in core.edges}
    a,b=0,matching[0]
    c=next(w for w in core[a] if w!=b)
    return core,lengths,matching,(a,b),(a,c)


class Builder:
    def __init__(self):
        self.G=nx.Graph()
    def node(self):
        v=len(self.G);self.G.add_node(v);return v
    def edge(self,a,b,m=True):
        assert a!=b and not self.G.has_edge(a,b)
        self.G.add_edge(a,b,m=m)
    def pad(self,port,kind,L):
        if kind=='soft':
            cycle=[self.node() for _ in range(L)]
            for i,a in enumerate(cycle):self.edge(a,cycle[(i+1)%L])
            r=self.node();self.edge(r,cycle[0],False);self.edge(port,r)
            return cycle[0],cycle[1]
        core,lengths,marked,root,switch = dodeca() if kind=='dodeca' else tutte()
        vmap={v:self.node() for v in core}
        r=None; sw=None
        for a,b in core.edges:
            path=[vmap[a]]+[self.node() for _ in range(lengths[tuple(sorted((a,b)))]-1)]+[vmap[b]]
            for i in range(len(path)-1):
                is_u=(i==0 and marked[a]==b) or (i==len(path)-2 and marked[b]==a)
                self.edge(path[i],path[i+1],not is_u)
            if {a,b}==set(root):
                assert len(path)==3 and marked[a]==b and marked[b]==a
                r=path[1]
            if (a,b)==switch:sw=(path[0],path[1])
            if (b,a)==switch:sw=(path[-1],path[-2])
        assert r is not None and sw is not None and self.G.edges[sw]['m']
        if port is not None:self.edge(port,r)
        return sw
    def switch(self,e,f):
        a,b=e;c,d=f
        assert self.G.edges[e]['m'] and self.G.edges[f]['m']
        self.G.remove_edge(a,b);self.G.remove_edge(c,d)
        self.edge(a,d);self.edge(c,b)


def construct(n,arcs,g,kind):
    B=Builder();L=2*((max(4,g)+1)//2)
    P=nx.Graph();P.add_nodes_from(range(n));P.add_edges_from(arcs)
    inc=[[] for _ in range(n)]
    for i,(u,v) in enumerate(arcs):inc[u].append((i,1));inc[v].append((i,0))
    blocks=[];used={};reserve=[]
    for v in range(n):
        k=max(2,g*(len(inc[v])+2))
        A=[B.node() for _ in range(k)];C=[B.node() for _ in range(k)]
        blocks.append((A,C))
        for i in range(k):B.edge(A[i],C[i],False);B.edge(C[i],A[(i+1)%k])
        for j,(i,side) in enumerate(inc[v]):used[i,side]=(A if side==0 else C)[g*j]
        reserve.append((A[g*len(inc[v])],A[g*(len(inc[v])+1)]))
    for i,_ in enumerate(arcs):B.edge(used[i,1],used[i,0])
    usedv=set(used.values());pads={}
    for A,C in blocks:
        for p in A+C:
            if p not in usedv:pads[p]=B.pad(p,kind,L)
    reps=[min(c) for c in nx.connected_components(P)]
    for u,v in zip(reps,reps[1:]):B.switch(pads[reserve[u][1]],pads[reserve[v][0]])
    if n==0:
        if kind=='soft':
            r=B.node()
            for _ in range(2):
                cycle=[B.node() for _ in range(L)]
                for i,a in enumerate(cycle):B.edge(a,cycle[(i+1)%L])
                B.edge(r,cycle[0],False)
            return B.G,blocks,2,L
        B.pad(None,kind,L)
    return B.G,blocks,len(pads),L


def forced(G):
    x={};todo=deque()
    def assign(v,b):
        if v in x:assert x[v]==b
        else:x[v]=b;todo.append(v)
    for v in G:
        if sum(d['m'] for d in G[v].values())<2:assign(v,0)
    while todo:
        v=todo.popleft()
        for w,d in G[v].items():
            if x[v]==int(d['m']):assign(w,1-x[v])
    return x


def no_short_cycle(G,g):
    # BFS through every possible cycle midpoint, bounded by required girth.
    limit=(g-1)//2
    for root in G:
        dist={root:0};parent={root:None};q=deque([root])
        while q:
            v=q.popleft()
            for w in G[v]:
                if w not in dist:
                    if dist[v]<limit:dist[w]=dist[v]+1;parent[w]=v;q.append(w)
                elif parent[v]!=w and parent[w]!=v:
                    assert dist[v]+dist[w]+1>=g,(root,v,w,dist[v],dist[w])


def check(n,arcs,g,kind,full_geometry=True):
    G,blocks,pads,L=construct(n,arcs,g,kind)
    assert nx.is_connected(G) and nx.is_bipartite(G)
    assert all(2<=d<=3 for _,d in G.degree)
    assert all(sum(a['m'] for a in G[v].values())<=2 for v in G)
    if full_geometry:
        no_short_cycle(G,g)
        if kind!='tutte':assert nx.check_planarity(G)[0]
    fixed=forced(G); main={v for a,b in blocks for v in a+b}
    assert not (main & fixed.keys())
    freepad=set(G)-set(fixed)-main
    if kind=='soft':
        cs=list(nx.connected_components(G.subgraph(freepad)))
        assert len(cs)==pads and all(len(c)==L-3 and G.subgraph(c).number_of_edges()==L-4 for c in cs)
        assert all(G.subgraph(c).degree(v)<=2 for c in cs for v in c)
        assert all(d['m'] for _,_,d in G.subgraph(freepad).edges(data=True))
    else:assert not freepad
    # No free pad variable can see any main vertex. Every pad-to-main edge
    # is M to a forced-zero root. Fixed constraints are locally satisfied.
    for u,v,d in G.edges(data=True):
        if u in fixed and v in fixed:assert not (fixed[u]==fixed[v]==int(d['m']))
        if (u in main) != (v in main):
            w=v if u in main else u
            assert d['m'] and fixed[w]==0
        if (u in freepad)!=(v in freepad):
            w=v if u in freepad else u
            assert d['m'] and fixed[w]==0
    cnt=0
    me=[(u,v,d['m']) for u,v,d in G.subgraph(main).edges(data=True)]
    for bits in product((0,1),repeat=n):
        x={v:1-bits[i] for i,(a,b) in enumerate(blocks) for v in a}
        x.update({v:bits[i] for i,(a,b) in enumerate(blocks) for v in b})
        ok=all(not (x[u]==x[v]==int(m)) for u,v,m in me)
        assert ok==all(bits[u]<=bits[v] for u,v in arcs)
        cnt+=ok
    return len(G),cnt, (fib(L-1)**pads if kind=='soft' else 1)


if __name__=='__main__':
    cases=[(0,[]),(1,[]),(2,[]),(2,[(0,1)]),(3,[(0,1),(1,2)]),
           (4,[(0,1),(2,3)]),(4,[(0,1),(0,2),(1,3),(2,3)])]
    for kind,g in [('dodeca',14),('soft',16),('soft',24),('tutte',16)]:
        results=[check(n,a,g,kind,full_geometry=(i<5)) for i,(n,a) in enumerate(cases)]
        print(kind,g,'PASS',len(results),'cases; max vertices',max(r[0] for r in results),flush=True)
    # Unattached sharp pad has a 14-cycle (inner pentagon) and unique tight choice.
    G,_,_,_=construct(0,[],14,'dodeca');assert len(forced(G))==len(G)
    assert nx.girth(G)==14
    # Exhaustively check the path count recurrence for lengths 0..15.
    for n in range(16):
        z=sum(all(not (a and b) for a,b in zip(w,w[1:])) for w in product((0,1),repeat=n))
        assert z==fib(n+2)
    print('sharp unique pad: vertices',len(G),'girth',nx.girth(G),'unique; Fibonacci words 0..15 PASS')
