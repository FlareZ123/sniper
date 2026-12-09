# Exact finite diagnostics for the modal-distance collision inequality.
# NetworkX graph atlas; no assertion of exhaustive rank verification.
import networkx as nx

def main():
    n = 0
    for H in nx.graph_atlas_g():
        if len(H) < 2 or not nx.is_connected(H):
            continue
        d = dict(H.degree())
        N = {v: set(H[v]) for v in H}
        ds = dict(nx.all_pairs_shortest_path_length(H))
        sx = sb = sc = sz = 0
        for u, v in H.edges():
            S = (N[u] | N[v]) - {u, v}
            S2 = {w for w in H if min(ds[u][w], ds[v][w]) == 2}
            C = N[u] & N[v]
            c = len(C)
            z = H.subgraph(C).number_of_edges()
            b = sum(ds[u][w] == ds[v][w] == 2 for w in H)
            K = sum(len(N[w] & S) for w in S2) - len(S2)
            X = c + H.subgraph(S).number_of_edges() + K
            t = H.subgraph(N[u]).number_of_edges() + H.subgraph(N[v]).number_of_edges()
            D = sum(d[p] for p in C)
            assert X + D >= b + t + c + z
            sx += X
            sb += b
            sc += c
            sz += z
            n += 1
        assert sx >= sb + sc + sz
    assert n == 10664
    print("PASS", n, "edge roots")

if __name__ == "__main__":
    main()
