"""Exact local transports and diagnostic witnesses for forest-link forcing.
NetworkX 3.x. Deterministic seed; no computational premise in the theorem.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
from math import lcm
from random import Random
import networkx as nx


class Transport:
    def __init__(self, G):
        self.G = G
        self.N = {v: tuple(G[v]) for v in G}
        self.cache = {}

    def coupling(self, x, y):
        """Integer maximum adjacency flow, then exact residual full coupling."""
        key = (x, y)
        if key in self.cache:
            return self.cache[key]
        X, Y = self.N[x], self.N[y]
        D, d = len(X), len(Y)
        Q = lcm(D, d)
        a, b = Q // D, Q // d
        network = nx.DiGraph()
        for u in X:
            network.add_edge('source', (0, u), capacity=a)
        for v in Y:
            network.add_edge((1, v), 'sink', capacity=b)
        for u in X:
            for v in self.G[u]:
                if v in self.G[y]:
                    network.add_edge((0, u), (1, v), capacity=Q)
        val, flow = nx.maximum_flow(network, 'source', 'sink')
        rows = {u: defaultdict(int) for u in X}
        cols = dict.fromkeys(Y, b)
        for u in X:
            for node, z in flow[(0, u)].items():
                if z:
                    v = node[1]
                    rows[u][v] += z
                    cols[v] -= z
        # Any completion of the unused row/column capacities works.
        for u in X:
            need = a - sum(rows[u].values())
            for v in Y:
                z = min(need, cols[v])
                if z:
                    rows[u][v] += z
                    cols[v] -= z
                    need -= z
                if not need:
                    break
            assert not need
        assert not any(cols.values())
        assert all(sum(row.values()) == a for row in rows.values())
        assert all(sum(rows[u].get(v, 0) for u in X) == b for v in Y)
        fail = sum(z for u, row in rows.items() for v, z in row.items() if not self.G.has_edge(u, v))
        assert fail == Q - val
        reverse = {v: defaultdict(int) for v in Y}
        for u, row in rows.items():
            for v, z in row.items():
                reverse[v][u] = z
        self.cache[key] = (rows, a, Fraction(fail, Q))
        self.cache[(y, x)] = (reverse, b, Fraction(fail, Q))
        return self.cache[key]

    def sample(self, x, y, u, rng):
        if not self.G.has_edge(x, y):
            return rng.choice(self.N[y])
        rows, mass, _ = self.coupling(x, y)
        j = rng.randrange(mass)
        for v, w in rows[u].items():
            if j < w:
                return v
            j -= w
        raise AssertionError('row sampling failed')


def exact_curvature(G, x, y):
    """Exact LLY at an edge, from alpha=9/10, using integer min-cost flow.

    Extreme Lipschitz potentials with f(y)=0 are integral (difference
    constraints). On {x,y} union their neighborhoods, their values lie
    in [-2,2]. At alpha=9/10 an extreme with f(x)=1 strictly beats
    any extreme with f(x)<=0, since 9>8. Thus this alpha is already in
    the linear regime up to 1, so kappa=10(1-W_1).
    """
    D, d = G.degree(x), G.degree(y)
    Q = lcm(D, d)
    X = dict.fromkeys(G[x], Q // D)
    Y = dict.fromkeys(G[y], Q // d)
    X[x] = 9 * Q
    Y[y] = 9 * Q
    net = nx.DiGraph()
    for u, c in X.items():
        net.add_node((0, u), demand=-c)
    for v, c in Y.items():
        net.add_node((1, v), demand=c)
    for u in X:
        dist = nx.single_source_shortest_path_length(G, u, cutoff=3)
        for v in Y:
            net.add_edge((0, u), (1, v), capacity=10*Q, weight=dist[v])
    cost, _ = nx.network_simplex(net)
    return Fraction(10*Q-cost, Q)


def rooted_edges(L):
    roots, edges = [], []
    for component in nx.connected_components(L):
        r = min(component)
        roots.append(r)
        edges.extend(nx.bfs_edges(L, r))
    return roots, edges


def construct(G, L, transport, rng, anchor=None):
    roots, edges = rooted_edges(L)
    A = rng.choice(tuple(G)) if anchor is None else anchor
    B = {r: rng.choice(transport.N[A]) for r in roots}
    T = {}
    for i, j in edges:
        B[j] = rng.choice(transport.N[A])
        T[i, j] = transport.sample(A, B[i], B[j], rng)
    # Failed first layers can be abandoned computationally. The proof
    # retains them when proving the unconditional second-layer marginals.
    layer = [A, *B.values(), *T.values()]
    if len(set(layer)) < len(layer) or not all(G.has_edge(T[i,j], B[j]) for i,j in edges):
        return None
    P = {r: rng.choice(transport.N[B[r]]) for r in roots}
    C = {}
    for i, j in edges:
        C[i,j] = transport.sample(B[i], T[i,j], P[i], rng)
        P[j] = transport.sample(T[i,j], B[j], C[i,j], rng)
    labels = [*layer, *P.values(), *C.values()]
    required = [(A,B[i]) for i in L] + [(B[i],P[i]) for i in L]
    for i,j in edges:
        required.extend([(B[i],T[i,j]),(T[i,j],B[j]),(P[i],C[i,j]),(C[i,j],P[j]),(T[i,j],C[i,j])])
    if len(set(labels)) != len(labels) or not all(G.has_edge(u,v) for u,v in required):
        return None
    assert len(labels) == 1+2*L.number_of_nodes()+2*L.number_of_edges()
    assert len(required) == 2*L.number_of_nodes()+5*L.number_of_edges()
    return A,B,P,T,C


def homology(q):
    reps = [(a,b) for a in range(q) for b in range(q) if (a,b)!=(0,0) and (a,b)<((-a)%q,(-b)%q)]
    G=nx.Graph()
    for side in (0,1):
        G.add_nodes_from((side,a,b) for a,b in reps)
    for a,b in reps:
        for c,d in reps:
            if (a*c+b*d)%q in (1,q-1):
                G.add_edge((0,a,b),(1,c,d))
    assert all(G.degree(v)==q for v in G)
    return G


def clique_blowup(G,k):
    H=nx.Graph()
    for v in G:
        H.add_edges_from(((v,i),(v,j)) for i,j in combinations(range(k),2))
    for v,w in G.edges():
        H.add_edges_from(((v,i),(w,j)) for i in range(k) for j in range(k))
    return H


def main():
    count=0; graphs=0; nonneg=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        graphs+=1; trans=Transport(G)
        for x,y in G.edges():
            kappa=exact_curvature(G,x,y)
            if kappa>=0:
                nonneg+=1
                c=len(set(G[x])&set(G[y])); D=max(G.degree(x),G.degree(y))
                assert trans.coupling(x,y)[2]<=Fraction(1+2*c,D)
            count+=1
    print('atlas connected graphs',graphs,'edge checks',count,'nonnegative',nonneg,'PASS',flush=True)
    rng=Random(55041206)
    examples=[('Q8',nx.hypercube_graph(8)),('homology17',homology(17)),('homology23',homology(23)),
              ('irregular K18,25',nx.complete_bipartite_graph(18,25)),
              ('irregular K9,13,17',nx.complete_multipartite_graph(9,13,17)),
              ('homology11 clique blowup',clique_blowup(homology(11),2))]
    forests=[('P4',nx.path_graph(4)),('star5',nx.star_graph(4)),('binary7',nx.balanced_tree(2,2)),
             ('twoP3',nx.disjoint_union(nx.path_graph(3),nx.path_graph(3)))]
    for name,G in examples:
        T=Transport(G); x,y=next(iter(G.edges()))
        kappa=exact_curvature(G,x,y)
        assert kappa>=0
        results=[]
        for label,L in forests:
            witnesses=0
            for i in range(100):
                if construct(G,L,T,rng) is not None:
                    witnesses+=1
            results.append((label,witnesses))
        print(name,'vertices',len(G),'degree range',min(dict(G.degree()).values()),max(dict(G.degree()).values()),'representative kappa',kappa,'witnesses/100',results,flush=True)

if __name__=='__main__':main()
