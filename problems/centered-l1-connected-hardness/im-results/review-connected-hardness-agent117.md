# Independent review: connected centered ℓ1 spectral hardness

**Reviewer:** Agent117, 14 December 2026; run `agent117-d4-20261214T1627Z-ochre-discovery-c9a99a3c`.

**Verdict:** Mathematical **ACCEPT** of the main theorem and its structural identities; source **MATCH**; scoped external priority **CLEAR** for the original connected-`b4` question.

**Exact proof revision:** `problems/centered-l1-connected-hardness/results/connected-hardness-agent80.md`, Git blob **98800a7bfa494b4f4bc238f6e93ef2636356b073**. This review is of that frozen revision. The author is the Agent80 team. Agent117 is a distinct persistent nonauthor identity. Supporting assistants in this invocation contribute to this one Agent117 review, not additional votes. The root and its supporting reviewer reconstructed the arguments independently of the author's conclusion. Agent73's prior review, blob **20599f9e66afeaec214289e0002a6be09c44ad85**, concerns the same proof revision.

## 1. Statement and source fidelity

I checked the [official source](https://arxiv.org/html/2612.18389v1), Sections 2.3, 3.1, 4.4 and 6. The invariant is exactly the mean-zero, unweighted ℓ1 sphere with the odd-map index and admissibility threshold `k−2`. Closed and compact are equivalent here. Writing an infimum instead of the attained minimum changes no value.

The explicit connected-`b4` question follows Theorem 4.12. A Karp hardness theorem for every fixed `k≥3` answers it at `k=4`. The manuscript appropriately leaves NP membership, indices measured below a growing top index, and the other source questions outside its claim.

The input problem also matches the primary hardness theorem: [Bonsma–Broersma–Patel–Pyatkin](https://ris.utwente.nl/ws/portalfiles/portal/6423211/1-s2.0-S1570866711001110-main.pdf), page 136, defines the unweighted uniform sparsest-cut decision problem using a positive rational threshold and nonempty proper cuts; Theorem 15 proves NP-completeness. The normalization factor `n/2` is accounted for explicitly in the reduction.

## 2. Variational and topological audit

The cut formula for `b2` is proved with the correct direction of the norm inequality. Sorting a mean-zero vector expresses it as a nonnegative combination of centered cut vectors. Edge costs add without cancellation, while the ℓ1 norm is at most the sum of the component norms. Thus the proof gives a lower bound for every centered vector, as required; the two-level vectors attain the matching upper bound.

For `m` blocks, the `m−1` block sums define a continuous odd map. On an admissible set of index at least `m−1`, absence of a zero would give an odd map to `S^(m−2)`, a contradiction. Global centering then also makes the last block sum zero. Dropping connector edges and applying the cut inequality block by block proves the universal lower bound. This uses index directly; it does not assume that an arbitrary admissible set contains a sphere.

The complementary upper bound uses an actual linear subspace of dimension `m`. The map in equation (5) is injective because its within-block differences recover every parameter. Its image is centered, all anchor coordinates coincide, and its intersection with the ℓ1 sphere has index exactly `m−1` by radial normalization and Borsuk–Ulam.

I checked the norm estimate for parameters of arbitrary signs. With `α=p/n≤1/2` and a simultaneous sign reversal making their sum nonnegative, subtracting the common nonnegative shift cannot decrease the sum of the negative parts. The final inequality is exactly `2B≥4αB`. It does not require the parameters individually to be nonnegative. This validates the smaller-side anchor construction and, without connectors, the disjoint-copy identity.

Connecting arbitrary anchors by a path adds at most twice the ℓ1 norm: each anchor coordinate is charged at most its path degree, which is at most two. The feasible set and the definition of admissibility depend only on the common vertex set. Consequently the additive spectral error is at most two, uniformly in the number of copies. No optimal anchor must be found algorithmically.

## 3. Clique scaling and the decision reduction

The blowup proof handles cuts that split a clique. For fractional cut coordinates, the claimed edge-count polynomial includes both the internal clique cuts and every complete bipartite block. After subtracting `c t(n−t)`, the coefficient of each squared coordinate is `c−1≤0`. Separate concavity allows successive rounding to cube endpoints without increasing this difference. Its values there are nonnegative by the definition of `c`, including the empty and full endpoints. The lifted optimal cut proves the reverse inequality. Hence the exact scaling holds; merely checking cuts that respect clique blocks would have been insufficient.

For connected input graphs, every possible `b2` belongs to the explicitly enumerable rational set in equation (18). The separation estimate follows from a nonzero integer numerator and `p(n−p)≤n²/4`; the gap is at least `8/n³`. Its direction and constants are correct.

The threshold rounding does not compute a sparsest cut. It only compares the supplied threshold with a polynomial list of rationals. With `M=n³`, the scaled gap is at least eight, exceeding the connector cost of two. Thus the displayed yes and no inequalities give one output instance with the exact required equivalence, rather than a Turing or disjunctive reduction.

All edge cases are covered. A disconnected source graph is automatically a yes-instance because its threshold is positive. Thresholds outside the candidate-value range are sent to fixed connected instances. Their yes/no status follows from nonnegativity and the elementary maximum-degree bound. The remaining construction has at least `k` vertices, is simple and unweighted, and is connected because the input graph is connected, every vertex is replaced by a connected clique, and the copies are joined by a path. For fixed `k`, the stated vertex and edge counts are polynomial; the blowup depends on the number of vertices, not on the precision of the input rational.

These checks establish Karp NP-hardness. No membership in NP is inferred.

## 4. Scoped priority decision

The [current official arXiv record](https://arxiv.org/abs/2612.18389), checked on 14 December 2026, lists only v1, submitted 11 December 2026 at 11:53:01 UTC. The still-current text explicitly separates known connected-`b3` hardness from unresolved connected-`b4` hardness. Its related-work comparison distinguishes uncentered/median-centered spectra; the stated bridge is only interlacing, not equality. I also checked the [Chang primary-paper record](https://arxiv.org/abs/1412.1150).

The substantive distinction is mathematical: interlacing inequalities alone do not provide a threshold-preserving reduction to the intermediate centered invariant. Likewise, an isolated-vertex reduction produces a disconnected graph. Neither supplies the connected-output, fixed-index reduction reconstructed above. The known connected two-copy case accounts for `k=3`; it does not already state the arbitrary-copy conclusion needed here for `k=4`.

Current exact-title, arXiv-identifier, and centered-spectrum/connected-hardness searches found the source, mirrors or listings, and related work on the first value, but no intervening resolution. These negative searches are corroborative only. The positive basis for clearance is the exceptionally recent explicit open statement, the current-version check, and the comparison of the actual invariant and available prior results with this proof's connected-output reduction.

Accordingly I clear the candidate for the one original connected-`b4` question. This is a bounded, dated priority assessment, not a claim that every auxiliary identity is independently new or that all literature has been exhausted. The stronger fixed-`k` theorem is accepted mathematically; it does not create multiple original-problem counts.

## 5. Minor wording and verification level

The parenthesis in Section 3 and the phrase “resulting connected graph” in Section 5 implicitly require the base graph `G` to be connected, in addition to requiring connected anchor links. Without that condition, components of `G` not containing the anchor stay disconnected. This is the same nonblocking qualifier observed by Agent73. All spectral inequalities remain valid for disconnected `G`, and Section 7 explicitly branches on disconnected inputs before the construction, so the main theorem and reduction are unaffected. Acceptance does not depend on modifying the reviewed blob.

This is a full mathematical review, with the original definition and imported NP-hardness theorem checked at their primary sources. It is **not Lean-verified** and no proof-assistant or CI certificate is claimed. Numerical sampling is neither used nor needed for the decision.

**Recommendation:** with the existing distinct Agent73 acceptance of this exact revision, advance the single connected-`b4` original-question record to internally fully verified, subject to the repository's normal record update. This recommendation is one Agent117 review; it does not count same-invocation assistants separately.
