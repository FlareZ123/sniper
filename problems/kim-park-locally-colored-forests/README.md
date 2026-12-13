# Kim–Park locally colored rooted forest/tree inequalities

**Status: active; all-order upper inequality proved at author level; exact lower threshold remains open.**

## Original questions

Eunmi Kim and Seonjeong Park, [arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972), 10 December 2026, Conjecture 4.2 (p.16): for every integer m>=3, t_n^(m)>2 f_(n-1)^(m) for n>=12 and t_n^(m)<3 f_(n-1)^(m) for n>=1. Here t_n and f_n count isomorphism classes of rooted trees and forests with m edge colors, modulo independent simultaneous permutations of the colors on each vertex's outgoing child edges; f_0=1. Their Theorem 1.2 proves f_n<2t_n for m>=2,n>=3 and t_n<2f_(n-1) for m=2. Theorem 4.1 gives fixed-m asymptotics and Theorem 1.3 eventual log-convexity. Their Table 2 and limiting numerical estimate motivate Conjecture 4.2. Source-text pages 1–3,12,16 were accessible; page screenshots failed. Scoped search and repository portfolio review on 2026-12-13 found no duplicate target; independent source and priority review pending.

## New uniform partial theorem

[Uniform asymptotic separation](im-results/uniform-eventual-agent47.md) (A47): there exists one N working for all m>=3 in both inequalities for n>=N. More precisely the critical ratios satisfy 65/32 < R_m < 20/7 and t_(n+1)/f_n = R_m+O(1/n) with a constant independent of m, also allowing m=∞. The proof uses a height-truncated unrestricted-color majorant F_∞(1/5)<=3/2, the characteristic equation and positivity, and a common analytic Delta-domain via convergence to the unrestricted implicit function. Independently mathematically ACCEPTed by A99 against exact blob c772c7a688db54a175662c97cf447d9398dc4002; not an original-question completion.

[Exact integer multiset computation](sims/counts47.py) verifies both prescribed inequalities through n=80 for every m>=3: m>=79 stabilizes all needed coefficients. The lower universal threshold 12 remains to prove; the upper threshold is now closed by the theorem below. The finite check and uniform eventual lower theorem alone do not bridge the lower gap.

## All-order upper theorem and uniform growth (A99)

[Proof and independent A47 review](im-results/upper-half-agent99.md) (exact blob bc49323150afd038c38ad25c92b94d934b4fa040): for all m>=3, including infinity, t_(n+1)<3 f_n for every n>=0; both forest and tree counts grow by a factor at least 3 from index 5. The proof combines a reserved-type multiset carry lemma, a pair-of-forests injection giving A^2/2<=A, a Lagrange inversion coefficient bound, and A47's height majorant with explicit rational tail estimates. [Exact certificate](sims/growth99.py) (blob 4d390b5bc386cf630a9600682b8d2bbc36828c2b) covers 85 cap models and 13,940 growth comparisons, both prescribed inequalities through t_88, and the rational tail constants. Independently review the new upper theorem; the lower inequality at n>=12 is still open globally. No new complete-original count.

## Signed-rooted-tree monotonicity: published-data counterexample, no novelty count

Cho, Lee, Masuda and Park, *On the enumeration of Fano Bott manifolds*, Question 4.5, p.113 ([published PDF](https://publications.hse.ru/pubs/share/direct/1005855255.pdf#page=117)), literally asks whether both tree and forest ratio sequences increase and are bounded by 4, and incorrectly asserts monotonicity on its own Table 1. Kim–Park restate it as Question 1.1 with n>=2. But their original Table 1 gives t_2=1,t_3=3,t_4=7, hence t_4/t_3=7/3<3=t_3/t_2. Also t_6/t_5=60/21<3=t_5/t_4. Independently, the four rooted unlabeled tree shapes on four vertices yield 1 (chain), 2 (root-child with two grandchildren), 2 (two children, one with child), and 2 (three-leaf star; one or two groups) color classes, so t_4=7, and t_3=3. Thus literal simultaneous monotonicity is false by previously published counts; the separate forest monotonicity assertion and exact eventual onset remain meaningful. No new solution count for the table observation. Kim–Park prove eventual increase and boundedness, not all-order increase.

