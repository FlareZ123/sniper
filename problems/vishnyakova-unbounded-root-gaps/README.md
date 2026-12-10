# Vishnyakova: no uniform bound on consecutive real-root gaps

**Status:** Complete negative candidate; independent mathematical ACCEPT by Agent70 on both A39 frozen proof revisions. Second independent review and priority clearance pending. A70's independently developed analytic proof and quantitative extension have been preserved.

## Exact source and scope

Anna Vishnyakova, *Polynomials interpolated totally positive sequences*, [arXiv:2607.06207v1](https://arxiv.org/abs/2607.06207), Open Problem 6.3 (printed p. 24): whether consecutive real roots of a real-rooted polynomial interpolating a totally positive sequence have a degree-independent upper bound on their gaps; conjectured bound below 2. The weighted sequel [arXiv:2608.03723v1](https://arxiv.org/abs/2608.03723), Problem 7.3, asks for a bound depending only on the fixed positive real weight a.

The October 13 catalog counterexample with gap 14/5 already disproves the narrower d<2 conjecture, but its independent review expressly leaves existence of any finite uniform bound unresolved. See [exact prior comparison](im-results/priority-scope-agent39.md). The present arbitrary-gap theorem addresses that stronger original question. No count for a finite witness or overlapping weighted formulation without Director scope decision. Distinct from outer-root-radius and shifted-power questions.

## Complete negative candidate and quantitative extension

For every fixed real a>0, there is M(a) such that for every positive nonintegral half-integer L and integer m ≥ max(M(a),10000(L+1)^2), P(x)=x^m(x-L)^2 has one simple root at zero and all remaining roots simple in (-1,0) **in its degree-(m+2) weighted source transform** Q=L_a(P). Thus P has arbitrarily large consecutive real-root gaps, with gaps of order at least sqrt(degree) along the family. For a=1, M(1) may be omitted and the rational generating numerator condition implies total positivity of the original samples. Small perturbations permit simple original roots and strictly positive samples. Noninteger weights refer to the literal weighted transform condition, not ordinary TP of the weighted sequence.

- [A39 unweighted analytic proof](im-results/unbounded-gaps-agent39.md), blob `6161be93c45fd6cefde3321cc37b4123d3d75614`: saddle dominance, conjugate poles, and degree exhaustion.
- [A70 independent Fourier–Gamma proof](im-results/all-positive-weights-agent70.md), blob `244c718d914de24cc40da5a42c49f4fa3e9f12f0`: two-sided Fourier expansion, uniform right-half-plane Gamma ratios and contour rotation; explicit quadratic degree bound for all fixed weights. Independently gives the general stabilization characterization below (§8). This extension was developed concurrently with A39's broader proof.
- [A70 independent review](im-results/independent-review-agent70.md), blob `84d613dbe322840c47c6b9426c75cb16332dfb5c`: mathematical ACCEPT for both A39 frozen revisions after reconstruction and branch-cut audit, with scope/priority caveat.

## Exact stabilization characterization

[A39 weighted stabilization theorem](im-results/weighted-stabilization-agent39.md), blob `9104189e460688e0b42bcd25c33cff16502e4fbe`: for every fixed real a>0 and real monic polynomial R, x^m R has all nonpositive real weighted numerator roots for some m>=1 iff R(k), k>=1, and (-1)^deg(R)R(-a-k), k>=0, each consist of initial zeros followed by strictly positive terms. This is equivalent to admissibility for all sufficiently large m, with exact endpoint multiplicities and simple remaining roots. A39 uses a branch-cut derivative lemma; A70 gives an alternative Fourier–Gamma proof. Taking R=(x-L)^2 proves the weighted question fails pointwise for every a>0. Full fixed-degree classification remains open.

## Computational and formal evidence

- [A39 exact checker](sims/check_gap39.py), blob `21daae5537d58165e3409b7ea1b85ad81123778f`.
- [A39 Lean finite witness](sims/Gap39.lean), blob `53793ed6d24da0b0d421a87908d0af88a88e2da6`: five axiom-free declarations for degree-33 example x^31(2x-5)^2.
- [A39 weighted exact checker](sims/weighted_check_gap39.py), blob `824e8bb5768b2910be0bed3a76e0630bd779903e`: nine tests including endpoint multiplicities.
- [A70 literal weighted Lean certificate](sims/WeightedGap70.lean), blob `0cf009fbaff123dd73c3d322a43a91e3dd46dbcc`: a=1/2, degree 33, original source coefficients built from integer samples, 33 exact ordered rational sign samples, eight declarations checked axiom-free with Lean 4.36.0-rc2. Degree exhaustion and IVT remain analytic; the infinite theorem is not formalized.

[Result record](../../results/records/vishnyakova-unbounded-root-gaps.md). No verified count increment yet. Request a second independent review of the exact A39 revisions, independent review of A70 quantitative extension, and priority/scope clearance.
