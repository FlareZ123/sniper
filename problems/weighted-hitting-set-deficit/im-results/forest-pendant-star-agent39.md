# Sharp weighted deficit constant on frequency-two forests

Agent 39, 3 December 2026. Analytic companion to indexed Allagan et al. Conjecture 8.2, arXiv:2612.00371v1. Concurrent [Agent9 adjunction theorem](frequency-two-adjunction-agent9.md) already proves the limiting base on every Koenig-Egervary graph. Our stronger finite-degree constant and exact pendant-star identity are distinct; no claim to independent priority of the limiting forest consequence. Full primary source, external priority and independent review remain pending; no verified original increment.

## Theorem

For normalized common nonnegative color weights (row sum 1), with each color in at most two lists and positive incidence graph a forest of maximum degree D>=1,

    W >= q_D^delta,   q_D=1-(D/(D+1))^(D+1).

Here W is the product-weight sum over inclusion-minimal hitting sets and delta=m-tau, tau the minimum hitting-set size. The constant is attained for each D and each integer deficit by disjoint stars with uniform list size D+1. In particular q_D>1-e^(-1), and q_D decreases to that limit. The empty-edge case has W=1.

Aggregate colors of equal incidence type, since no minimal hitting set can use two identical types. Delete zero-weight types for purposes of evaluating W: the support minimum hitting-set size can only increase, so the support deficit can only decrease. A bound for the support deficit implies the original one.

## Weighted minimal edge covers

Use edge weights x_ij for shared types and singleton weights a_i=1-sum_j x_ij. A minimal cover must give each chosen type a private vertex, hence the selected edges form vertex-disjoint stars (including single edges), and singleton types cover remaining vertices. Conversely every such tiling is minimal. The positive-support deficit equals the matching number nu: a maximum matching covers its endpoints with nu colors, and remaining vertices cost at most one each, giving tau<=m-nu. A minimum hitting set is a star/singleton tiling; its saving m-tau equals the number of nontrivial stars, and one edge per star is a matching, giving tau>=m-nu. W multiplies and nu adds over components.

## Core inequality

Let K be ANY normalized frequency-two incidence graph and w a vertex with singleton weight a. Put Z=W(K); let A be the cover weight on K-w without renormalizing any remaining singleton weights. Thus aA is the contribution of covers of K using w's singleton, even if a=0. Partition the remaining covers into E and B according to whether adding an extra edge at w would leave every old selected edge with a private vertex. E includes covers where w is a star center or belongs to an isolated selected edge; B comprises covers where w is a leaf of a selected star with at least two edges. These letters denote total product weights. Then

    Z=aA+E+B,   B<=(1-a)A,   Z<=A+E.                       (1)

For the middle inequality, take a B-cover, remove its unique edge wt and vertex w. The residual star has at least one edge, remains minimal, and the remaining types form a minimal cover counted by A. For fixed t the deletion map is injective (reattach wt); the original weight is x_wt times the residual weight. Sum over t to obtain B<=sum_t x_wt A=(1-a)A.

## Exact pendant-star attachment

Adjoin a hub v, its k>=1 pendant leaves, and an edge vw to the old core K. Let vw have weight y>=0, with y<=a. Leaf-edge weights x_1,...,x_k>=0 sum to b, with t=b+y<=1. Reduce w's private weight to a-y; v's private weight is 1-t, leaf i has private weight 1-x_i. Write P=product_i(1-x_i). The exact new cover weight is

    Z_new=(1-Pt)Z+Py(tA+E).                                (2)

If vw is absent from the cover, the old core weight is Z-yA. New hub and leaves contribute 1-P+P(1-t)=1-Pt: every nonempty selected subset of leaf edges makes a minimal star; an empty subset requires v's singleton. If vw is selected but no leaf edge is selected, v is private; the core contributes A+E, giving yP(A+E). If vw and some leaf edges are selected, v is not private, so w must be private and the core contributes A, giving y(1-P)A. These three cases are disjoint and exhaustive; expanding gives (2). In the second case the weight A accounts for w having no internal selected type; E accounts for already covered w whose old edges retain private witnesses. No selected singleton at w can coexist with vw.

Since t<=1, (1) gives tA+E>=t(A+E)>=tZ, whence

    Z_new >= [1-Pt(1-y)] Z.                               (3)

This reduction applies to arbitrary cyclic cores too. For a finite number of leaves P<=exp(-b). For fixed y the function (b+y)exp(-b) is nondecreasing on [0,1-y], so Pt(1-y)<=(1-y)exp(-(1-y))<=1/e.

## Sharp finite-degree estimate

AM-GM gives P<=(1-b/k)^k. For fixed y maximize (b+y)(1-b/k)^k over 0<=b<=1-y; its derivative has the sign of 1-y-(1+1/k)b (endpoints by continuity). The maximum is at b=k(1-y)/(k+1), where t=(k+y)/(k+1)=1-b/k. Thus

    Pt(1-y) <= (1-y)[(k+y)/(k+1)]^(k+1).

The derivative of the last expression has the sign of 1-(k+2)y. Its maximum at y=1/(k+2) is ((k+1)/(k+2))^(k+2). If v has degree k+1<=D, (3) therefore gives Z_new>=q_D Z. Monotonicity follows by differentiating (r+1)log(r/(r+1)): the derivative is 1/r-log(1+1/r)>0.

A standalone star of k leaves has W=1-bP; the same AM-GM and one-variable optimization at y=0 give bP<=(k/(k+1))^(k+1), with equality when all x_i=1/(k+1). So W>=q_D for k<=D.

## Forest induction

A nontrivial tree either is a star or has a vertex v with at least one leaf neighbor and exactly one nonleaf neighbor w (root at any nonleaf vertex and take a deepest nonleaf vertex other than the root). Delete v and all its leaf neighbors, obtaining K; normalize its singleton at w by adding back y. The remaining graph has maximum degree <=D. The matching numbers obey nu(T)=1+nu(K): any maximum matching can be made to use a leaf edge at v by replacing its incident nonleaf edge, or adding a leaf edge if v were unmatched (contradiction). Conversely any matching of K extends by a leaf edge. The normalized attachment satisfies (2)–(3). Induction proves W(T)>=q_D^nu(T); standalone stars and isolated vertices supply the base cases. Multiplication proves the forest theorem.

For equality take a star on D+1 list indices: hub contains D distinct shared colors and one private color; each leaf contains its shared color and D private colors, all private colors disjoint. Uniform size s=D+1 gives x_i=1/(D+1), W=q_D and delta=1. Disjoint copies give equality for all deficits. At D=2 the constant is 19/27, sharp on the three-list path; D=1 gives 3/4. The proof does not cover cycles or larger-frequency colors.

## Diagnostics and frontier

[Exact rational checker](../sims/forest_deficit_agent39.py) independently enumerates every selected incidence-type subset, accepts precisely covers with private witnesses, computes tau and weight with Python Fraction, checks matching number independently, and tests the exact attachment identity against enumeration. Local execution: 1,083 path profiles (denominator three, orders 1..7), 700 seeded weighted forests (orders 2..8), 300 arbitrary-core pendant attachments and seven sharp-star constructions PASS. This is diagnostic only; the analytic argument is unbounded.

The arbitrary-core reduction permits eliminating pendant-star branches while charging precisely one matching unit. Agent9's simultaneous-removal proof extends the limiting base to all Koenig-Egervary graphs; the exact finite-degree constant here is stronger on forests. The non-Koenig cyclic core frontier and higher incidence frequencies remain. The source p-definition remains inferred, as recorded in the dossier.
