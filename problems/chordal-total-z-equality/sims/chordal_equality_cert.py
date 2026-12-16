"""Independent exact check of the chordal strictness and constructive proof.
Python 3 + networkx. Every legality check uses original open/closed neighborhoods.
"""
from itertools import combinations
from functools import lru_cache
from collections import Counter
import networkx as nx
import random

def data(G):
    n=len(G);N=[sum(1<<j for j in G[i]) for i in range(n)];C=[a|1<<i for i,a in enumerate(N)]
    return N,C,(1<<n)-1

def optimum(G):
    N,C,F=data(G)
    @lru_cache(None)
    def z(c):return max([0]+[1+z(c|C[i]) for i in range(len(G)) if N[i]&~c])
    @lru_cache(None)
    def t(c):return 0 if c==F else min(1+t(c|a) for a in N if a&~c)
    return t(0),z(0)

def private(G,D,v):return {w for w in G[v] if set(G[w])&D=={v} and w not in D}

def key(G,D):
    cc=list(nx.connected_components(G.subgraph(D)));pairs=[c for c in cc if len(c)==2]
    sym=sum(not any(private(G,D,v) for v in c) for c in pairs)
    return len(pairs),sym

def chosen_td(G,t):
    N,C,F=data(G);best=None;bd=None
    for D0 in combinations(range(len(G)),t):
        u=0
        for i in D0:u|=N[i]
        if u!=F:continue
        D=set(D0);k=key(G,D)
        if best is None or k<best:best=k;bd=D
    assert bd is not None
    return bd,best

def supports(G,c):return {v for v in c if any(len(set(G[w])&c)==1 for w in set(G[v])&c)}

def construct(G,D):
    comps=list(nx.connected_components(G.subgraph(D)))
    assert key(G,D)[1]==0
    def baseline(c):
        if len(c)==2:
            a=next(v for v in c if private(G,D,v));b=next(iter(c-{a}));return [b,a]
        S=supports(G,c);return sorted(S)+sorted(c-S)
    def prefix(skip):return [v for i,c in enumerate(comps) if i not in skip for v in baseline(c)]
    for i,c in enumerate(comps):
        ext=[v for v in c if private(G,D,v)]
        if len(c)>=3 or len(ext)>=2:
            assert len(ext)>=2
            x,y=ext[:2];p=min(private(G,D,x));q=min(private(G,D,y))
            assert not G.has_edge(p,q)
            path=nx.shortest_path(G.subgraph(c),x,y);P=set(path);S=supports(G,c)-P
            return prefix({i})+[p]+path+sorted(S)+sorted(c-P-S),'long_component'
    a=[];b=[];p=[]
    for c in comps:
        x=next(v for v in c if private(G,D,v));a.append(x);b.append(next(iter(c-{x})));p.append(min(private(G,D,x)))
    l=len(a);assert l>=2
    for i,j in combinations(range(l),2):
        if G.has_edge(p[i],p[j]):return prefix({i,j})+[b[i],a[i],p[i],p[j],a[j]],'cross_private'
    for u in set(G)-D:
        I=[i for i in range(l) if a[i] in G[u] or b[i] in G[u]]
        for i in I:
            if a[i] in G[u]:continue
            for j in I:
                if j==i:continue
                assert p[i] not in G[u]
                if a[j] not in G[u]:seq=[u,b[j],a[j],b[i],a[i]]
                elif b[j] not in G[u]:seq=[p[j],u,a[j],b[i],a[i]]
                else:seq=[p[j],a[j],u,b[i],a[i]]
                return prefix({i,j})+seq,'shared_connector'
    for u in set(G)-D:
        I=[i for i in range(l) if a[i] in G[u] or b[i] in G[u]]
        if len(I)>=2:
            i,j=I[:2];DD=D-{b[i],b[j]}|{u}
            assert all(set(G[v])&DD for v in G)
            raise AssertionError(('smaller TD',list(G.edges()),D,DD))
    labels={v:next(i for i in range(l) if a[i] in G[v] or b[i] in G[v]) for v in G}
    u,v=next((u,v) for u,v in G.edges() if labels[u]!=labels[v]);i,j=labels[u],labels[v]
    DD=D-{b[i],b[j]}|{u,v}
    assert all(set(G[w])&DD for w in G) and key(G,DD)[0]<key(G,D)[0]
    raise AssertionError(('fewer pairs',list(G.edges()),D,DD))

def form2(G):
    U={v for v in G if G.degree(v)==len(G)-1}
    if not U:return False
    H=G.subgraph(set(G)-U)
    C=list(nx.connected_components(H))
    return len(C)>=2 and (all(len(c)==1 for c in C) or len(C)==2 and all(H.subgraph(c).number_of_edges()==len(c)*(len(c)-1)//2 for c in C))

def check(G,hist):
    t,z=optimum(G)
    if G.number_of_edges()==len(G)*(len(G)-1)//2:
        assert (t,z)==(2,1);hist['clique']+=1;return
    assert z>=t
    assert (t==z)==form2(G)
    if t<3:hist['rank2_equal' if z==2 else 'rank2_strict']+=1;return
    assert z>=t+1
    D,k=chosen_td(G,t)
    seq,kind=construct(G,D)
    assert len(seq)==t+1 and len(set(seq))==len(seq)
    N,C,F=data(G);covered=0
    for v in seq:
        assert N[v]&~covered,(G.edges(),D,seq,v,kind)
        covered|=C[v]
    hist[kind]+=1

if __name__=='__main__':
    h=Counter()
    for G in nx.graph_atlas_g():
        if len(G)>=2 and nx.is_connected(G) and nx.is_chordal(G):check(G,h)
    print('atlas PASS',sum(h.values()),dict(h),flush=True)
    h=Counter()
    for n in range(2,7):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(e for i,e in enumerate(E) if mask>>i&1)
            if nx.is_connected(G) and nx.is_chordal(G):check(G,h)
    print('labeled PASS',sum(h.values()),dict(h),flush=True)
    h=Counter();rng=random.Random(9217)
    for k in range(3000):
        n=rng.randrange(8,16);G=nx.Graph([(0,1)]);C=[{0,1}]
        for i in range(2,n):
            s=rng.choice(C);a=rng.sample(sorted(s),rng.randrange(1,len(s)+1));G.add_edges_from((i,j) for j in a);C.append(set(a)|{i})
        assert nx.is_chordal(G);check(G,h)
    print('seeded larger PASS',sum(h.values()),dict(h),flush=True)
