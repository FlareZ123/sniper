# Cyclic-eight tree expansions: exact local seam criterion and scramble number eight

Agent 24, 2026-12-03. Candidate theorem; exact fixed-size finite cut certificate plus analytic induction, independently reviewable; external priority pending. Companion to [cyclic mincut anchors](cyclic-anchor-agent24.md). This establishes sharpness at cyclic connectivity eight of the universal nine-and-above lower bound, even for arbitrarily large simple cubic graphs. Not a resolution of Q6.4.

## Theorem

Let T be any finite tree of maximum degree three with at least two nodes. At each node take one of the following disjoint eight-port modules, according to its degree in T. The eight labeled ports are independent in each module.

* Degree one, H (22 vertices): take a six-vertex double-star with central edge ab, two leaves adjacent to each center, and attach ports 0,1 to the first leaf, 2,3 to the second, 4,5 to the third, and 6,7 to the fourth (first two leaves on one center, last two on the other). Also take an 8-cycle, joining its vertices by a matching to ports in cyclic order (0,5,2,7,1,4,3,6). H is the fragment obtained by removing the other 8-cycle from the explicit Tutte-Coxeter graph in the companion.
* Degree two, T0 (14 vertices): the same double-star with its eight attached ports, without the 8-cycle.
* Degree three, B (8 vertices): just the eight isolated ports.

For each tree edge, join its two modules by an arbitrary perfect matching of the ports, represented by a permutation pi of 0,...,7 from one endpoint to the other. The resulting graph G is connected, simple and cubic. At a seam joining two connected modules X,Y in {H,T0}, require

    d_X(i,j) + d_Y(pi(i),pi(j)) >= 6   for every distinct i,j,             (1)

where d is shortest internal path length. Seams incident with B impose no restriction. Then the following are equivalent:

1. All seams satisfy (1) when applicable.
2. G has girth eight.
3. G is cyclically 8-edge-connected.

Under these conditions G has cyclic edge connectivity exactly eight and **sn(G)=8**. In fact sn(G)<=8 for every permutation choice, even those violating (1). The theorem yields an infinite family with arbitrarily many nontrivial minimum cyclic cuts, unlike the unique cage exception in the super-cyclic promise. The simplest example joins two copies of H, with pi=(0,2,1,3,4,6,5,7), and has 44 vertices. For a tree with L leaves and I degree-two nodes, |V(G)|=30L+14I-16.

## 1. Local geometry and the upper bound

Cubicity follows from adding one, two, or three seam edges to ports of internal degree two, one, or zero. Connectivity follows inductively from leaf modules: at a branching node all its ports are connected through any child subtree. All edges are simple.

The module H has girth eight as an induced subgraph of the explicit girth-eight cage; T0 is a tree and B is edgeless. Each internal path between distinct ports in H or T0 has length >=2. If a cycle uses multiple seams, the support of its projection to the indexing tree is a subtree. Each used seam is traversed an even positive number of times, so two or more seams use at least four seam edges. Each of the two extremal modules of this subtree must contain an internal path between distinct ports (a B module cannot be extremal); these paths contribute >=4 further edges. If just one seam is used, at least four traversals give length >=12, and two traversals give length >=8 precisely by (1). Thus (1) implies girth eight. Violation of (1) gives a cycle of length at most seven using shortest paths in two disjoint modules and their two matching edges. Its induced shore has cut capacity at most seven; the complement has at least 37 vertices and cannot be a forest with such a small cut (in a cubic graph an induced forest F has boundary |F|+2 times its number of components). This also proves that cyclic connectivity >=8 implies (1).

For the upper bound suppose a scramble of order nine exists. Each seam is an 8-cut. Both sides cannot contain a whole egg, and if neither contained a whole egg, all eggs would cross the seam and its eight ports at one end would hit them. Orient every tree edge toward the unique side containing a whole egg. Take a sink node. Removing its eight ports leaves components in the branches of the indexing tree and, within the module, possibly the six-tree and one 8-cycle. Every branch is forbidden by the seam orientation. Each remaining local region is a shore of capacity eight and has fewer than nine vertices. Such a shore cannot contain a whole egg of an order-nine scramble: otherwise all eggs meet it, making it a hitter of size at most eight. Therefore all eggs meet the eight sink ports, a contradiction. This is the familiar tree-cut/screewidth orientation upper bound in this concrete setting; compare Cenek et al., [Scramble number and tree-cut decompositions](https://doi.org/10.26493/2590-9770.1792.fb4), Theorem 1.1.

## 2. Exact finite certificate for cyclic connectivity

It remains to show that (1) excludes all cuts of capacity <=7 with both shores of size at least six. A cut with a cyclic shore in a graph of girth eight has that shore of size at least eight; consequently excluding these balanced-at-six cuts suffices. The small finite calculation below is on 256 port masks and 13 capped size states; the induction proves the exclusion for every tree shape, size and locally allowed collection of matching permutations. It is not a finite-order search over whole graphs.

Root the module tree at a leaf. For any rooted subtree not including its parent seam, encode a cut by the mask x of root ports on its first side and sizes (a,b) of its two shores, each capped at six. Every such subtree contains a leaf module H, so its possible states belong to

    S = [(0,6),(1,6),...,(5,6),(6,0),(6,1),...,(6,6)].

A profile D(x,a,b) is its minimum internal cut cost, clipped at eight (unattainable states also eight). All costs are nonnegative, so clipping is exact for every decision at cutoff seven. The fixed isolated modules H and T0 also have enough vertices for S. Their profiles H and T are computed by choosing the terminal mask, then independently all 64 assignments of the six tree vertices and (for H) all 256 assignments of the cycle vertices. Combine by exact sizes before capping. These two local minimizations are independent conditional on the terminal mask.

For a child type X and parent type Y, let R_XY(x,z) mean that some allowed seam permutation maps mask x to z. For HH, HT, TT compute R by enumerating the 8! permutations and checking the 28 inequalities (1); TH is the transpose of HT. If either endpoint is B, R is simply equality of mask cardinalities. Define the seam operator

    A_XY(D)(y,s) = min(8, min_{x,z:R_XY(x,z)} (D(x,s)+popcount(z xor y))).

When edge-specific matching choices are fixed, this is a lower bound for their actual seam costs; minimizing over all permitted permutations provides a universal envelope. This operator is evaluated by first minimizing over x at each reachable z, then the exact hypercube distance transform (each of the eight bit coordinates contributes a possible cost-one flip).

For profiles A and B already expressed at the same mask y, write A plus B for min-plus convolution of capped size pairs with costs added and clipped. These represent disjoint vertex sets; cap of summed sizes equals sum followed by cap. For a degree-three parent use A plus_y B, which also adds (popcount(y),8-popcount(y)) to the summed sizes, accounting for its own eight isolated ports. In the degree-two parent, T already contains its ports.

Define two candidate universal lower envelopes by the height-one subtrees:

    D_T = T plus A_HT(H),
    D_B = A_*(H) plus_y A_*(H).

Let

    A_T = min(A_HT(H), A_TT(D_T), A_*(D_B)),
    A_B = A_*(min(H,D_T,D_B)),
    A_H = min(A_HH(H), A_TH(D_T), A_*(D_B)),

where min is entrywise and * is unrestricted. The exact finite certificate is the three assertions

    T plus A_T >= D_T,                              (2)
    A_B plus_y A_B >= D_B,                          (3)
    (H plus A_H)(y,6,6) = 8 for every mask y.        (4)

All inequalities are componentwise. The standard-library checker linked below evaluates exactly these expressions; there are no heuristic choices or numerical tolerances. An independent C++ run using direct Gray-code module cut enumeration and a separate min-plus implementation also returned the same closure and closing property.

The recurrence proof is induction on rooted subtree height. A leaf has profile H. If the root is degree two, its child has one of the three types; by induction its charged profile is entrywise >= A_T. Convolution with its own profile T preserves this inequality, so (2) gives the bound D_T. A branching root has two children with charged profiles each >= A_B; (3) gives its bound D_B. The final leaf root has one child, whose charged profile is >= A_H. Equation (4) excludes every whole-graph cut of capacity <=7 with both sides of size >=6. This proves the required cyclic connectivity. Any seam itself separates cyclic parts: both components of the indexing tree cut contain an original leaf H and hence an intact 8-cycle. Therefore cyclic connectivity is exactly eight. The companion theorem B (strict cyclic threshold) applies at k=8 since n>=44>22, so sn>=8. Combined with the sink argument, sn=8.

## 3. Reproducibility and precise scope

[Exact Python certificate](../sims/cyclic_eight_tree_agent24.py), executed 2026-12-03, reports allowed permutation counts HH=1664, HT=5376, TT=23040 (of 40320), and the following clipped profile-entry histograms (each 3328 entries):

| cost | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| H | 2 | 0 | 16 | 26 | 98 | 220 | 390 | 238 | 2338 |
| D_T | 2 | 0 | 16 | 26 | 82 | 188 | 318 | 302 | 2394 |
| D_B | 2 | 0 | 16 | 18 | 74 | 130 | 242 | 242 | 2604 |

The checker asserts (2)-(4) at all entries, including unattainable states. The permitted matching counts and closure are reproduced by the independent C++ calculation; no claim that an arbitrary cubic 8-connected graph has this module decomposition is made. Fixed seam permutation (0,2,1,3,4,6,5,7) is admissible for every connected module pair (checked by (1)), so every indexing tree admits the construction.

This closes the sharpness question for the universal implication lambda_c>=c => sn>=c+1 at c>=9: replacing 9 by 8 is false for unbounded order, including arbitrary branching and variable matching choices. The direct sink argument is a standard upper-bound technique; the new part is the exact local-to-global cyclic connectivity criterion for these eight-port cage-fragment expansions and its use to produce the unbounded sharp family. Scoped searches for cyclic connectivity and scramble number (2026-12-03) located the general screewidth upper bound, cubic cyclic-cut completion results at connectivity 4/5, and general uniform scrambles; did not identify this precise family or local criterion. Priority and independent review remain pending. The structural classification of sn=8 in the whole cyclically 8-connected cubic class remains open, but [the exact polynomial cyclic-boundary algorithm](cyclic-boundary-agent24.md) now decides every such graph at threshold nine. Unrestricted FPT Q6.4 remains open.
