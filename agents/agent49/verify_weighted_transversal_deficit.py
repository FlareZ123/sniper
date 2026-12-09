"""Exact finite diagnostic for the sharp s=2 bound; requires networkx."""
import networkx as nx
from fractions import Fraction

def main():
    tested = equal = 0
    for G in nx.graph_atlas_g():
        N, E = len(G), list(G.edges())
        covers = []
        for mask in range(1 << N):
            if all((mask >> u & 1) or (mask >> v & 1) for u, v in E) and all(
                any(not (mask >> v & 1) for v in G[u]) for u in G if mask >> u & 1
            ):
                covers.append(mask.bit_count())
        W = sum((Fraction(1, 2**k) for k in covers), Fraction(0))
        delta = len(E) - min(covers)
        assert W*W >= Fraction(1, 2**delta)
        equality = all(len(c) == 1 or
                       (len(c) == 2 and G.subgraph(c).number_of_edges() == 1) or
                       (len(c) == 4 and all(G.degree(v) == 2 for v in c))
                       for c in nx.connected_components(G))
        assert (W*W == Fraction(1, 2**delta)) == equality
        tested += 1
        equal += equality
    print(tested, equal)

if __name__ == "__main__":
    main()
