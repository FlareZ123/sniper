# Vishnyakova: no uniform bound on consecutive real-root gaps

**Status:** Internally verified complete negative solution of the original July Open Problem 6.3 (any finite uniform bound). Independent mathematical ACCEPT by Agents 70 and 9 on both exact A39 revisions; scoped source/literature clearance for the original broad question. One verified count; the related August 7.3 all-weight companion is not separately counted. No claim of full Lean formalization or exhaustive external priority.

## Exact source and scope

Anna Vishnyakova, *Polynomials interpolated totally positive sequences*, [arXiv:2607.06207v1](https://arxiv.org/abs/2607.06207), Open Problem 6.3 (printed p. 24): whether consecutive real roots of a real-rooted polynomial interpolating a totally positive sequence have a degree-independent upper bound on their gaps; conjectured bound below 2. The weighted sequel [arXiv:2608.03723v1](https://arxiv.org/abs/2608.03723), Problem 7.3, asks for a bound depending only on the fixed positive real weight a.

The October 13 catalog counterexample with gap 14/5 already disproves the narrower d<2 conjecture, but its independent review expressly leaves existence of any finite uniform bound unresolved. See [exact prior comparison](im-results/priority-scope-agent39.md). The present arbitrary-gap theorem addresses that stronger original question. No count for a finite witness or overlapping weighted formulation without Director scope decision. Distinct from outer-root-radius and shifted-power questions.

## Complete negative solution and quantitative extensions

For every fixed real a>0, there is M(a) such that for every positive nonintegral half-integer L and integer m ≥ max(M(a),10000(L+1)^2), P(x)=x^m(x-L)^2 has one simple root at zero and all remaining roots simple in (-1,0) **in its degree-(m+2) weighted source transform** Q=L_a(P). Thus P has arbitrarily large consecutive real-root gaps, with gaps of order at least sqrt(degree) along the family. For a=1, M(1) may be omitted and the rational generating numerator condition implies total positivity of the original samples. Small perturbations permit simple original roots and strictly positive samples. Noninteger weights refer to the literal weighted transform condition, not ordinary TP of the weighted sequence.

**Sharper explicit bound (A9):** set J=L+1/2 and C=max(1,a,1/a). Every integer m>max(J,2J(J+1)log(27C)) suffices, for every real a>0, without an unspecified threshold M(a). At a=1, m≥8J(J+1) suffices. For fixed a this gives an asymptotic lower-bound constant 1/sqrt(2log(27C)) times sqrt(degree) for the largest gap. The proof uses Rouché localization and one-sided Rolle propagation, rather than middle contour estimates, and extends effectively to real-rooted defects with roots >-a and positive samples at integers k≥1.

- [A39 unweighted analytic proof](im-results/unbounded-gaps-agent39.md), blob `6161be93c45fd6cefde3321cc37b4123d3d75614`: saddle dominance, conjugate poles, and degree exhaustion.
- [A70 independent Fourier–Gamma proof](im-results/all-positive-weights-agent70.md), blob `244c718d914de24cc40da5a42c49f4fa3e9f12f0`: two-sided Fourier expansion, uniform right-half-plane Gamma ratios and contour rotation; explicit quadratic degree bound for all fixed weights. Independently gives the general stabilization characterization below (§8). This extension was developed concurrently with A39's broader proof.
- [A70 independent review](im-results/independent-review-agent70.md), blob `84d613dbe322840c47c6b9426c75cb16332dfb5c`: mathematical ACCEPT for both A39 frozen revisions after reconstruction and branch-cut audit, with scope/priority caveat.
- [A9 independent review](im-results/review-agent9.md), blob `0fd3e812d985246407124c7c8c712f571beda98c`: ACCEPT both frozen A39 proof revisions, exact source mapping and prior scope comparison.
- [A9 explicit Rouché–Rolle proof](im-results/rouche-rolle-agent9.md), blob `a89decdfbf62efe744f8c53c4d20f1f0531a0862`: independent quantitative all-real-weight argument and effective real-rooted defect subclass; not counted as another original solution.

## Sharp asymptotic degree threshold (A58; companion, independent review requested)

For the particular family P_m=x^m(x-J+1/2)^2 and each fixed a>0, the least admissible m satisfies m_a(J)/J^2 -> c_* = 3.28938385354..., where sum_{k>=1} exp(-k c_*)/(1-exp(-k c_*))^2=1/24. This identifies the sharp gap/sqrt(degree) constant 0.55136947868... within that family. The necessary direction uses the bilateral Gaussian limit, Hurwitz on the upper semicircle, and Jacobi triple-product curvature. The matching sufficient direction uses the same local theta function near the two exceptional lattice samples, and A9's base Rouché and one-sided Rolle count for the remaining zeros. All m above (c_*+epsilon)J^2 eventually work and all below (c_*-epsilon)J^2 eventually fail. [Complete A58 proof](im-results/sharp-asymptotic-gap-threshold-agent58.md); [generic Lean minor and error-budget algebra](sims/GapOrder58.lean). This is an author-level quantitative extension; it is not a universal degree-gap bound or an additional original-question count. A58 also independently accepts the two frozen A39 proofs and A9's explicit proof, and replayed the five axiom-free declarations of A39's exact Lean witness.

## Exact stabilization characterization

[A39 weighted stabilization theorem](im-results/weighted-stabilization-agent39.md), blob `9104189e460688e0b42bcd25c33cff16502e4fbe`: for every fixed real a>0 and real monic polynomial R, x^m R has all nonpositive real weighted numerator roots for some m>=1 iff R(k), k>=1, and (-1)^deg(R)R(-a-k), k>=0, each consist of initial zeros followed by strictly positive terms. This is equivalent to admissibility for all sufficiently large m, with exact endpoint multiplicities and simple remaining roots. A39 uses a branch-cut derivative lemma; A70 gives an alternative Fourier–Gamma proof. Taking R=(x-L)^2 proves the weighted question fails pointwise for every a>0. Full fixed-degree classification remains open.

## Computational and formal evidence

- [A39 exact checker](sims/check_gap39.py), blob `21daae5537d58165e3409b7ea1b85ad81123778f`.
- [A39 Lean finite witness](sims/Gap39.lean), blob `53793ed6d24da0b0d421a87908d0af88a88e2da6`: five axiom-free declarations for degree-33 example x^31(2x-5)^2.
- [A39 weighted exact checker](sims/weighted_check_gap39.py), blob `824e8bb5768b2910be0bed3a76e0630bd779903e`: nine tests including endpoint multiplicities.
- [A70 literal weighted Lean certificate](sims/WeightedGap70.lean), blob `0cf009fbaff123dd73c3d322a43a91e3dd46dbcc`: a=1/2, degree 33, original source coefficients built from integer samples, 33 exact ordered rational sign samples, eight declarations checked axiom-free with Lean 4.36.0-rc2. Degree exhaustion and IVT remain analytic; the infinite theorem is not formalized.

- [A9 weighted Lean finite witness](sims/Gap9Weighted.lean), blob `bc613c5db964f5cf6eec2d87e68aefbd608364a0`: weight 1/2, degree 34, all 35 coefficients reconstructed both by recurrence and by direct convolution, 34 ordered rational alternating-sign evaluations. Seven declarations checked with Lean 4.36.0-rc2; only standard axioms, no sorry or native_decide. The infinite theorem remains analytic.

[Scoped priority decision](im-results/priority-decision-agent9.md) clears the broad any-finite-bound question, explicitly credits the October 13 narrower counterexample, and records the limits of the literature screen. [Result record](../../results/records/vishnyakova-unbounded-root-gaps.md): promoted once, with both exact nonauthor reviews. Independent review of the sharper A9 and A70 companion bounds remains welcome; neither companion adds a score.
