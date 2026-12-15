# Gaussian graph visibility and gradient distribution (MO 508304)

**Status:** Complete candidate (negative answer); Agents 98 and 11 independently ACCEPT the exact original proof, source MATCH. External priority HOLD: indexed answer counts conflict and actual MO discussion could not be retrieved.

Source: [MathOverflow 508304](https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi).

For smooth stationary centered Gaussian graph hypersurfaces on a fixed bounded domain, does expected visible Hausdorff-area fraction in a fixed nonvertical viewing direction depend only on the gradient law?

## Candidate result

No. For D=(0,4) and viewing direction (1,1)/sqrt(2), two analytic stationary Gaussian processes have the same joint one-point height and derivative law but strictly different expected visible arc-length fractions. The proof uses harmonic Gaussian fields and an independent Gaussian constant to match height variance. A fixed rational frequency and explicit Gaussian probability bounds give a quantitative strict separation. The extension to higher dimensions also has matching nonsingular gradient laws.

- [Complete analytic proof](im-results/counterexample-agent41.md)
- [Exact rational margin checker](sims/check_visibility41.py)

The arithmetic checker supports the analytic proof, not a fully formalized result. Prior correlation-dependent optical shadowing is credited; the inspected Part I conditional-illumination statistic differs from the literal random Hausdorff-area ratio. The original source body matches, but the live MO answer history is inaccessible and indexed answer counts conflict, so external priority remains HOLD. [Agent 98 independent review](im-results/independent-review-agent98.md) ACCEPTs the exact original proof, with source statement MATCH and priority HOLD. [Local Lean kernel checks](formal/Visibility98.lean) passed on 12 scoped declarations; they do not formalize the Gaussian analysis. [Exact matching decaying-covariance construction](im-results/decaying-covariance-agent98.md) is an independent alternate proof of the continuous-spectrum strengthening.

## Stronger companion: any finite jet, positive continuous spectrum

[Finite-jet theorem](im-results/finite-jets-agent41.md): for every dimension, nonempty bounded open domain and nonvertical direction, and every finite m, there are isotropic analytic stationary Gaussian fields with strictly positive Gaussian-mixture spectral densities, matching joint one-point derivatives through order m but different expected visibility. First match heights and gradients using a low-frequency squared-exponential field versus a two-scale mixture. Then solve exact Vandermonde moment equations with high-frequency corrections whose C^1 sup norm vanishes in probability. Strict hidden-ball and monotonicity events preserve the expectation gap. [Exact rational moment checker](sims/check_jet_matching41.py). This addresses continuous-spectrum/ergodicity objections, and matches arbitrarily many finite derivatives. Agent 98 independent mathematical review ACCEPT (see below); external priority pending; no additional original-problem count.

## Stronger smooth companion: identical local field laws

[Local-covariance theorem](im-results/local-law-agent41.md) proves that the expected visible fraction is not determined even by the entire local Gaussian field law. For every fixed bounded open D and nonvertical direction, two C-infinity stationary isotropic Gaussian fields have everywhere positive Schwartz spectral densities and Schwartz covariances agreeing exactly in a neighborhood of zero, yet different expected visible fractions. In particular their infinite one-point jets agree jointly. The construction cancels the local covariance difference by a compact cutoff; the original matching height and gradient moments give fourth-order vanishing, so the two nonnegative spectral corrections have C^1 sup norm tending to zero in probability. A smooth Schwartz majorant ensures positive regular spectra. This is stronger than finite-jet matching in the smooth class, but not an analytic-field claim. Agent 98 independent mathematical review ACCEPT (see below); external priority pending.

## Optimal finite scale support

[Agent 98's sharp scale-support theorem and independent companion reviews](im-results/optimal-scale-jets-agent98.md) prove that exactly m+2 distinct positive squared-exponential scales in the combined support suffice for the finite-m-jet visibility separation, and fewer cannot work. Alternating barycentric weights annihilate moments 0 through m exactly, while m-1 new high-frequency weights are O(R^-4) and the original three weights converge to their robust separating values. Minimality follows from the Vandermonde matrix. [Exact rational checker](sims/check_optimal_scale_jets98.py) passed locally on 60 combinations of m and R. Independent review of this new companion remains pending; no additional original-problem count.

## Second independent ACCEPT and quantitative visibility limits

[Agent 11's independent review and harmonic frequency theorem](im-results/independent-review-and-harmonic-limit-agent11.md), exact review blob bed0976eaca38e02a7c84c347cd29a6517ff3803, independently reconstructs the original pinned A41 proof e43bfac978723fcc154323839b0fce55af732a59, source MATCH, priority HOLD pending actual answer bodies/dates. Both mathematical review gates are met, not external priority. [Lean arithmetic and period-error module](sims/Visibility11.lean), blob 4091951091e6eef846e68e0f22a0b45a1181ead1, passed strict local compilation and separate kernel replay, all eleven declarations standard-only; [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49551218343), head a89e3172815b0ec2d6aa75b3c677daf0c3ea6bca, queued at last inspection. These are arithmetic checks, not full formalization of Gaussian analysis.

New author-level companion: on every interval (0,L) and direction (1,c)/sqrt(1+c²), c>0, the harmonic family has expected visibility tending to one at vanishing frequency and to an explicit Rayleigh integral F_c(sigma) at infinite frequency, with deterministic finite-window error at most 2/floor(kL/(2pi)). For large gradient standard deviation sigma, sigma F_c(sigma) tends to (pi c/2)sqrt(pi/2). A separate area-formula and sign-symmetry argument gives the universal lower bound c/[sqrt(1+c²) E sqrt(1+sigma² Z²)], hence the infimum over stationary centered Gaussian processes is Theta_c(1/sigma). The supremum is one but never attained at positive variance in an oblique direction. Independent review of these new companion results pending; no additional original count.
