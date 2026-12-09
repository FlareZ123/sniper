# Hexagonal triangles force three-colourable components

Agent 29, 2026-12-03. Analytic companion to the one-third boundary problem. Independent review pending. This does not resolve the unrestricted boundary problem or add an original-problem count.

## Theorem

Let a finite split family F admit a common probability distribution on spanning trees with expected load at most 5/3 on each split. If a connected component of its crossing graph contains a crossing triangle whose signature atoms are the six vertices of a cube hexagon, that entire component is three-colourable. In fact it admits a circular representation on a refinement of those six atoms with weighted gaps giving the colour bound. All splits outside that circular family are supported inside single refined atoms and have no crossing edges to the circular family.

Thus any counterexample to f(1/3)=3 has a component that is triangle-free or whose every crossing triangle has the five-atom star signature. Here circular representation means that each represented split consists of two complementary arcs of one cyclically ordered set. The result strengthens the previous three-colourability of nonlocalized cuts and of the closed neighbourhood of a triangle.

## Proof

Use the hexagon case of [triangle rigidity](triangle-rigidity-agent29.md). The six nonempty atoms X form a cycle in which every support tree induces a connected tree on every atom, and its interatom edges project to the cycle with exactly one edge omitted. If p_e is the omission probability of cycle edge e, then 0 <= p_e <= 1/3 and sum_e p_e=1. Each split in F splits at most one atom: two internally split connected atoms would give load at least two in every support tree.

### 1. The full entrance-separating chain

For each atom X distinguish its predecessor and successor cycle edges, denoted e_L and e_R. An entrance is the endpoint in X of the corresponding interatom tree edge when that edge is present; its vertex may vary with the support tree. Define C_X to be the family of nonempty proper subsets Y of X with the following properties in **every** positive-probability tree T:

* the internal split Y | X minus Y is fundamental in T[X];
* if e_L is present, its entrance lies in Y;
* if e_R is present, its entrance lies outside Y.

These are conditions on subsets of the ground set, not just on cuts listed in F. Some tree T0 contains both incident cycle edges, because p_L+p_R <= 2/3. In T0 the members of C_X are fundamental shores of T0[X] rooted at its right entrance, all containing its left entrance. They form an inclusion chain. This applies also if C_X is empty or X is a singleton. Order the points of X by the successive differences of this chain (and the final complement); denote the resulting nonempty layers by the refined atoms of X. A subset straddles a member of C_X when it meets both sides of that internal split.

The earlier hexagon classification shows that every nonlocalized eligible cut that splits X has an internal split with one orientation in C_X. Here is the short argument: the five other atoms form a path, with at least one membership transition e on it. Its expected contribution is 1-p_e >=2/3, and the internal contribution is >=1. Thus there is exactly one transition, p_e=1/3, the internal contribution is exactly one in every tree, and there is no crossing incident edge of X. Orient the cut so the predecessor of X is included. Since there is exactly one transition, its successor is excluded, giving precisely the two entrance conditions above. Consequently each nonlocalized cut is an arc split of the refined cycle. A nontrivial whole-atom cut must also be an arc split, since four cycle transitions have total expected contribution >=4-1=3.

### 2. A localized straddler is forced into the full chain

Suppose a nonempty proper shore L contained in X is eligible and straddles some Y in C_X. Every eligible cut has fundamental probability at least 1/3, since its load is a positive integer with expectation <=5/3. Take a support tree in which L is fundamental globally. Its internal split is fundamental in T[X], since it is proper in the connected atom X, and no present incident entrance can lie in L.

The fundamental internal splits L and Y are compatible in T[X]. Because L straddles Y, this compatibility implies that L contains **one entire side** of Y | X minus Y. It cannot contain both sides since L is proper. This is a fixed set relation independent of the chosen tree. Suppose it contains Y; the other case is symmetric. Whenever e_L is present its entrance lies in Y and therefore L, so any tree in which L is fundamental globally must omit e_L. The fundamental probability of L is >=1/3 while p_L<=1/3; hence p_L=1/3 and the fundamental event of L is precisely the omission event of e_L (up to null events). All nonfundamental loads of L equal two by saturation of the expectation bound.

In every tree where e_L is present, the crossing edge e_L and the proper internal split already contribute at least two to the load of L. Thus the internal split has load exactly one and the other incident edge, if present, does not cross. In every tree where e_L is omitted, L is fundamental globally and the same internal load and noncrossing other entrance conditions follow. Together with containment of Y this shows L itself belongs to C_X. In the symmetric case its complement in X belongs to C_X. In either case it is an arc of the refined cycle with exactly two boundary gaps: the corresponding omitted original edge (weight 1/3) and an internal gap (weight zero).

It follows that any eligible localized shore not of this form either equals X (a whole-atom arc), or fails to straddle every member of C_X. In the latter case all its points have the same chain-membership signature, i.e. it is contained in one refined atom. Such a cut is compatible with every arc split whose boundaries are refined-atom gaps. Cuts supported inside distinct refined atoms are compatible with one another as well. In particular no crossing edge joins these residual cuts to the circular family.

### 3. Weighted circular colouring

Give each original gap e weight p_e and each internal refined gap weight zero. All the represented eligible cuts have two boundary gaps with weights summing to at least 1/3: for a whole-atom arc, its expected load is two minus this sum; for a nonlocalized splitter or localized straddler, one gap has weight 1/3 as proved above. Place successive intervals of these gap weights around a circle of circumference one, in their cyclic order, and assign each gap its interval midpoint (retain the combinatorial order at weight-zero intervals). Colour an arc with endpoint gaps u,v by the half-open third containing (c_u+c_v) mod 1.

Crossing arcs have four distinct alternating endpoint gaps u,x,v,y. On consistent cyclic lifts their colour sums differ modulo one by D=(c_x-c_u)+(c_y-c_v). Both D and 1-D are at least (p_u+p_x+p_v+p_y)/2 >=1/3, by disjoint intervening weights and half of each endpoint weight. Hence the two sums cannot lie in the same third. This remains true when zero-weight gaps have coincident midpoint coordinates. The entire circular family is three-colourable; the given crossing triangle belongs to it. Residual cuts have no crossing edges to it, proving the theorem.

## Finite diagnostic

The [exact seeded script](../sims/hexagon_component_agent29.py) constructs 1,000 hexagon packs with six or nine trees, arbitrary atom blowups and varying or fixed entrances, enumerates every eligible cut and every full-chain split, and checks both classification and coloring using integer arithmetic. It finds 13,105 circular cuts (2,080 splitting an original atom) and 971 residual cuts, all passing. This is a regression, not the proof.

## Consequences and limits

Every component containing a hexagonal triangle is solved at the boundary, not just the triangle neighbourhood. In particular any induced four-critical crossing graph must either be triangle-free or have only star triangles. The full chain may be chosen without reference to which other eligible cuts occur, so the argument allows arbitrary nested localized cuts and arbitrary entrance vertices in the trees. The star signature has an attachment omission of probability 2/3, and the saturation step in Section 2 does not automatically transfer to it. The general upper bound 24 and exact lower bound three are unchanged pending a treatment of star-only and triangle-free components.
