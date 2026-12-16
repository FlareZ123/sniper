"""Deterministic rank-r signature packing with final-color sibling constraints.
Independent Agent15 companion to planar-approx-agent75.md.
Run with Python 3 + NetworkX. Atlas tests are diagnostics, not the proof.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb
import random
import networkx as nx


def subsets(xs, limit=None):
    xs = tuple(xs)
    if limit is None:
        limit = len(xs)
    for k in range(min(limit, len(xs)) + 1):
        yield from combinations(xs, k)


def ceilroot(a, k):
    if a <= 1:
        return a
    lo, hi = 1, 2
    while hi ** k < a:
        hi *= 2
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if mid ** k < a:
            lo = mid
        else:
            hi = mid
    return hi


def greedy_degen(F):
    R = F.copy()
    reverse = []
    while R:
        x = min(R, key=lambda v: R.degree(v))
        reverse.append(x)
        R.remove_node(x)
    b = {}
    for x in reversed(reverse):
        avoid = {b[y] for y in F[x] if y in b}
        b[x] = next(j for j in range(len(avoid)+1) if j not in avoid)
    return b


def choose_order(K):
    """Adaptive density bound; no weak coloring order is given to algorithm."""
    a = 1
    while True:
        R = K.copy()
        A = K.copy()
        reverse = []
        D, E0 = 4*a, 8*a*a
        while R:
            x = next((v for v in R if R.degree(v) <= D and A.degree(v) <= E0), None)
            if x is None:
                break
            A.add_edges_from(combinations(list(R[x]), 2))
            reverse.append(x)
            R.remove_node(x)
            A.remove_node(x)
        if not R:
            order = list(reversed(reverse))
            pos = {v: i for i,v in enumerate(order)}
            Kplus = K.copy()
            for x in K:
                Kplus.add_edges_from(combinations([y for y in K[x] if pos[y]<pos[x]], 2))
            D_actual = max((sum(pos[y]<pos[x] for y in K[x]) for x in K), default=0)
            E_actual = max((sum(pos[y]<pos[x] for y in Kplus[x]) for x in K), default=0)
            assert D_actual <= D and E_actual <= E0
            return order, Kplus, D_actual, E_actual
        a *= 2


def pack(V, edges, b, order, Kplus, D, E0, check=False):
    """Color distinct nonempty rainbow hyperedges injectively by sets.
    Instead of a constant refinement palette, enforce Kplus on final colors.
    Loads are indexed solely by rank and sets of already assigned full colors.
    """
    edges = list(set(map(frozenset, edges)))
    rank = max(map(len, edges), default=1)
    degrees = Counter()
    incidence = defaultdict(list)
    for E in edges:
        s = len(E)
        assert len({b[x] for x in E}) == s
        for x in E:
            incidence[x].append(E)
        for A in subsets(E, s-1):
            degrees[(s,frozenset(A))] += 1
    q = max([1] + [ceilroot(d,s-len(A)) for (s,A),d in degrees.items()])
    loads = Counter((len(E),frozenset()) for E in edges)
    colors = {}
    cap = lambda s,k: 1 if k==s else 2*q**(s-k)
    # Could enumerate all available suffixes. The actual greedy implementation
    # searches at most the number of conflicting suffixes plus one.
    L = rank * sum(comb(D,j) for j in range(min(rank-1,D)+1))
    bound = E0 + 2*q*L + 1
    for x in order:
        bad = {colors[y][1] for y in Kplus[x] if y in colors and b[y]==b[x]}
        delta = Counter()
        for E in incidence[x]:
            s = len(E)
            earlier = [colors[y] for y in E if y in colors]
            for J in subsets(earlier):
                delta[(s,frozenset(J))] += 1
        assert len(delta) <= L
        for (s,J), inc in delta.items():
            k=len(J)+1
            assert inc <= q**(s-k)
        z = 0
        while z in bad or any(loads[s,J|{(b[x],z)}]+inc > cap(s,len(J)+1)
                              for (s,J),inc in delta.items()):
            z += 1
            assert z < bound
        colors[x]=(b[x],z)
        for (s,J),inc in delta.items():
            loads[s,J|{colors[x]}] += inc
            assert loads[s,J|{colors[x]}] <= cap(s,len(J)+1)
    assert all(colors[x]!=colors[y] for x,y in Kplus.edges())
    assert len({frozenset(colors[x] for x in E) for E in edges})==len(edges)
    if check:
        exact = Counter()
        for E in edges:
            for J in subsets(colors[x] for x in E):
                exact[len(E),frozenset(J)] += 1
        assert loads==exact
    return colors,q,bound


def color_graph(G, r=9, check=False):
    if not G:
        return {},0,0
    N={x:frozenset([x,*G[x]]) for x in G}
    S={}; patterns={}
    for v in G:
        if len(N[v])<r:
            S[v]=N[v]
        else:
            initial = [v]+[x for x in G[v]][:r-1]
            I = frozenset(initial)
            Sv=set(I)
            for w in G:
                if I <= N[w] and not N[v] <= N[w]:
                    Sv.add(next(iter(N[v]-N[w])))
            S[v]=Sv
            patterns[v]=[I]+[frozenset(set(initial[:-1])|{x}) for x in Sv-I]
    F=nx.Graph(); F.add_nodes_from(G)
    for v in G:
        F.add_edges_from((x,y) for x in S[v] for y in N[v] if x!=y)
    b=greedy_degen(F)
    Q={v:{b[x]:x for x in N[v]} for v in G}
    for v in G:
        assert all(Q[v][b[x]]==x for x in S[v])
    Bpatterns={frozenset(b[x] for x in I) for L in patterns.values() for I in L}
    edges={N[v] for v in G if len(N[v])<r}
    for v in patterns:
        for J in Bpatterns:
            if J <= Q[v].keys():
                edges.add(frozenset(Q[v][j] for j in J))
    K=nx.Graph(); K.add_nodes_from(G)
    for qv in Q.values():
        K.add_edges_from(combinations(qv.values(),2))
    order,Kplus,D,E0=choose_order(K)
    c,q,bound=pack(G,edges,b,order,Kplus,D,E0,check)
    assert all(c[x]!=c[y] for x,y in G.edges())
    signatures={}
    for v in G:
        sig=frozenset(c[x] for x in N[v])
        assert sig not in signatures or signatures[sig]==N[v]
        signatures[sig]=N[v]
    return c,q,bound


def test():
    atlas=[G for G in nx.graph_atlas_g() if len(G) and nx.check_planarity(G)[0]]
    cases=atlas+[nx.path_graph(90),nx.star_graph(90),nx.complete_bipartite_graph(2,90),nx.wheel_graph(90),nx.icosahedral_graph(),nx.grid_2d_graph(12,12),nx.complete_bipartite_graph(4,40),nx.complete_graph(14)]
    maxratio=0
    for G in cases:
        c,q,bound=color_graph(G,check=True)
        maxratio=max(maxratio,len(set(c.values()))/q)
    print(f'{len(atlas)} planar atlas graphs + {len(cases)-len(atlas)} larger/general diagnostic graphs; all capacities and signatures pass; max colors/q={maxratio:.3f}')
    # Independently exercise arbitrary rainbow hypergraph packing, not just
    # neighborhood-derived hyperedges. Co-occurrence may be dense; the order
    # guarantee then still holds with the actual D,E0, but not a constant.
    rng=random.Random(15)
    for trial in range(250):
        V=tuple(range(24)); b={x:x%6 for x in V}
        edges=set()
        for _ in range(50):
            E=tuple(rng.sample(V,rng.randrange(1,6)))
            if len({b[x] for x in E})==len(E): edges.add(frozenset(E))
        K=nx.Graph(); K.add_nodes_from(V)
        for E in edges:K.add_edges_from(combinations(E,2))
        order,Kplus,D,E0=choose_order(K)
        pack(V,edges,b,order,Kplus,D,E0,True)
    print('250 arbitrary rainbow hypergraph diagnostics pass')

if __name__=='__main__':test()
