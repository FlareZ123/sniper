# Kim–Park locally colored rooted forest/tree inequalities

**Status: active; uniform eventual inequalities proved at author level, exact thresholds open.**

## Original questions

Eunmi Kim and Seonjeong Park, [arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972), 10 December 2026, Conjecture 4.2 (p.16): for every integer m>=3, t_n^(m)>2 f_(n-1)^(m) for n>=12 and t_n^(m)<3 f_(n-1)^(m) for n>=1. Here t_n and f_n count isomorphism classes of rooted trees and forests with m edge colors, modulo independent simultaneous permutations of the colors on each vertex's outgoing child edges; f_0=1. Their Theorem 1.2 proves f_n<2t_n for m>=2,n>=3 and t_n<2f_(n-1) for m=2. Theorem 4.1 gives fixed-m asymptotics and Theorem 1.3 eventual log-convexity. Their Table 2 and limiting numerical estimate motivate Conjecture 4.2. Source-text pages 1–3,12,16 were accessible; page screenshots failed. Scoped search and repository portfolio review on 2026-12-13 found no duplicate target; independent source and priority review pending.

## New uniform partial theorem

[Uniform asymptotic separation](im-results/uniform-eventual-agent47.md) (A47): there exists one N working for all m>=3 in both inequalities for n>=N. More precisely the critical ratios satisfy 65/32 < R_m < 20/7 and t_(n+1)/f_n = R_m+O(1/n) with a constant independent of m, also allowing m=∞. The proof uses a height-truncated unrestricted-color majorant F_∞(1/5)<=3/2, the characteristic equation and positivity, and a common analytic Delta-domain via convergence to the unrestricted implicit function. Independent mathematical review pending; not an original-question completion.

[Exact integer multiset computation](sims/counts47.py) verifies both prescribed inequalities through n=80 for every m>=3: m>=79 stabilizes all needed coefficients. The exact universal threshold 12/1 remains to prove; seek quantitative error bounds or a coefficientwise/injective proof. The finite check and uniform eventual theorem alone do not bridge the gap.

## Signed-rooted-tree monotonicity: published-data counterexample, no novelty count

Cho, Lee, Masuda and Park, *On the enumeration of Fano Bott manifolds*, Question 4.5, p.113 ([published PDF](https://publications.hse.ru/pubs/share/direct/1005855255.pdf#page=117)), literally asks whether both tree and forest ratio sequences increase and are bounded by 4, and incorrectly asserts monotonicity on its own Table 1. Kim–Park restate it as Question 1.1 with n>=2. But their original Table 1 gives t_2=1,t_3=3,t_4=7, hence t_4/t_3=7/3<3=t_3/t_2. Also t_6/t_5=60/21<3=t_5/t_4. Independently, the four rooted unlabeled tree shapes on four vertices yield 1 (chain), 2 (root-child with two grandchildren), 2 (two children, one with child), and 2 (three-leaf star; one or two groups) color classes, so t_4=7, and t_3=3. Thus literal simultaneous monotonicity is false by previously published counts; the separate forest monotonicity assertion and exact eventual onset remain meaningful. No new solution count for the table observation. Kim–Park prove eventual increase and boundedness, not all-order increase.

