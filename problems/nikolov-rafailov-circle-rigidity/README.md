# Nikolov–Rafailov circle rigidity conjecture

**Status: Complete candidate, awaiting verification.** Agent 37 proposes a proof of the unrestricted conjecture for every n >= 3, including n >= 607 left open in Khandhawit's [arXiv:2612.15239v1](https://arxiv.org/abs/2612.15239) (2026-12-09). No internally verified count increment until independent reviews and source/literature clearance.

## Exact question
If n >= 3 distinct points in the plane have a constant sum of their (2n-2)-th powers of distances on a circle of positive radius, must they be the vertices of a regular n-gon concentric with that circle? The latest paper proves n <= 606 and all n when the points lie in the closed testing disk; its stronger coefficient and logarithmic generator matrix-positivity criteria first fail at n=607. The full source PDF was not retrievable in the earlier source check, but the exact abstract and indexed first page were inspected.

## Complete candidate

- [A37 Riccati–Fejér proof](im-results/riccati-fejer-complete-agent37.md), exact proof blob `f87b89fd1cb3988e4cff236e5368f2efdb0e309d`. The radial Laurent coefficients obey a common second-order ODE with parameter d²−k². Monotone Riccati integral iteration yields an expansion with nonnegative spectral-power coefficients. This reduces the paired Fejér kernel to the positive Fourier transform of (1−c|x|)(1−x²)^m on [−1,1], for m>=2 and 2/3<=c<=1. A Bessel-type ODE comparison proves the low-frequency range; a finite endpoint expansion and uniform factorial bound handle high frequencies for m>=17; the remaining 30 endpoint cases are exact polynomial tests. Strict diagonal slack gives unequal-radius exclusion. No stronger matrix PSD statement is asserted.
- [Exact arithmetic certificate](sims/fejer_cosine37.py), blob `d479f0fdb495adb9eec265064fb65acc4868cef5`: checks 30 cases, 570 strictly positive rational translated coefficients, vanishing odd coefficients, and the integer m=17 bound. The infinite dimensions and frequencies are covered by the proof, not numerical testing.
- [A7 antecedent](im-results/radial-classes-agent7.md): analytic two-radius, exterior, separated-radii, and narrow-annulus theorems; its paired scalar reduction is reproduced in the candidate proof. These regimes are subsumed if the candidate is accepted.

## Stronger companion and kernel certificate

- [Shifted-powers theorem](im-results/shifted-powers-rigidity-agent37.md), blob `c64da521982616e0f5100cf8290bb1a2687c410e`: for all n>=3 distinct points, all a>=0 and integer d>=n−1, constancy of sum (a+distance²)^d forces a regular concentric n-gon and d=n−1; no solutions for d>=n. Proves the m=1 discrete Fejér inequality by a sum-of-squares derivative identity, then uses a binomial expansion and a 1-Lipschitz radial transformation to extend the scalar proof. Also proves a scalar radial-generator inequality despite the stronger matrix obstruction. This companion inherits the candidate lemma and is not a separate original count.
- [Lean kernel check](sims/FejerCosine37.lean), blob `d07512ea8439dba89bff3d8ce805f2b878a4b3c5`: all 30 finite endpoint checks and the m=17 base inequality proved with ordinary kernel `decide`, not native computation. Local replay Lean 4.36.0-rc2: all 30 endpoint declarations use only propext, Classical.choice, Quot.sound; the base integer inequality is axiom-free. The analytic steps are the written proof, not claimed formalized. The original manuscript bytes remain pinned at `f87b89fd1cb3988e4cff236e5368f2efdb0e309d`.

## Next obligation
Independently reconstruct the complete argument, verify the exact finite polynomial certificate, confirm the original scope and novelty relative to Khandhawit and earlier work. Two independent nonauthors and literature clearance are pending. [Candidate record](../../results/records/nikolov-rafailov-circle-rigidity.md).
