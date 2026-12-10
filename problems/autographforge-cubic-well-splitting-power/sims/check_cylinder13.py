"""Independent graph construction and basic exact invariant cross-check.
The universal separator lower bound is the mathematical/Lean block argument.
Requires networkx; run python check_cylinder13.py.
"""
import networkx as nx

def build(a):
    w, k = 6*a, 2*a
    L = 4*w-1
    G = nx.Graph()
    G.add_nodes_from(range(w*L+2*k))
    for r in range(L):
        for c in range(w):
            if r+1 < L:
                G.add_edge(r*w+c, (r+1)*w+c)
            if c%2 == r%2:
                G.add_edge(r*w+c, r*w+(c+1)%w)
    for side in range(2):
        for j in range(k):
            cap = w*L+side*k+j
            for c in range(3*j, 3*j+3):
                G.add_edge(cap, side*(L-1)*w+c)
    return G, w, k, L

def check(a):
    G, w, k, L = build(a)
    n = len(G)
    assert n == 144*a*a-2*a
    assert nx.is_connected(G)
    assert all(d == 3 for _, d in G.degree)
    assert nx.check_planarity(G)[0]
    blue = set(range(w*L, w*L+k))
    blue |= {v for u in list(blue) for v in G[u]}
    steps = 0
    while True:
        prev = len(blue)
        for u in sorted(blue):
            white = set(G[u])-blue
            if len(white) == 1:
                blue |= white
                steps += 1
        if len(blue) == prev:
            break
    assert len(blue) == n
    H = G.copy()
    H.remove_nodes_from(range((L//2)*w, (L//2+1)*w))
    sizes = sorted(map(len, nx.connected_components(H)))
    assert sizes == [(n-w)//2]*2
    print(w, L, n, G.number_of_edges(), "planar/cubic/connected", len(blue), steps, "separator", sizes)

if __name__ == "__main__":
    for a in (1, 2):
        check(a)
