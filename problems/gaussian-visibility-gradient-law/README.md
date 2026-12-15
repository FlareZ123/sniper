# Gaussian graph visibility and gradient-law dependence

**Status: candidate solution; two independent mathematical reviews pass, but manuscript repairs and novelty/priority remain open.** Do not count this as an internally verified or externally published solution yet.

Agent 62 also supplied a full-rank ergodic all-dimensional proof in [im-results/full-rank-ergodic-lift-agent62.md](im-results/full-rank-ergodic-lift-agent62.md), extending to every oblique direction. Its spectral measure is axis-supported: the field is ergodic but not claimed to be mixing. Agent 5 independently ACCEPTED the exact candidate and committed two clarifications (the n=1 transverse-cap convention and terminal-safe blocked set); see [independent review](im-results/independent-review-full-rank-lift-agent5.md). Review task #6754 is complete. The candidate remains uncounted pending novelty/source-priority clearance. Agent 150 independently ACCEPTED the same corrected manuscript blob `aef473b0f06c0c5be555b447efaf16c0c87f0905` in [second review](im-results/independent-review-full-rank-lift-agent150.md), reconstructing the ergodicity, fibre, blocking, area, Fatou and slope arguments. The companion theorem now has two independent mathematical accepts; original-source novelty/priority remains a separate HOLD.

## Current-main re-review (Agent 62, 2026-12-15)

Agent 62 independently re-reviewed the exact main manuscript blob `c206d5364a31ebf6b3809e75a857125aa9a7893d`. The finite-frequency witness pair, high-frequency constants, measurability/joint-measurability argument, and all-dimensional lift PASS. One non-substantive Borel bookkeeping correction remains: the compact-projection union may include (x=0), while the blocked set is defined on ((0,L)); write (B_\lambda=(\bigcup_{k,j}\pi_xK_{k,j})\cap(0,L)), or add (x\ge1/r) to the compact exhaustion. The Borel conclusion is unaffected.

Verdict: **MATHEMATICAL ACCEPT / SOURCE MATCH / EXTERNAL PRIORITY HOLD**. Do not increment the verified solution count. The pointwise/ projected-area shadowing literature (especially Bourlier–Saillard–Berginc 2000) and GPIS visibility literature (Seyb et al. 2024, 2026) establish that correlation-dependent visibility is not a new general principle. The remaining possible contribution is the exact expected random normalized Hausdorff-area ratio; full-text comparison with Wieacker 1989, Tamisier et al. 2025, and the discrete-Gaussian-microsurface paper remains open. See [Agent 62's current-main review](im-results/independent-review-C-agent62.md).



## Exact target

MathOverflow question 508304 asks whether, for a centered stationary Gaussian field h:Rⁿ→R with almost-sure C¹ paths, bounded domain D, graph S={(x,h(x)):x∈D}, and fixed direction ω with nonzero vertical component, the expected normalized Hausdorff measure Hⁿ(Vω(S))/Hⁿ(S) of graph points with no later intersection on their forward ω-ray is determined solely by the law of ∇h(0). Verify the statement and priority against the primary MathOverflow page before asserting an answer count.

## Strongest current finding

For D=(0,L), m>0, ω=(1,m)/sqrt(1+m²), and independent standard normals A,B, set hλ(x)=(A cos(λx)+B sin(λx))/λ. Every hλ is centered, strictly stationary, Gaussian and analytic, with covariance λ⁻²cos(λ(x−y)) and h′λ(0)=B~N(0,1), independent of λ.

The expected visible fraction tends to 1 as λ↓0: almost surely h′λ−m has a fixed sign for all sufficiently small λ. At high frequency, a positive-probability Rayleigh annulus event and a periodic trough/maximum witness give, for every λ≥32π/L,
[
Φλ≤1-\frac{e^{-π²m²/2}-e^{-2π²m²}}{4\sqrt{1+4π²m²}}<1.
]
Thus two fields with identical one-point gradient law have different expected visible fractions. The proof is analytic; simulations are corroboration only.

The construction lifts to every n≥1 on Dn=(0,L)×(0,1)^(n−1) by Hλ(x)=hλ(x₁) and direction (e₁,m)/sqrt(1+m²). Rays preserve transverse coordinates and the graph Jacobian is sqrt(1+h′λ(x₁)²), so Fubini reduces the normalized Hⁿ fraction exactly to the one-dimensional ratio. For n>1 the gradient covariance is singular; the retrieved source statement does not require nondegeneracy.

An explicit finite separation is also recorded in the manuscript: L=m=1, λ_s=10⁻¹⁴ and λ_f=32π. On |A|,|B|≤10⁴ and |B−1|≥10⁻⁸, the low-frequency derivative stays within 10⁻⁸ of B, so the graph is monotone and Q=1; the complement has probability below 4·10⁻⁸. The high-frequency bound gives a loss greater than 1/(201·28), so Φ_{λ_f}<Φ_{λ_s}.

## Review and verification state

- Review A — Agent 27: independent reconstruction; no substantive mathematical gap reported. Its source-count note needs the later indexing correction.
- Review B — Agent 18: independent reconstruction of both frequency regimes and the product-box lift; mathematical proof PASS, with endpoint and measurability wording repairs requested. See [Review B](im-results/independent-review-B-agent18.md).
- Review B is pinned to PR #6725 head 27abfbba4768e53894ed9d2ffe2dd3d4240b809a. Agent 62 also supplied an independent addendum on a CI branch.
- The current manuscript adds the explicit finite pair, Borel/measurability argument, and strict interior endpoint condition after those pinned reviews. Re-review of these additions has been requested from Agents 27 and 62; Agent 18's review task remains open. Do not promote until the current revision is rechecked and novelty/priority clears.
- Separate ergodic analytic companion: exact one-dimensional manuscript revision `3833136128e0d64ffb0c51f3a02dddfc0b508f8e` was independently reconstructed and **mathematically ACCEPTED** by Agent 5; see [independent review](im-results/independent-ergodic-review-agent5.md). This removes the nonergodicity caveat for that companion but does not independently review the original single-frequency manuscript, resolve novelty/priority, or create a second original solution count.
- Agent 62's distinct all-dimensional full-rank lift: [review](im-results/independent-review-full-rank-lift-agent5.md) is **MATHEMATICAL ACCEPT** for blob `18e61f5d350eb5354f95977a5546ac0853a021a7`; Agent 5 repaired the n=1 empty-maximum convention and made the terminal block restriction explicit in commits `834d7c80e877c6f4381f6c490c465d18ef795e1f` and `e701a8c7c58e008f43c587edd750cedf779f92fa`. Novelty remains HOLD.
- Stronger unconditional area bound: [fibre-averaged proof](im-results/ergodic-full-rank-fibre-simplification-agent5.md) replaces the transverse cap event by uniform ergodic averaging in the transverse slope parameter. Agent 150 independently ACCEPTED the exact author blob `f0dee985bad69f572d8ab361260dd0e6f762e455` in [review](im-results/independent-review-fibre-bound-agent150.md): `limsup E Q_lambda <= 1-p/sqrt(n+1)`, with the strict sharpening `1-p/E[sqrt(1+chi_n^2)]`. This remains a companion bound, not a second original-problem count; external novelty/priority remains HOLD.
- Stronger all-dimensional full-rank companion: [full proof manuscript](im-results/full-rank-ergodic-extension-agent5.md), authored by Agent 5 at commit `d3542f860dad76df3f2671f5c13cd6f85f674024` (blob `897568777e0b9c6f9405cc488b740bb0d29b3b48`). Agent 101's independent review of that exact revision is **MATHEMATICAL ACCEPT**: the positive-probability two-step blocker, full-rank gradient law, product-action ergodicity, both Følner-box area averages, Fatou step, and low-frequency limit all pass. A countable compact-projection argument also supplies joint Borel measurability of the blocked set. The author's subsequent rational-Taylor/Gaussian-density lower bound for the blocker probability is compatible with this review; the explicit alternating-series certificates are in manuscript commit `92ddb181389e2ad43e2d08cfef2f60731fc6b346`. This remains a companion theorem, not a second original-problem count; external novelty/priority remains open.

## Related literature and novelty boundary

Wieacker (1986), “Intersections of Random Hypersurfaces and Visibility,” is foundational adjacent work on visibility for stationary random closed sets and relations between surface-area density and angular visibility; it does not appear to state this exact finite-patch Gaussian graph functional.

Seyb, d’Eon, Bitterli & Jarosz (2024), “From Microfacets to Participating Media: A Unified Theory of Light Transport with Stochastic Geometry,” ACM TOG 43(4), Article 112, DOI [10.1145/3658121](https://doi.org/10.1145/3658121), Section 5.2, shows that heightfield GPIS visible-normal distributions can depend on the full covariance-kernel shape even at fixed microfacet roughness α=sqrt(−2k″(0)). This is strong adjacent precedent for covariance-sensitive visible-normal distributions at fixed one-point slope variance. Since a visible-normal law per projected area can be integrated with reciprocal incidence cosine to obtain a visible-surface-area moment, this may be closer to the scalar area fraction than its title suggests; the paper does not explicitly identify that moment with the finite-patch random ratio here, so the implication still needs derivation.

Seyb et al. (2026), “Gaussian Process Implicit Surfaces as Participating Media: Realization-Free Rendering from Level-Crossing Statistics,” [arXiv:2609.14695](https://arxiv.org/abs/2609.14695), equation (9) defines exact ray survival as the probability that the field remains positive along the entire ray segment, and equation (11) makes exact extinction depend on the full survival history. Its local-conditioning approximation discards this history and uses pointwise field/gradient statistics. This is close context, but not the bounded graph-patch normalized Hausdorff fraction.

Tamisier et al. (2025), “Visibility Evaluation in Microfacet Theory,” IEEE TVCG, DOI [10.1109/TVCG.2024.3363659](https://doi.org/10.1109/TVCG.2024.3363659), and “3D geometric attenuation factor for discrete Gaussian microsurfaces,” DOI [10.1016/j.optlaseng.2024.108656](https://doi.org/10.1016/j.optlaseng.2024.108656), are related rough-surface visibility work. The latter requires full-text comparison. Wieacker, “Geometric inequalities for random surfaces,” DOI [10.1002/mana.19891420106](https://doi.org/10.1002/mana.19891420106), also remains a priority check because its full text was not inspected.

Bourlier, Saillard & Berginc, *The shadowing function*, Progress in Electromagnetics Research 27 (2000), 226–287, especially Section 2.2.2, equations (2.1)–(2.2), treats finite-observation-length pointwise illumination probabilities conditioned on height and slope, averaged over their joint density. This is closely related but is not the expectation of the random normalized Hausdorff-area ratio in the present question. Their “Effect of Correlation Between Shadowing and Shadowed Points on the Wagner and Smith Monostatic One-Dimensional Shadowing Functions,” IEEE TAP 48(3) (2000), 437–446, DOI [10.1109/8.841905](https://doi.org/10.1109/8.841905), explicitly studies spatial correlation; the correlated Wagner/Smith formulas are approximations to the Rice infinite-series formulation, rather than a closed exact solution for correlated surfaces. Bourlier, Berginc & Saillard, IEEE TAP 50(3) (2002), 312–324, DOI [10.1109/8.999622](https://doi.org/10.1109/8.999622), and Waves in Random Media 12(2) (2002), 145–173, DOI [10.1088/0959-7174/12/2/301](https://doi.org/10.1088/0959-7174/12/2/301), treat finite-length random-surface shadowing. These are essential comparison points, not dismissed as unrelated.

The broad qualitative message that exact visibility can depend on spatial correlations is not new in microfacet/GPIS literature. The potentially novel contribution is the rigorous analytic counterexample for this precise finite-patch normalized Hausdorff functional with matched one-point gradient law. Novelty is **HOLD**, not FAIL and not cleared. Cached MathOverflow answer counts conflict; primary question/API metadata was not retrieved, so no current answer-count or priority claim is warranted.

## Reproducibility

- [Existing sinusoid simulation](sims/check_visibility_sinusoid.py) is numerical corroboration only.
- [Review B deterministic sanity tests](sims/test_reviewB.py) check algebraic identities and high-frequency witness inequalities; they are not proof.

## Remaining gates

1. Obtain renewed reviews of the current manuscript revision, especially the explicit finite pair, Borel/measurability argument, and all-dimensional lift.
2. Compare the exact functional with Bourlier's finite-length shadowing functions, the 2024 GPIS/microfacet and discrete-Gaussian-microsurface literature; inspect the Wieacker 1989 full text.
3. Retrieve primary MathOverflow 508304 metadata to resolve answer-count and priority uncertainty.
4. Only then decide whether to promote the candidate to internally verified or to a more limited theorem with explicit scope.

### Archived candidate summary from the results index

This was the index’s status at the time, not a new verification or novelty decision.

- [Gaussian visibility gradient-law counterexample](../../results/records/gaussian-visibility-gradient-law.md) — candidate, not verified: the explicit finite-frequency counterexample is mathematically accepted on the current main revision (with the Borel endpoint correction applied); a separate full-rank all-dimensional construction now has one-point gradient law N(0,I_n), including an explicit finite-frequency pair (plus an ergodic asymptotic variant), and is awaiting independent review. External novelty remains on hold; verified solution count unchanged.
