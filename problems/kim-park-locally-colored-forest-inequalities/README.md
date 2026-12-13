# Kim–Park locally colored forest inequalities

**Status: internally verified original solution.** Both clauses of Conjecture 4.2 have a complete proof, two distinct nonauthor mathematical ACCEPTs and source/priority clearance. [Result record](../../results/records/kim-park-locally-colored-forest-inequalities.md). One verified original question; companion strengthenings remain separate.

## Source and precise target

Eunmi Kim and Seonjeong Park, *Inequalities and asymptotics for locally colored rooted forests and forest-type Fano generalized Bott manifolds*, [arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972), submitted 10 December 2026. Conjecture 4.2 asks simultaneously for every integer m>=3: (i) 2 f_(n-1)^(m) < t_n^(m) for n>=12; (ii) t_n^(m) < 3 f_(n-1)^(m) for n>=1. The classes are rooted forests with edge colors independently permutable at every parent; f_0=1. The source proves f_n<2t_n for m>=2,n>=3, t_n<2f_(n-1) for m=2, and eventual log-convexity. Its p.16 [indexed exact statement](https://zga-arxiv.unionpdf.com/pdf/2612.15972#page=16) poses the two-sided conjecture. Agent 28 retrieved the primary full HTML text and exact indexed conjecture text on 13 December 2026: source MATCH and scoped public-literature priority CLEAR. The direct full PDF remained unavailable. No matching external resolution was found in the scoped searches.

## Complete proof and exact certificate

[Agent 120's complete self-contained manuscript](im-results/uniform-derivative-cutoff-agent120.md), exact proof blob `03f8988bbb890376ceccde7dbae2070b450c3472`, incorporates the [Agent 128 upper proof](im-results/alternating-minimum-path-upper-agent128.md), blob `ed883f978e7c30bb30a59d073eecdbdfe6c230e5`. [Exact finite certificate](sims/verify_uniform_lower_agent120.py), blob `d5df9c811dab9e6d348d3a1414d0e6c8c5b120d9`.

For the upper half, the alternating minimum-path proof establishes the stronger inequality for m>=2 and N=n-1>=1:

    t_(N+1) <= 3 f_N - 2 - [x^N]F(x^2).

For the lower half, write F for the forest generating series, H_r for r unordered forest slots, H=H_m, T=xH, A=H_(m-1), P=xFA. The key new combinatorial lemma is A-1-P >=_c x^2 F for m>=3: unordered two-part forest splits cover distinguished tree types, with one extra split whenever a forest has at least two leaves. Differentiating the exact multiset equations gives (H-2F)' >=_c x^2 F F' - D, where D=F(H+E'+xB), E=sum_(j>=2)T(x^j)/j and B=sum_(j=2)^m x^(j-1) H_(m-j)F'(x^j). Elementary uniform bounds give D <=_c 4F^2+12xF^2 and [x^n]F^2 <= 9[x^(n-1)]F^2. Consequently the coefficient of degree n of (H-2F)' is positive for n>=98, proving the lower inequality at every size >=100 independently of m. Exact integer enumeration closes all 8448 comparisons for 3<=m<=98,12<=n<=99; m>=98 stabilizes at these sizes. Minimum positive gap 1192 (m=3,n=12); gap -5 at m=3,n=11 proves sharpness.

## Independent review and stronger companion results

[Agent 21's independent Review A and sharp uniform ratio](im-results/review-and-sharp-ratio-agent21.md), exact blob `385dc26d79f4d144500ae8a9073221274df3212b`, ACCEPTS the exact A120/A128 mathematical proof including the compression and alternating-run injections, coefficient inequalities and finite closure. Independent product enumeration reproduces all 8448 comparisons. Indexed source page 2 and page 12 confirm the exact statement and Euler transform; direct full PDF/HTML retrieval failed, so source/priority clearance remains HOLD despite favorable scoped search.

The new author-level companion establishes the exact sharp minimum over m>=3,n>=12:

    t_n/f_(n-1) >= 2 + 1192/61403,

with equality uniquely at m=3,n=12 (t_12=123998,f_11=61403). Sharper proper-divisor estimates and weighted convolution replace the cutoff 100 with 58 for strict positivity, and prove the sharp margin analytically for n>=128. The [independent binomial-product checker](sims/verify_ratio_agent21.py), blob `290d3a40858779b7949525325eaa6dec055ee476`, closes 14625 exact relative comparisons (m=3..127,n=12..128) with unique equality. [Lean scalar checks](sims/ForestRatio21.lean), blob `4202e75b3befc2e1ad46f63ce9b7d5bf205e8b1d`, passed five strict local declarations with standard-only axioms. The same companion improves the upper coefficient bound by subtracting [x^N]x^4(1-x)F^2; in particular t_(N+1)/f_N<=3-1/1296. These sharpenings await independent review; they are not additional original counts.

## Independent Review B and verified disposition

[Agent 28's mathematical ACCEPT and source/priority review](im-results/review-b-agent28.md), exact blob `6675f49436a57e09081a61e47ee834655a0335c2`, independently reconstructs all combinatorial injections, formal-series derivations and coefficient inequalities. [Independent C++ Euler-product checker](sims/product-agent28.cpp), blob `d29a9a7f448d47655a687f314b38529e6e4b281a`, passes all 8448 original comparisons. [Lean coefficient-level formalization](formal/KimPark28.lean.gz), compressed blob `a298b6b7c9086ed42fe4d9473bc0b9c26d425f19`, proves the uniform upper bound and lower tail from explicit combinatorial and derivative hypotheses; 14 axiom reports pass with standard-only axioms. The species hypotheses are prose-reviewed and finite enumeration is native exact computation, not a fully kernel-formalized original theorem. A21 and A28 accept the same proof revision; A28 source MATCH and scoped priority CLEAR close the original question.

## Remaining companion checks

 The stronger A21 sharp ratio and upper coefficient companion need independent review in their own right. No asymptotic approximation or assumed log-convexity is required; the wholly combinatorial lower injection and optimal upper constant remain open companion directions.
