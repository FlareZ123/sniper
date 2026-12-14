import networkx as nx

G = nx.Graph()
G.add_edges_from([
    ("x", "y"), ("x", "a"), ("y", "b"), ("x", "c"),
    ("a", "b"), ("a", "c"), ("b", "c"),
])
for mark, tag in (("a", "A"), ("b", "B")):
    b1, b2, c1, c2 = (tag + s for s in ("1", "2", "c1", "c2"))
    G.add_edges_from([
        (mark, b1), (mark, b2),
        (b1, c1), (b1, c2), (b2, c1), (b2, c2),
    ])

def canonical_cycle(cycle):
    cycle = tuple(cycle)
    rev = tuple(reversed(cycle))
    variants = [cycle[i:] + cycle[:i] for i in range(len(cycle))]
    variants += [rev[i:] + rev[:i] for i in range(len(cycle))]
    return min(variants)

six_cycles = {
    canonical_cycle(cycle)
    for cycle in nx.simple_cycles(nx.DiGraph(G))
    if len(cycle) == 6
}
assert not six_cycles

far = ("Ac1", "Ac2", "Bc1", "Bc2")
for v in far:
    for hub in ("x", "y"):
        paths = [
            p for p in nx.all_simple_paths(G, v, hub, cutoff=5)
            if len(p) == 6
        ]
        assert paths, (v, hub)

bridge = ["Ac1", "A1", "a", "b", "B1", "Bc1"]
assert all(G.has_edge(u, v) for u, v in zip(bridge, bridge[1:]))

P = G.copy()
P.remove_nodes_from(("x", "y"))
rho = P.number_of_edges() - P.number_of_nodes() + nx.number_connected_components(P)
assert (G.number_of_nodes(), G.number_of_edges()) == (13, 19)
assert (P.number_of_nodes(), P.number_of_edges(), rho) == (11, 15, 5)
print("PASS: C6-free; all far vertices have 5-edge paths to both hubs.")
print("Opposite-hue bridge a-b supplies the far-pair 5-path:", bridge)
print("full graph: V =", G.number_of_nodes(), "E =", G.number_of_edges())
print("peripheral graph: V =", P.number_of_nodes(), "E =", P.number_of_edges(), "rho =", rho)
