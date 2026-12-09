"""Independent exact diagnostics for Agent 5's capped-tube and path-product theorems.
Requires Python 3 and NetworkX.  All-order proof is in the manuscript.
"""
from collections import deque
from math import prod
import random
import networkx as nx


def edge(u, v):
    return frozenset((u, v))


def path_count(n):
    a, b = 1, 2
    for _ in range(n):
        a, b = b, a+b
    return a


def capped_tube(t):
    """t decagonal layers, two pentagonal caps. Return core and six marked edges."""
    assert t >= 1
    K = nx.Graph()
    r = lambda j, i: (j, i % 10)
    for j in range(t):
        for i in range(10):
            K.add_edge(r(j, i), r(j, i+1))
    for j in range(t-1):
        for i in range(j % 2, 10, 2):
            K.add_edge(r(j, i), r(j+1, i))
    marked = set()
    # The inward spokes of the lower cap use odd columns; the upper cap
    # uses columns complementary to its incoming inter-layer edges.
    for cap, layer, parity in [(-1, 0, 1), (t, t-1, (t-1) % 2)]:
        c = lambda i: (cap, i % 5)
        for i in range(5):
            K.add_edge(c(i), c(i+1))
            K.add_edge(c(i), r(layer, 2*i+parity))
        marked |= {edge(c(0), c(1)), edge(c(2), r(layer, 4+parity)),
                   edge(c(4), r(layer, 8+parity))}
    assert len(K) == 10*t+10 and all(d == 3 for _, d in K.degree())
    assert len(marked) == 6 and len(set().union(*marked)) == 12
    return K, marked


def expand(K, lengths):
    """Replace each edge by a path; mark one endpoint half-edge per core vertex U."""
    H = nx.Graph()
    H.add_nodes_from(K)
    paths, incident = [], {v: [] for v in K}
    for j, (u, v) in enumerate(K.edges()):
        ell = lengths[edge(u, v)]
        assert ell >= 2
        p = [u] + [('internal', j, i) for i in range(1, ell)] + [v]
        H.add_edges_from(zip(p, p[1:]))
        incident[u].append(edge(p[0], p[1]))
        incident[v].append(edge(p[-2], p[-1]))
        paths.append(p)
    U = {es[0] for es in incident.values()}
    M = {edge(u, v) for u, v in H.edges()} - U
    return H, M, U, paths


def girth(H):
    best = len(H)+1
    for root in H:
        dist, par, q = {root: 0}, {root: None}, deque([root])
        while q:
            u = q.popleft()
            if 2*dist[u]+1 >= best:
                continue
            for v in H[u]:
                if v not in dist:
                    dist[v], par[v] = dist[u]+1, u
                    q.append(v)
                elif par[u] != v:
                    best = min(best, dist[u]+dist[v]+1)
    return best


def faces(embedding):
    seen = set()
    result = []
    for u in embedding:
        for v in embedding[u]:
            if (u, v) not in seen:
                result.append(embedding.traverse_face(u, v, seen))
    return result


def force_and_count(H, M, U, core, paths):
    # Direct tight-constraint unit propagation, independent of the claimed
    # chosen core assignment.  No optimizer or minimum-set count is assumed.
    md = {v: sum(edge(v, w) in M for w in H[v]) for v in H}
    assert max(md.values()) <= 2
    bits = {v: 0 for v in H if md[v] < 2}
    q = deque(bits)
    while q:
        v = q.popleft()
        for w in H[v]:
            e = edge(v, w)
            if e in M and bits[v] == 1:
                b = 0
            elif e in U and bits[v] == 0:
                b = 1
            else:
                continue
            if w in bits:
                assert bits[w] == b
            else:
                bits[w] = b
                q.append(w)
    assert all(bits.get(v) == 1 for v in core)
    free = set(H) - set(bits)
    expected = {v for p in paths for v in p[2:-2]}
    assert free == expected
    assert all(bits.get(v) == 0 for v in H if v not in core and v not in free)
    # Every remaining edge constraint is an M-edge within a free path;
    # all other constraints are satisfied for the all-free-zero witness.
    x = {v: bits.get(v, 0) for v in H}
    assert all(not x[v] or md[v] == 2 for v in H)
    assert all(sum(x[v] for v in e) <= 1 for e in M)
    assert all(sum(x[v] for v in e) >= 1 for e in U)
    assert all(e <= set(bits) for e in U)
    assert all(not (e & free) or not any(bits.get(v) == 1 for v in e) for e in M)
    F = H.subgraph(free)
    count = 1
    for comp in nx.connected_components(F):
        P = F.subgraph(comp)
        assert nx.is_tree(P) and max(dict(P.degree()).values(), default=0) <= 2
        count *= path_count(len(comp))
    assert count == prod(path_count(max(len(p)-4, 0)) for p in paths)
    return count


def main():
    checks = 0
    for t in (1, 2, 3, 5, 10, 25, 50):
        K, marked = capped_tube(t)
        planar, embedding = nx.check_planarity(K)
        assert planar and nx.is_connected(K) and girth(K) == 5
        fs = faces(embedding)
        assert sorted(map(len, fs)) == [5]*12 + [6]*(5*(t-1))
        for f in fs:
            incidences = sum(edge(f[i], f[(i+1)%len(f)]) in marked for i in range(len(f)))
            assert incidences == (len(f) == 5)
        for ell, g, expected in ((2, 14, 1), (4, 16, 64), (6, 18, 15625)):
            H, M, U, paths = expand(K, {edge(u,v): ell if edge(u,v) in marked else 3
                                          for u,v in K.edges()})
            assert nx.is_connected(H) and nx.is_bipartite(H)
            assert nx.check_planarity(H)[0] and set(dict(H.degree()).values()) == {2,3}
            assert girth(H) == g
            assert force_and_count(H, M, U, K, paths) == expected
            checks += 1
    # Parity-compatible arbitrary chain lengths >=2; exact product proof
    # is tested under different cubic shapes and color assignments.
    rng = random.Random(20261209)
    cores = [nx.complete_graph(4), nx.cubical_graph(), nx.dodecahedral_graph(),
             nx.circular_ladder_graph(8), nx.heawood_graph()]
    for K in cores:
        for _ in range(20):
            col = {v: rng.randrange(2) for v in K}
            ls = {edge(u,v): 2 + (col[u]^col[v]) + 2*rng.randrange(5) for u,v in K.edges()}
            H, M, U, paths = expand(K, ls)
            assert nx.is_bipartite(H)
            assert force_and_count(H,M,U,K,paths) == prod(path_count(max(l-3,0)) for l in ls.values())
            checks += 1
    # Path product inequalities; exact small face deficits.
    for a in range(60):
        for b in range(60):
            assert path_count(a+b) <= path_count(a)*path_count(b)
            checks += 1
    for d in range(1,30):
        assert path_count(max(16-3*d,0)) >= 2**max(6-d,0)
        checks += 1
    print(f'PASS: {checks} exact checks; 21 capped tubes, 100 varied expansions, '
          '3600 path cuts, 29 face inequalities')


if __name__ == '__main__':
    main()
