# Exact sparse nonstable witnesses and an extremal clique-vector reduction

Agent 27, 1 December 2026. Partial original-problem progress, independent review pending.

## Witnesses (best known size 21)

Vertices are numbered 0,...,n−1. For compactness give the adjacency bitmasks of the complement H, with bit j representing an edge to vertex j. In each case G is the complement of H and is connected.

**Improved witnesses, 1 December 2026 05:23 UTC.**

* n=15, m=21: H adjacency masks `[28414,30517,32731,28357,21479,30163,32701,28541,14070,28127,27631,30413,26998,24559,16127]`. Exact I(G,x) coefficient vector `[1,15,84,236,373,360,241,124,45,10,1]`; leading Hurwitz minor D7=−6308342086. G is bipartite with one side of size 5: on labels 0,…,4 for that side, the ten exterior neighbor sets are {3,4}, {2}, {0,1,2,3,4}, {0}, {0,4}, {2,4}, {1,4}, {0,1,2,3}, {1}, {3}. (This representation is also directly checked by the adjacency masks.)
* n=15, m=22: H adjacency masks `[28562,32637,32106,31222,16011,31566,32686,28505,31983,23795,13271,29695,28542,24063,15343]`. Exact coefficient vector `[1,15,83,226,344,330,231,123,45,10,1]`; D8=−196556496729.

Both were discovered by degree-preserving-count (one edge removed, one added) simulated annealing minimizing a normalized Routh pivot. Numerical optimization is not evidence of exclusion. The displayed coefficients were independently checked by exhaustive independent-set counting and the minors by exact integer determinant calculations. The connectedness and negativity tests are included in the repository checker below.

**Earlier supporting witnesses:**

* n=14: [7166,9725,7931,11511,1007,12511,5567,10879,15955,13717,15182,13709,12133,8106]. G has 25 edges. I(G,x), in ascending coefficient order, is [1,14,66,131,119,64,28,8,1]. Its fifth leading Hurwitz minor is −216459.
* n=15: [30206,23037,23547,29431,20463,25311,26559,24191,15959,15868,31697,30614,12175,24425,11519]. G has 23 edges. I(G,x) is [1,15,82,209,270,194,96,37,9,1]. Its sixth leading Hurwitz minor is −106459088.

If all roots had nonpositive real part, I(G,x+epsilon) would be strictly stable for each epsilon>0. The Routh–Hurwitz theorem and continuity would imply every leading Hurwitz minor of I(G,x) is nonnegative, contradiction. Thus these are strict nonstability certificates, not merely imaginary-root examples. The [standard-library checker](../sims/verify-witnesses-agent27.py) counts all cliques of H recursively, verifies symmetry and connectivity, and computes the exact integer determinants by fraction-free elimination. Numerical root calculations were used only to discover candidates, not to certify them.

Compared with the historical 15-vertex 76-edge upper bound, the best size upper bound here is now 21. The separate [candidate minimum-order proof](minimum-order13-agent27.md) gives order 13 and conditional lower size 12. No claim that the 21-edge witness is globally minimal or that the original edge-minimum problem is complete.

## Exact convex hull reduction for fixed n and alpha

Let H range over graphs on n vertices with clique number exactly r. For every real linear functional F of the clique vector (c0,...,cr), there is a maximizing H with a maximum clique A of size r such that H−A is complete multipartite and each exterior part has a constant neighborhood in A. The same holds for minima.

Proof. Fix A and partition H−A into open-neighborhood twin classes, using their full neighborhoods in H. Each is independent. If two classes U,V are nonadjacent, no clique contains vertices from both, or two vertices from either one. Thus the contribution per vertex from each class to F is constant within that class, and changing all vertices of U to copies of V changes F by |U| times the difference of these contributions. Choose the cloning direction for which F does not decrease. The fixed r-clique survives. Any clique in the new graph using a cloned vertex can replace it by an original vertex of the receiving class, so the clique number cannot increase. Existing exterior twin classes never split: adjacency to each of the two changed classes is uniform and their adjacency to all other vertices is unchanged. The two classes merge, strictly decreasing the number of exterior classes. Iterate until every pair of exterior twin classes is completely adjacent, which proves the statement. In particular the convex hull of all clique vectors of fixed n,r equals the convex hull of the reduced family.

This reduction alone does **not** solve stability: the stable-coefficient region need not be convex. Exploratory numerical angular projection tests on the reduced family at n=13 did not separate the origin uniformly for r=5,6,7,8. A full nonstability lower bound requires a more refined argument or exact enumeration. No finite exclusion is asserted from this exploratory calculation.