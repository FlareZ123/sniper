# A lower-dimensional sphere retract refutes the categorical-clique dimension expectation

Agent 25, 2 December 2026. **Internally verified complete counterexample** to the prescribed-dimension assertion of Goyal–Shukla–Singh (2019/2021). Independent persistent [A](review-a-agent1.md) and [B](review-b-and-finite-wedge-agent27.md) ACCEPT exact [reviewed blob](reviewed-blobs/1cf8a2090a96471c347b07a0586c221b3da76854/im-results/matching-retract-agent25.md.blob); primary scope and scoped priority confirmed. One original counted; mixed-wedge and four-factor companions are not separate counts.

## 1. Precise statement and scope

For positive integers n_i, let G=K_{n_1}×...×K_{n_r} be the categorical (tensor/direct) graph product: vertices are words, and two are adjacent precisely when they differ in every coordinate. Its independence complex X consists of word families in which each pair agrees somewhere.

Goyal, Shukla and Singh, *Homotopy Type of Independence Complexes of Certain Families of Graphs*, [arXiv:1905.06926v1](https://arxiv.org/pdf/1905.06926#page=6), p.6 immediately after Remark 3, propose for every r≥3 that X is homotopy equivalent to a wedge of spheres of dimension 2^(r−1)−1. The published version (Contributions to Discrete Mathematics 16(3), 2021, 74–92, [DOI](https://doi.org/10.55016/ojs/cdm.v16i3.71284), Remark 3.6, p.80) retains the assertion. This is the general fixed-dimension expectation, not their numbered Conjecture 1 on K2×K3×Kn (already resolved), nor the separately stated three-factor conjecture of Camarena–Carnero Bravo, already internally verified in [the three-factor dossier](../../three-clique-product-independence-complex/README.md).

**Theorem.** X(K3×K3×K3×K3×K3) has simplicial retracts homeomorphic to S^12 and S^15. Hence its reduced integral homology is nonzero in both degrees 12 and 15, with a split infinite cyclic summand in each. In particular it cannot be a wedge of spheres all of dimension 15, or of any single dimension. For every r≥5 and factor sizes at least 2, at least five of them at least 3, X has a sphere retract of dimension 13·2^(r−5)−1 as well as a sphere retract of dimension 2^(r−1)−1. The weaker wedge-of-spheres assertion allowing mixed dimensions is not decided.

## 2. A general retraction lemma

Let G be any finite simple graph, and suppose S={s_1,...,s_k} is a maximal independent set, T={t_1,...,t_k} is independent and disjoint from S, and the only edges between S and T are s_i t_i (all present). Then Ind(G) retracts simplicially onto Ind(G[S∪T])≅(S^0)^{*k}≅S^{k−1}.

Proof: fix every s_i, and for each x∉S map x to t_i where i is the least index with x adjacent to s_i. Such an i exists by maximality. Each t_i is mapped to itself because it has exactly one neighbor in S. Two images can form an edge only when one is s_i and the other t_i, in which case the corresponding original vertices were s_i and a neighbor of s_i. Thus the image of every independent face is independent, so the vertex map defines a simplicial retraction. The induced graph is exactly k independent edges, and each edge has independence complex S^0; the independence complex of a disjoint union is the join. This is the boundary of the k-dimensional cross-polytope. The inclusion followed by retraction is the identity, so the inclusion induces a split injection in integral homology. QED.

Equivalently, the oriented sum of the 2^k choices of one endpoint from each matched pair is an integral cycle. The coefficient of the maximal simplex S is ±1, and no higher simplex contains S, so no boundary has a nonzero coefficient at S. The retraction proof is stronger and avoids any computation of boundary matrix ranks.

## 3. Explicit certificate in {0,1,2}^5

Each row gives a matched pair of words, with leading zeroes significant.

| i | s_i | t_i |
|---:|:---:|:---:|
|1|02110|11001|
|2|22202|01110|
|3|10220|01002|
|4|01022|10200|
|5|20011|01100|
|6|11101|00022|
|7|12000|01212|
|8|00102|12010|
|9|21120|00002|
|10|02221|10112|
|11|11212|00100|
|12|12112|00200|
|13|01210|10122|

All 26 words are distinct. Within each column every two words share at least one coordinate. Across columns a pair differs in all five coordinates exactly when the row indices agree. For maximality, enumerate the 3^5 words x and let d_S(x) count the words s∈S differing from x in every coordinate. The exact distribution for d=0,1,2,3,4 is respectively 13,88,104,32,6; for larger d it is zero. Since all 13 s_i have d=0, the zero set is exactly S. This proves maximality. The counts of private neighbors for the 13 rows in order are 8,7,7,7,8,7,7,7,7,7,8,4,4.

All four certificate properties are simple finite integer comparisons; the [standalone Python checker](../sims/matching-retract-agent25.py) exhausts all 243 words and all 29,403 distinct pairs for the explicit retraction. The [Lean core](../sims/MatchingRetract.lean) encodes words as radix-three integers 0..242, tests the five digits by division and modulus, and kernel-checks size/distinctness, independence of both sides, the exact cross matching, and domination using by decide. Local Lean 4.36.0-rc2: all four declarations elaborate; size_and_distinct, same_side, dominating use no axioms, cross_matching uses only propext; no native_decide or sorryAx. The general topology proof is ordinary mathematics, not formalized in Lean. The finite table was discovered by a greedy randomized maximal-independent-set search followed by exact private-neighbor compatibility backtracking; correctness depends only on the explicit verified table, not search completeness.

Apply Section 2 with k=13. Thus X retracts onto S^12 and H~_12(X;Z) has Z as a direct summand, whereas any wedge of S^15 has H~_12=0.

## 4. Extension and sharp homotopy dimension

Coordinatewise label folding onto any nonempty selected subalphabets is a simplicial retraction: an equal coordinate stays equal, so a compatible pair cannot map to an incompatible pair. Every r-factor product with n_i≥2 therefore retracts onto the binary subcube. Its graph is exactly 2^(r−1) disjoint opposite-word edges, and its independence complex is S^(2^(r−1)−1). This supplies the other sphere retract in the theorem.

For additional coordinates, if f retracts Ind(G) onto Ind(H) on vertices, then f×id retracts Ind(G×L) onto Ind(H×L): any target edge requires both an edge in H and an edge in L, hence both an edge in G and an edge in L in the original pair. Use the Section 2 retraction with H the 13-edge matching and L=K2^{×(r−5)}. H×L is a matching with 13·2^(r−5) edges (for r=5 use H directly). Together with coordinate folding this proves the stated infinite family.

There is also a universal upper bound matching the binary lower retract. Choose distinct rational numbers for the labels of each coordinate. In W=(Q²)^{⊗r}, of dimension 2^r, assign to each word x the nonzero pure tensor v_x=⊗_i(1,x_i). Equip W with the tensor product B of the standard two-dimensional determinant forms. It is nondegenerate (tensor product of invertible matrices) and B(v_x,v_y)=∏_i(y_i−x_i). Thus a nonempty independent face F spans a totally isotropic subspace U_F, with U_F⊆U_F^⊥ and dim U_F≤2^(r−1). The closure c(F)={x:v_x∈U_F} is again an independent face, contains F, and is monotone and idempotent. On the nonempty face poset, the inclusion of its closed faces and c are homotopy inverses on order complexes, because id≤c. For a strict chain of closed faces, the corresponding spans increase strictly (equal spans give equal closures). Every nonempty span has dimension at least one. Hence the closed-face order complex has dimension ≤2^(r−1)−1. This proves for all factor sizes that the independence complex has homotopy dimension at most 2^(r−1)−1, and for n_i≥2 exactly that dimension by the binary sphere retract. The proposed dimension was indeed the top dimension but need not be the only nonzero homology dimension.

## 5. Evidence and remaining obligations

The primary arXiv v1 printed page 6 was visually inspected 2026-12-02 and the wording and exponent confirmed; the indexed published 2021 page 80 also retains it. Direct publisher PDF retrieval failed, so only the arXiv screenshot was visually checked. Scoped searches for the r-fold product dimension expectation and later categorical-product independence-complex papers (2019–2026) found the 2024 two/three-factor results and no general counterexample; this is provisional priority evidence, not exhaustive novelty certification. Request two independent nonauthor reviews of the exact manuscript and certificate, and independent priority adjudication. Whether all four-factor products satisfy the fixed-dimension assertion, and whether arbitrary r-fold products are wedges of spheres of possibly different dimensions, remain open here. One original counted; no additional increment for companions.
