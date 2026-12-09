"""Local diagnostics for bounded-co-degree repeat and double-witness charges.
No test of high exact BFS rank; every test is a necessary local sphere fact.
Python 3, NetworkX.  Deterministic seed; literal two-step repeat fixture.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from math import factorial, prod
import random
import networkx as nx

SEED = 2026120718
rng = random.Random(SEED)
counts = Counter()


def live(H, owner, d):
    z = Counter(owner[v] for v in H)
    return {i for i, n in z.items() if n > 2*d}


def parts(H, owner):
    z = defaultdict(set)
    for v in H:
        z[owner[v]].add(v)
    return z


def distances(H, roots):
    return nx.multi_source_dijkstra_path_length(H, roots, weight=None)


def quotient(H, owner):
    return {tuple(sorted((owner[x], owner[y]))) for x, y in H.edges()
            if owner[x] != owner[y]}


def reward(n, k, d):
    return Fraction(prod(max(0, n-i*(d+1)) for i in range(k)), factorial(k))


def increment(n, k, d):
    return reward(n+1, k, d)-reward(n, k, d)


def events(H, child, owner, d, dist, h):
    """Return entries and (retained block, lost block, p, w) nonentries."""
    assert h >= 3
    assert set(child) <= set(H)
    blocks = parts(H, owner)
    small = parts(child, owner)
    ls = live(child, owner, d)
    ee, nn = set(), []
    for T in ls:
        m = min(dist[x] for x in blocks[T])
        assert m in (h-1, h)
        if m == h:
            assert all(any(dist[y] == h-1 and owner[y] != T for y in H[x])
                       for x in small[T])
            ee.add(T)
        else:
            p = min(x for x in blocks[T] if dist[x] == h-1)
            w = min(y for y in H[p] if dist[y] == h-2)
            W = owner[w]
            assert W != T and p not in child and w not in child
            assert len(small[W]) <= d and W not in ls
            nn.append((T, W, p, w))
    counts['entry'] += len(ee)
    counts['nonentry'] += len(nn)
    return ee, nn


def check_chain(H0, chain, owner, c, d):
    """Chain consists of (root set, sphere distance, selected component)."""
    H = H0
    l0 = live(H, owner, d)
    lifetimes = {T: 0 for T in l0}
    entries, internal, external = Counter(), defaultdict(set), defaultdict(set)
    witnessed = defaultdict(list)
    charges = Counter()
    cross = set()
    qs = [len(l0)]
    records = []
    C = c+2*d+2
    for t, (roots, h, V) in enumerate(chain, 1):
        dist = distances(H, roots)
        assert V in [set(z) for z in nx.connected_components(H.subgraph(
            [v for v in H if dist[v] == h]))]
        child = H.subgraph(V).copy()
        ee, nn = events(H, child, owner, d, dist, h)
        for T in live(child, owner, d):
            lifetimes[T] = t
        for T in ee:
            entries[T] += 1
        for T, W, p, w in nn:
            assert p not in internal[T]
            internal[T].add(p)
            external[W].add(w)
            witnessed[W].append((t, T, w))
            e = tuple(sorted((T,W)))
            charges[e] += 1
            edge = tuple(sorted((p,w)))
            assert edge not in cross
            cross.add(edge)
            records.append((t,T,W,w))
        qs.append(len(live(child, owner, d)))
        H = child
    assert all(v <= c for v in entries.values())
    assert all(v <= d+1 for v in charges.values())
    assert set(charges) <= quotient(H0, owner)
    assert all(qs[i] >= qs[i+1] for i in range(len(qs)-1))
    assert sum(charges.values()) == len(records)
    byblock = parts(H0, owner)
    late_repeats = 0
    for W, rec in witnessed.items():
        t0 = min(t for t, _, _ in rec)
        late = sum(t > t0 for t, _, _ in rec)
        assert late <= c*d
        if W in l0:
            late_repeats += late
        else:
            assert max(t for t, _, _ in rec) <= C
        assert all(t <= max(0,lifetimes.get(W,-1))+C for t, _, _ in rec)
        assert max(Counter(w for _, _, w in rec).values()) <= c
    assert late_repeats <= c*d*len(l0)
    counts['repeat_after_first_use'] += late_repeats
    counts['max_witness_fanout'] = max(counts['max_witness_fanout'],
        max((max(Counter(w for _,_,w in rec).values()) for rec in witnessed.values()), default=0))
    counts['max_pair_multiplicity'] = max(counts['max_pair_multiplicity'], max(charges.values(), default=0))
    for T, block in byblock.items():
        L = max(0,lifetimes.get(T,-1))
        B = max(0,L-c)
        assert len(internal[T]) >= B
        assert not internal[T] & external[T]
        assert len(block) >= B+len(external[T])
    for k in range(1,5):
        # Multiply by c to avoid fractional event charge.
        exact = sum(reward(len(v), k, d) for v in byblock.values())
        base = sum(reward(max(0,L-c),k,d) for L in lifetimes.values())
        bonus = sum(increment(max(0,t-C-c),k,d) for t,_,_,_ in records)
        assert c*exact >= c*base+bonus
        rhs = sum((c*increment(u-1,k,d)+increment(max(0,u-C-c),k,d)) * qs[u+c]
                  for u in range(1,len(qs)-c))
        assert c*base+bonus >= rhs
        counts['weighted_inequality'] += 1
    counts['chains'] += 1
    counts['descents'] += len(chain)


def random_graph(c,d,nparts):
    H = nx.Graph()
    owner = {}
    blocks=[]
    for T in range(nparts):
        size = rng.randint(1, max(5, 2*(d+1)**2+5))
        vs = list(range(len(owner),len(owner)+size))
        owner.update({v:T for v in vs}); blocks.append(vs)
        H.add_nodes_from(vs); H.add_edges_from(combinations(vs,2))
        missing=Counter(); pairs=list(combinations(vs,2)); rng.shuffle(pairs)
        for x,y in pairs:
            if missing[x]<d and missing[y]<d and rng.random()<0.5:
                H.remove_edge(x,y); missing[x]+=1; missing[y]+=1
    deg=Counter()
    # Sparse tree-like block adjacency plus random long edges.
    for T in range(1,nparts):
        U=rng.randrange(T)
        pp=[(x,y) for x in blocks[T] for y in blocks[U] if deg[x]<c and deg[y]<c]
        if pp:
            x,y=rng.choice(pp); H.add_edge(x,y); deg[x]+=1; deg[y]+=1
    for _ in range(2*nparts):
        T,U=rng.sample(range(nparts),2)
        pp=[(x,y) for x in blocks[T] for y in blocks[U]
            if deg[x]<c and deg[y]<c and not H.has_edge(x,y)]
        if pp:
            x,y=rng.choice(pp); H.add_edge(x,y); deg[x]+=1; deg[y]+=1
    H=H.subgraph(max(nx.connected_components(H),key=len)).copy()
    return H,owner


def candidate_roots(H):
    roots=[(v,) for v in H]+list(H.edges())
    return rng.sample(roots,min(20,len(roots)))


def check_local(H,owner,c,d):
    ls=live(H,owner,d); blocks=parts(H,owner)
    for R in ls:
        vs=blocks[R]
        if len(vs)<=2*(d+1)**2:
            continue
        ports={}
        for v in sorted(vs):
            for w in H[v]:
                W=owner[w]
                if W!=R and W in ls:
                    ports.setdefault(W,v)
        load=Counter(ports.values())
        x=max(vs,key=lambda v:load[v])
        missing=vs-set(H[x])-{x}
        bad={x}|missing
        for z in missing:
            bad |= vs-set(H[z])
        assert len(bad)<=(d+1)**2
        y=max(vs-bad,key=lambda v:load[v])
        assert H.has_edge(x,y)
        assert all(v in (x,y) or H.has_edge(v,x) or H.has_edge(v,y) for v in vs)
        assert len(vs)*(load[x]+load[y])>=2*len(ports)
        dist=distances(H,(x,y))
        reached={owner[v] for v in H if dist[v]<=3}
        j=max(dict(H.degree()).values())
        assert len(reached)<=1+2*(c+j*c+c*c+2*j*c*c+c**3)
        for h in range(3,max(dist.values())+1):
            for z in nx.connected_components(H.subgraph([v for v in H if dist[v]==h])):
                child=H.subgraph(z); cl=live(child,owner,d)
                assert R not in cl
                covered={W for W,v in ports.items() if v in (x,y)}
                assert not cl & covered
                if h>=4:
                    assert not cl & set(ports)
                else:
                    nonentry={T for T in cl if min(dist[v] for v in blocks[T])==2}
                    assert len(nonentry)<=len(ports)+2*c*c
        counts['dominating_pairs']+=1
    for roots in candidate_roots(H):
        dist=distances(H,roots)
        for h in range(3,max(dist.values())+1):
            for z in nx.connected_components(H.subgraph([v for v in H if dist[v]==h])):
                events(H,H.subgraph(z),owner,d,dist,h)
                counts['sphere_components']+=1
        counts['roots']+=1
    chain=[]; parent=H
    for _ in range(6):
        choices=[]
        for roots in candidate_roots(parent):
            dist=distances(parent,roots)
            for h in range(3,max(dist.values())+1):
                for z in nx.connected_components(parent.subgraph([v for v in parent if dist[v]==h])):
                    if live(parent.subgraph(z),owner,d):
                        choices.append((roots,h,set(z)))
        if not choices: break
        pick=rng.choice(choices); chain.append(pick); parent=parent.subgraph(pick[2]).copy()
    check_chain(H,chain,owner,c,d)


def fixtures():
    # W=0,1,2 with missing 0--1; T=3..7; root0=8, private path 8--9--10--11.
    # T retains 4..7, W retains 1 at the first descent.  Root 11 then uses
    # the same W again via w=1 and p=4, leaving T={5,6,7}.
    H=nx.Graph(); H.add_edges_from([(0,2),(1,2),(0,3),(1,4),(8,0),(8,9),(9,10),(10,11),(11,1)])
    H.add_edges_from(combinations(range(3,8),2))
    owner={0:0,1:0,2:0,**{v:1 for v in range(3,8)},8:2,9:3,10:4,11:5}
    check_chain(H,[((8,),3,{1,4,5,6,7,11}),((11,),3,{5,6,7})],owner,2,1)
    # A single w pays two distinct events at its deletion step (c=2).
    H=nx.Graph(); H.add_edges_from([(0,1),(1,2),(1,5),(3,6)])
    H.add_edges_from(combinations(range(2,5),2)); H.add_edges_from(combinations(range(5,8),2))
    owner={0:0,1:0,**{v:1 for v in range(2,5)},**{v:2 for v in range(5,8)}}
    check_chain(H,[((0,),3,{3,4,6,7})],owner,2,0)


if __name__=='__main__':
    fixtures()
    for c in range(1,5):
        for d in range(4):
            for _ in range(24):
                H,owner=random_graph(c,d,rng.randint(3,8))
                check_local(H,owner,c,d)
    assert counts['max_pair_multiplicity']>=2 and counts['max_witness_fanout']>=2
    print('PASS',dict(sorted(counts.items())))
