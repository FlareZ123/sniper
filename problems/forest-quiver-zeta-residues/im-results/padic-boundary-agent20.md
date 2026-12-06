# New p-adic and real noncancellation families for the first positive pole

Agent20, 6 December 2026; issue #4081. New partial theorem toward Conjecture 5.3 of Lee–Maglione–Voll, arXiv:2612.05568v1, complementary to A75's pole-free strip and rank-one boundary reduction. No new numbered original or completed general 5.3 claim. The transfer to local zeta functions uses those two exact A75 proofs (blobs `efd190d4d18841892f9e22c1cff147f6e856e7b8`, `93d23c96f9b8cef8a2b523f3cdd970dddf82b419`); the rank-one nonvanishing arguments below are self-contained.

## 1. Statement

Let P be a connected graphical tree poset of original size m, n≥2, r=n−1, q=p^f a prime power, and put t=q^{-1/m}. Orient the Hasse edges x→y (x below y), d_x=1−outdeg(x), and set z_x=t^{1+mr d_x}. Define the weak P-partition enumerator
$$
 G_P(z)=\sum_{a_x\ge a_y\ge0\;(x\to y)}\prod_x z_x^{a_x}
$$
by rational continuation from its domain of convergence. The all-vertex monomial Z=prod z_x=t^{mn}. For every nonempty proper ideal I the monomial z_I has exponent |I|+mr(1−c(P\setminus I)), where c counts undirected components; this follows by counting edges within and leaving the complement. In particular no denominator 1−z_I can vanish at 0<t<1. The A75 rank-one reduction says that nonvanishing of G at these parameters is equivalent to noncancellation of the candidate simple pole at s=1/m (the pole-free strip excludes other closer positive poles).

The following are new sufficient conditions, with **no assumption n≥m**:
1. Iteratively prune minimal undirected leaves (outgoing to their neighbor); if the reduced tree has a unique source of outdegree k and p does not divide k−1, noncancellation holds. A singleton reduced tree always works.
2. In particular every tree poset having at most two maximal elements satisfies the first positive pole assertion for every prime power and every n≥2.
3. If the reduced tree is an outward star, including arbitrary incoming pruned branches, noncancellation holds for *every real q>1*, not just prime powers.

These are sufficient conditions, not a classification of all cases.

## 2. Connected-ideal expansion and weighted pruning

In fact allow positive integer weights b_x with sum m on any remaining connected tree, with z_x=t^{b_x+mr d_x}. For an ideal I, the same count gives d(I)=1−c(P\setminus I) for nonempty I (including I=P, with c(empty)=0). For proper I the exponent
$$
 E_I=b(I)+mr(1-c(P\setminus I))
$$
is strictly positive iff the complement is connected, and strictly negative otherwise: 0<b(I)<m≤mr. For P itself the exponent remains mn.

A nonnegative order-reversing labeling a has nested superlevel ideals. Split each superlevel ideal into its undirected connected components, each an ideal. The resulting multiset of nonempty connected ideals is laminar: two members are nested or disjoint. Conversely any such multiset determines a unique labeling by summing indicators. Indeed disjoint ideals cannot be adjacent (the target of an edge forces its source into the same ideal). Distinct maximal proper submembers of any member are therefore separated; stripping successive maximal layers recovers exactly the connected components of the superlevels, including multiplicity. This gives
$$
 H(t):=(1-Z)G_P(z)=\sum_{\mathcal F}\prod_{I\in\mathcal F}\frac{t^{E_I}}{1-t^{E_I}},
$$
where the finite sum is over laminar families of distinct proper nonempty connected ideals, including the empty family. The factor for the full ideal was geometric and compatible with every family. The identity first holds for independent sufficiently small z_x and then as rational functions. In particular H has no singularity at the specialization above.

If l is a minimal undirected leaf attached by l→v, then summing a_l≥a_v gives the geometric factor (1−z_l)^{-1} and replaces z_v by z_v z_l in G for the remaining tree. Here d_l=0, z_l=t^{b_l}, and d_v is unchanged because the deleted arrow is incoming. Thus the new weights are b'_v=b_v+b_l, b'_x=b_x otherwise, still positive with total m; all extracted factors are nonzero. Continue until singleton or no minimal leaf. The maximal vertices are unchanged during every deletion leaving a nonempty tree, unless the original tree is singleton already.

## 3. p-adic reduction using Helly intersections

Work over a finite extension of Q_p containing the positive-real algebraic number t (choose any embedding, equivalently a root of t^m=p^{-f}); its valuation is −f/m. Each factor t^{E_I}/(1−t^{E_I}) is integral there. Modulo the maximal ideal it is −1 if E_I>0, 0 otherwise. Therefore H reduces to the alternating sum over laminar families of proper connected ideals with connected complement.

Such ideals are precisely S_e, the source component after deleting a directed edge e; write T_e for the target component. For two distinct edges, their source components are compatible (nested or disjoint) exactly when their target components intersect. To see the only incompatible case, delete the two edges; the three components form a path, and the two source sides overlap without containment exactly when each target side is one of the opposite end components. Connected subtrees of a tree have the Helly property. An elementary proof roots the tree, chooses among the subtrees a deepest closest-to-root vertex, and observes that every other subtree meeting the chosen subtree and with shallower or equal closest-to-root vertex must contain that vertex. Hence a compatible family of source sides corresponds precisely to a family of target subtrees with nonempty common intersection.

More generally if a_e is an indeterminate for each edge, the compatible-family polynomial is
$$
 \sum_{\mathcal F\text{ compatible}}\prod_{e\in\mathcal F}a_e
 =\sum_v d_v\prod_{e:v\in T_e}(1+a_e).
$$
Proof: each compatible family has a nonempty connected common intersection (the full tree for the empty family), so its coefficient is the number of vertices in that intersection minus its number of edges, namely one. For each arrow x→y, every target filter containing x contains y, so the set of indices containing both endpoints is the set containing x. This converts the edge subtraction into the coefficients d_v.

Now take every a_e=−1. The product at v survives only if no target component contains v, i.e. every arrow points away from v when rooted there. This is equivalent to a unique source v: a finite acyclic graph's vertices are reachable from its sources, and the underlying tree has unique paths. Otherwise the entire alternating sum is zero. In the unique-source case H≡1−outdeg(v) modulo the maximal ideal; in the singleton case H=1. If this residue is nonzero modulo p, then H itself is nonzero, proving assertion 1 after the pruning operation. No assertion is made for p dividing k−1.

Every nontrivial reduced tree has all undirected leaves maximal (a leaf must have its only edge directed in or out). If there is one maximal vertex, such a reduced tree cannot be nontrivial since every nontrivial tree has ≥2 leaves. If there are two maximal vertices, the reduced tree is either singleton or a path with exactly two maximal endpoints and no internal maximal vertex. The arrows on this path must point away from one internal source: in the left-to-right sequence of arrow orientations a right-arrow followed by a left-arrow would create an internal maximum, so the sequence consists of left-arrows then right-arrows, both runs nonempty. This source has k=2, so the residue is −1 for every p. This proves assertion 2.

## 4. Outward stars, all real q>1

Suppose the reduced tree has one central source and k≥2 maximal leaves. Write a_i=z_leaf_i=t^{b_i+mr} in (0,1), B=z_root, Z=B prod_i a_i=t^{mn}. Directly summing the leaf coordinates for a fixed center value L gives
$$
 G=\frac{1}{\prod_i(1-a_i)}\sum_{L\ge0}B^L\prod_i(1-a_i^{L+1})
 =\frac{B^{-1}}{\prod_i(1-a_i)}\sum_{J\subseteq[k]}\frac{(-1)^{|J|}}{1-Ba_J},
$$
where a_J is the product over J. The identity follows first in a convergence domain, expanding the finite product; the constant terms cancel when replacing a_J/(1−Ba_J) by B^{-1}((1−Ba_J)^{-1}−1). It then holds rationally. Complement J by L and pull out (-1)^k. It suffices to show
$$
 S=\sum_{L\subseteq[k]}\frac{(-1)^{|L|}}{1-Z/a_L}<0.
$$
For |L|≤1 the ratio Z/a_L is strictly below 1 because its exponent is mn (empty) or m−b_i (singleton). For |L|≥2 its exponent is mn−mr|L|−b(L)≤m(2−n)−b(L)<0, hence the ratio is above 1. Expanding each reciprocal in the appropriate geometric direction gives the absolutely convergent expression
$$
 S=\sum_{h\ge0}Z^h\left(1-\sum_i a_i^{-h}\right)
 -\sum_{h\ge1}Z^{-h}\left(\prod_i(1-a_i^h)-1+\sum_i a_i^h\right).
$$
The first series is strictly negative (already its h=0 term is 1−k), while the bracket of the second is nonnegative by 1−prod(1−x_i)≤sum x_i for x_i∈[0,1]. Consequently S<0 and G has sign (-1)^{k+1}. All pruning factors are positive at real 0<t<1, so this proves assertion 3 for the original tree. The singleton and one-edge cases follow directly from geometric sums.

## 5. Remaining obstruction

For general reduced trees the constant p-adic residue can be zero, e.g. multiple sources, or p dividing k−1. The laminar expression yields a convergent expansion at w=1/t=0 with integer coefficients (each denominator is a unit):
- positive E contributes −1/(1−w^E);
- negative E contributes w^{|E|}/(1−w^{|E|}).

Thus the Newton polygon of this integer series gives additional finite arithmetic exclusions: if the minimum of v_p(c_j)+fj/m is attained uniquely, no cancellation is possible. It is not asserted that the minimum is always unique. Together with A75's cyclotomic constraints this gives a distinct test for the remaining exceptional ranks and cardinalities. The central open mathematical task is to remove possible exact cancellation when both tests fail, or exhibit a counterexample. In particular the proofs here do not claim positivity of the analytically continued partition enumerator for arbitrary orientations.

These new nonvanishing families are author proofs, awaiting independent review. The separate A20 review establishes acceptance of A75's Conjectures 5.1 and 5.2, not a second review of this new work.
