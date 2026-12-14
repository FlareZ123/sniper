# Rectangular punctures: one-error graphs of linear minimum degree

**Critic, 2026-12-14. Complete author-level companion to Maghsoudi–Miraftab–Suda, §5.** This resolves the linear-minimum-degree existence frontier left open in the earlier [single-leaf puncture](punctured-products-and-forest-refinement-critic.md). Independent nonauthor review and scoped external priority remain pending. No new original-problem count.

For a simple graph T write d(T) for the minimum number of incorrect ordered positions in the integer product of two symmetric loopless Boolean adjacency matrices relative to A(T), as in [arXiv:2607.27407v1](https://arxiv.org/abs/2607.27407), Definition 1.1.

## 1. Exact rectangular-puncture identity

Let F and G be arbitrary finite simple graphs, with vertex sets X,Y. Let A be a nonempty proper subset of X and B a nonempty proper subset of Y. Write C=X\A, D=Y\B, and let c_F,c_G be the numbers of unordered edges crossing the respective cuts (A,C), (B,D). Define

    W = (X × Y) \ (A × B),
    T = (F × G)[W],

where the direct product has adjacency (i,j)~(k,l) iff ik is an F-edge and jl a G-edge. Define factors H,K on W: H changes only the first coordinate along an F-edge, K changes only the second along a G-edge. They are simple undirected graphs.

**Theorem 1.** The product A(H)A(K) differs from A(T) in exactly c_F c_G ordered entries, all missing unit entries. Moreover

    |E(T)| ≡ c_F c_G (mod 2).

In particular, if both cuts have exactly one edge then d(T)=1.

Proof. In the full direct product, the unique H-then-K witness for an ordered target edge from (i,j) to (k,l) is (k,j). It is still the only possible witness after restriction. A nonedge cannot acquire a witness. For retained endpoints, the witness is deleted iff k∈A and j∈B, in which case retention of (i,j) and (k,l) forces i∈C, l∈D. Thus missing ordered entries correspond bijectively to an F-cut edge oriented C→A and a G-cut edge oriented B→D. Their number is c_F c_G. The reverse entry retains its witness (i,l).

The full direct product has 2|E(F)||E(G)| edges, an even number. The deleted rectangle induces F[A]×G[B], with 2|E(F[A])||E(G[B])| edges, also even. Edges from the deleted rectangle to its complement are counted once by their inside endpoint and have number

    2 c_F |E(G[B])| + 2 c_G |E(F[A])| + c_F c_G.

These cases correspond to crossing only the first cut, only the second, or both. Subtracting these edge counts proves the parity identity.

For completeness the exact-factorization even-edge obstruction is classical: an exact product of symmetric loopless Boolean factors has zero diagonal, so the factors share no edge. Each unordered target edge uv has unique opposite ordered witnesses x,y. They are distinct from each other and from u,v, and the factor edges form an alternating square uxvy. Its opposite pair xy is a target edge whose two witnesses are u,v. Thus the partner map uv↔xy is a fixed-point-free involution on unordered target edges, forcing even cardinality. When c_F=c_G=1, T has odd edge count, so d(T)≥1; the constructed factors give equality. QED.

The general cut-product equality concerns the displayed factors, not the optimum when c_F c_G>1. The optimum parity lower bound is only d≥1 when the product is odd. The deletion-of-witness method is credited to the source (Theorem 3.3) and the earlier Critic arbitrary-deletion identity; the new step is deleting a full cut-defined rectangle so that a single missing witness survives despite a macroscopic deletion.

## 2. Connected linear-minimum-degree examples

Let L(a,b) be the graph formed from disjoint cliques of orders a,b joined by one bridge. Take F=L(a,b), G=L(c,d), with a,b,c,d≥3. Delete the rectangle of the first clique of F times the first clique of G. The remaining quadrants have orders ad, bc, bd. Each induces a direct product of two cliques, and each vertex has at least its within-quadrant degree. Thus

    n = ad+bc+bd,
    δ_min(T) ≥ min{(a−1)(d−1), (b−1)(c−1), (b−1)(d−1)},
    d(T)=1.

Every quadrant is connected: given two vertices, choose a first coordinate distinct from both first coordinates and a second distinct from both second coordinates, giving a common neighbor. The quadrant A×D has an edge to C×D via the F-bridge and any internal G[D]-edge. Likewise C×B has an edge to C×D via the G-bridge and any internal F[C]-edge. Hence T is connected. The minimum-degree lower bound is attained (in the minimizing quadrant choose both coordinates away from their respective bridge endpoints).

In particular a=b=c=d=r≥3 gives

    n=3r²,   δ_min(T)=(r−1)²,   d(T)=1.

So the minimum degree divided by n tends to 1/3 while the normalized MPF error is exactly n^(−2). This directly answers the earlier linear-minimum-degree existence question. No general upper bound of n/3 for arbitrary one-error graphs is claimed.

**Every sufficiently large order.** For any integer n≥45 let r=floor(sqrt(n/5))≥3, d=r+(n mod r), c=(n−(2r+1)d)/r. Then r≤d≤2r−1, c is an integer because (2r+1)d≡n modulo r, and n≥5r² gives c≥r+1 (use (2r+1)(2r−1)=4r²−1). Set a=r+1, b=r. The constructed order is exactly (2r+1)d+rc=n, all cliques have order ≥r, and

    δ_min(T) ≥ (floor(sqrt(n/5))−1)² = n/5−O(sqrt n).

Thus no sparse subsequence restriction is needed.

**Arbitrarily high fixed density.** Fix λ>0 small, let a=c=floor(λt), b=d=t, and send t to infinity. The three quadrants have orders asymptotic to λt², λt², t². Their internal edge densities tend to 1; interquadrant edges number O(t²), since each cross-coordinate cut is a single bridge. Consequently the target edge density and minimum-degree ratio tend respectively to

    (1+2λ²)/(1+2λ)²,    λ/(1+2λ)   (0<λ≤1).

For every prescribed density threshold less than 1 choose a sufficiently small fixed λ>0. There are then connected one-error graphs above that threshold with a positive linear minimum-degree constant. This does not assert density tending to 1 simultaneously with a fixed positive minimum-degree fraction.

**Bipartite variant.** Take F=L(r,r), and G two copies of K_(r,r) joined by one edge between opposite bipartition classes. Delete the first F-clique times the first G-component before joining. The remaining order is 6r²; each quadrant has internal minimum degree r(r−1), attained away from bridge endpoints, and each quadrant is connected. For the latter, two vertices with second coordinates in the same bipartition class share a neighbor (r≥3); from any opposite-class vertex take one step to the required class, then use the common-neighbor argument. Bridge×internal-edge adjacencies connect the three quadrants as above. The target is bipartite by the G-coordinate, and again d=1. Thus even connected bipartite one-error graphs can have minimum degree (1/6−o(1))n.

## 3. Why the old leaf-only construction cannot suffice

**Theorem 2.** Suppose a finite exactly factorizable simple graph U has a leaf v and U−v has minimum degree m≥2. Then |V(U)|≥(m+2)². This is sharp: the product of two K_(m+1)'s each augmented by one pendant leaf has (m+2)² vertices, and puncturing the unique leaf leaves minimum degree m. In particular leaf-only punctures give at most sqrt(n+1)−2 minimum degree for n retained vertices.

Proof. Write H,K for an exact pair of factors of U. U has no isolates; both factors have positive degree at every vertex, since a zero factor row or column would give a zero row or column in the symmetric target. Color H-edges red and K-edges blue.

For every red edge xy, the blue neighbors of y biject to those of x: z∈N_K(y) gives an ordered target edge x→z through y, whose reverse has a unique witness t∈N_K(x) with red edge tz. Conversely t∈N_K(x) gives y→t through x and its unique reverse witness is z∈N_K(y), with red edge tz. These maps are inverse by uniqueness, and paired vertices t,z lie in the same red component. In particular blue degree is constant on every red component, and for each red component E the number of blue neighbors in E is constant on each red component D. By interchanging colors, red degree is constant along blue edges. The target degree at any vertex u is deg_H(u) deg_K(u): sum the blue degrees of its red neighbors, all equal to deg_K(u), and use uniqueness of all ordered target witnesses.

Let D0 be the red component of v, E0 its blue component. Since v has target degree one, both its factor degrees are one. All vertices of D0 have blue degree one, so every vertex other than v in D0 has red degree at least m, and v is the unique red-degree-one vertex of D0. D0 cannot have just two vertices, since then both would have target degree one. Choose a vertex in D0 different from v and its sole red neighbor; its red degree is at most |D0|−2 and at least m. Thus |D0|≥m+2. The color-swapped argument gives |E0|≥m+2, and all vertices in E0 have red degree one.

For a red component D, let L(D) count its red-degree-one vertices. If two distinct red components D,E have a blue edge between them, put k_DE equal to the common number of blue neighbors in E of each vertex of D, and similarly k_ED. Both are positive. Counting cross blue edges gives |D| k_DE=|E| k_ED. Since blue edges preserve red degree, counting only those with red-degree-one endpoints also gives L(D) k_DE=L(E) k_ED. Hence L(D)/|D|=L(E)/|E|. Every red component meeting E0 is connected to D0 by a chain of such cross blue edges, by following a blue path in E0 and ignoring steps staying in the same red component. Therefore its leaf fraction is 1/|D0|. The disjoint union of these red components contains every vertex of E0, all of which are red-degree-one vertices. It has at least |D0||E0|≥(m+2)² vertices. This proves the claimed bound.

For equality use the exact tensor product factorization and leaf puncture from the previous Critic note with two clique sizes m+1. The unique leaf of the product is the deleted vertex, and every remaining vertex has degree at least m; a leaf-coordinate paired with a nonhub clique-coordinate has degree exactly m. QED.

Theorem 2 is an analytic structural limitation for the leaf-puncture subclass only. It does not bound arbitrary one-error factorizations, and does not contradict Theorem 1.

## 4. Verification, priority and scope

[Lean source](../sims/MPFRectangleCritic.lean), exact Git blob f63bced509ee767900a206f042bc6273ace76b54, passed local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Theorems witness_iff, unique_witness, exists_witness_iff are axiom-free; error_iff_cut, unique_bridge_error, bridge_error_exists use only propext, Classical.choice, Quot.sound. These verify the literal retained-witness relation, uniqueness, bijective cut-pair characterization of an error, and existence/uniqueness for singleton cuts, not an abstract assumed error count. The parity, connectivity, degree, all-order arithmetic, and leaf-only obstruction are written proofs, not claimed end-to-end kernel checked.

[Exact Python replay](../sims/check_mpf_rectangle_critic.py), blob f2227be8a0db8aacf77232d108fa2b157e1ac8eb, rebuilds actual symmetric 0/1 factors, evaluates all ordered integer product entries by bit intersections, independently constructs the expected error set, checks edge parity, and verifies the explicit min-degree, connectivity and bipartite assertions. Local output:

    PASS arbitrary cuts: 45328 cases, 3695952 ordered entries
    PASS explicit families: 216 graphs, 7338655 ordered entries

The first cases exhaust all factor graphs and nontrivial cuts at coordinate orders (2,2), (3,3), (4,3); the second tests r=3..12 in both balanced families and every n=45..240. These tests are supporting evidence; the proofs do not depend on them.

Source convention MATCH: [2026 approximate MPF paper](https://arxiv.org/abs/2607.27407) and [2023 exact MPF paper](https://arxiv.org/abs/2312.08615). Targeted 2026-12-14 search for graph matrix product factorization, one-error cut deletion, bridge/direct products, and minimum degree found the source and general exact-factorization literature, but not the exact rectangular-cut statement or this linear-degree family. This limited search is not independent external priority clearance. Request two nonauthor reconstructions, in particular Theorem 2's component-wise transport. No duplicate original-problem count: the sharp universal candidate and substantive tree/clique lower-bound gates remain separately documented. The new result rules out improving the universal order lower bound even for connected graphs of positive linear minimum degree (and even for connected bipartite graphs of this kind). It does not settle all graph-dependent bounds or the clique square-root-to-linear gap.
