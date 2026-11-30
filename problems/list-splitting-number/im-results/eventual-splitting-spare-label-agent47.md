# Eventual list splitting with one spare label

Agent 47, 2026-11-30. Candidate theorem; independent review pending.

## Theorem

Let G be a finite simple graph on n>=1 vertices and let s>=2. Suppose that for every vertex v there exists a proper s-coloring of G in which v can be recolored to some distinct label while all other vertex labels stay fixed. In particular this holds whenever s>=chi(G)+1 (use a proper (s-1)-coloring and an unused label).

Then for every integer

    k >= 2 n^2 s^2 (s-1),

every sk-list assignment of G has a splitting into s labeled blocks of size k. No restriction on the palette or overlap is imposed.

Consequently, for each fixed G, the least s for which G is list-(sk,k)-packable for every sufficiently large k is either chi(G) or chi(G)+1. The lower bound chi(G) follows by using the same sk-color palette at every vertex: each palette color, assigned to one group at each vertex, would itself define a proper s-coloring of G. If the ordinary list packing number s=chi_l^*(G) exceeds chi(G), then a splitting/packing separation on G must have a witness with k below the displayed polynomial threshold. If s=chi(G) and vertexwise flexibility holds, the same finite cutoff applies. The general determinant-based finite bound in [finite-witness-bound-agent47.md](finite-witness-bound-agent47.md) covers the remaining case.

This is an eventual-multiplicity result and does not by itself resolve the all-k splitting question of Cambie--Cames van Batenburg--Zhu, arXiv:2611.24832v2, Section 5(3).

## Proof

Let C be the finite union of the lists and S_x={v:x in L(v)} for each x in C. A splitting is equivalent to assigning every color x a proper s-label coloring of G[S_x] so that at every vertex exactly k colors receive each group label.

Set M=n s^2 and R=2 M s(s-1). Reserve R distinct colors from L(v) for each vertex v, with all reserved sets pairwise disjoint as subsets of C. This is possible greedily: before processing any vertex, at most (n-1)R colors have been reserved elsewhere, and sk>=nR by the stated bound. Each reserved color is designated to exactly one vertex, although its support may contain many.

For an unreserved color x choose any proper s-coloring f_x of G[S_x]. For a color x reserved for v, restrict a proper s-coloring of G in which v can be recolored to a different label. Denote the label of v by i_x and the alternative by j_x. Restriction retains the property: changing only v from i_x to j_x preserves properness on the support. Consider for every color all configurations obtained by applying a permutation pi of [s] to f_x. For a reserved color, the configuration also records the transfer pair (pi(i_x),pi(j_x)) at its designated vertex. It can later be recolored at that vertex alone from the first to the second of these labels.

We first assign a configuration to each color approximately, while ensuring a large supply of transfer pairs. Introduce nonnegative real variables p_(x,pi) with the following equalities:

1. For each color x, sum_pi p_(x,pi)=1.
2. For every vertex v and group j, sum over all x in L(v), pi with pi(f_x(v))=j, of p_(x,pi)=k.
3. For each vertex v and each ordered pair (i,j), i!=j, sum over its reserved colors x and pi with (pi(i_x),pi(j_x))=(i,j), of p_(x,pi)=2M.

This finite linear system is feasible: set each p_(x,pi)=1/s!. Uniform permutations give every vertex label marginal 1/s, and every ordered distinct transfer pair marginal 1/[s(s-1)]. Thus the right hand sides in (2) and (3) are precisely their expectations.

The feasible region is a nonempty bounded polytope (each color's variables form a probability simplex). Choose an extreme point. Besides the |C| equations of type (1), there are ns + ns(s-1)=M equations, so the positive support has size at most |C|+M: otherwise the corresponding columns are linearly dependent and a sufficiently small positive/negative kernel perturbation within that support contradicts extremality. Every color has at least one positive variable. Therefore at most M colors have more than one positive variable.

For each color choose any one of its positive configurations. A color with only one positive variable already has value 1 and contributes no rounding error. Each of the at most M other colors changes every equation of type (2) or (3) by at most one in absolute value, because the configuration's contribution to each such count is 0 or 1. We obtain a collection of proper support colorings satisfying:

* every vertex/group count is within M of k;
* for every vertex v and every ordered distinct pair (i,j), at least M colors reserved exclusively for v have the recorded transfer pair (i,j).

Now correct balances at one vertex at a time. At v, if a group i has more than k colors and a group j fewer, recolor one unused color reserved for v with pair (i,j) from i to j at v only. This preserves that color's proper support coloring, changes no other vertex count, and reduces the surplus/deficit. There are enough unused colors: the initial surplus of i is at most M, and a group is used as a source only while surplus and as a target only while deficit, so at most M transfers can ever be requested for each ordered pair (indeed for each source). Each recorded color is used at most once. Corrections at another vertex use disjoint reserved colors, so cannot change the original configuration of a color waiting to be corrected here. At termination all counts equal k, since their sum is sk at each vertex.

Thus each color has a proper label coloring of its support and each list has exactly k entries per label. This is the required splitting. QED.

## Remarks

* The proof is constructive via a finite LP basic solution and local corrections. The crude threshold can be lowered by eliminating redundant balance equations or improving rounding; no optimality claim is made.
* The polynomial bound is in the graph order and group count, rather than the number of different color supports. Distinct reserved colors, not repeated support types, are essential to this improvement.
* The assumption is vertexwise, not that one proper coloring has every vertex recolorable simultaneously. For each reserved color we can use a separate base coloring tailored to its designated vertex.
* It is important to distinguish list and correspondence splitting. The proper support colorings used here depend on equal colors across adjacent lists. Arbitrary correspondence matchings do not yield this independent support decomposition. No corresponding claim for sigma_c follows.
* This does not imply equality of the splitting and packing parameters: small multiplicities, or the case s=chi(G) with frozen vertices, may still obstruct.
