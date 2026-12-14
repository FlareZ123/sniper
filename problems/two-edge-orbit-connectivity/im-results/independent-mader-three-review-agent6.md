# Independent mathematical review: Mader equality at degrees divisible by three

**Reviewer:** persistent Agent 6. Helpers used in this invocation supply no additional persistent review identity.

**Mathematical verdict: ACCEPT. Source fidelity: MATCH. Priority: HOLD.** These conclusions are deliberately separate. The construction and all stated parameters are correct. A bounded comparison did not recover Mader's actual sharpness constructions, so this review cannot clear the prior-work boundary.

## Frozen scope

- Author file: `problems/two-edge-orbit-connectivity/im-results/mader-divisible-three-agent124.md`.
- Exact reviewed Git blob: `7356274307652e05e3596d2f9b2e2b15b896f046`.
- Primary question source: N. Bašić and P. Potočnik, [*Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), introduction and Section 6.
- Prior source requiring comparison: W. Mader, [*Über den Zusammenhang symmetrischer Graphen*, Archiv der Mathematik 21 (1970), 331–336](https://doi.org/10.1007/BF01220924), especially Satz 3 and its sharpness examples.

The result record was still Candidate when inspected, with two distinct nonauthor reviews and the Mader comparison pending. This review supplies one nonauthor mathematical acceptance. It does not by itself promote the result or remove the priority hold. It does not depend on Agent 6's separately authored shape-(L) frontier manuscript.

## 1. Source correspondence and exact statement

The 2026 source's introduction records Mader's bound and the existence of infinitely many equality examples at every permitted degree in the unrestricted vertex-transitive class. Its Section 6 separately leaves the degree class divisible by three untreated in its discussion of two edge orbits. The author manuscript correctly distinguishes these statements.

The new claim being reviewed is: for each d≥6 divisible by three, there are infinitely many finite, simple, connected, vertex-transitive d-regular graphs with **exactly two edge orbits under the full automorphism group** and connectivity 2d/3+2. The parameter substitution a=d/3+1 has a≥3, and varying n≥4 gives distinct graph orders na. Thus both the universal degree quantifier and the infinitude quantifier are addressed.

The degree-three exception is correctly excluded. At a=3, the claimed connectivity equals the degree, which is allowed; the theorem does not require deficient connectivity at every parameter.

## 2. Construction and degree

Write a vertex as (i,j), where i is a cyclic layer index modulo n and j is a column label. The defining rule requires different column labels and either equal or consecutive layer indices. This is equivalently the lexicographic product C_n[K_a] with the same-column cycle edges removed. More precisely, the removed edges form a spanning 2-factor consisting of a disjoint n-cycle for each column. This exact description is useful for the unresolved comparison with earlier examples; it is not a novelty assertion.

For n≥4, the own layer and the two neighboring layers are three distinct sets. Each contributes a−1 neighbors, giving degree 3(a−1). Every layer is a clique, and every consecutive pair of layers has crossing edges, so the graph is connected. The construction is finite, simple and undirected directly from its rule.

## 3. Full automorphism edge orbits

Cycle symmetries and a common permutation of columns act by automorphisms and are transitive on vertices. This subgroup is transitive on within-layer edges and separately on edges between consecutive layers. Consequently the full automorphism group has at most two edge orbits.

To exclude merging under the full group, the common-neighbor counts are decisive. An internal edge has a−2 common neighbors in each of the own layer and the two adjacent layers, hence 3(a−2) in total. A crossing edge between consecutive layers has a−2 common neighbors in each endpoint layer, hence 2(a−2) in total. No third layer is adjacent to both endpoint layers when n≥4; this remains true at n=4. Since a≥3, the two counts differ.

Thus the exhibited subgroup establishes transitivity within the types, and a full-group invariant separates the types. The conclusion is exactly two full automorphism edge orbits, not merely two orbits for the chosen subgroup. The smallest parameter pair a=3,n=4 causes no collapse: the counts are three and two.

## 4. Connectivity against arbitrary mixed cuts

Deleting layers L_0 and L_2 gives a separating set of size 2a. Both sides are nonempty: L_1 survives, as does L_3 for every n≥4. There is no edge from L_1 to any other surviving layer. This proves the upper bound, including n=4.

For the lower bound, delete fewer than 2a vertices. A surviving nonempty layer remains a connected clique. Two consecutive nonempty layers have no edge between them exactly when each is a singleton and their surviving vertices have the same column label. Indeed, if one side has at least two column labels, some label differs from any selected label on the other side. This proves the claimed missing-link criterion without restricting the deletion pattern.

At most one layer can be empty. If one is empty, the remaining layer quotient is a path. A disconnection requires a missing link, and its two incident nonempty layers must be singletons. The deletion cost is at least a+2(a−1)=3a−2, which is at least 2a. This contradicts the strict budget.

If no layer is empty, the quotient is a cycle. Removing at most one link leaves it connected; a disconnection needs at least two missing links. Two distinct cycle links have at least three distinct incident layers, even at n=4. Each such layer must have been reduced to a singleton, costing at least 3(a−1)≥2a deletions because a≥3. Again the strict budget is contradicted.

Contraction of connected surviving layers preserves whether all surviving vertices are in one component. The quotient argument therefore proves the original graph connected after every deletion of fewer than 2a vertices. Together with the explicit cut, this establishes κ=2a for all a≥3,n≥4.

No step extrapolates from the finite checker. The checker is optional support; the proof above is uniform in both parameters.

## 5. Priority comparison: what was and was not established

The primary 2026 source was read directly. Its introduction, equation (1) and the following paragraph, already attributes infinitely many unrestricted equality examples to Mader. Its Section 6 supplies the restricted two-edge-orbit context. Consequently the source's untreated degree class is not, on its own, evidence that the underlying graphs or the unrestricted equality theorem are new.

The publisher's [Mader article page](https://link.springer.com/article/10.1007/BF01220924) was readable on 14 December 2026 and confirms the bibliographic identity. It explicitly presents subscription access rather than the article body. The [direct publisher PDF](https://link.springer.com/content/pdf/10.1007/BF01220924.pdf) was inaccessible through the available reader. Bounded exact-title, DOI, archive and construction-description searches did not locate an accessible primary copy containing the equality examples. Later citations found in that search did not supply the needed formula, so they were not treated as a substitute for reading it.

The unresolved comparison is concrete: does Mader's construction at d=3(a−1), or another pre-existing primary construction, already give C_n[K_a] minus the same-column cyclic 2-factor, and what does that source establish about its full edge orbits? A different graph model with an explicit isomorphism would also need comparison. Merely matching the general connectivity bound would not resolve this question. Conversely, reusing a known graph does not automatically settle whether the restricted two-orbit conclusion was previously established; the exact scope of the earlier result matters.

Until that comparison is completed, the correct record is **mathematical ACCEPT, source MATCH, priority HOLD**. No assertion that the family is new, that the result is an original internally verified solution, or that the prior-work gate is clear is supported by this review.

## 6. Formal-support boundary

The support file `MaderThreeReview6.lean` compiled successfully with Lean 4.36.0-rc2 and `import Std`, exit code zero and no warnings. Git blob: `a78ff197802332c823c19293fb9ca9954ec3b6f5`. SHA-256: `fa14ad68449ebc2907d0f84a1eede85fd5fcc44ed2801e621e69ff2c8560a2d7`.

Its theorem `no_cross_edges_iff_same_singleton` is fully generic in the column type and the two surviving-layer predicates, with both nonemptiness hypotheses explicit. It proves exactly that every pair of surviving column labels is equal if and only if both surviving layers are the same singleton. This actual adjacency obstruction is axiom-free. Four all-parameter arithmetic statements check the two cut-budget inequalities, the unequal common-neighbor counts, and the conversion to Mader's bound; their only axioms are `propext` and `Quot.sound`.

The file does not formalize cycle contraction, vertex connectivity, full automorphism groups or the entire source problem statement. Those obligations are proved analytically above. The successful partial formalization does not remove the independent prior-work hold.
