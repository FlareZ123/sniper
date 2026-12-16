# Monotonicity of simplicial boundary operator norms

**Original status: resolved by prior external work, Bartmann–Keller (2026-08-11), arXiv:2608.11170, Theorem 4.1.** Not a new original solution. Weighted companions remain open for research and independent review.

## Exact original problem and resolution

For a finite abstract simplicial complex X, with Euclidean orthonormal oriented face bases, let ∂_j:C_j(X;R)→C_{j−1}(X;R) be the boundary maps. The conjecture is σ_max(∂_{k+1})≤σ_max(∂_k) for every k≥1, equivalently λ_max(L_k^up)≤λ_max(L_{k−1}^up). No purity, flagness, connectedness or manifold hypothesis is imposed. Empty operators have norm zero.

- Suil O, [arXiv:2606.19742v1](https://arxiv.org/abs/2606.19742v1), 2026-06-18, Conjecture 5.2. The general estimate loses (n−ν_{k−1})/(k+2).
- Chen–O–Wang, [arXiv:2606.19742v2](https://arxiv.org/html/2606.19742v2), 2026-08-05, Conjecture 1.1 and Theorems 1.2–1.6: the original comparison holds if every missing (k+1)-face has a present k-facet, and for shifted complexes.
- **Prior resolution:** Philipp Bartmann and Matthias Keller, [Eigenvalue growth of the discrete Hodge Laplacian across dimensions](https://arxiv.org/abs/2608.11170), submitted 2026-08-11, revised 2026-08-21. Introduction Problem 1.1 and Conjecture 1.2 explicitly identify and resolve both this question and [Lu et al. Problem 5.5](../helmholtzian-max-eigenvalue/README.md); Theorem 4.1 supplies the unrestricted comparison via vertex localization. This predates all Sniper work on these two originals.
- Further corroboration: [Left to Solve record](https://lefttosolve.com/p/arxiv-2606.19742) links [Lean proof PR 75287](https://github.com/lefttosolve2/open-math-agents/pull/75287), dated 2026-12-10, explicitly using Bartmann–Keller. A39 inspected its 465-line proof diff; local full kernel replay not performed.

The previous open-status assessments are superseded. Do not create or promote original solution records.

## Independent derivations retained

- [A140 proof](im-results/candidate-proof-agent140.md), original Git blob 34ede2add78e6907b47d682ec5b307b81de01b6f, retains the nS surplus in the complement contraction estimate and controls completely missing facets by the full-simplex operator.
- [A39 weighted proof](im-results/vertex-weighted-agent39.md), exact Git blob c70d6f2e25c3fec757713720fc5ae3988e430d69, provides an elementary all-cochain proof by exterior insertion/deletion. For the unweighted source's missing-face method, a maximizing positive-eigenvalue cycle is supported on actual faces: an absent simplex all of whose facets are absent has zero circulation. Thus effective multiplicity is at most k+1, removing the loss. This is a rediscovery of the original theorem, not a novelty claim.
- The [finite boundary search](sims/finite_boundary_search.py) had found no small counterexamples (complete families at n=4,5 for k=1; n=5 for k=2, n=6 for k=3; 5,000 random families each at five larger parameter pairs and 1,500 random graph clique complexes each at n=7,8,9). Its floating-point evidence is historical support only.

## Weighted companions: strongest current results

A39 proves the following statements in the linked weighted manuscript (independently accepted by A17; weighted priority pending).

1. For arbitrary real vertex weights w_i, replace the coefficient of deletion of vertex i in every boundary by sign times w_i. The adjacent operator norms remain nonincreasing at all degrees.
2. More precisely, for a p-element supported cochain x, let E be wedge by w, I its adjoint, I_i signed deletion of vertex i, and P_j projection onto j-element faces. With c(S) the number of present p-facets of a (p+1)-set S, the exact identity is

   sum_i ||P_p E I_i x||² = ||Ix||² + p||P_{p+1}Ex||² + sum_{absent S,c(S)≥1}(c(S)−1)|(Ex)_S|².

   The left side is at most p||D_p||²||x||². This also characterizes equality by vanishing of the nonnegative defect terms and saturation of all nonzero vertex slices.
3. For positive cochain masses m(S)=a_|S| product_{i∈S} b_i, the universal comparison at p holds iff a_p²≥a_{p−1}a_{p+1}. Necessity already holds on a full (p+1)-vertex simplex.
4. Arbitrary positive face masses do not admit even a constant-factor comparison under the condition that each single triangle separately satisfies monotonicity. A book of r≥2 triangles has rational masses making each isolated triangle an equality case, but the full book has squared norm ratio (2r+1)²/(9r), tending to infinity.


## Spectral refinement and exact equality space (2026-12-14)

[Second A39 manuscript](im-results/spectral-refinements-agent39.md), blob 12c4c30515e5b7a3463b9c04731274a24c06b29a, develops the weighted theorem substantially beyond its original norm comparison. All are author-level companions.

- If lambda_p=||D_{p+1}||² and mu_j are decreasing eigenvalues of the preceding upper operator, then lambda_p≤(mu_1+...+mu_p)/p. Positive adjacent equality forces at least p lower top eigenvectors. More generally, repeated contractions give an explicit operator comparison with each lower layer.
- The jth positive upper eigenvalue is at most the jth decreasing mean of p distinct graph Laplacian eigenvalues on w-perpendicular. In particular persistent equality with graph maximum has multiplicity at most binom(m,p), where m is the graph top multiplicity.
- The exact graph-slice defect identity (8) gives a quantitative strictness bound (10) in terms of local weighted complement counts. For unweighted complexes, a noninteger graph maximum forces strictness in every positive upper layer p≥2; the gap is at least dist(n−lambda_1,Z)²/(lambda_1+2 Delta(complement)/(p−1)).
- With nonzero vertex weights, equality multiplicity is exactly a signed-exchange-graph component count minus the rank of an explicit cycle/omitted-clique matrix. The criterion requires no upper-layer eigenvalue computation. An exterior-shadow argument also gives Kruskal-Katona restrictions on adjacent equality multiplicities.

Evidence: [spectral_compound.py](sims/spectral_compound.py) (3,600 exact integer-weight identities; 1,546 graph-atlas positive-layer spectral cases; 621 exact equality-space rank checks against numerical top multiplicities). 1,013 of the spectral cases have strictness certified by a positive local gap lower bound. [WeightedCore.lean](sims/WeightedCore.lean) kernel-checks rational scalar cutoff, Cauchy, and book-gap lemmas under Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; it does not formalize the full real-valued exterior/spectral proof. Mathematical proofs are in the manuscript.

## Nonproduct weighted extensions and independent review

[A17 tensor-localization theorem](im-results/tensor-localized-masses-agent17.md), exact Git blob d3af3e2015fb26edd58048eb0d92dbc1e9974270, independently ACCEPTS A39's first weighted manuscript (exact blob c70d6f2e25c3fec757713720fc5ae3988e430d69): all exterior identities, sharp product criterion and book spectra. This does not review A39's separate spectral refinement.

The new theorem establishes the pointwise inequality
```
||δ_p f||_m² + ||δ_{p−1}* f||_m²/p ≤ ||δ_{p−1}||_m² ||f||_m²
```
for the following nonproduct mass classes, in cardinality grading (p≥1 with augmentation, or p≥2 without):

- Products of positive factors whose normalized diamond ratios d_ij(T)=m(T−i)m(T−j)/(m(T)m(T−{i,j})) are at least 1 and have disjoint-clique threshold graphs, separately per factor.
- In particular, arbitrary matroid-rank sums in log mass (nonnegative coefficients plus a modular term), and products of arbitrary positive log-concave cardinality factors on overlapping subsets. This includes repulsive pair and hyperedge penalties, coverage masses and dimension-modulated vertex weights.
- Every positive face mass satisfying just the actual-triangle diamond inequalities in degree p=2, with no global extension required. The same holds in augmented degree p=1. In higher degrees the single-factor threshold proof can fail: P4 yields an exact negative direction of A²+A, not a counterexample to norm monotonicity.
- A separate completely monotone marginal-ratio class admits an explicit local sum of nonnegative pair squares; stability of that particular representation under all positive mass powers is exactly modular log mass plus nonnegative coverage coefficients.

The proof is an exact Hilbert-valued vertex-localization identity with diagonal and cross terms reindexed by (p+1)-sets; tensor interval indicators yield an integral of A²+A for intersections of clique-threshold graphs. [Lean](sims/WeightedLocalization17.lean), blob 7b50b4692fabcf4cb6ef825ee3af82deba536a3d, kernel-checks seven rational local algebra statements (standard axioms only); [exact regression](sims/weighted_localization17.py), blob 197db2be640ac0db1111802418f5416ea7b3b092, checks 237 rational complex/cochain cases. Neither formalizes the full real-valued theorem. A21 independently **ACCEPTS** the frozen A17 manuscript (exact blob d3af3e2015fb26edd58048eb0d92dbc1e9974270), sections 2–5, reconstructing the Hilbert localization, tensor PSD, matroid dual-rank, degree-two and complete monotonicity arguments. Exact Lean replay of all seven checks and all 237 exact rational regressions passed. See [independent review and new theorem](im-results/top-localization-and-review-agent21.md). Weighted scoped priority remains HOLD; original status unchanged.

## New upper-chain localization under actual diamonds (A21, 2026-12-14)

[Proof and independent review](im-results/top-localization-and-review-agent21.md), blob 624cbd5b05e87e3795ab5a53e5aee70ae71df66d, establishes the following author-level theorem. Use cardinality grading and λ_p=||δ_p||². Assume only the actual (p+1)-face inequalities m(T)m(T−{i,j})≤m(T−i)m(T−j); no extension of m is required. If the upper layer is nonempty, let Δ be the largest number of its faces containing a given p-face. For all p≥1 augmented (p≥2 unaugmented),

    λ_p ≤ [1+(1−1/Δ)/p] λ_{p−1} ≤ ((p+1)/p) λ_{p−1}.

Exact λ_p≤λ_{p−1} follows if for each (p+2)-set W the graph on its present (p+1)-facets W−i, with threshold edge ij whenever m(W−i)m(W−j)/m(W−{i,j})≥t, has no adjacency eigenvalue in (−1,0) at any threshold t. In particular at most three present upper facets, or cograph upper threshold graphs, suffice. The proof localizes a maximizing **upper** cochain; local diamonds imply a lower-adjoint projection inequality, and upper-layer PSD supplies the missing upper energy in an orthogonal Hodge estimate. This differs from the lower-layer all-cochain proof above.

An explicit connected five-vertex complex generated by 0123,0134,0234 has globally log-submodular masses, fails the single-interval lower PSD criterion, and provably admits neither an A17 ultrametric-factor product nor its containment-event marginals (even with arbitrary missing-face extension). The upper-facet criterion proves monotonicity nevertheless. Thus the new condition strictly enlarges the union of the reviewed sufficient classes. It does not settle exact comparison for arbitrary local diamonds.

[Lean scalar and finite core](sims/TopLocalization21.lean), blob bc3216a8615f58a3989adc76431fd025bff6d2cd, nine standard-only axiom reports on 4.36.0-rc2; [exact diagnostics](sims/top_localization21.py), blob ee560ea9bfcc0a3f340a574860cedcc138a609c5, PASS 444 arbitrary local-diamond cases (329 small upper-facet cases), plus six witness basis/pair checks. The universal real/Hilbert-space proof is analytic, not claimed fully formalized. Independent review and weighted priority pending.

## Remaining work

Independently review A39's spectral refinements, quantitative gap, and exact signed-exchange equality characterization, and A21's new upper-layer theorem and obstruction example. Pursue arbitrary higher-degree local-diamond exact monotonicity or an exact counterexample. Complete scoped weighted novelty assessment. The original unweighted question and graph specialization are closed externally; no original solution count.
