"""Finite diagnostics and constructive solver for the saturated subcubic poset theorem.
Python 3 + NetworkX 3.6.1. All arithmetic is integer; proofs are analytic.
"""
from itertools import combinations
from collections import defaultdict
import networkx as nx


def cover_flow(poset):
    """Return positive integral cover-edge flows, or None if infeasible.
    Isolated elements are allowed. Input is a DAG generating the order.
    """
    if not nx.is_directed_acyclic_graph(poset):
        raise ValueError('not a DAG')
    dag = nx.transitive_reduction(poset)
    sol = {}
    for comp in nx.weakly_connected_components(dag):
        if len(comp) == 1:
            continue
        D = dag.subgraph(comp)
        mins = {u for u in D if D.in_degree(u) == 0}
        maxs = {u for u in D if D.out_degree(u) == 0}
        if len(mins) != len(maxs):
            return None
        N = nx.DiGraph()
        for u in D:
            target = -2 if u in mins else 2 if u in maxs else 0
            N.add_node(u, demand=target - D.in_degree(u) + D.out_degree(u))
        for u, v in D.edges():
            upper = 1 if u in mins and v in maxs else 2 * len(mins)
            N.add_edge(u, v, capacity=upper - 1, weight=0)
        try:
            _, f = nx.network_simplex(N)
        except nx.NetworkXUnfeasible:
            return None
        for u, v in D.edges():
            sol[u, v] = f[u][v] + 1
    return sol


def realize(poset, flow):
    """Exact graph construction; returns (H, M, U, block labels)."""
    D = nx.transitive_reduction(poset)
    H = nx.Graph()
    M, U = set(), set()
    ip, op = {}, {}
    owner = {}

    def vertex(u, side, i):
        v = (u, side, i)
        H.add_node(v, side=side)
        owner[v] = u
        return v

    def edge(a, b, target):
        assert a[1] == 'A' and b[1] == 'B' and not H.has_edge(a, b)
        H.add_edge(a, b)
        target.add((a, b))

    for u in D:
        m = sum(flow[v, u] for v in D.predecessors(u))
        n = sum(flow[u, v] for v in D.successors(u))
        if m == 0 and n > 0:
            assert n == 2
            op[u], ip[u] = [vertex(u, 'B', 0)] * 2, []
        elif n == 0 and m > 0:
            assert m == 2
            ip[u], op[u] = [vertex(u, 'A', 0)] * 2, []
        else:
            assert m == n
            k = max(3, m)
            a = [vertex(u, 'A', i) for i in range(k)]
            b = [vertex(u, 'B', i) for i in range(k)]
            for i in range(k):
                edge(a[i], b[i], U)
                edge(a[(i + 1) % k], b[i], M)
                if i >= m:
                    edge(a[(i + 2) % k], b[i], M)
            ip[u] = [a[(i + 2) % k] for i in range(m)]
            op[u] = b[:m]
    for u, v in D.edges():
        for _ in range(flow[u, v]):
            edge(ip[v].pop(), op[u].pop(), M)
    assert all(not x for x in ip.values()) and all(not x for x in op.values())
    return H, M, U, owner


def implication(H, M, U):
    D = nx.DiGraph()
    D.add_nodes_from(H)
    D.add_edges_from((b, a) for a, b in M)
    D.add_edges_from(U)
    return D


def verify_realization(P, H, M, U, owner):
    assert set(H.nodes) == set(owner)
    assert len(M) + len(U) == H.number_of_edges() and not (M & U)
    dm = defaultdict(int)
    for a, b in M:
        dm[a] += 1
        dm[b] += 1
    assert all(dm[v] == 2 and H.degree(v) in (2, 3) for v in H)
    D = implication(H, M, U)
    parts = list(nx.strongly_connected_components(D))
    assert len(parts) == len(P)
    assert all(len({owner[v] for v in C}) == 1 for C in parts)
    assert {owner[next(iter(C))] for C in parts} == set(P)
    Q = nx.DiGraph()
    Q.add_nodes_from(P)
    Q.add_edges_from((owner[a], owner[b]) for a, b in D.edges if owner[a] != owner[b])
    assert set(nx.transitive_closure_dag(Q).edges) == set(nx.transitive_closure_dag(P).edges)
    assert nx.number_connected_components(H) == nx.number_weakly_connected_components(P)


def max2(H, A, B):
    N = nx.DiGraph()
    s, t = 'source', 'sink'
    N.add_edges_from((s, a, {'capacity': 2}) for a in A)
    N.add_edges_from((b, t, {'capacity': 2}) for b in B)
    N.add_edges_from((a, b, {'capacity': 1}) for a in A for b in H[a])
    if not A or not B:
        return set()
    _, flow = nx.maximum_flow(N, s, t)
    return {(a, b) for a in A for b in H[a] if flow[a][b]}


def forced_data(H, A, B, M, d):
    U = {(a, b) for a in A for b in H[a]} - M
    D = implication(H, M, U)
    dm = defaultdict(int)
    for a, b in M:
        dm[a] += 1
        dm[b] += 1
    F0 = set().union(*({b} | nx.ancestors(D, b) for b in B if dm[b] < 2))
    F1 = set().union(*({a} | nx.descendants(D, a) for a in A if dm[a] < 2))
    assert not F0 & F1
    parts = list(nx.strongly_connected_components(D))
    Q = nx.condensation(D, parts)
    free = [i for i in Q if not Q.nodes[i]['members'] & (F0 | F1)]
    freeQ = Q.subgraph(free)
    order = list(nx.topological_sort(freeQ))
    hA = sum(d - H.degree(a) for a in A)
    hB = sum(d - H.degree(b) for b in B)
    W = 2 * min(hA, hB)
    w = min(2, d - 2)
    # Actual cut bound and an exact frontier DP on free SCCs.
    S = set(F0)
    front = ()
    count = {(): 1}
    done = set()
    for i in [None] + order:
        if i is not None:
            S |= Q.nodes[i]['members']
            done.add(i)
            new_front = tuple(j for j in (*front, i) if any(v not in done for v in freeQ[j]))
            nxt = defaultdict(int)
            for key, c in count.items():
                values = dict(zip(front, key))
                for bit in (0, 1):
                    if any(values[j] > bit for j in freeQ.predecessors(i)):
                        continue
                    values[i] = bit
                    nxt[tuple(values[j] for j in new_front)] += c
            front, count = new_front, nxt
        assert not any(b in S and a not in S for a, b in D.edges)
        cut = sum((d - 2 if (b, a) in M else 2) for a, b in D.edges if a in S and b not in S)
        assert cut <= W and len(front) <= W // w
    assert not front
    return count[()], Q.subgraph(free).copy(), W // w


def base_count(H):
    V = list(H)
    best, count = 10**9, 0
    for mask in range(1 << len(V)):
        X = {v for i, v in enumerate(V) if mask >> i & 1}
        cost = 2 * len(X) + sum(a not in X and b not in X for a, b in H.edges)
        if cost < best:
            best, count = cost, 1
        elif cost == best:
            count += 1
    return count


def tests():
    totals = [0, 0, 0]
    for n in range(1, 7):
        edges = list(combinations(range(n), 2))
        for mask in range(1 << len(edges)):
            P = nx.DiGraph()
            P.add_nodes_from(range(n))
            P.add_edges_from(e for i, e in enumerate(edges) if mask >> i & 1)
            f = cover_flow(P)
            totals[0] += 1
            if f is not None:
                H, M, U, owner = realize(P, f)
                verify_realization(P, H, M, U, owner)
                totals[1] += 1
        print('DAG orders through', n, totals[:2], flush=True)
    for a, b in [(1, 1), (2, 2), (3, 3), (3, 4)]:
        A = [('a', i) for i in range(a)]
        B = [('b', i) for i in range(b)]
        E = [(x, y) for x in A for y in B]
        for mask in range(1 << len(E)):
            H = nx.Graph()
            H.add_nodes_from(A + B)
            H.add_edges_from(e for i, e in enumerate(E) if mask >> i & 1)
            d = max(3, max(dict(H.degree()).values()))
            M = max2(H, A, B)
            count, Q, w = forced_data(H, A, B, M, d)
            assert count == base_count(H)
            if len(M) == len(H) and d == 3:
                assert cover_flow(Q) is not None
            totals[2] += 1
        print('base graphs through', a, b, totals[2], flush=True)
    print('PASS', totals, flush=True)

if __name__ == '__main__':
    tests()
