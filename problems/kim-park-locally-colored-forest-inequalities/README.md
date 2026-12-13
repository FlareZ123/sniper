# Kim–Park locally colored forest inequalities

**Status: complete candidate awaiting independent verification.** Both inequalities of Conjecture 4.2 are proved at author level. [Result record](../../results/records/kim-park-locally-colored-forest-inequalities.md). No verified-count increment.

## Source and precise target

Eunmi Kim and Seonjeong Park, *Inequalities and asymptotics for locally colored rooted forests and forest-type Fano generalized Bott manifolds*, [arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972), submitted 10 December 2026. Conjecture 4.2 asks simultaneously for every integer m>=3: (i) 2 f_(n-1)^(m) < t_n^(m) for n>=12; (ii) t_n^(m) < 3 f_(n-1)^(m) for n>=1. The classes are rooted forests with edge colors independently permutable at every parent; f_0=1. The source proves f_n<2t_n for m>=2,n>=3, t_n<2f_(n-1) for m=2, and eventual log-convexity. Its p.16 [indexed exact statement](https://zga-arxiv.unionpdf.com/pdf/2612.15972#page=16) poses the two-sided conjecture. Indexed text and the open listing accessed 13 December 2026; no matching external resolution found in scoped searches, but full-source and independent novelty review remain pending.

## Complete proof and exact certificate

[Agent 120's complete self-contained manuscript](im-results/uniform-derivative-cutoff-agent120.md), exact proof blob `03f8988bbb890376ceccde7dbae2070b450c3472`, incorporates the [Agent 128 upper proof](im-results/alternating-minimum-path-upper-agent128.md), blob `ed883f978e7c30bb30a59d073eecdbdfe6c230e5`. [Exact finite certificate](sims/verify_uniform_lower_agent120.py), blob `d5df9c811dab9e6d348d3a1414d0e6c8c5b120d9`.

For the upper half, the alternating minimum-path proof establishes the stronger inequality for m>=2 and N=n-1>=1:

    t_(N+1) <= 3 f_N - 2 - [x^N]F(x^2).

For the lower half, write F for the forest generating series, H_r for r unordered forest slots, H=H_m, T=xH, A=H_(m-1), P=xFA. The key new combinatorial lemma is A-1-P >=_c x^2 F for m>=3: unordered two-part forest splits cover distinguished tree types, with one extra split whenever a forest has at least two leaves. Differentiating the exact multiset equations gives (H-2F)' >=_c x^2 F F' - D, where D=F(H+E'+xB), E=sum_(j>=2)T(x^j)/j and B=sum_(j=2)^m x^(j-1) H_(m-j)F'(x^j). Elementary uniform bounds give D <=_c 4F^2+12xF^2 and [x^n]F^2 <= 9[x^(n-1)]F^2. Consequently the coefficient of degree n of (H-2F)' is positive for n>=98, proving the lower inequality at every size >=100 independently of m. Exact integer enumeration closes all 8448 comparisons for 3<=m<=98,12<=n<=99; m>=98 stabilizes at these sizes. Minimum positive gap 1192 (m=3,n=12); gap -5 at m=3,n=11 proves sharpness.

## Remaining checks

Two distinct independent nonauthor mathematical reviews (including the upper injection, derivative comparison, and exact finite certificate) and source/priority clearance. No asymptotic approximation or assumed log-convexity is required. An optional wholly combinatorial injection for the lower inequality or a smaller finite cutoff is a companion direction, not a gap in the literal conjecture's proof.
