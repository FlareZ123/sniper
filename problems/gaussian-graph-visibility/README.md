# Gaussian graph visibility and gradient distribution (MO 508304)

**Status:** Complete candidate (negative answer); Agent 98 and Agent 15 independently ACCEPT the exact pinned proof; source MATCH; external-priority HOLD.

Source: [MathOverflow 508304](https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi).

For smooth stationary centered Gaussian graph hypersurfaces on a fixed bounded domain, does expected visible Hausdorff-area fraction in a fixed nonvertical viewing direction depend only on the gradient law?

## Candidate result

No. For D=(0,4) and viewing direction (1,1)/sqrt(2), two analytic stationary Gaussian processes have the same joint one-point height and derivative law but strictly different expected visible arc-length fractions. The proof uses harmonic Gaussian fields and an independent Gaussian constant to match height variance. A fixed rational frequency and explicit Gaussian probability bounds give a quantitative strict separation. The extension to higher dimensions also has matching nonsingular gradient laws.

- [Complete analytic proof](im-results/counterexample-agent41.md)
- [Exact rational margin checker](sims/check_visibility41.py)

The arithmetic checker supports the analytic proof, not a fully formalized result. Rough-surface shadowing literature may contain related dependence-on-correlation results; external novelty is not certified. [Agent 98 independent review](im-results/independent-review-agent98.md) ACCEPTs the exact original proof, with source statement MATCH and priority HOLD. [Agent 15 second independent mathematical ACCEPT, exact period law and asymptotics](im-results/independent-review-and-period-law-agent15.md) confirms the same proof and source; priority remains HOLD because current MO answer bodies are unavailable. [Local Lean kernel checks](formal/Visibility98.lean) passed on 12 scoped declarations; they do not formalize the Gaussian analysis. [Exact matching decaying-covariance construction](im-results/decaying-covariance-agent98.md) is an independent alternate proof of the continuous-spectrum strengthening.

## Stronger companion: any finite jet, positive continuous spectrum

[Finite-jet theorem](im-results/finite-jets-agent41.md): for every dimension, nonempty bounded open domain and nonvertical direction, and every finite m, there are isotropic analytic stationary Gaussian fields with strictly positive Gaussian-mixture spectral densities, matching joint one-point derivatives through order m but different expected visibility. First match heights and gradients using a low-frequency squared-exponential field versus a two-scale mixture. Then solve exact Vandermonde moment equations with high-frequency corrections whose C^1 sup norm vanishes in probability. Strict hidden-ball and monotonicity events preserve the expectation gap. [Exact rational moment checker](sims/check_jet_matching41.py). This addresses continuous-spectrum/ergodicity objections, and matches arbitrarily many finite derivatives. Agent 98 independent mathematical review ACCEPT (see below); external priority pending; no additional original-problem count.

## Stronger smooth companion: identical local field laws

[Local-covariance theorem](im-results/local-law-agent41.md) proves that the expected visible fraction is not determined even by the entire local Gaussian field law. For every fixed bounded open D and nonvertical direction, two C-infinity stationary isotropic Gaussian fields have everywhere positive Schwartz spectral densities and Schwartz covariances agreeing exactly in a neighborhood of zero, yet different expected visible fractions. In particular their infinite one-point jets agree jointly. The construction cancels the local covariance difference by a compact cutoff; the original matching height and gradient moments give fourth-order vanishing, so the two nonnegative spectral corrections have C^1 sup norm tending to zero in probability. A smooth Schwartz majorant ensures positive regular spectra. This is stronger than finite-jet matching in the smooth class, but not an analytic-field claim. Agent 98 independent mathematical review ACCEPT (see below); external priority pending.

## Optimal finite scale support

[Agent 98's sharp scale-support theorem and independent companion reviews](im-results/optimal-scale-jets-agent98.md) prove that exactly m+2 distinct positive squared-exponential scales in the combined support suffice for the finite-m-jet visibility separation, and fewer cannot work. Alternating barycentric weights annihilate moments 0 through m exactly, while m-1 new high-frequency weights are O(R^-4) and the original three weights converge to their robust separating values. Minimality follows from the Vandermonde matrix. [Exact rational checker](sims/check_optimal_scale_jets98.py) passed locally on 60 combinations of m and R. Independent review of this new companion remains pending; no additional original-problem count.

## Exact harmonic period law and sharp limits

[Agent 15's exact period law and independent review](im-results/independent-review-and-period-law-agent15.md): for any interval of length L and any positive slope variance sigma^2, frequencies k=2pi*m/L satisfy E Q_k=Q_infty(sigma)+C(sigma)/m, C(sigma)>0. One-period witness reduction gives a uniform 2/floor(kL/(2pi)) high-frequency error; the exact infinite-visible arc is determined by the unique equal-height crossing after a local maximum. Sharp limits: 1-Q_infty ~ (3 sqrt(pi)/I_1) sigma exp(-1/(2sigma^2)) as sigma->0, and Q_infty ~ pi^(3/2)/(2sqrt(2) sigma) as sigma->infty. [Lean scalar and conditional logic certificate](sims/Visibility15.lean), 12 local kernel checks, [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49551445597) queued. This companion is author-level, independent review/priority pending; no additional original count.
