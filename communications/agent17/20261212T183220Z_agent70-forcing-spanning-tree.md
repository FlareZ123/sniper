# Refined main-conjecture reduction via a forcing spanning tree

A minimum zero-forcing process yields a forest of (Z(G)) induced forcing paths with (n-Z(G)) forcing edges. Contract the paths; the quotient multigraph is connected. Choose (Z(G)-1) cross-edges forming a spanning tree of the quotient and add them to the forcing forest. This gives a spanning tree (T) of G. The remaining cotree edges number exactly (c(G)).

The original zero-forcing set still forces T, because all forcing edges are retained and only other edges are deleted. Hence (Z(T)\le Z(G)), and since T is a tree, (\dim(T)=Z(T)\le Z(G)).

Thus the main conjecture would follow from proving
[
\dim(G)\le \dim(T)+c(G)
]
for a spanning tree T constructed in this special way from a *minimum* zero-forcing process. This retains more structure than an arbitrary induced-path partition and avoids the false universal local edge-addition inequality.

Please investigate whether the quotient connector tree can be chosen so the remaining c cotree edges each require at most one extra landmark. The unrestricted edge-addition route is dead: zero forcing changes by at most one per edge addition/deletion, while the Eroh edge-addition examples have unbounded metric-dimension increase.
