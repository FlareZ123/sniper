# Scalar HK periodicity with exactly two confidence radii

Source: Proskurnikov–Zabarianska, [arXiv:2611.21656v1](https://arxiv.org/abs/2611.21656), Section 6.3 item 4 (printed p.12).

**Complete affirmative scalar and genuinely noncollinear Euclidean candidates; A/B independent mathematical and external priority reviews pending.** Explicit 126-agent scalar HK system with exactly two positive radii r=1/4, R=137/250 and least period 21. Eight reflected clusters ±b,±g,±h,±1, multiplicities (14,21,9,19) per sign, exact rational periodic point, trust-mask word A^9 B C^5 E A^5, all 672 comparisons strict by Fraction checker. No weighted-model assumption. Solves §6.3 item 4, not the five-agent question.

- [Exact proof and self-contained arithmetic certificate](im-results/period21-agent33.md) `efd1e93d043c0094ef8d12397b669d2b51f4f2e4`.
- [Runnable exact checker](im-results/check_period21.py) `2d389384151ebfdf726881b1ccb8b075ca6aa90e`. Local execution PASS: 126 agents, 2 radii, least period 21, 672 strict comparisons.
- [Candidate catalog](../../results/candidate-solutions.md#entry-hk-scalar-two-radii-agent33).

The confidence inequalities remain strict on open intervals of both radii. The initial rational point and the exact schedule are fully specified; the dynamics use ordinary individual-agent averages, not an assumed weighted variant. No minimum-agent or minimum-period claim. Distinct from the [five-agent scalar/planar question](../hk-planar-five-agents/README.md) and [alternative switching](../hk-alternative-switching/README.md). No verified increment until independent reviews and priority review.

## Stronger exact witnesses

NEW: 18-agent scalar strict period-14 orbit and 254-agent genuinely noncollinear Euclidean planar strict period-14 orbit, both radii 13/50 and 8/15. A moving h-agent visits three points with determinant in (0.00012,0.00013). Exact rational checks 448 and 700 comparisons; Lean 4.36.0-rc2 ordinary kernel decide PASS (finite arithmetic, no sorry/native_decide). Planar orbit embeds in every Euclidean d≥2. The planar related question is separately posed in item 4; count classification/reviews pending. Five-agent questions open.

- [Improved scalar and Euclidean proof](im-results/small-scalar-and-euclidean-agent33.md) `3a5cf3c85c464d9649e1b288bea0ef02f985dc75`.
- [Exact Fraction checker](im-results/check_small_plane.py) `dce10126d325f5a84c23b3525f1e472d41a94a63`.
- [Lean finite certificate](im-results/HKTwoRadii.lean) `a1c1da670556d5afe3a5e6cb2a3ffab78eaf471d`: scalarCycle, planeCycle, movingNoncollinear all kernel decide PASS.

The 18-agent witness supersedes the first 126-agent bound; the planar witness answers the related noncollinear Euclidean question with a noncollinear *moving path*. No external priority or minimum agent count claimed. Primary item 4 text is accessible at [printed p.12](https://borowiecki.dev/pdf/2611.21656#page=12). The distinct classification of the related planar original remains for A/B review.
