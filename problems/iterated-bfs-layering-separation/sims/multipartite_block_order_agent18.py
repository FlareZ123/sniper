"""Finite diagnostics of the local block geometry and lifetime charges.

These tests do not test large exact BFS rank; the rank/order theorem is analytic.
Requires Python 3 and NetworkX 3.6.1. All random choices are reproducible.
"""
from collections import Counter, defaultdict
import random
import networkx as nx

RNG = random.Random(2026120718)
STATS = Counter()


def live(G, blocks, parts):
    seen = defaultdict(set)
    for x in G:
        seen[blocks[x]].add(parts[x])
    return {b for b, p in seen.items() if len(p) >= 2}


def block_vertices(G, blocks):
    B = defaultdict(list)
    for x in G:
        B[blocks[x]].append(x)
    return B


def quotient(G, blocks, parts):
    Q = nx.Graph()
    Q.add_nodes_from(live(G, blocks, parts))
    Q.add_edges_from((blocks[x], blocks[y]) for x, y in G.edges
                     if blocks[x] != blocks[y] and blocks[x] in Q and blocks[y] in Q)
    return Q


def distances(G, roots):
    return nx.multi_source_dijkstra_path_length(G, roots, weight=None)


def ext_degree(G, x, blocks):
    return sum(blocks[y] != blocks[x] for y in G[x])


def build(c, mode):
    """Connected multipartite blocks with arbitrary bounded cross edges."""
    G = nx.Graph()
    blocks, parts = {}, {}
    groups = []
    nb = RNG.randint(4, 15)
    for b in range(nb):
        n = RNG.randint(3, 10)
        nclass = (n if mode == 'clique' else 2 if mode == 'bipartite'
                  else RNG.randint(2, min(n, 5)))
        p = list(range(nclass)) + [RNG.randrange(nclass) for _ in range(n-nclass)]
        RNG.shuffle(p)
        group = []
        for part in p:
            x = len(G)
            G.add_node(x)
            blocks[x], parts[x] = b, part
            group.append(x)
        G.add_edges_from((x, y) for i, x in enumerate(group) for y in group[i+1:]
                         if parts[x] != parts[y])
        groups.append(group)
    cap = {x:c for x in G}
    # Path of blocks gives meaningful far spheres; extra cross edges may overlap.
    for b in range(nb-1):
        x = RNG.choice([x for x in groups[b] if cap[x]])
        y = RNG.choice([y for y in groups[b+1] if cap[y]])
        G.add_edge(x,y); cap[x]-=1; cap[y]-=1
    for _ in range(RNG.randint(0, nb * c * 2)):
        b, d = RNG.sample(range(nb), 2)
        X = [x for x in groups[b] if cap[x]]
        Y = [y for y in groups[d] if cap[y]]
        if X and Y:
            x, y = RNG.choice(X), RNG.choice(Y)
            if not G.has_edge(x,y):
                G.add_edge(x,y); cap[x]-=1; cap[y]-=1
    assert nx.is_connected(G)
    assert max(ext_degree(G, x, blocks) for x in G) <= c
    return G, blocks, parts


def check_local(G, blocks, parts, c):
    j = max(dict(G.degree()).values())
    B = block_vertices(G, blocks)
    Q = quotient(G, blocks, parts)
    for b in Q:
        assert len(B[b]) <= 2*j
        assert Q.degree(b) <= 2*c*j
    for x in G:
        d = distances(G, [x])
        assert sum(t<=2 for t in d.values()) <= 2*j+1+c+2*c*j
        STATS['vertex_radius_two'] += 1
    for R in Q:
        loads = Counter()
        assign = {}
        for T in Q[R]:
            witnesses = [x for x in B[R] if any(blocks[y]==T for y in G[x])]
            x = RNG.choice(witnesses)
            loads[x] += 1
            assign[T] = x
        x = max(B[R], key=lambda z:loads[z])
        y = max((z for z in B[R] if parts[z] != parts[x]),key=lambda z:loads[z])
        assert G.has_edge(x,y)
        D = Q.degree(R)
        assert j*(loads[x]+loads[y]) >= D
        STATS['pair_coverage'] += 1
        pairs = [(x,y)]
        edges = [(p,q) for p in B[R] for q in G[p] if blocks[q]==R and p<q]
        if edges:
            pairs.append(RNG.choice(edges))
        for x,y in pairs:
            d = distances(G,[x,y])
            assert all(d[z]<=1 for z in B[R])
            touched = {blocks[z] for z in G if d[z]<=3}
            assert len(touched) <= 1+2*c*j+2*c*c+4*j*c*c+2*c**3
            STATS['root_pair_radius_three'] += 1
            covered = {T for T,p in assign.items() if p in (x,y)}
            for h in range(3,max(d.values())+1):
                S = {z for z in G if d[z]==h}
                for C in nx.connected_components(G.subgraph(S)):
                    if len(C)<2:
                        continue
                    H = G.subgraph(C)
                    qlive = live(H,blocks,parts)
                    assert R not in qlive
                    assert not (covered & qlive)
                    assert len(Q)-len(qlive) >= 1+len(covered)
                    if h>=4:
                        assert not (set(Q[R]) & qlive)
                        STATS['far_all_neighbors'] += 1
                    else:
                        nonentry = [T for T in qlive if min(d[z] for z in B[T])==2]
                        assert len(nonentry) <= D+2*c*c
                        STATS['radius_three_nonentry'] += 1
                    for T in qlive:
                        ht = min(d[z] for z in B[T])
                        assert ht in (h,h-1)
                        if ht==h:
                            for z in C:
                                if blocks[z]==T:
                                    assert any(d[w]==h-1 and blocks[w]!=T for w in G[z])
                                    STATS['entry_predecessor'] += 1
                        else:
                            p = next(z for z in B[T] if d[z]==h-1)
                            w = next(z for z in G[p] if d[z]==h-2)
                            W = blocks[w]
                            assert W!=T and G.degree(w)>=2 and W not in qlive
                            STATS['nonentry_block_death'] += 1
                    STATS['sphere_components'] += 1


def check_chain(G, blocks, parts, c):
    """Arbitrary actual metric-sphere components, not assumed exact-rank graphs."""
    chain = [G]
    stepdata=[]
    for _ in range(12):
        H=chain[-1]
        opts=[]
        edges=list(H.edges)
        for __ in range(12):
            roots=([RNG.choice(list(H))] if not edges or RNG.random()<0.5
                   else list(RNG.choice(edges)))
            d=distances(H,roots)
            for h in range(3,max(d.values())+1):
                S={z for z in H if d[z]==h}
                for C in nx.connected_components(H.subgraph(S)):
                    if len(C)>=2 and live(H.subgraph(C),blocks,parts):
                        opts.append((roots,h,d,C))
        if not opts:
            break
        roots,h,d,C=RNG.choice(opts)
        child=H.subgraph(C).copy()
        assert all(H.degree(z)>=child.degree(z)+1 for z in child)
        stepdata.append((roots,h,d))
        chain.append(child)
    n=len(chain)-1
    initial=live(chain[0],blocks,parts)
    final=live(chain[-1],blocks,parts)
    entries=Counter()
    for i, (_,h,d) in enumerate(stepdata):
        B=block_vertices(chain[i],blocks)
        for T in live(chain[i+1],blocks,parts):
            if min(d[z] for z in B[T])==h:
                entries[T]+=1
    assert sum(entries.values()) <= c*len(initial)
    assert all(v<=c for v in entries.values())
    for T in final:
        witnesses=Counter()
        kept=[]
        entry=0
        for i,(_,h,d) in enumerate(stepdata):
            H=chain[i]
            B=block_vertices(H,blocks)
            ht=min(d[z] for z in B[T])
            if ht==h:
                entry+=1
            else:
                assert ht==h-1
                p=next(z for z in B[T] if d[z]==h-1)
                w=next(z for z in H[p] if d[z]==h-2)
                W=blocks[w]
                witnesses[W]+=1
                if i>=c-1:
                    assert W in initial
                    kept.append(W)
                assert W not in live(chain[i+1],blocks,parts)
        assert entry<=c
        assert all(v<=c for v in witnesses.values())
        assert c*len(set(kept))>=n-2*c+1
        STATS['lookahead_blocks']+=1
    B0=block_vertices(G,blocks)
    for T in initial:
        lifetime=max(i for i,H in enumerate(chain) if T in live(H,blocks,parts))
        assert len(B0[T])>=max(0,lifetime-c+1)
        if len({parts[z] for z in B0[T]})==2:
            assert min(Counter(parts[z] for z in B0[T]).values())>=max(0,lifetime-c+1)
        STATS['block_lifetimes']+=1
    STATS['chains']+=1
    STATS['chain_steps']+=n
    STATS['longest_chain']=max(STATS['longest_chain'],n)


def main():
    for i in range(600):
        c=1+i%4
        mode=('clique','bipartite','multipartite')[i%3]
        G,B,P=build(c,mode)
        check_local(G,B,P,c)
        check_chain(G,B,P,c)
        STATS['graphs']+=1
    print(dict(STATS))

if __name__=='__main__':
    main()
