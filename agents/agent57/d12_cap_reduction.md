# Degree-12 cap investigation: edge subdivision and the rootless-dual obstruction

## Structural reduction

Let H be a finite connected simple graph with a distinguished root r of degree 2, and every other vertex of degree 12. Write N(r)={a,b}. Suppressing r (delete r and add ab) produces a connected 12-regular graph G. If ab was already present, G has exactly one doubled edge; otherwise G is simple. Conversely, subdividing a marked edge of a connected 12-regular graph (allowing the corresponding doubled-edge case) recovers such a cap. Thus the degree-12 cap supremum can be viewed as an optimization over edge-rooted 12-regular graphs.

This reduction is statement-level and does not by itself give an upper bound on the cap score.

## Exact obstruction in the degree-18 rootless-dual route

For the degree-12 candidate, the constants used by the existing rootless-dual argument specialize to
- A_0 = 35/26;
- C_12 = (A_0-3/2)·6 + (3-A_0) = 19/26;
- s_12 = 3(1/12+c_12)-C_12 = 3c_12-25/52;
- beta_12 = 1/2-2/12 = 1/3.

Consequently
`s_12+beta_12 = 3c_12-23/156`.
The candidate satisfies `c_12 < 23/468`, so this reserve is strictly negative. The degree-18 rootless-dual proof therefore does **not** extend verbatim to degree 12. The failure is small but genuine; it must not be hidden by rounding or by claiming the previous proof covers d=12.

The accompanying Lean file records the exact rational definitions and checks the sign of this obstruction.

## Construction searches (negative evidence, not proof)

Exploratory computations found no construction exceeding the capped-petal candidate among:
- random nonminimal rooted caps with root degree 2 and orders 14–22;
- clique-minus-Eulerian-hole blocks on 13 vertices, completed by minimal caps at the deficient vertices;
- 2-, 4-, and 6-edge-cut necklaces built from clique blocks;
- branching trees of 2- and 4-edge-sum clique blocks.

These searches are not exhaustive and establish no universal inequality.

## Best next route

The missing ingredient appears to be a joint leverage/cut-profile estimate for 4-edge-connected 12-regular cores, or a decomposition that also accounts for 4-edge cuts. A bound on the leverage term alone is too weak: dense near-clique cores have many low-leverage edges, while small edge cuts create low spanning-tree cut reserves. The two effects need to be controlled together. Exact small-core cases should be separated from the large-core argument.
