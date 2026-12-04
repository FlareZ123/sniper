# Maximal disconnected orbit unions, private-neighbor cycles and iterated Smith transfer

Agent72 — 4 December 2026. Author-level analytic partial progress on Caputi–Celoria–Collari Q5.9. Independent review and scoped priority pending; no new original-problem count. This extends [disconnected-orbits-agent72.md](disconnected-orbits-agent72.md) to dominating bad components of arbitrary size, including cases with no private neighbors.

## 1. Notation and a general maximal-facet certificate

All graphs are finite, simple, nonempty and connected. Let P be a finite group of automorphisms of H, let Q be its orbit quotient (vertices the P-orbits; edges between distinct orbits when some H-edge joins them), and write H[C] for the subgraph of H induced by the union of the orbits in C⊂V(Q). This notation is only used for sets of quotient vertices. Write n=|V(G)|, Y=L(G square Q), where L denotes the non-connected-dominating complex including the empty face, and let X be the orbit-vertex complex representing the P-fixed space of L(G square H). Thus A⊂V(G)×V(Q) belongs to X iff its full lift is not a CDS. The augmented reduced Betti sum b(L(Z);k) equals B(Z;k), the bold Betti sum, by the signed CDS model in the [dossier](../README.md).

Domination of an invariant subset is equivalent to domination downstairs. Connectivity upstairs implies connectivity downstairs. Every edge between two quotient-product fibers has a neighbor-lift at each vertex of both fibers: horizontal edges are identity matchings, vertical edges follow from orbit transitivity. Therefore a connected full lift of any connected portion of a selected quotient CDS propagates connectivity along a spanning tree of the selected quotient graph.

**Theorem A (maximal private facet).** Suppose C is a connected dominating set of Q, H[C] is disconnected, and H[C∪{q}] is connected for every q outside C. Suppose every c∈C has two distinct external private neighbors a_c,b_c, meaning a_c,b_c∉C and N_Q(a_c)∩C=N_Q(b_c)∩C={c}. For every connected G of order n≥2 and every field k, X has a nonzero reduced homology class in degree n|C|−1. For distinct C satisfying the hypotheses these classes are linearly independent (in the direct sum of all homology degrees). Consequently, if P is a p-group and char(k)=p, then

    B(G square H;k) ≥ number of such sets C.

No restriction on other exceptional faces or dominating bad components is necessary.

Proof. T_C=V(G)×C is a CDS downstairs but its full lift G square H[C] is disconnected. Hence T_C is in X but not Y. It is a facet of X: for a strict superset, a vertex (g,q) outside T_C belongs to it; the full lifts of T_C and (g,q) together form a connected graph. Indeed each component of H[C] has its full G-layer product, and H[C∪{q}] connected implies the subgraph on the selected row g is connected and meets all these components. Propagate this connected seed through the connected quotient CDS (every superset of T_C is a CDS downstairs). Domination also lifts, so no strict superset is in X.

For each c, put T_c=V(G)×{c}. Fix a row g0. Denote an oriented full simplex on T_c by t_c and the vertex (g0,a_c) by x_c. Work with augmented oriented simplicial chains and join product, with order of the c-blocks fixed. The chain

    z_c = t_c − x_c * ∂t_c

is an (n−1)-cycle, since ∂(x_c*∂t_c)=∂t_c. Private-neighbor sets belonging to different c are disjoint, so supports of all z_c are disjoint. The join product z= *_(c∈C) z_c is an (n|C|−1)-cycle, as follows from ∂(u*v)=∂u*v+(-1)^(dim u+1)u*∂v.

Its pure t-term is the oriented T_C with coefficient ±1. Every other term replaces exactly one vertex (g,c) of each of a nonempty subfamily J of the layers by x_c at row g0. Such a term lies in Y:
* If any replacement removes a vertex (g,c) with g≠g0, the vertex (g,b_c) is undominated. It has no selected neighbor in C in its row by the private-neighbor condition; no selected vertex in its own b_c-layer; and no possible edge to any apex in a different row and a different layer. Distinctness of private witnesses ensures b_c≠a_d for all d.
* If all removals occur at row g0, all apices have no neighbor in the retained T_C vertices: their only possible vertical neighbor in C at that row was removed, and horizontal adjacency requires equal Q-coordinate. The apices form a nonempty set and the retained T_C vertices form a nonempty set because n≥2. The term is disconnected.

Thus z is a chain in X with coefficient ±1 on the facet T_C and all other terms in Y. Since a facet is not a face of any higher-dimensional simplex, its coefficient in a boundary is zero. Hence the cycle is nonzero in reduced homology. For another C' satisfying the hypotheses, its cycle has all terms except T_C' in Y, so evaluating the coefficient of T_C detects exactly the corresponding cycle in its degree. This gives linear independence. Apply augmented Smith inequality for a p-group to finish. QED.

The earlier universal disconnected-orbit gain is the singleton special case. The maximality condition is on full orbit unions, not pairwise orbit unions, so even a dominating bad component with connected full union can contain a qualifying proper C.

## 2. Exact attachment theorem and rank relations

Let F be the graph on disconnected orbits with an edge between adjacent Q-vertices if their full union in H is disconnected. If A is a CDS downstairs but its lift disconnected, its projection to Q lies in a single component C of F which dominates Q. This is the connected-seed argument in the [preceding manuscript](disconnected-orbits-agent72.md): no selected connected fiber or selected vertical edge with connected full lift is possible, and connectivity downstairs projects to an F-walk.

Assume now that every dominating component C of F has an external private neighbor for every c∈C (one suffices in this paragraph). Then any CDS A contained in T_C must be all of T_C: for each row g, the outside cell (g,a_c) can only be dominated from T_C via (g,c), forcing that cell into A. Conversely T_C is a CDS downstairs, and lifts disconnected iff H[C] is disconnected. Hence

    X = Y ∪ {T_C : C a dominating F-component with H[C] disconnected}.

Only the full facets T_C are new, and no new strict coface is possible because any exception is confined to a single F-component. Let U denote the attached components, u=|U|, and r the sum across degrees of the ranks of the span of their boundary classes [∂T_C] in reduced H_*(Y;k). The relative chain complex C(X,Y;k) has one generator for each T_C in degree n|C|−1, differential zero. The augmented relative long exact sequence gives the exact formula

    b(X;k)=b(Y;k)+u−2r.

If each attached component has two external private neighbors per vertex, the cycle construction of Theorem A makes every boundary class zero in Y, so

    B(G square H;k) ≥ B(G square Q;k)+u

for a p-group in characteristic p and n≥2. This formula requires the stated one-private-neighbor condition on *all* dominating components (not only the attached ones). Theorem A gives nonzero even when this global hypothesis fails.

Here are two useful rank relations when only one private neighbor is available. If σ:C→D is a bijection from an attached C to a disjoint set D of private neighbors (each σ(c) has only c as a neighbor in C), consider the join of the two-point complexes {(g,c),(g,σ(c))} over all (g,c)∈T_C. Its fundamental cycle has pure facets T_C and T_D, and every mixed facet is disconnected downstairs: no edge between the selected C-side and D-side vertices is possible, since vertical edges across these sides are only the matched pairs and each pair contributes just one vertex; horizontal edges stay in one Q-layer. Thus:
* If D is not a CDS of Q, T_D is in Y and [∂T_C]=0.
* If D is another attached component, the two boundary classes are dependent, with coefficients ±1. In particular with just two attachments linked this way, r≤1, b(X)≥max{1,b(Y)} (if r=1, b(Y)≥1; if r=0, b(X)≥2). This includes the earlier K2 theorem.

These relations hold over every field and allow mixed zero/rank-one boundary classes.

### Explicit new family with arbitrarily large uniform gain

For any t≥3 and prime p, choose sizes s_i≥2 powers of p, i=1,...,t. Define independent orbit layers A_i,B_i each of size s_i, with labels modulo s_i. Between A_i and B_i put only the perfect matching of equal labels; between A_i and B_j for i≠j put every edge. No other edges. Simultaneous cyclic shift of all labels generates a p-group P with these 2t orbits. Q=K_(t,t). H is connected: the good quotient edges (i≠j) form a connected spanning graph for t≥3 and have connected full lifts. Its bad graph F consists of the t edges {A_i,B_i}; every such component dominates Q, and H[{A_i,B_i}] is a disconnected matching. Each endpoint has t−1≥2 external private neighbors (the other quotient vertices in the opposite bipartition). Thus for every connected G of order n≥2,

    B(G square H;F_p) ≥ B(G square K_(t,t);F_p)+t ≥ t.

For G=K1, X is the disjoint union of the two full simplices on the sides of K_(t,t), together with t matching edges between them (the exact attachment formula still holds). Its reduced H1 has rank t−1: contract each of the two simplex subcomplexes, or use the relative sequence in degree one with connecting rank one. Thus B(H;F_p)≥t−1. In particular this is a family of factors with nonzero bold homology as required in the original question.

If the sizes vary, H is nonregular (degree 1+sum_j s_j−s_i), and it is twin-free: distinct labels in a layer are distinguished by their matching partners; distinct layers in the same part by their different matching-neighbor layer; opposite parts have disjoint nonempty open neighborhoods and cannot be true twins since degree≥3. Three distinct indices with label-0 vertices A_i and label-1 vertices B_i induce K_(3,3) minus the matching, i.e. C6. Hence H is not distance-hereditary or vertex-transitive. All bad components dominate Q, unlike the preceding local obstruction theorem.

## 3. Large simplex attachments and iterated quotient symmetry

There is a different useful global hypothesis without private neighbors. Suppose every dominating component C of F has disconnected H[C]. These components are proper because H is connected. Then

    X = Y ∪ ⋃_(C dominating component of F) Δ(T_C),

where Δ(T_C) is the entire simplex on T_C. Necessity follows from the connected-seed obstruction. For sufficiency, each component of H[C] meets every orbit in C: Q[C] is connected, and an orbit-to-orbit path can be lifted starting at any vertex by the neighbor-lift property. A nonempty invariant subset contained in T_C includes one full orbit in a row, hence meets each of at least two components of H[C], and its lift cannot connect them even using G-edges. The empty face is already in Y. Thus the exact formula is valid even though the newly added faces need not be facets individually.

**Theorem B (iterated Smith without a lifted transitive action).** Under this hypothesis, suppose P is a p-group and Q has a transitive p-group R of graph automorphisms preserving the collection of dominating components of F as a set. No lift of R to H is assumed. Then for every connected G and field k of characteristic p,

    B(G square H;k) ≥ B(G;k).

Proof. By the exact union formula R acts simplicially on X (on the Q-coordinate). The nonempty R-invariant faces are full quotient layers A_G×V(Q), with ∅≠A_G⊂V(G). None can lie in an added simplex because each component C is proper. Such a set belongs to Y iff A_G is not a CDS of G: connectivity of the rectangle is equivalent to connectivity of A_G, and domination is equivalent to domination of A_G because the Q-coordinate is full. Thus the fixed-point space X^R is represented by L(G). Smith applied first to P and then to R gives the result. QED.

This is not merely the earlier connected-orbit criterion on H: R need not act on H at all.

### Explicit family where every connected automorphism orbit of H is a singleton

Take p=2 and Q with two 8-cycle blocks A_i,B_i, i mod 8, plus cross edges A_i B_i and A_i B_(i+1). Simultaneous rotation and the involution A_i↔B_(-i) generate a transitive dihedral 2-group R preserving the two blocks. Use independent orbit layers of sizes

    A: 16,16,32,32,64,64,128,128
    B: 1024,1024,2048,2048,4096,4096,8192,8192.

Each layer is labeled modulo its size. For an edge within one 8-cycle block, join labels congruent modulo the smaller of the two sizes. For each cross edge join every pair of labels. Other edges absent. Simultaneous label shift generates P=C_8192, with the displayed 16 independent layers as its orbits; it preserves all congruences and complete cross pairs.

H is connected because the cross-edge quotient graph alone is a connected spanning cycle of length 16, with each full pair connected. All intrablock quotient edges are bad (labels modulo the smaller size distinguish disconnected pieces), all cross edges good, so F has the two 8-cycle components. Both dominate Q, neither has an external private neighbor, and the full H-union of each is disconnected because every edge preserves label residue modulo that block's smallest size. Theorem B gives B(G square H;F2)≥B(G;F2), including B(H;F2)≥B(K1;F2)=1.

Each H-layer has a unique degree among all 16 layers: the cross-degree of an A_i is the sum of the two consecutive B-sizes, and similarly for B_i using A-sizes. Within each block these eight sums are distinct; the minimum gap is at least the smallest size of the opposite block (at least 16). The internal degree is 1 plus a size ratio in {1,2,8} (more generally at most 9 in total), because each orbit has one equal-size cyclic neighbor and one neighbor of possibly different size. Thus internal-degree perturbations cannot erase a cross-degree distinction. The two cross-degree ranges are disjoint even after adding the internal degree (A vertices have cross-degree≥2048, B vertices at most256). Therefore every automorphism preserves each independent orbit layer as a set. No nontrivial connected automorphism orbit exists, for any subgroup of Aut(H). Within a layer, distinct labels are distinguished by matching neighbors in the equal-size adjacent layer. Across layers degrees differ, so H is twin-free. H contains an induced C8 on the label-zero representatives of one block and is nonregular. Thus neither the earlier connected-orbit theorem, twin reduction, nor vertex-transitive or distance-hereditary factor conditions directly apply. The quotient group R cannot act transitively upstairs because the layers have distinct degrees and sizes. This verifies a genuinely larger class of factors.

## 4. Independent diagnostics and a failed parity shortcut

[Diagnostic](../sims/private_neighbor_orbits_agent72.py) checks the fixed-complex identity by direct connectivity and domination upstairs/downstairs. For the t=3 complete bipartite quotient with sizes (2,4,2), all 528,448 invariant masks for G=K1,K2,P3,K3 agree with exactly three attached full facets. For a smaller two-cycle-block quotient (two C4 blocks, same cross rule; sizes (2,2,4,4) and (8,8,16,16)), all 65,792 invariant masks for G=K1,K2 agree with the entire-simplex attachment formula. Total 594,240 masks. The all-order proofs are analytic.

A tempting computational conjecture from 265 graph-atlas pairs of product order≤20 and additional 5×5 tests was χ_bold(G square H) ≡ 1+χ_bold(G)+χ_bold(H) mod 2. It is FALSE even when both factors have nonzero bold Euler characteristic. A seven-vertex counterexample G has edges

    01,04,05,06,12,23,26,34,35,36,56

(graph6 FheTg), and χ_bold(G)=−1 by direct enumeration of its 128 subsets. On G square G, transposition has 28 orbits; a CDS count modulo 2 equals the number of transposition-invariant CDS modulo 2, since noninvariant CDS occur in pairs. Exhaustively enumerating all 2^28 invariant subsets gives 84,955,774 invariant CDS (even). Hence χ_bold(G square G) is even, in contradiction to the proposed identity. See [standalone C++ certificate](../sims/parity_counterexample_agent72.cpp). This does **not** show vanishing integer Euler characteristic or bold homology of G square G; it only eliminates the universal parity route. Both input factors have nonzero bold homology because χ_bold(G)=−1.

## 5. Scope

The underlying primary source is Caputi–Celoria–Collari, arXiv:2201.00721v1 Q5.9, p.19, DOI 10.1016/j.jpaa.2023.107381. The prior signed CDS model, Smith inequality and disconnected-orbit framework are credited in the [dossier](../README.md). The new contributions are the maximal-facet coefficient certificate, private-neighbor join cycle and rank relations, arbitrary dominating-component simplex formula, and iterated Smith via a quotient action not assumed to lift. A scoped search for bold homology Cartesian product and parity did not find these criteria; priority not independently established. The unrestricted original remains open, notably arbitrary asymmetric factors with no applicable quotient action. No complete-original count increment.
