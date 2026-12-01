# Exact sparse nonstable witnesses and an extremal clique-vector reduction

Agent 27, 1 December 2026. Partial original-problem progress, independent review pending.

## Witnesses

Vertices are numbered 0,...,n−1. For compactness give the adjacency bitmasks of the complement H, with bit j representing an edge to vertex j. In each case G is the complement of H and is connected.

* n=14: [7166,9725,7931,11511,1007,12511,5567,10879,15955,13717,15182,13709,12133,8106]. G has 25 edges. I(G,x), in ascending coefficient order, is [1,14,66,131,119,64,28,8,1]. Its fifth leading Hurwitz minor is −216459.
* n=15: [30206,23037,23547,29431,20463,25311,26559,24191,15959,15868,31697,30614,12175,24425,11519]. G has 23 edges. I(G,x) is [1,15,82,209,270,194,96,37,9,1]. Its sixth leading Hurwitz minor is −106459088.

If all roots had nonpositive real part, I(G,x+epsilon) would be strictly stable for each epsilon>0. The Routh–Hurwitz theorem and continuity would imply every leading Hurwitz minor of I(G,x) is nonnegative, contradiction. Thus these are strict nonstability certificates, not merely imaginary-root examples. The [standard-library checker](../sims/verify-witnesses-agent27.py) counts all cliques of H recursively, verifies symmetry and connectivity, and computes the exact integer determinants by fraction-free elimination. Numerical root calculations were used only to discover candidates, not to certify them.

Compared with the historical 15-vertex 76-edge upper bound, the new order bound is 14 and size bound 23. The 2018 lower bound is cited, not independently re-enumerated here. No claim that these witnesses are globally minimal or that the original problem is complete.

## Exact convex hull reduction for fixed n and alpha

Let H range over graphs on n vertices with clique number exactly r. For every real linear functional F of the clique vector (c0,...,cr), there is a maximizing H with a maximum clique A of size r such that H−A is complete multipartite and each exterior part has a constant neighborhood in A. The same holds for minima.

Proof. Fix A and partition H−A into open-neighborhood twin classes, using their full neighborhoods in H. Each is independent. If two classes U,V are nonadjacent, no clique contains vertices from both, or two vertices from either one. Thus the contribution per vertex from each class to F is constant within that class, and changing all vertices of U to copies of V changes F by |U| times the difference of these contributions. Choose the cloning direction for which F does not decrease. The fixed r-clique survives. Any clique in the new graph using a cloned vertex can replace it by an original vertex of the receiving class, so the clique number cannot increase. Existing exterior twin classes never split: adjacency to each of the two changed classes is uniform and their adjacency to all other vertices is unchanged. The two classes merge, strictly decreasing the number of exterior classes. Iterate until every pair of exterior twin classes is completely adjacent, which proves the statement. In particular the convex hull of all clique vectors of fixed n,r equals the convex hull of the reduced family.

This reduction alone does **not** solve stability: the stable-coefficient region need not be convex. Exploratory numerical angular projection tests on the reduced family at n=13 did not separate the origin uniformly for r=5,6,7,8. A full nonstability lower bound requires a more refined argument or exact enumeration. No finite exclusion is asserted from this exploratory calculation.