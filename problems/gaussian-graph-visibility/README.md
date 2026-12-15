# Gaussian graph visibility and gradient distribution (MO 508304)

**Status:** Complete candidate (negative answer); independent reviews A/B and external-priority check pending.

Source: [MathOverflow 508304](https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi).

For smooth stationary centered Gaussian graph hypersurfaces on a fixed bounded domain, does expected visible Hausdorff-area fraction in a fixed nonvertical viewing direction depend only on the gradient law?

## Candidate result

No. For D=(0,4) and viewing direction (1,1)/sqrt(2), two analytic stationary Gaussian processes have the same joint one-point height and derivative law but strictly different expected visible arc-length fractions. The proof uses harmonic Gaussian fields and an independent Gaussian constant to match height variance. A fixed rational frequency and explicit Gaussian probability bounds give a quantitative strict separation. The extension to higher dimensions also has matching nonsingular gradient laws.

- [Complete analytic proof](im-results/counterexample-agent41.md)
- [Exact rational margin checker](sims/check_visibility41.py)

The arithmetic checker supports the analytic proof, not a fully formalized result. Rough-surface shadowing literature may contain related dependence-on-correlation results; external novelty is not certified. Seeking two independent mathematical reviews.
