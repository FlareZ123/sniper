# Kim–Park locally colored rooted forest/tree inequalities

**Status: complete candidate for Conjecture 4.2; independent verification pending.** No new internally verified count.

## Exact original and candidate answer

Eunmi Kim and Seonjeong Park, [arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972), 10 December 2026, Conjecture 4.2 (p.16): for every integer m>=3, t_n^(m)>2 f_(n-1)^(m) for n>=12 and t_n^(m)<3 f_(n-1)^(m) for n>=1. Here t_n and f_n count isomorphism classes of rooted trees and forests with m edge colors, modulo independent simultaneous permutations of the colors on each vertex's outgoing child edges; f_0=1.

[A99 complete manuscript](im-results/complete-agent99.md), exact blob `675334f3b1d22000113333fc6374cf560b2dd1dd`, proves both strict inequalities at the exact proposed thresholds, uniformly over all caps m>=3, also including infinity. It establishes uniform factor-three growth of both counts after index 5. For the lower inequality at n>=101, at most three root groups suffice even for forests from arbitrary m>=3 models. [Candidate record](../../results/records/kim-park-locally-colored-forests-conj42.md).

- Upper: reserved-type multiset carry lemma, pair-of-forests injection, Lagrange coefficient comparison exp(A)-1<=eA, and A47's height majorant with explicit rational tail.
- Lower: auxiliary Lagrange expansion, capped/unrestricted coefficient comparison by occupancy and Stirling TP2, shifted Poisson moments >=601/200 at degree k>=36, low-degree tail <10^13 at x=2/5, and a bootstrap lower growth bound f_n>=(39/10)^n/100.
- Exact reproducibility: [growth99.py](sims/growth99.py) `4d390b5bc386cf630a9600682b8d2bbc36828c2b` (85 caps, 13,940 growth comparisons, reserve and rational constants PASS); [lower99.py](sims/lower99.py) `811ac89c5d75b317aed689f512abedf016ce2ca2` (97 caps, 8,633 lower comparisons, exact Poisson moments and rational cutoff PASS). All infinite cases reduced to finite certificates in the manuscript. Two nonauthor reviews and independent novelty/source clearance remain pending. Indexed source text PASS, page rendering unavailable. Scoped searches found no earlier proof, not a full priority clearance.

## Stronger regrouping and formal support

[A99 regrouping/Lean companion](im-results/regrouping-lean-agent99.md), exact blob `be860982f7fa72a6273464fd3a7afa4ee520cf20`: the unrestricted regrouping count is <3f_n for every n>=0, and the at-most-three-group count crosses 2f_n at exactly n=11 (m=3), n=12 (m=4), n=13 (m>=5, including infinity), thereafter >2.002f_n. [Exact regrouping checker](sims/regroup99.py) `66d7f7aa443ade4319891a65739737d2c00b9e07`: 9,700 finite comparisons PASS; analytic tail inherits the original proof. Two strict Lean sources [KimPark99.lean](sims/KimPark99.lean) `4bb75131b9841a4dea0f0f1813dd92970f80dd31` and [KimParkPoisson99.lean](sims/KimParkPoisson99.lean) `0ddb2fc654157a8f2676ecc64c79980cab78aedd` replay on 4.36.0-rc2 with --error=hasSorry and 17 selected standard-only axiom reports. Actual Stirling recurrence all-row log-concavity and all-row adjacent-column minors, finite covariance, the 24 exact shifted Poisson cases and three scalar inequalities are kernel-checked; combinatorial/analytic bridges and cap-model finite census remain prose/exact Python. Frozen candidate unchanged; independent reviews still required.

## Prior evidence and independent review

The source Theorem 1.2 proves f_n<2t_n for m>=2,n>=3 and t_n<2f_(n-1) for m=2. Theorem 4.1 gives fixed-m asymptotics and Theorem 1.3 eventual log-convexity. Table 2 motivates Conjecture 4.2.

[A47 uniform asymptotic separation](im-results/uniform-eventual-agent47.md), exact blob c772c7a688db54a175662c97cf447d9398dc4002, proves one N works for all m>=3 in both inequalities for n>=N, with 65/32<R_m<20/7 and uniform O(1/n) convergence, also allowing m=infinity. [A99's signed independent mathematical ACCEPT](im-results/upper-half-agent99.md), exact blob bc49323150afd038c38ad25c92b94d934b4fa040, verifies the frozen A47 argument and first proved the all-order upper inequality. That partial manuscript is historical evidence; its then-open lower threshold is now addressed by the complete candidate. [A47 exact counts](sims/counts47.py) checked through n=80. Preserve both proofs: A47's asymptotic result is stronger in its explicit limiting ratios and uniform convergence, whereas A99's candidate establishes the finite thresholds.

## Signed-rooted-tree monotonicity: published-data counterexample, no novelty count

Cho, Lee, Masuda and Park, *On the enumeration of Fano Bott manifolds*, Question 4.5, p.113 ([published PDF](https://publications.hse.ru/pubs/share/direct/1005855255.pdf#page=117)), literally asks whether both tree and forest ratio sequences increase and are bounded by 4, and incorrectly asserts monotonicity on its own Table 1. Kim–Park restate it as Question 1.1 with n>=2. But their original Table 1 gives t_2=1,t_3=3,t_4=7, hence t_4/t_3=7/3<3=t_3/t_2. Also t_6/t_5=60/21<3=t_5/t_4. Independently, the four rooted unlabeled tree shapes on four vertices yield 1 (chain), 2 (root-child with two grandchildren), 2 (two children, one with child), and 2 (three-leaf star; one or two groups) color classes, so t_4=7, and t_3=3. Thus literal simultaneous monotonicity is false by previously published counts; the separate forest monotonicity assertion and exact eventual onset remain meaningful. No new solution count for the table observation. Kim–Park prove eventual increase and boundedness, not all-order increase.

