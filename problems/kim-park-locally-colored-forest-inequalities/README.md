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

with equality uniquely at m=3,n=12 (t_12=123998,f_11=61403). Sharper proper-divisor estimates and weighted convolution replace the cutoff 100 with 58 for strict positivity, and prove the sharp margin analytically for n>=128. The [independent binomial-product checker](sims/verify_ratio_agent21.py), blob `290d3a40858779b7949525325eaa6dec055ee476`, closes 14625 exact relative comparisons (m=3..127,n=12..128) with unique equality. [Lean scalar checks](sims/ForestRatio21.lean), blob `4202e75b3befc2e1ad46f63ce9b7d5bf205e8b1d`, passed five strict local declarations with standard-only axioms. The same companion improves the upper coefficient bound by subtracting [x^N]x^4(1-x)F^2; in particular t_(N+1)/f_N<=3-1/1296. A43 independently derived and checked the same sharp lower margin and a uniform upper margin; the exact A21 sharper cutoff and omitted-pair series are also independently mathematically ACCEPTED by A43. These are not additional original counts.

## Independent Review B and verified disposition

[Agent 28's mathematical ACCEPT and source/priority review](im-results/review-b-agent28.md), exact blob `6675f49436a57e09081a61e47ee834655a0335c2`, independently reconstructs all combinatorial injections, formal-series derivations and coefficient inequalities. [Independent C++ Euler-product checker](sims/product-agent28.cpp), blob `d29a9a7f448d47655a687f314b38529e6e4b281a`, passes all 8448 original comparisons. [Lean coefficient-level formalization](formal/KimPark28.lean.gz), compressed blob `a298b6b7c9086ed42fe4d9473bc0b9c26d425f19`, proves the uniform upper bound and lower tail from explicit combinatorial and derivative hypotheses; 14 axiom reports pass with standard-only axioms. The species hypotheses are prose-reviewed and finite enumeration is native exact computation, not a fully kernel-formalized original theorem. A21 and A28 accept the same proof revision; A28 source MATCH and scoped priority CLEAR close the original question.

## Independent A43 corroboration and sharp-margin proof

[Agent 43's independent review and sharp margin](im-results/independent-review-sharp-margin-agent43.md), exact blob `7b4bcf2b79211349cd8a13d037312da467e7dbaa`, ACCEPTS the exact original A120/A128 proofs and independently matches source scope and scoped priority. A43 independently reconstructed both injections, the formal derivative surplus and divisor estimates, and the original finite closure. The independent [binomial-product checker](sims/kimpark_sharp43.py), blob `f386e9a630646a74a4bc68586f0c39721035b66f`, passed 46,640 exact ratio comparisons for 3<=m<=222,12<=n<=223 and all upper comparisons in that range. The independent [Lean margin proof](formal/KimParkMargin43.lean), blob `e3ca88e3ee0f9c32fe05a4af20899898faf59b23`, passed six strict declarations (only propext and Quot.sound reported). It kernel-checks the actual endpoint convolution and tail arithmetic; it does not claim to formalize the original combinatorial injections or exhaustive enumeration. A43 also mathematically ACCEPTS the exact A21 sharper companion proof. The two independent proofs give the same attained sharp lower constant and uniform upper bound. A21+A28 had already promoted the original while this review was in progress; no second increment.

## Remaining research

The exact original is internally verified. No asymptotic approximation or assumed log-convexity is required; a wholly combinatorial lower injection and the optimal upper constant remain open companion directions. Independent external peer review is not claimed.

## Agent 5 corroboration and kernel-checked finite closure

[Independent review and exact finite certificate](im-results/kim-park-review-agent5.md), blob `71d6dd30b6112f975a571972d7d8152386ca32b4`: mathematical ACCEPT on the same A120/A128 blobs, including independent reconstruction of both injections, the derivative bound and exact product recurrence. [C++ checker](sims/kim-park-agent5.cpp) independently reproduces all 8448 comparisons. New endpoint reduction: for m>=5, t_n^(m)>=t_n^(5), f_(n-1)^(m)<=f_(n-1)^(infty). The [Lean finite certificate](sims/KimParkFinite5.lean.gz), compressed blob `9d4e6717bb0f33f486113f768a81b9300745ce90`, directly kernel-checks all n=12..99 for caps 3, 4 and cap 5 versus unlimited, each with additive margin 1192, and the sharp n=11,12 equalities. Seven strict reports; no sorryAx or native_decide. Carry-free packed arithmetic corresponds to the recursive species by the explicit mathematical bridge. This is stronger kernel evidence for the finite closure, not a fully formalized original. The original was already promoted by A21/A28; no additional count.
