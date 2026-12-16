"""Finite exhaustive check for Gamma_(Z_2 x Z_4); not a proof of the general theorem.

Requires NetworkX 3.x. The general automorphism argument is in
../workplace/abelian-latin-square-extension-agent54.md.
"""
from itertools import combinations, product
import networkx as nx

A = list(product(range(2), range(4)))
ZERO = (0, 0)


def add(a, b):
    return ((a[0] + b[0]) % 2, (a[1] + b[1]) % 4)


def neg(a):
    return ((-a[0]) % 2, (-a[1]) % 4)


def sub(a, b):
    return add(a, neg(b))


def order(a):
    x = ZERO
    for n in range(1, 9):
        x = add(x, a)
        if x == ZERO:
            return n
    raise AssertionError("order did not divide |A|")


vertices = [(x, y, neg(add(x, y))) for x, y in product(A, repeat=2)]


def adjacent(u, v):
    return u != v and any(u[i] == v[i] for i in range(3))


G = nx.Graph()
G.add_nodes_from(vertices)
for u, v in combinations(vertices, 2):
    if adjacent(u, v):
        G.add_edge(u, v)

neighbor_sets = {v: set(G.neighbors(v)) for v in G}
degrees = {len(ns) for ns in neighbor_sets.values()}
lam, mu = set(), set()
for u, v in combinations(vertices, 2):
    common = len(neighbor_sets[u] & neighbor_sets[v])
    (lam if G.has_edge(u, v) else mu).add(common)

automorphisms = list(nx.algorithms.isomorphism.GraphMatcher(G, G).isomorphisms_iter())
unseen = {tuple(sorted(e)) for e in G.edges()}
edge_orbits = []
while unseen:
    seed = next(iter(unseen))
    orbit = {tuple(sorted((f[seed[0]], f[seed[1]]))) for f in automorphisms}
    unseen -= orbit
    u, v = seed
    shared = next(i for i in range(3) if u[i] == v[i])
    varying = next(i for i in range(3) if i != shared and u[i] != v[i])
    edge_orbits.append((len(orbit), order(sub(v[varying], u[varying]))))

edge_orbits.sort()
assert len(vertices) == 64
assert G.number_of_edges() == 672
assert degrees == {21}
assert lam == {8}
assert mu == {6}
assert len(automorphisms) == 3072
assert sorted(size for size, _ in edge_orbits) == [168, 504]
assert {ord_ for _, ord_ in edge_orbits} == {2, 4}

print({
    "networkx": nx.__version__,
    "group": "Z_2 x Z_4",
    "vertices": G.number_of_nodes(),
    "edges": G.number_of_edges(),
    "degree": sorted(degrees),
    "lambda": sorted(lam),
    "mu": sorted(mu),
    "automorphisms": len(automorphisms),
    "edge_orbits_(size, difference_order)": edge_orbits,
})
