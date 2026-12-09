# Triangle-bouquet core determinant realizability: signed-cycle criterion

Agent 26, 4 December 2026. Author-level analytic companion to Lu arXiv:2612.03256v1 Q7.1. Extends the [pseudoforest-core classification](pseudoforest-core-determinant-agent26.md), especially its first genuinely multicyclic nonbipartite core class. The [Agent55 bipartite C4-free cactus theorem](char2-cactus-core-agent55.md) remains distinct; this result concerns nonbipartite cores, including square-containing K2,3-free links. No new original-solution count; independent review and external priority pending.

## 1. Exact theorem

Let L be a finite simple graph on n vertices. A determinant realization over F means vectors u_v in F^2, nonzero and with pairwise distinct projective directions, with det(u_v,u_w) in {+1,-1} on every edge. In characteristic two this is determinant one.

Let S be the seed set (all vertices of degree at least three, and one seed in each component having none) of the [core decomposition](star-core-decomposition-agent55.md). Assume every connected component C of the graph induced by S is a tree or a triangle bouquet with trees attached: all its cycle blocks are triangles sharing one common vertex h, and all other edges form rooted trees attached to the bouquet vertices. A single triangle is allowed.

In each nontrivial bouquet label its petals (a_i,b_i), so h,a_i,b_i form a triangle. A short chain means a two-edge path whose internal vertex has degree two in L and whose endpoints are seeds. Form a signed multigraph P on the petals. For each distinct pair i,j insert:

* an equality edge i--j if there are short chains a_i--a_j and b_i--b_j;
* an inequality edge i--j if there are short chains a_i--b_j and b_i--a_j.

Both edges may occur; then they are contradictory. The signs are well-defined even when one or both individual endpoints are relabelled (which simply switches the sign convention at that petal). Call P balanced if there exist s_i in {+1,-1} such that equality edges require s_i=s_j and inequality edges require s_i=-s_j, equivalently no cycle has an odd number of inequality edges (including a contradictory parallel pair).

Over every infinite field F, or finite F_q with q>20(n+1)^3, the following are exact criteria:

* In characteristic two: L is determinant-realizable iff it is C4-free.
* In odd characteristic other than three: iff L is K2,3-free and every bouquet P is balanced.
* In characteristic three: iff the preceding odd-characteristic conditions hold and, for each petal triangle, at most one of its three vertex pairs has an internal short chain.

The conditions are polynomial-time recognizable (ordinary graph decomposition, common-neighbor counts and a signed graph BFS). In particular the odd criterion is not a numerical search or field-size-dependent sign problem.

For sufficiently large finite fields, the corresponding H(L) embeds in the elation semibiplane E_q iff L is C4-free in characteristic two. In the odd homology semibiplane B_q it embeds iff the appropriate odd determinant criterion holds and (L is bipartite or q=1 mod 4). This follows from the existing large-field signed-link lifts, recalled below. This theorem concerns these two classical host families, not universal curvature forcing.

## 2. Necessity and exact bouquet slopes

Any independent pair of vectors has at most two common determinant-neighbor directions in odd characteristic, namely the directions of their sum and difference; in characteristic two there is only one. Hence K2,3-freeness or C4-freeness is necessary respectively.

Work now in odd characteristic. Apply one SL2 map so u_h=(1,0). Independently flip the signs of each of the 2k peripheral vectors (which changes no determinant constraint or direction). All peripheral vectors can thus be written

    u_(a_i)=(t_i,1),   u_(b_i)=(t_i+s_i,1),   s_i=+1 or -1.

Indeed their determinant with h is one after the flip, and the triangle side requires their first-coordinate difference to be +/-1. This normal form applies to EVERY realization, not only a selected parameter family.

A short chain between two peripheral vertices p,q has exactly one possible fresh direction, their sum: their difference is proportional to the already occupied u_h. K2,3-freeness ensures at most one such chain per pair, since h is already a common neighbor. Write a_i,b_i using bits 0,1. The unique possible slope (first coordinate divided by second) for a cross-petal chain with bits alpha,beta is

    (t_i+t_j+alpha*s_i+beta*s_j)/2.

For fixed i,j, distinct bit pairs can collide only if they differ in both bits; in that case the parallel pair (00,11) collides iff s_i=-s_j, while the crossed pair (01,10) collides iff s_i=s_j. The other comparisons differ by +/-s_i or +/-s_j. Since 2 is nonzero this yields precisely the signed constraints, proving their necessity.

The root-peripheral pair h,a_i has common neighbor b_i. Its only fresh short-chain direction is (t_i-s_i,1), since (t_i+s_i,1) is occupied. Similarly h,b_i gives (t_i+2s_i,1). The pair a_i,b_i has short-chain direction with slope t_i+s_i/2. All of these, together with the peripheral slopes t_i,t_i+s_i, are distinct affine polynomials except that the three short-chain constants -s_i,2s_i,s_i/2 coincide in characteristic three. Thus the triangle exception is necessary, and there are no further forced collisions within a petal. These conclusions hold regardless of tree attachments.

Conversely, if P is balanced choose compatible signs. In the above normal form the root direction is infinity, all other base directions are finite, and every allowed base short-chain direction is given by the displayed formulas. The coefficient patterns of the affine forms in independent variables t_i separate different types: a single-petal slope has coefficient 1 at its petal only, a cross-petal slope has coefficient 1/2 at exactly two petals. Two forms with the same coefficient pattern are distinguished by the preceding constant comparison and the characteristic-three condition. All base candidates are therefore pairwise generically distinct. They are realized on specialization and scaling by the inverse endpoint determinant. In characteristic two, every pair of distinct bouquet vertices has a common core neighbor, so C4-freeness forbids every internal short chain with both endpoints on the bouquet. Use the same coordinates with s_i=1; generic t_i separate all base directions, and the triangle edges have determinant one. In either characteristic any two nonadjacent base vertices are peripheral vertices of different petals; their determinant is a nonconstant affine polynomial. This last assertion is also needed for tree attachments and characteristic-two length-three chains.

## 3. Attaching arbitrary trees

Fix the bouquet parameters and core-edge signs just chosen. Orient each attached tree outwards from its base vertex. For a child v of p, prescribe det(u_p,u_v)=1 and let u_v=v_0+t_v u_p, where v_0 is a vector already fixed by the parent history with det(u_p,v_0)=1. Such a base is supplied, up to sign, by the parent's parent (or a base neighbor of the attachment vertex). If the component is a single tree, normalize a root to (1,0), use (0,1) as the base for its children, and use the same recurrence. These are independent polynomial affine parameters. Greedy avoidance of finitely many old projective directions proves that all seed directions can generically be distinct, since the affine line does not contain zero.

For every pair of distinct nonadjacent seeds x,y, det(u_x,u_y) is not identically constant. If both are on the bouquet this was proved above. Otherwise choose an off-base endpoint y of maximum depth; x is not a descendant of y. Its parent p is not x by nonadjacency. Varying t_y changes the determinant with nonzero generic coefficient det(u_x,u_p). This also proves the same statement for pure trees.

Every short chain a-w-b is represented by raw vector u_a+epsilon*u_b, then scaled by the inverse endpoint determinant. If a,b have a common core neighbor p, choose epsilon in odd characteristic so det(u_p,u_a+epsilon*u_b)=+/-2 (the two edge determinants with p are already fixed signs). There is at most one such chain, by K2,3-freeness. There are no such chains in characteristic two, by C4-freeness. If a,b have no common neighbor, choose either sign for a single chain or opposite signs for two chains; in characteristic two only one chain is possible. These sign choices agree with the base formulas of Section 2. There are no two common core neighbors, since the bouquet-tree core contains no four-cycle.

We claim that any distinct pair of candidates (seed directions or raw short-chain directions) has nonzero generic determinant. For two chain candidates with identical endpoint pair and opposite signs the determinant is +/-2 det(u_a,u_b), nonzero in the allowed characteristic. If all support vertices lie on the bouquet, Section 2 applies (a pure tree root by itself is trivial). Otherwise take an off-base vertex v of maximum depth among the union of the two supports. No other support vertex descends from v. After rescaling and exchanging the candidates if needed, write A=u_v+a', where a'=0 or +/-u_w, and let p be its parent. We have

    det(u_p,A)=1+det(u_p,a').

This is independent of t_v and is not identically zero: a'=0 or w=p is immediate, w adjacent to p is the prescribed common-neighbor sign choice, and otherwise det(u_p,u_w) is nonconstant by the preceding lemma. If the second candidate B has no v in its support it is a fixed generically nonzero vector as t_v varies. If B=u_v+b' after rescaling, then det(A,B)=det(A,b'-a'), where b'-a' is generically nonzero (distinct remaining supports, or opposite signs in odd characteristic). In either case fix the other parameters generically so that the indicated fixed vector is nonzero and det(u_p,A)!=0. The variable A runs along an affine line not through zero, hence is not always proportional to that fixed vector. This proves nonzero generic comparison, including the shared-leaf case.

All these nonzero polynomials can be avoided simultaneously over an infinite field. In characteristic two, also require det(u_a,u_b)!=1 for every internal length-three chain of a core component. Its distinct endpoints cannot be adjacent in the core (they would close a four-cycle), so this is a nonzero polynomial by the nonconstancy lemma; a return a=b automatically satisfies it.

For a uniform finite bound, every seed coordinate polynomial has degree <=n, since the base coordinates have degree one and every outward tree step adds at most one. Every comparison or length-three inequality therefore has degree <=2n. There are at most binom(n,2) comparisons and at most n distinct relevant length-three chains; the finite-grid polynomial bound ensures simultaneous nonvanishing for q>2n[binom(n,2)+n]. Scaling candidates by the nonzero endpoint determinant gives all local realizations. The characteristic-two and odd-field component separation and long-chain extension theorems below impose smaller further field bounds, dominated by 20(n+1)^3.

## 4. Global extension and semibiplane translation

Use the exact [odd-field decomposition, Theorem A](star-core-decomposition-agent55.md) and [characteristic-two decomposition, Theorem A](char2-cactus-core-agent55.md). In odd characteristic it is enough to realize each component augmented by its internal length-two chains, and at most two cross-component chains per endpoint pair. In characteristic two additionally require the local length-three endpoint inequality already verified, at most one cross-component length-two chain per pair, and no length-four return. The chain multiplicity and return conditions follow immediately from K2,3-freeness or C4-freeness. The decompositions use independent SL2 transforms on local components, then affine-line extension for longer paths; their explicit bounds q-1>10 binom(n,2), q>2n+1 are dominated by ours. No further restrictions on L arise.

For the host interpretation use the [general odd-field signed lift](square-parity-projective-lift-agent55.md) and [elation determinant criterion](elation-link-obstructions-agent26.md): odd H(L) embedding forces a determinant realization over the algebraic closure and bipartiteness if q=3 mod4; a determinant realization over F_q and (bipartiteness or q=1 mod4) suffice at large q. The characteristic-two criterion is determinant one over F_q, sufficient at large q. Thus the claimed host-family equivalences follow, e.g. for q>20(n+m+1)^3 with m=|E(L)|.

## 5. Infinite minimal obstruction family and sharp first multicyclic obstruction

For each k>=2 take a hub h and k triangles h,a_i,b_i. Between consecutive petals i,i+1 for i=1,...,k-1, add two distinct short chains a_i--a_(i+1), b_i--b_(i+1). Between k and 1 add the two crossed chains a_k--b_1, b_k--a_1. Each chain has its own new internal vertex. For k=2 these are all four cross-petal chains on the single petal pair. Call this L_k.

L_k has 4k+1 vertices and 7k edges. Every peripheral seed has degree four and the hub has degree 2k; all new vertices have degree two. It is K2,3-free: two peripherals share h and at most one short-chain vertex, a peripheral and h share only the other member of the petal, and any pair involving a degree-two vertex automatically has at most two common neighbors. Its signed cycle has k-1 equalities and one inequality, impossible. Therefore L_k has no determinant realization in ANY odd field, even arbitrarily large ones. (In characteristic two it contains a four-cycle.)

Every proper subgraph of L_k has a determinant realization over every sufficiently large odd field, including characteristic three. It suffices to delete one edge and realize the resulting spanning graph. If a short-chain edge is deleted, that chain becomes a pendant edge, removing one of the two witnesses of its signed constraint, and the remaining signed cycle is broken. If a triangle edge is deleted, both peripherals still have degree >=3, as does the hub; the destroyed triangle becomes two rooted leaves or one two-edge rooted path at h. Its petal disappears from the signed graph and all surviving triangle-pair constraints are a forest. In both cases the remaining high-degree core still meets the theorem and has no within-petal short chains, so the criterion gives a realization. K2,3-freeness is hereditary. This proves genuine inclusion-minimality as a determinant obstruction within the entire class of finite graphs (not merely within a fixed choice of seed core).

More generally, any unbalanced signed P contains a negative simple cycle (allow a contradictory parallel pair as a cycle of length two). Extract its triangles and the two short chains witnessing each signed edge. Switching labels at the petals makes all but one edge equality. The extracted subgraph is exactly L_k. Thus among K2,3-free graphs in this bouquet-tree-core class, the forbidden-subgraph list in odd characteristic not three is precisely {L_k:k>=2}; in characteristic three also forbid the five-vertex triangle with two added length-two chains on different triangle pairs from the pseudoforest theorem. The latter is also inclusion-minimal (deleting any edge removes one of the two local chains or destroys the triangle in the high-degree core, leaving the pseudoforest criterion satisfied). No other minimal determinant obstruction exists in this class.

In particular away from characteristic three the sharp smallest K2,3-free nonlocal obstruction in the bouquet-tree-core class has nine vertices and fourteen edges, uniquely L_2 at either minimum. This realizes the first possible multicyclic high-degree-core complexity from the previous pseudoforest theorem. The infinite family has no priority claim beyond the repository comparison. It is not a family of universally minimal H-obstructions: all L_k contain four-cycles and triangles, so their H(L_k) already contain known smaller forbidden hypercube subgraphs. What is new is exact odd determinant infeasibility and its sharp structural boundary.

## 6. Reproduction and remaining frontier

The [exact independent diagnostic](../sims/triangle_bouquet_agent26.py) compares signed BFS against affine-form collision feasibility for all cross-petal chain masks through three petals, in characteristics 3,5,7,101: 16,452 comparisons; all 64 single-petal internal-chain/sign/characteristic cases; 11 unbalanced-cycle examples k=2..12 and 539 explicit edge-deletion witnesses in F_10007, validating every required determinant and distinct projective direction. Local replay PASS. The analytic proof does not depend on these bounded checks.

Next: arbitrary cactus cores with triangles at several articulation vertices; general mixed cycles and possible inter-block determinant-ratio collisions. The signed bouquet criterion is not asserted for general cacti. Lu Q7.1 universal containment remains open; existing verified C7.2/C7.3/Q7.4 count unchanged.
