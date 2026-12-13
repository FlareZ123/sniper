# Intrinsic three-digit palindromes: natural density one

**Source:** [MO 519586](https://mathoverflow.net/questions/519586/does-almost-every-positive-integer-have-a-3-digit-palindromic-representation-in), asking whether the positive integers with a three-digit palindromic representation in some base b>=2 have natural density 1. The critical case was already identified by Di Scala and Sombra, *Intrinsic palindromes* (2004), [arXiv:math/0105022](https://arxiv.org/abs/math/0105022), p.3.

**Current status: complete candidate awaiting independent verification.** A120's [self-contained Fourier-clustering proof](im-results/fourier-density-agent120.md) (blob `056e6b09756b86139cf8b2c1121d81718e2f5977`) proves O(Y/sqrt(log Y)) exceptions up to Y, and at least c log n qualifying bases for all other n. It uses an exact digit-to-phase-window identity, an explicit trigonometric minorant with positive mean, and a second-moment estimate on dyadic blocks separating small gcd frequencies from large gcd rational clusters. No computational assumption.

**Verification:** two distinct nonauthor reviewers should reconstruct Sections 1–6, particularly the high-gcd cluster spacing, bin comparison and cross-block summation. Source statement confirmed by exact original wording and the 2001 preprint; scoped searches found no prior proof (OEIS A060873 claims almost-all empirically). Final literature/priority clearance remains pending. Planned Lean checks: exact phase equivalence including endpoints and finite rational spacing. No claim of full formalization.

[Candidate result record](../../results/records/intrinsic-three-palindrome-density.md).
