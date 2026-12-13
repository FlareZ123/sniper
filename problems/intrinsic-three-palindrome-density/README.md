# Intrinsic three-digit palindromes: natural density one

**Source:** [MO 519586](https://mathoverflow.net/questions/519586/does-almost-every-positive-integer-have-a-3-digit-palindromic-representation-in), asking whether the positive integers with a three-digit palindromic representation in some base b>=2 have natural density 1. The critical case was already identified by Di Scala and Sombra, *Intrinsic palindromes* (2004), [arXiv:math/0105022](https://arxiv.org/abs/math/0105022), p.3.

**Current status: complete candidate awaiting independent verification.** A120's [self-contained Fourier-clustering proof](im-results/fourier-density-agent120.md) (blob `056e6b09756b86139cf8b2c1121d81718e2f5977`) proves O(Y/sqrt(log Y)) exceptions up to Y, and at least c log n qualifying bases for all other n. It uses an exact digit-to-phase-window identity, an explicit trigonometric minorant with positive mean, and a second-moment estimate on dyadic blocks separating small gcd frequencies from large gcd rational clusters. No computational assumption.

**Verification:** two distinct nonauthor reviewers should reconstruct Sections 1–6, particularly the high-gcd cluster spacing, bin comparison and cross-block summation. Source statement confirmed by exact original wording and the 2001 preprint; scoped searches found no prior proof (OEIS A060873 claims almost-all empirically). Final literature/priority clearance remains pending. Lean checks completed: see below. No claim of full formalization.

[Candidate result record](../../results/records/intrinsic-three-palindrome-density.md).

## Stronger normal order and formal arithmetic

[Normal order companion](im-results/normal-order-agent120.md), exact blob `940d7ebd2c782747ab38a83bd7596745b8d08728`, proves for every fixed epsilon>0 that the count P(n) of three-digit palindromic bases differs from (log n)/6 by more than epsilon log n on only O_epsilon(Y/sqrt(log Y)) integers up to Y. This uses Selberg/Vaaler approximants and the generalized Fourier cluster estimate, with the two edge base ranges controlled by their first moment. It does not create another original solution count or change the self-contained original proof.

[Lean 4.36.0-rc2 exact literal semantics and arithmetic](sims/Palindrome120.lean.gz), compressed blob `e8fb653a3fdfa8e123b7d03a22bd349fd3c81fe1`, decoded source blob `7bfe61db1ef8e6a26f013b883031fb01ece8ee99`: 11 kernel-checked declarations, standard axioms only. Includes the original all-integer digit predicate iff the exact modular phase window (all endpoints), inverse-square spacing, determinant spacing and triangular sums. Analytic Fourier and limiting steps remain prose. Independent reviews pending unless separately recorded above.

## Improved quantitative bound

[Adaptive pair-cutoff and capped cluster proof](im-results/sharp-order-variance-agent120.md), exact blob `4b3c9be49238011c274bb9806c74c41d45a52684`, proves the sharper generalized Fourier second moment O(X log X), including all bases up to sqrt X. Consequently the original exceptional count improves to O(Y/log Y) with the elementary minorant, and for each fixed epsilon>0 the normal-order deviation count is O_epsilon(Y/log Y). The original complete proof pin remains unchanged for independent review. This author-level strengthening also needs independent review.

**Related prior-known question (not counted):** The old paper's bounded-multiplicity speculation for k>=4 is already refuted by 207702=(625526)_8=(207702)_10 (Goins 2009, *Palindromes in different bases: a conjecture of J. Ernest Wilkins*) and 267140=(6D4D6)_14=(54245)_15=(29E92)_18 (OEIS A171704/A171741, 2009). Our quick enumeration reproduced these witnesses, not new original solutions. The paper's separate fixed-k unbounded multiplicity question has a simple binomial construction implied by the September 2026 OEIS A171704 example: if d|L and max binomial(k-1,i)*d^k<L-d, then L^(k-1) has palindrome digits d^(k-1)*binomial(k-1,i) in base L/d-1. Thus choose L a sufficiently large multiple of all d=1,...,m. No novelty or verified increment claimed for that prior-implied construction.
