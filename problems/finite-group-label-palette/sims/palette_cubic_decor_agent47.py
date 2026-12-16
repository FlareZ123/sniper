"""Constructive common {1,3} mod 8 on subdivisions of cubic bipartite cores
with private cycles at hubs. Python 3 + NetworkX. See manuscript for proof.
Core edges have arbitrary lengths >=1, private cycles length >=3.
"""
import itertools as it
import random
import networkx as nx


def key(a,b):
    return tuple(sorted((a,b)))


def parity_factor(G,p,sign=None):
    """Return reference-oriented bits realizing incidence parity p.
    On an edge a<b the incidence at b is bit xor sign[ab].
    """
    sign=sign or {}
    x={key(*e):0 for e in G.edges}
    q={v:p[v] for v in G}
    for a,b in x:
        q[b]^=sign.get((a,b),0)
    for C in nx.connected_components(G):
        root=min(C)
        tree=list(nx.bfs_edges(G,root))
        for a,b in reversed(tree):
            x[key(a,b)]=q[b]
            q[a]^=q[b]
        if q[root]:
            return None
    return x


def compressed(G,L,cycles):
    """Odd path/cycle lengths only. Return core bits and hub decoration flips."""
    S={e:((L[e]-1)//2)%2 for e in L}
    t={v:sum(l%4==3 for l in cycles[v]) for v in G}
    f={v:sum(l%4==1 for l in cycles[v]) for v in G}
    a={v:(2*t[v]+f[v])%4 for v in G}
    c=nx.bipartite.color(G)
    p={v:(c[v]-a[v])%2 for v in G}
    x=parity_factor(G,p,S)
    if x is not None:
        return x,{v:0 for v in G}
    # Select a center with connected residual, or a free K3,3 neighbor.
    v=next((v for v in G if nx.is_connected(G.subgraph(set(G)-{v}-set(G[v])))),None)
    if v is None:
        assert len(G)==6 and G.number_of_edges()==9
        v=next((v for v in G if any(L[key(v,u)]>1 or f[u] for u in G[v])),None)
    if v is None:
        # All-direct, all-fixed K3,3.
        v=next((v for v in G if sum(t[u]%2==t[v]%2 for u in G[v])%2),None)
        if v is not None:
            x={e:0 for e in L}
            for u in G[v]:
                for w in G[u]:
                    if w!=v:
                        x[key(u,w)]=int(t[u]%2==t[v]%2)
        else:
            v=min(G); b=sorted(G[v]); a1,a2=sorted(set(G)-{v}-set(b))
            x={e:0 for e in L}
            for e in [(v,b[0]),(v,b[1]),*((a1,u) for u in b),(a2,b[2])]:
                x[key(*e)]=1
        return x,{v:0 for v in G}
    if c[v]==0:
        c={w:1-b for w,b in c.items()}
    c[v]=0
    p={w:(c[w]-a[w])%2 for w in G}
    nb=sorted(G[v]); R=set(G)-{v}-set(nb)
    x={}; flips={w:0 for w in G}
    def put(w,z,b):
        e=key(w,z)
        x[e]=b^(S[e] if w>z else 0)
    def get(w,z):
        e=key(w,z)
        return x[e]^(S[e] if w>z else 0)
    rv=p[v]
    chosen=nb[0] if rv else None
    for u in nb:
        put(v,u,int(u==chosen))
    wv=(rv+a[v])%4
    if f[v] and chosen is not None and L[key(v,chosen)]==1 and not f[chosen]:
        target=(2+a[chosen]+2)%4
        flips[v]=int(wv!=target)
        wv=target
    assert wv%2==0
    free=[]
    for u in nb:
        direct=L[key(v,u)]==1
        e=get(u,v)
        outs=sorted(set(G[u])-{v})
        possible=[]
        for bs in it.product(range(2),repeat=2):
            ru=e+sum(bs)
            if ru%2!=p[u]:continue
            for s in range(2 if f[u] else 1):
                if direct and (ru+a[u]+2*s)%4==wv:continue
                possible.append((bs,s))
        assert possible
        bs,s=possible[0]
        for z,b in zip(outs,bs):put(u,z,b)
        flips[u]=s
        other=tuple(1-b for b in bs)
        alt=next(((bb,ss) for bb,ss in possible if bb==other),None)
        if alt is not None:free.append((u,outs,alt))
    def complete():
        q={w:p[w] for w in R}
        for w in R:
            for z in G[w]:
                if z not in R:q[w]^=get(w,z)
        return parity_factor(G.subgraph(R),q,S)
    rest=complete()
    if rest is None:
        assert len(G)==6 and free
        u,outs,(bs,s)=free[0]
        for z,b in zip(outs,bs):put(u,z,b)
        flips[u]=s
        rest=complete()
        assert rest is not None
    x.update(rest)
    return x,flips


def construct(G,L,cycles):
    """Build literal simple graph and red labels, check every edge."""
    H=nx.Graph(); H.add_nodes_from(G); n=len(G)
    paths={}; rings={v:[] for v in G}
    for a,b in sorted(L):
        l=L[a,b]; vs=[a,*range(n,n+l-1),b]; n+=l-1
        paths[a,b]=[key(*e) for e in zip(vs,vs[1:])]
        H.add_edges_from(paths[a,b])
    for v in G:
        for l in cycles[v]:
            vs=[v,*range(n,n+l-1),v]; n+=l-1
            es=[key(*e) for e in zip(vs,vs[1:])]
            rings[v].append(es); H.add_edges_from(es)
    if any(l%2==0 for l in L.values()) or any(l%2==0 for ls in cycles.values() for l in ls):
        J=nx.Graph(); J.add_nodes_from(H)
        J.add_edges_from((a,b) for a,b in H.edges if H.degree(a)%2==H.degree(b)%2)
        c=nx.bipartite.color(J)
        p={v:(c[v]-H.degree(v)//2)%2 for v in H}
        if sum(p.values())%2:
            C=next(C for C in nx.connected_components(J) if len(C)%2)
            for v in C:p[v]^=1
        y=parity_factor(H,p)
        assert y is not None
    else:
        x,flips=compressed(G,L,cycles); y={}
        def path(es,b):
            for i,e in enumerate(es):y[e]=(b,0,1-b,1)[i%4]
        for e,es in paths.items():path(es,x[e])
        for v in G:
            flip=flips[v]
            for l,es in zip(cycles[v],rings[v]):
                b=flip if l%4==1 else 0
                if l%4==1:flip=0
                path(es,b)
            assert not flip
    assert set(y)=={key(*e) for e in H.edges}
    W={v:sum(1+2*y[key(v,u)] for u in H[v])%8 for v in H}
    assert all(W[a]!=W[b] for a,b in H.edges),(G.edges,L,cycles,W)
    return len(H.edges)


def small_cores(m):
    triples=list(it.combinations(range(m,2*m),3))
    def rec(rows,deg):
        if len(rows)==m:
            if all(d==3 for d in deg):
                G=nx.Graph();G.add_nodes_from(range(2*m))
                G.add_edges_from((i,j) for i,R in enumerate(rows) for j in R)
                if nx.is_connected(G):yield G
            return
        for R in triples:
            if all(deg[j-m]<3 for j in R):
                for j in R:deg[j-m]+=1
                yield from rec(rows+[R],deg)
                for j in R:deg[j-m]-=1
    yield from rec([], [0]*m)


def random_core(m,rng):
    while True:
        P=[rng.sample(range(m,2*m),m) for _ in range(3)]
        if any(len({p[i] for p in P})!=3 for i in range(m)):continue
        G=nx.Graph();G.add_edges_from((i,p[i]) for p in P for i in range(m))
        if nx.is_connected(G):return G


def diagnostics():
    rng=random.Random(47124112); total=edges=0
    G=nx.complete_bipartite_graph(3,3); L={key(*e):1 for e in G.edges}
    # Every fixed/flexible parity state at all six hubs, no subdivisions.
    for states in it.product(range(4),repeat=6):
        cycles={v:[[],[3],[5],[5,5]][states[v]] for v in G}
        edges+=construct(G,L,cycles);total+=1
    # Every sign/direct pattern of paths 1/3/5 on K3,3, with seeded offsets.
    for lens in it.product((1,3,5),repeat=9):
        L=dict(zip(sorted(L),lens)); cycles={v:[rng.choice([3,5,7,9]) for _ in range(rng.randrange(4))] for v in G}
        edges+=construct(G,L,cycles);total+=1
    core_count=0
    for m in (3,4,5):
        for G in small_cores(m):
            core_count+=1
            assert m==3 or any(nx.is_connected(G.subgraph(set(G)-{v}-set(G[v]))) for v in G)
            L={key(*e):rng.choice([1,1,1,3,5,7,9]) for e in G.edges}
            cycles={v:[rng.choice([3,5,7,9]) for _ in range(rng.randrange(4))] for v in G}
            edges+=construct(G,L,cycles);total+=1
    for _ in range(1000):
        G=random_core(rng.randrange(3,30),rng)
        assert len(G)==6 or any(nx.is_connected(G.subgraph(set(G)-{v}-set(G[v]))) for v in G)
        L={key(*e):rng.choice([1,1,1,2,3,4,5,6,7,8,9]) for e in G.edges}
        cycles={v:[rng.choice([3,4,5,6,7,8,9]) for _ in range(rng.randrange(6))] for v in G}
        edges+=construct(G,L,cycles);total+=1
    for _ in range(1000):
        G=random_core(rng.randrange(3,30),rng)
        L={key(*e):rng.choice([1,1,1,3,5,7,9]) for e in G.edges}
        cycles={v:[rng.choice([3,5,7,9]) for _ in range(rng.randrange(6))] for v in G}
        edges+=construct(G,L,cycles);total+=1
    print(f'PASS {core_count} labelled cubic cores, {total} constructions, {edges} literal edges')


if __name__=='__main__':diagnostics()
