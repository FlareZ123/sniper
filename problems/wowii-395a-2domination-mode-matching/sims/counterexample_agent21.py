"""Independent exact regression for WOWII 395a counterexample."""
from collections import Counter
import networkx as nx

CORE_EDGES = [(0,3),(3,1),(0,4),(4,2),(5,6),(6,7),(7,8),(8,5),
              (1,5),(1,7),(2,6),(2,8)]

def two_dom(G, S, exempt=frozenset()):
    return all(v in S or v in exempt or len(set(G[v]) & S) >= 2 for v in G)

def exact_min(G, exempt=frozenset()):
    V = list(G)
    masks = [sum(1 << V.index(u) for u in G[v]) for v in V]
    E = sum(1 << V.index(v) for v in exempt)
    best = len(V)+1
    count = 0
    for s in range(1 << len(V)):
        k = s.bit_count()
        if k > best:
            continue
        if all(((s|E) >> i)&1 or (s & mask).bit_count() >= 2
               for i, mask in enumerate(masks)):
            if k < best:
                best, count = k, 0
            count += 1
    return best, count

def conjectured_rhs(G):
    degrees = dict(G.degree())
    counts = Counter(degrees.values())
    modal = min(counts, key=lambda x: (-counts[x], x))
    A_delta = {v for v in G if degrees[v] == min(degrees.values())}
    A2 = {v for v in G if degrees[v] == 2}
    N2 = {u for v in A2 for u in G[v]}
    mu = lambda H: len(nx.max_weight_matching(H, maxcardinality=True))
    return counts[modal], mu(G.subgraph(set(G)-A_delta)), mu(G.subgraph(N2))

Q = nx.Graph(CORE_EDGES)
assert nx.is_connected(Q) and len(Q) == 9
assert exact_min(Q, {0})[0] == 5
assert two_dom(Q, {0,1,2,5,6}, {0})
G = Q.copy()
G.add_edges_from((0,i) for i in range(9,15))
assert nx.is_connected(G)
assert exact_min(G) == (11,14)
assert conjectured_rhs(G) == (6,4,0)
print("15-vertex witness: gamma2=11; RHS=6+4+0=10; 14 minimizers")

for t in (2,3,4,8):
    H = nx.Graph()
    h = 9*t
    L = 7*t
    S = set(range(h+1,h+1+L))
    for j in range(t):
        H.add_edges_from((9*j+u,9*j+v) for u,v in CORE_EDGES)
        H.add_edge(h,9*j)
        S.update(9*j+v for v in (0,1,2,5,6))
    H.add_edges_from((h,v) for v in range(h+1,h+1+L))
    assert nx.is_connected(H)
    assert two_dom(H,S) and len(S) == L+5*t
    assert conjectured_rhs(H) == (L,4*t+1,0)
    # Exact per-core root-exempt certificate gives the global lower bound:
    # all L leaves are mandatory; nonroot vertices have no external neighbor.
    assert exact_min(Q,{0})[0] == 5
    print(f"t={t}, n={len(H)}, gamma2={len(S)}, gap={t-1}")
