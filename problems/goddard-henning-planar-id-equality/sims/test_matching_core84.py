"""Finite diagnostics for the analytic A84 results (not a proof of all orders)."""
from itertools import product, combinations
import networkx as nx


def class_choices(F):
    classes = []
    for comp in nx.connected_components(F):
        c = nx.bipartite.color(F.subgraph(comp))
        classes.append(tuple({v for v in comp if c[v] == b} for b in (0, 1)))
    for selected in product(*classes):
        yield set().union(*selected)


def all_transversals_trees(H, F):
    return all(nx.is_tree(H.subgraph(R)) for R in class_choices(F))


def pair_expansion(Q):
    H = nx.Graph()
    F = nx.Graph()
    for v in Q:
        H.add_nodes_from([(v, 0), (v, 1)])
        F.add_edge((v, 0), (v, 1))
    for a, b in Q.edges:
        H.add_edges_from(((a, i), (b, j)) for i, j in product(range(2), repeat=2))
    return H, F


def minimum_id(G):
    return min(map(len, nx.find_cliques(nx.complement(G))))


def expanded(H, F, w):
    G = H.copy()
    for i, (a, b) in enumerate(F.edges):
        for k in range(w[i]):
            v = ('low', i, k)
            G.add_edges_from([(a, v), (b, v)])
    return G


def edge_block_graph(H, pairs):
    Q = nx.Graph()
    Q.add_nodes_from(range(len(pairs)))
    for i, j in combinations(range(len(pairs)), 2):
        k = sum(H.has_edge(a, b) for a, b in product(pairs[i], pairs[j]))
        if k not in (0, 4):
            return None
        if k == 4:
            Q.add_edge(i, j)
    return Q


def small_matching_skeletons():
    counts = []
    for a, b in [(2, 2), (2, 4), (4, 4)]:
        pairs = [(i, i + 1) for i in range(0, a + b, 2)]
        F = nx.Graph(pairs)
        candidates = trees = 0
        for mask in range(1 << (a * b)):
            if mask.bit_count() != 2 * (a + b) - 4:
                continue
            H = nx.Graph()
            H.add_nodes_from(range(a + b))
            H.add_edges_from((i, a + j) for i in range(a) for j in range(b)
                             if mask >> (i*b+j) & 1)
            if min(dict(H.degree()).values()) < 2:
                continue
            M = nx.compose(H, F)
            if not nx.is_connected(M) or not nx.check_planarity(M)[0]:
                continue
            candidates += 1
            if all_transversals_trees(H, F):
                trees += 1
                Q = edge_block_graph(H, pairs)
                assert Q is not None and nx.is_tree(Q)
        counts.append((a, b, candidates, trees))
    return counts


def cut_masses(Q, u):
    A = {v for v, c in nx.bipartite.color(Q).items() if c == 0}
    B = set(Q) - A
    assert sum(u[v] for v in A) == sum(u[v] for v in B)
    masses = []
    for x, y in Q.edges:
        a, b = (x, y) if x in A else (y, x)
        R = Q.copy()
        R.remove_edge(a, b)
        T = nx.node_connected_component(R, a)
        masses.append(sum(u[v] for v in A & T)-sum(u[v] for v in B & T))
    return masses


def weighted_trees():
    balanced = generated = expanded_checks = 0
    for n in range(2, 7):
        for Q in nx.nonisomorphic_trees(n):
            A = {v for v, c in nx.bipartite.color(Q).items() if c == 0}
            B = set(Q) - A
            ids = list(nx.find_cliques(nx.complement(Q)))
            edges = list(Q.edges)
            H, F = pair_expansion(Q)
            assert all_transversals_trees(H, F)
            assert nx.check_planarity(nx.compose(H, F))[0]
            for weights in product(range(3), repeat=len(edges)):
                u = dict.fromkeys(Q, 0)
                for (a, b), w in zip(edges, weights):
                    u[a] += w
                    u[b] += w
                assert cut_masses(Q, u) == list(weights)
                generated += 1
            for uvals in product(range(4), repeat=n):
                u = dict(zip(Q, uvals))
                U = sum(u[v] for v in A)
                if sum(u[v] for v in B) != U:
                    continue
                balanced += 1
                masses = cut_masses(Q, u)
                alpha = max(sum(u[v] for v in I) for I in ids)
                assert (alpha == U) == all(w >= 0 for w in masses)
                if n <= 4 and max(u.values()) <= 1:
                    G = expanded(H, F, [2+u[a[0]] for a, b in F.edges])
                    assert minimum_id(G) == 2*n+2*U-alpha
                    expanded_checks += 1
    return balanced, generated, expanded_checks


def general_skeletons():
    # All core edge masks and all support subgraphs for a,b<=3, and
    # all weight assignments 2 or 3 (zero means absent support).
    checked = equalities = 0
    for a, b in [(2, 2), (2, 3), (3, 3)]:
        n = a+b
        sides = (set(range(a)), set(range(a, n)))
        ap = list(combinations(sorted(sides[0]), 2))
        bp = list(combinations(sorted(sides[1]), 2))
        # Precompute balanced profiles.  Each core side's total attachment
        # weight minus its size must agree.
        prof = []
        for wa in product((0, 2, 3), repeat=len(ap)):
            for wb in product((0, 2, 3), repeat=len(bp)):
                if sum(wa)-a != sum(wb)-b:
                    continue
                entries = [(e, w) for e, w in zip(ap+bp, wa+wb) if w]
                if not any(wa) or not any(wb):
                    continue
                prof.append(entries)
        for mask in range(1 << (a*b)):
            H = nx.Graph()
            H.add_nodes_from(range(n))
            H.add_edges_from((i, a+j) for i in range(a) for j in range(b)
                             if mask >> (i*b+j) & 1)
            if min(dict(H.degree()).values()) < 2:
                continue
            mis = [set(I) for I in nx.find_cliques(nx.complement(H))]
            for entries in prof:
                F = nx.Graph()
                F.add_nodes_from(H)
                F.add_edges_from(e for e, w in entries)
                if any(H.degree(v)+sum(w for e, w in entries if v in e)<3 for v in H):
                    continue
                # Necessary opposite-pair condition, independently derived.
                if any(not any(set(e) <= set(H[v]) for e,w in entries) for v in H):
                    continue
                M = nx.compose(H, F)
                if not nx.is_connected(M) or not nx.check_planarity(M)[0]:
                    continue
                checked += 1
                m = (n+sum(w for e,w in entries))//2
                opt = min(len(I)+sum(w for e,w in entries if not set(e)&I) for I in mis)
                if opt != m:
                    continue
                equalities += 1
                assert nx.is_bipartite(F)
                assert min(dict(F.degree()).values()) >= 1
                assert H.number_of_edges() == 2*n-4
                assert all_transversals_trees(H, F)
    return checked, equalities


if __name__ == '__main__':
    print('Matching skeletons:', small_matching_skeletons())
    print('Weighted tree checks (balanced, generated, literal expanded):', weighted_trees())
    print('General skeleton checks (planar candidates, equality):', general_skeletons())
