"""Horizontal-shield/protected-sink certificates for fixed BFS cotree rounding."""
import collections
import itertools
import random
import networkx as nx

def bfs_data(G, r, b, T, D):
    h = D[r]
    H = nx.Graph()
    H.add_edges_from(set(tuple(sorted(e)) for e in G.edges) -
                     set(tuple(sorted((v, p))) for v, p in T.items()))
    gates = {r, b}
    free = []
    for C0 in nx.connected_components(H):
        C = set(C0)
        if not (C & gates) and H.subgraph(C).number_of_edges() == len(C)-1:
            free.append(C)
    sinks = {v for v in G if all(h[w] < h[v] for w in G[v])}
    horizontal = {v for v in G if any(h[w] == h[v] for w in G[v])}
    return h, H, gates, free, sinks, horizontal

def choose(G, r, b, T, D, old=False):
    """Exact local-constraint CSP; None is failure of certificate, not DRS."""
    h, H, gates, free, sinks, horizontal = bfs_data(G, r, b, T, D)
    plain = set(G) if old else set(G) - horizontal
    fixed_unmarked = set(G) - set(H) - gates
    conflict, forbidden = set(), set()
    for z in G:
        parents = [v for v in G[z] if h[v] < h[z] and v in plain]
        for v, w in itertools.combinations(parents, 2):
            conflict.add(frozenset((v, w)))
            if v in fixed_unmarked:
                forbidden.add(w)
            if w in fixed_unmarked:
                forbidden.add(v)
    domains = []
    for C in free:
        A = C - sinks
        if not old:
            A |= {z for z in C & sinks if T[z] in H or T[z] in gates}
        domains.append(A - forbidden)
    typ = {v: frozenset(G[v]) for v in sinks}

    def compatible(v, w):
        if frozenset((v, w)) in conflict:
            return False
        if old:
            return True
        if v in sinks and T[v] == w and w not in horizontal:
            return False
        if w in sinks and T[w] == v and v not in horizontal:
            return False
        return not (v in sinks and w in sinks and typ[v] == typ[w])

    def solve(A, chosen):
        if not A:
            return chosen
        i = min(range(len(A)), key=lambda k: len(A[k]))
        for v in sorted(A[i]):
            next_A = [{w for w in B if compatible(v, w)}
                      for j, B in enumerate(A) if i != j]
            if all(next_A):
                answer = solve(next_A, chosen + [v])
                if answer is not None:
                    return answer
        return None

    holes = solve(domains, [])
    if holes is None:
        return None
    M = gates | (set(H) - set(holes))
    return M, holes

def actual_pairs(G, h, M, D):
    groups = collections.defaultdict(list)
    for x in G:
        groups[tuple(D[s][x] - h[x] for s in sorted(M))].append(x)
    return {frozenset((x, y)) for V in groups.values()
            for x, y in itertools.combinations(V, 2)}

def exact_residual(G, r, T, D, M, H, sinks, horizontal):
    """Returns None if hypotheses fail; else the theorem's exact pair list."""
    h = D[r]
    assert r in M
    if any(len(set(C)-M) > 1 for C in nx.connected_components(H)):
        return None
    if any(sum(h[w] < h[z] and w not in M and w not in horizontal
               for w in G[z]) > 1 for z in G):
        return None
    support = M | horizontal
    for v in sorted(G, key=lambda x: -h[x]):
        if any(h[w] > h[v] and w in support for w in G[v]):
            support.add(v)
    if any(T[z] not in support for z in sinks-M):
        return None
    assert set(G)-support <= sinks-M
    predicted = set()
    for z, w in itertools.combinations(sinks-M, 2):
        if set(G[z]) == set(G[w]):
            predicted.add(frozenset((z,w)))
    for z in sinks-M:
        Q = set(G[z]) & M
        if len(Q) == 1:
            q = next(iter(Q)); p = T[z]
            assert set(G[z]) == {p,q} and p not in M
            if all(D[p][s] >= D[q][s] for s in M):
                predicted.add(frozenset((z,q)))
    return predicted

def check_instance(G, r, b, T, D, counts, rng=None):
    h, H, gates, free, sinks, horizontal = bfs_data(G, r, b, T, D)
    counts['instances'] += 1
    old = choose(G,r,b,T,D,old=True)
    ans = choose(G,r,b,T,D)
    if old is not None:
        counts['old_parent_cover'] += 1
        assert ans is not None
    if ans is not None:
        M, holes = ans
        assert len(M) <= G.number_of_edges()-len(G)+1+2
        assert exact_residual(G,r,T,D,M,H,sinks,horizontal) == set()
        assert not actual_pairs(G,h,M,D)
        counts['shield_protected'] += 1
        counts['new_only'] += old is None
        counts['sink_hole'] += bool(sinks & set(holes))
        counts['horizontal_lower_hole'] += any(v in horizontal and
             any(h[w] > h[v] for w in H[v]) for v in holes)
        counts['horizontal_parent_sink_hole'] += any(z in sinks and T[z] not in M
                                                    for z in holes)
    # Test the exact residual theorem on arbitrary omissions, not just
    # the simple sufficient construction. Exhaust atlas; sample larger.
    Cs = [sorted(set(C)-gates) for C in nx.connected_components(H)]
    choices = [[None]+C for C in Cs]
    if rng is None:
        selections = itertools.product(*choices)
    else:
        selections = (tuple(rng.choice(C) for C in choices) for _ in range(5))
    for holes in selections:
        M = gates | (set(H)-set(holes))
        pred = exact_residual(G,r,T,D,M,H,sinks,horizontal)
        if pred is not None:
            act = actual_pairs(G,h,M,D)
            assert pred == act, (list(G.edges),r,b,T,M,pred,act)
            counts['exact_residual_checks'] += 1
            counts['nonempty_residual'] += bool(act)
            counts['unequal_residual_pairs'] += sum(len({h[x] for x in P})==2 for P in act)
            counts['equal_residual_pairs'] += sum(len({h[x] for x in P})==1 for P in act)

def explicit_examples():
    G=nx.Graph();r=0;T={}
    for j in range(4):
        path=[r,1+3*j,2+3*j,3+3*j]
        for p,v in zip(path,path[1:]):G.add_edge(p,v);T[v]=p
    q,w,p,t=3,6,9,12;z,s=13,14;b=1
    G.add_edges_from([(q,w),(q,z),(p,z),(w,s),(t,s),(4,2)])
    T[z]=p;T[s]=t
    D=dict(nx.all_pairs_shortest_path_length(G))
    assert nx.is_biconnected(G)
    assert all(D[r][v]==D[r][u]+1 for v,u in T.items())
    assert not choose(G,r,b,T,D,old=True)
    ans=choose(G,r,b,T,D);assert ans is not None
    assert not actual_pairs(G,D[r],ans[0],D)
    assert any(sum(D[r][w]<D[r][v] for w in G[v])>=2 and
               any(D[r][w]>D[r][v] for w in G[v]) for v in G)
    print('HORIZONTAL NONTERMINAL STRICT EXAMPLE',sorted(G.edges),T,ans,flush=True)
    G=nx.Graph([(0,1),(0,3),(0,5),(1,2),(2,3),(3,4),(4,5)])
    r,b=0,1;T={1:0,2:1,3:0,4:3,5:0};D=dict(nx.all_pairs_shortest_path_length(G))
    assert choose(G,r,b,T,D,old=True) is None
    M,holes=choose(G,r,b,T,D);assert not actual_pairs(G,D[r],M,D)
    print('PROTECTED SINK STRICT EXAMPLE',holes,sorted(M),flush=True)
    G=nx.complete_bipartite_graph(2,3);r=2;T={0:2,1:2,3:0,4:1};D=dict(nx.all_pairs_shortest_path_length(G))
    _,H,_,_,sinks,horizontal=bfs_data(G,r,1,T,D)
    M={r,1,4};P=exact_residual(G,r,T,D,M,H,sinks,horizontal)
    assert P=={frozenset((3,1))} and P==actual_pairs(G,D[r],M,D)
    M={r,0,1};P=exact_residual(G,r,T,D,M,H,sinks,horizontal)
    assert P=={frozenset((3,4))} and P==actual_pairs(G,D[r],M,D)
    print('BOTH EXACT RESIDUAL TYPES NONVACUOUS',flush=True)

def atlas():
    counts=collections.Counter()
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_biconnected(G):continue
        D=dict(nx.all_pairs_shortest_path_length(G))
        for r in G:
            h=D[r];vs=[v for v in G if v!=r]
            for ps in itertools.product(*[[w for w in G[v] if h[w]==h[v]-1] for v in vs]):
                T=dict(zip(vs,ps))
                for b in vs:check_instance(G,r,b,T,D,counts)
    assert counts['instances']==118009
    print('ATLAS PASS',dict(counts),flush=True)

def seeded(attempts=8000):
    rng=random.Random(571233);counts=collections.Counter()
    for i in range(attempts):
        n=rng.randrange(8,25);G=nx.Graph();G.add_nodes_from(range(n))
        if i%2:
            a=rng.randrange(2,n-1);p=rng.uniform(.15,.55)
            G.add_edges_from((u,v) for u in range(a) for v in range(a,n) if rng.random()<p)
        else:
            cyc=rng.randrange(3,n+1);G.add_edges_from((u,(u+1)%cyc) for u in range(cyc));j=cyc
            while j<n:
                u,v=rng.sample(range(j),2);m=rng.randrange(1,min(4,n-j)+1)
                path=[u,*range(j,j+m),v];G.add_edges_from(zip(path,path[1:]));j+=m
            for _ in range(rng.randrange(8)):G.add_edge(*rng.sample(range(n),2))
        if not nx.is_biconnected(G):continue
        D=dict(nx.all_pairs_shortest_path_length(G));r,b=rng.sample(list(G),2);h=D[r]
        T={v:rng.choice([w for w in G[v] if h[w]==h[v]-1]) for v in G if v!=r}
        check_instance(G,r,b,T,D,counts,rng)
    print('SEEDED PASS',dict(counts),flush=True)

if __name__=='__main__':
    explicit_examples();atlas();seeded()
