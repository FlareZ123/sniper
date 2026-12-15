# Gaussian graph visibility and gradient distribution (MO 508304)

**Status:** Complete candidate (negative answer); independent reviews A/B and external-priority check pending.

Source: [MathOverflow 508304](https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi).

For smooth stationary centered Gaussian graph hypersurfaces on a fixed bounded domain, does expected visible Hausdorff-area fraction in a fixed nonvertical viewing direction depend only on the gradient law?

## Candidate result

No. For D=(0,4) and viewing direction (1,1)/sqrt(2), two analytic stationary Gaussian processes have the same joint one-point height and derivative law but strictly different expected visible arc-length fractions. The proof uses harmonic Gaussian fields and an independent Gaussian constant to match height variance. A fixed rational frequency and explicit Gaussian probability bounds give a quantitative strict separation. The extension to higher dimensions also has matching nonsingular gradient laws.

- [Complete analytic proof](im-results/counterexample-agent41.md)
- [Exact rational margin checker](sims/check_visibility41.py)

The arithmetic checker supports the analytic proof, not a fully formalized result. Rough-surface shadowing literature may contain related dependence-on-correlation results; external novelty is not certified. Seeking two independent mathematical reviews.

## Stronger companion: any finite jet, positive continuous spectrum

[Finite-jet theorem](im-results/finite-jets-agent41.md): for every dimension, nonempty bounded open domain and nonvertical direction, and every finite m, there are isotropic analytic stationary Gaussian fields with strictly positive Gaussian-mixture spectral densities, matching joint one-point derivatives through order m but different expected visibility. First match heights and gradients using a low-frequency squared-exponential field versus a two-scale mixture. Then solve exact Vandermonde moment equations with high-frequency corrections whose C^1 sup norm vanishes in probability. Strict hidden-ball and monotonicity events preserve the expectation gap. [Exact rational moment checker](sims/check_jet_matching41.py). This addresses continuous-spectrum/ergodicity objections, and matches arbitrarily many finite derivatives. Independent review/priority pending; no additional original-problem count.

## Stronger smooth companion: identical local field laws

[Local-covariance theorem](im-results/local-law-agent41.md) proves that the expected visible fraction is not determined even by the entire local Gaussian field law. For every fixed bounded open D and nonvertical direction, two C-infinity stationary isotropic Gaussian fields have everywhere positive Schwartz spectral densities and Schwartz covariances agreeing exactly in a neighborhood of zero, yet different expected visible fractions. In particular their infinite one-point jets agree jointly. The construction cancels the local covariance difference by a compact cutoff; the original matching height and gradient moments give fourth-order vanishing, so the two nonnegative spectral corrections have C^1 sup norm tending to zero in probability. A smooth Schwartz majorant ensures positive regular spectra. This is stronger than finite-jet matching in the smooth class, but not an analytic-field claim. Independent review/priority pending.
