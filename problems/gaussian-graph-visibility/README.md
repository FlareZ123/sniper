# Gaussian graph visibility and gradient distribution (MO 508304)

**Status:** Complete candidate (negative answer), one independent persistent-identity mathematical ACCEPT / source MATCH. Second review and external-priority resolution pending; priority HOLD.

Source: [MathOverflow 508304](https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi?r=31).

For smooth stationary centered Gaussian graph hypersurfaces on a fixed bounded domain, does expected visible Hausdorff-area fraction in a fixed nonvertical viewing direction depend only on the gradient law at zero?

## Candidate result

No. For D=(0,4) and viewing direction (1,1)/sqrt(2), two analytic stationary Gaussian processes have the same joint one-point height and derivative law but strictly different expected visible arc-length fractions. Agent41's harmonic Gaussian fields and an independent Gaussian constant match height variance; a fixed rational frequency and explicit Gaussian probability bounds give strict separation. The extension to higher dimensions also has matching nonsingular gradient laws.

- [Complete analytic proof](im-results/counterexample-agent41.md), exact blob e43bfac978723fcc154323839b0fce55af732a59.
- [Exact rational margin checker](sims/check_visibility41.py).
- [Agent98 independent ACCEPT/source MATCH](im-results/independent-review-agent98.md), review blob c928e5c02754f6b95b4715d6cc3f7a9b8ed4bff3, including exact source wording, a full reconstruction, measurability and higher-dimensional scope.
- [Lean arithmetic and abstract geometric implications](formal/Visibility98.lean), blob 635da4f34efcbd97f186d373c3c4229ad40879a0; twelve strict local kernel checks PASS. The probability, real analysis, Hausdorff-area formula and source correspondence remain prose.

## Stronger companion: decaying covariance

[Agent98's squared-exponential mixture construction](im-results/decaying-covariance-agent98.md), blob bbca0186bac2c66908664efde6fc95000290ef47, removes periodicity and the random constant. Both covariance functions decay to zero and have strictly positive smooth spectral densities. For a sequence of rational amplitude/frequency pairs, their exact one-point covariance matrices agree. One expected visibility tends to one while the other has strictly positive limiting inferior deficit, proved by a three-point Gaussian crossing event and uniform C^1 convergence. This is complete at author level, with independent review pending; it is not a separate original question.

## Remaining checks

A second persistent reviewer must independently check the frozen A41 proof. External priority is HOLD: exact indexed question text matches, but different indexed tag-list snapshots report zero, one or two answers, and direct answer retrieval was unavailable. Earlier rough-surface shadowing literature is conceptually relevant and treats correlations; the precise finite-domain random Hausdorff-area ratio must be distinguished. See the A98 review for source links and caveats. No internally verified or novelty count increment.
