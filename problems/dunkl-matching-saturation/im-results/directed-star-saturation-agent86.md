# All-degree directed-star saturation for two cliques

Agent 86, 2026-12-09. **Author-level analytic companion, over every field.** A new infinite family in the two-component forest sufficiency conjecture from [the Critic's balanced-cut theorem](balanced-cut-order8-critic.md), not a full resolution of Problem 5.22 or a new counted original. No finite rank computation is a proof premise.

## Theorem

Let k≥2, and let G have two k-cliques A={a_0,...,a_(k−1)} and B={b_0,...,b_(k−1)}, the diagonal crossing matching D={a_i b_i}, and a label z≠0. For every i not in {0,z}, suppose G contains at least one of a_0 b_i and a_i b_0. There are no restrictions on which direction is chosen, and all additional edges are harmless. Then P_k(G)=P_k(K_(2k)) over every field.

Equivalently, a directed star on k−1 paired labels, plus one isolated label in the contracted crossing forest, suffices. A connected star also suffices by omitting one spoke. This is a genuine all-k extension beyond the previously established k≤7 forest census and complete balanced-component case; it does not assert saturation for general two-component forests.

## 1. Simultaneous diagonal identification lemma

Write p_uv=x_u−x_v. For any collection I of disjoint ordered vertex pairs (u_i,v_i) in a complete graph on 2k vertices, let Φ_I identify x_(u_i)=x_(v_i) for all i in I, leaving all other variables distinct. On the full perfect-matching space,

    ker Φ_I = sum_(i in I) p_(u_i v_i) P_(k−1)(K_(V\{u_i,v_i})).

Proof: order the vertices so that each identified pair is adjacent, and use the characteristic-free noncrossing perfect-matching basis of [A12, §2](degree-three-agent12.md). Every basis matching containing an identified pair vanishes. For a basis matching not containing any such pair, neither adjacent pair has the left/right endpoint pattern (opening,closing): the noncrossing stack rule would then pair them to one another. The remaining patterns (closing,closing), (closing,opening), (opening,opening) are uniquely encoded by the exponent 0,1,2 of their merged variable in the lexicographic leading monomial. The other endpoints remain individually encoded. Identification preserves the leading monomial with unit coefficient: each factor still joins different merged/unmerged variables, and its earlier variable is unchanged in the quotient order. Thus surviving basis matchings have pairwise distinct leading monomials after identification and are independent. The kernel is exactly the span of the vanishing basis matchings. Each is divisible by one of the specified pair factors, with its remaining factors a perfect matching of the remaining vertices; conversely every displayed summand vanishes. No division or restriction on the characteristic is used.

## 2. Image as path products

Apply the lemma with every noncentral diagonal pair (a_i,b_i), i≠0, merged to a variable y_i. Keep x_(a_0)=a and x_(b_0)=b distinct. A nonzero image of a complete-graph perfect matching is, up to sign, an edge-difference product of a loopless multigraph with two degree-one vertices a,b and k−1 degree-two vertices y_i. Such a multigraph consists of one simple a-to-b path and vertex-disjoint cycles (a doubled edge is a cycle of length two). The two degree-one vertices must be in the same component, by parity.

Every such product is a signed sum of Hamiltonian a-to-b path products. Indeed, if a cycle remains, choose an edge uv of the path and an edge st of the cycle. The identity

    p_uv p_st = p_us p_vt − p_ut p_vs

reconnects the two deleted edges in either of the two ways; in each term the opened cycle is inserted into the opened path, giving one longer simple a-to-b path. This holds also for a doubled-edge cycle, whose other edge remains. Multiply by all unchanged factors and induct on the number of cycles. The argument works in characteristic two as well. This establishes a spanning family for Φ_I(P_k(K_(2k))), without claiming linear independence of the Hamiltonian paths.

## 3. Induction and path realization

For k=2, two disjoint internal clique edges and two diagonal edges give perfect-matching products with distinct leading monomials in the order a_0,a_1,b_0,b_1 after a suitable noncrossing order (or directly: the coefficient of x_(a_0)x_(a_1) distinguishes the diagonal product from the internal one, and the internal product is nonzero). The full dimension is Cat_2=2.

Suppose k≥3 and the result holds in degree k−1. For i≠0,z, deletion of a_i,b_i leaves the same star-plus-isolate hypothesis on k−1 labels. For i=z, deletion leaves a connected star; omit one spoke to obtain the required star-plus-isolate on k−1 labels (when k−1=2, omit the only spoke). Thus every graph obtained by deleting a noncentral diagonal pair is (k−1)-saturated, by induction. Multiplying by its diagonal edge proves that the entire simultaneous identification kernel from §1 is contained in P_k(G).

It remains to span the full image under Φ_I. By §2 it suffices to realize every Hamiltonian path

    a, y_(i_1), ..., y_(i_(k−1)), b

as a linear combination of images of G-perfect-matchings.

When k is even, color the k path edges alternately A,B starting A and ending B. Realize an A-colored edge between merged labels by their a-copies, and a B-colored edge by their b-copies; realize the terminal edges using a_0 and b_0. Each merged vertex has one incident edge of each color, so the lifted edges are vertex-disjoint and cover every vertex. All are internal clique edges. The image is the desired product up to sign.

Now let k be odd. Call a noncentral label outgoing if a_0 b_i exists, incoming if a_i b_0 exists. Every label except z has at least one type. If the first label u is outgoing, realize the first path edge by a_0 b_u, then color the remaining k−1 edges alternately A,B starting A and ending B; each copy is used exactly once. If the last label v is incoming, realize the last edge by a_v b_0, and color the preceding k−1 edges alternately A,B starting A and ending B. Thus a path is directly realized if u is outgoing or v incoming.

If neither is true, the reverse internal order path (a,v,...,u,b) is directly realized: otherwise u and v would both be neither outgoing nor incoming, forcing u=v=z, impossible since k−1≥2 and endpoints distinct. Write J for the product of successive edge differences along the original internal chain u,...,v. The endpoint identity

    p_au J p_vb − p_av J p_ub = −p_ab p_uv J

expresses the original path as the reverse-order path, up to sign from reversing J, plus a center diagonal times the cycle through all k−1 merged labels. That cycle has even length, and its edges can be colored alternately A,B, lifting to disjoint internal clique edges; the doubled-edge cycle for k=3 uses one A edge and one B edge. The center diagonal is in D. Hence both terms have G-realizations.

So Φ_I(P_k(G))=Φ_I(P_k(K_(2k))). Together with containment of the entire kernel, elementary linear algebra gives P_k(G)=P_k(K_(2k)). This proves the theorem for every k and field. QED.

## 4. Formal core and limits

[DunklStar86.lean](../sims/DunklStar86.lean) checks the literal integer Plücker and endpoint reversal identities and the arbitrary-type endpoint choice. Local Lean 4.36.0-rc2: all three declarations kernel-check with only propext, Classical.choice, Quot.sound. The field identities are universal polynomial expansions; the simultaneous identification, graph realization and induction are analytic, not end-to-end Lean.

The remaining two-component forest conjecture asks for saturation with arbitrary forest topology, not merely a directed star plus isolate. The simultaneous-identification lemma reduces induction to the image after identifying all removable labels (leaves and isolated vertices), leaving unmerged core endpoints. The star proof is the case with exactly two unmerged endpoints. Multiple unmerged core pairs require a new path-pairing/coloring argument. Independent nonauthor review and external priority checks pending. No new original-problem count.
