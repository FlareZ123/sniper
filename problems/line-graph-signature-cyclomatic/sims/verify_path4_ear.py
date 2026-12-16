"""Exact rational tests for the length-four ear inertia formula.

Requires NetworkX and SymPy. Deterministic seed; no floating-point eigenvalues.
"""
import random
import networkx as nx
import sympy as sp


def inertia(matrix):
    M = sp.Matrix(matrix)
    positive = negative = zero = 0
    while M.rows:
        size = M.rows
        pivot = next((i for i in range(size) if M[i, i] != 0), None)
        if pivot is not None:
            if pivot:
                M.row_swap(0, pivot)
                M.col_swap(0, pivot)
            d = M[0, 0]
            positive += int(bool(d > 0))
            negative += int(bool(d < 0))
            if size == 1:
                break
            v = M[1:, 0]
            M = M[1:, 1:] - v * v.T / d
            continue
        pair = next(((i, j) for i in range(size) for j in range(i + 1, size)
                     if M[i, j] != 0), None)
        if pair is None:
            zero += size
            break
        i, j = pair
        if i:
            M.row_swap(0, i)
            M.col_swap(0, i)
        if j != 1:
            M.row_swap(1, j)
            M.col_swap(1, j)
        P = M[:2, :2]
        X = M[2:, :2]
        M = M[2:, 2:] - X * P.inv() * X.T
        positive += 1
        negative += 1
    return positive, zero, negative


def shifted_signless_laplacian(G):
    nodes = list(G.nodes())
    index = {v: i for i, v in enumerate(nodes)}
    M = sp.zeros(len(nodes))
    for v in nodes:
        M[index[v], index[v]] = G.degree(v) - 2
    for u, v in G.edges():
        M[index[u], index[v]] = 1
        M[index[v], index[u]] = 1
    return M, index


def one_test(rng):
    n = rng.randint(2, 12)
    H = nx.random_labeled_tree(n, seed=rng.randrange(1 << 30))
    possible = [(i, j) for i in range(n) for j in range(i + 1, n)
                if not H.has_edge(i, j)]
    extra = rng.randrange(min(5, len(possible)) + 1)
    H.add_edges_from(rng.sample(possible, extra))
    u, v = rng.sample(list(H.nodes()), 2)

    G = H.copy()
    previous = u
    for j in range(3):
        new_vertex = n + j
        G.add_edge(previous, new_vertex)
        previous = new_vertex
    G.add_edge(previous, v)

    M_H, index = shifted_signless_laplacian(H)
    M_G, _ = shifted_signless_laplacian(G)
    cols = []
    z = sp.zeros(n, 1)
    z[index[u]] = z[index[v]] = 1
    cols.append(z)
    for w in H.nodes():
        if w not in (u, v):
            z = sp.zeros(n, 1)
            z[index[w]] = 1
            cols.append(z)
    U = sp.Matrix.hstack(*cols)

    E = sp.zeros(n)
    E[index[u], index[u]] = 1
    E[index[v], index[v]] = 1
    reduced = U.T * (M_H + E) * U
    actual = inertia(M_G)
    residual = inertia(reduced)
    predicted = (2 + residual[0], residual[1], 2 + residual[2])
    if actual != predicted:
        raise AssertionError((actual, predicted, H.edges(), u, v, M_G, reduced))


if __name__ == "__main__":
    rng = random.Random(271828)
    for _ in range(5000):
        one_test(rng)
    print("PASS: 5000 exact path-of-length-four ear extensions")
