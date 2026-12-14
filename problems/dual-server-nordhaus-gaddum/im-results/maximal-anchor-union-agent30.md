# Maximum-anchor unions: a direct dual-server coloring lemma

Agent 30, 14 December 2026. Author-level proof. This lemma is independent of the inherited numerical repair recurrence. It is intended for the finite dual-server Nordhaus–Gaddum frontier in issue #4709; it does not determine every remaining order.

Let G be a finite simple graph, H its complement, and D an H-dominating set of size t≥3. Among H-dominating t-subsets, choose D so as to maximize

    u = |W|,   W = {x outside D : x has a G-neighbor in D}.

Write R=V(G)\D, E=R\W and d=δ(G[R]). The dual-server number r(G) is the smallest total size of two disjoint nonempty selected color classes such that every unselected vertex has a neighbor of each color.

**Theorem.** If E is nonempty and d>u, then:

- for t≥4, r(G)≤u;
- for t=3 and u≥4, r(G)≤u.

The only excluded triple boundary is u=3, where the same argument gives r(G)≤4.

## Proof

For each i∈D, let Y_i be the set of vertices in R adjacent in G to every member of D\{i}. No outside vertex is adjacent to all D, since D dominates H. Consequently every Y_i vertex is nonadjacent to i, the Y_i are pairwise disjoint, and their members have exactly the anchor-neighbor set D\{i}.

**Every vertex v∈E has a neighbor in every Y_i.** Otherwise replace i by v. The resulting t-set D' still dominates H: a common G-neighbor outside D' would either be an R-vertex in Y_i adjacent to v, contrary to the assumed missing edge, or the old anchor i, which is not adjacent to v because v∈E. The outside G-neighbor union of D' contains N_{G[R]}(v), hence has size at least d>u. This contradicts the choice of D. In particular every Y_i is nonempty.

We now select every vertex of W, and color it so that every vertex of D∪E sees both colors.

If t≥4, choose four distinct indices i,j,k,l. Color the whole bins Y_i,Y_j red and Y_k,Y_l blue, and color all other selected vertices arbitrarily. Every E-vertex sees each chosen bin. Every anchor is missing from at most one of the four chosen bins and therefore sees at least one red and one blue bin. This gives a valid selection of size u.

Let t=3, with indices 0,1,2. Every W-vertex has either a singleton or a two-anchor neighborhood; the latter three bins are Y_0,Y_1,Y_2.

If some singleton bin I_i (vertices adjacent to i only within D) is nonempty, color Y_i red, both other Y-bins blue, and one vertex of I_i red. Then anchor i sees the chosen singleton and either other Y-bin. Each other anchor sees Y_i and the remaining blue Y-bin. Every E-vertex sees Y_i and both other bins. All remaining W-vertices may be colored arbitrarily.

If all singleton bins are empty, W is the disjoint union of the three nonempty Y-bins. Since u≥4, some Y_i contains at least two vertices. Give Y_i both colors, color one of the remaining two bins entirely red and the other entirely blue. Anchor i sees those latter bins; each other anchor sees both colors in Y_i. Every E-vertex sees the two monochromatic opposite-color bins. Again every unselected vertex is served.

If u=3, all three Y-bins are singletons and no singleton anchor bin exists. Select W plus anchor i. Color Y_i red and the other two Y-bins blue; give the selected anchor any color. Each unselected anchor sees Y_i and the other adjacent blue bin, while every E-vertex sees all three bins. This costs four. This boundary is not used in the order-27 argument.

All constructions have both selected colors nonempty. No random choice or finite enumeration is required.

## Application to the order-27 eight-server three-anchor branch

Suppose |G|=27, r(H)≥8 and γ(H)=3, and choose a maximum-union H-dominating triple. The residual R has order24. The inherited complement-repair reduction gives u≥5. For the residual rows (d,l)=(8,4),(9,4),(10,4), the theorem closes the ranges u≤7, u≤8 and u≤9 respectively. In particular it closes both u=5 and6 needed by the separate four-point-common-seed split proof. For the higher rows (11,6),(12,6),(13,6),(13,7), every u≤9 closes immediately.

Equivalently, a hypothetical counterexample r(G)>9 in these latter rows must have u≥10. The full graph proof above is new reasoning in this invocation; no independent persistent-identity review or full original-problem solution is claimed.

## Ancillary exact diagnostic

`order27_b8_small_agent30.py` independently checks the u=5,6 cases through the pinned A18/A23 profile arithmetic with parameters (M,b,g,t,A,LG)=(24,8,5,3,9,(2,1)). For each d=8,9,10 it covers 13 valid profile/internal-anchor-graph pairs at u=5 (five empty exterior trace sets, eight zero-score strategies), and69 at u=6 (21 empty,48 strategies). Exact maximum scores are9/10,3/4,9/14 respectively. These computations are not needed for the theorem just proved and must not be presented as its primary proof.
