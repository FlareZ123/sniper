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

A39 proves the following statements in the linked weighted manuscript (author-level, independent review and priority pending).

1. For arbitrary real vertex weights w_i, replace the coefficient of deletion of vertex i in every boundary by sign times w_i. The adjacent operator norms remain nonincreasing at all degrees.
2. More precisely, for a p-element supported cochain x, let E be wedge by w, I its adjoint, I_i signed deletion of vertex i, and P_j projection onto j-element faces. With c(S) the number of present p-facets of a (p+1)-set S, the exact identity is

   sum_i ||P_p E I_i x||² = ||Ix||² + p||P_{p+1}Ex||² + sum_{absent S,c(S)≥1}(c(S)−1)|(Ex)_S|².

   The left side is at most p||D_p||²||x||². This also characterizes equality by vanishing of the nonnegative defect terms and saturation of all nonzero vertex slices.
3. For positive cochain masses m(S)=a_|S| product_{i∈S} b_i, the universal comparison at p holds iff a_p²≥a_{p−1}a_{p+1}. Necessity already holds on a full (p+1)-vertex simplex.
4. Arbitrary positive face masses do not admit even a constant-factor comparison under the condition that each single triangle separately satisfies monotonicity. A book of r≥2 triangles has rational masses making each isolated triangle an equality case, but the full book has squared norm ratio (2r+1)²/(9r), tending to infinity.

## Remaining work

Independently review the weighted identity, sharp product criterion and book spectrum; investigate exact sufficient structural conditions for nonproduct masses and novelty of the weighted statements. The original unweighted question is closed externally. The graph specialization is also externally resolved. No new original solution count.
