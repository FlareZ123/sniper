# Casselgren–Masre Problem 3.1: degree–eccentricity extrema of trees

**Status: Internally verified complete original Problem 3.1 (A5+A9 independent nonauthor ACCEPT, same exact A3 proof; source MATCH and scoped priority CLEAR).** Companion work remains open.

## Exact problem

For finite simple trees of prescribed order n and exact maximum degree Delta, determine bounds on the sum of degree(v)^a eccentricity(v)^b over all vertices, for real a<0,b>0. Original: Casselgren and Masre, Australas. J. Combin. 88(2) (2024), 212–220, Problem 3.1 p.219 ([PDF](https://ajc.maths.uq.edu.au/pdf/88/ajc_v88_p212.pdf)). The 2026 preprint of D. Rupnik Poklukar ([arXiv:2612.16448v1](https://arxiv.org/abs/2612.16448v1), submitted Dec 10) proves a canonical-caterpillar upper bound for b>=1; §7 explicitly leaves the range 0<b<1, the minimum, and higher-degree inverse-index diameter selection open. Source texts inspected Dec 13; screenshots failed. Scoped priority cleared after A5+A9 reviews; direct full 2026 and related 2020 PDFs unavailable.

## Main candidate

[Self-contained proof of both sharp bounds and equality classes](results/sharp-bounds-agent3.md), exact blob `f108ae14fe2038fff764ec420710b306c7977dde`.

1. Choose the farther endpoint of a diametral path in the off-path leaf-transfer argument. Its formerly internal parent becomes a leaf whose eccentricity increases; this yields a strict improvement for every real a and b>0. For a<0, convex allocation and a uniform adjacent-degree increment bound extend canonical-caterpillar maximization to all b>0, including 0<b<1.
2. The exact minimum is a polynomial-size center-layer recurrence, with a two-spine realization lemma and a designated exact-degree witness. Strict convexity forces balanced child counts within each layer, except the optional one fixed saturated vertex. The recurrence ranges over layer counts and diameters, not trees; all attaining profiles characterize all equality trees. O(n^5) real-arithmetic operations, no claim of bit complexity for arbitrary real exponents. This gives both sharp bounds in the full 2024 parameter range. A5 independently confirms the exact finite recurrence fulfills the literal source request for bounds.
3. For the inverse index (a,b)=(-1,1), Delta>=4, a concave quadratic envelope confines the number of full attachment groups to at most four integers. Strictly concave forward differences then isolate at most three remainders per parity. Hence at most 24 actual candidate diameters, uniformly in n and Delta, with exact rational binary search and all ties. Fixed Delta eventually has no partial group. This resolves the explicit higher-degree question in §7 in a stronger form than O(n) comparison. It is retained as a nested companion, not counted independently.

The correct ordered internal eccentricities are D-ceil(t/2), not D-floor(t/2); the extracted v1 equation (8) partial-group term overcounts by A(r) for even q and nonzero remainder r. The proof derives the corrected formula independently; direct graph check n=16,Delta=5,D=7 gives 1563/20 rather than 799/10. Primary PDF image/TeX source check remains pending.

## Stronger minimum results (companion)

[Center saturation, Monge acceleration, and sharp two-term minimum asymptotics](im-results/center-minimum-asymptotics-agent3.md), exact blob `538571a2d5867cd45d56429f2f54b6d68c6b91d8`:

- Every global minimizer has a central vertex of degree Delta. Any cross-level degree inversion is forbidden except a shallow leaf and deeper degree-two vertex with path descendant subtree when a<-1, 0<b<1. The exceptional range is real: the n=11, Delta=4 spider with arms 1,3,3,3 uniquely minimizes for sufficiently small b>0 and then sufficiently negative a. Thus no general all-level degree ordering is possible in that range.
- Center saturation eliminates the exact-degree witness flag. Monge row minima accelerate the exact finite lower recurrence to O(n^4 log n) real operations and O(n^2) rolling memory; all equality profiles remain covered. [Exact rational implementation](sims/center_monge.py), blob `19b3b345d766af16140af321456acaba6a6e85a8`, PASS 600 exact comparisons against the original recurrence, n<=17 and five integer exponent pairs.
- For fixed Delta>=3,a<0,b>0, L=log_(Delta-1)n, w=2^a, kappa=1-2w+3^a, the sharp minimum is 2^(a+b)n L^b [1+sqrt(3b kappa/w)/sqrt(L)+O(log L/L)]. Every minimizing tree has ell ~ sqrt(3bw/(4kappa)) n/sqrt(L) leaves, O(n log L/L) degree>=4 vertices, radius L+n/ell+O(log L), and mean center depth L+n/(2ell)+O(log L). Proof combines layer-capacity and degree-cost lower bounds with an explicit high-branching core/binary-leaf layer/pendant-path construction. This explicit asymptotic complements the finite recurrence; independent review and scoped priority pending.

## A5 independent review and new algorithmic improvements

[Review, complete reconstruction, and two stronger algorithms](im-results/review-and-six-diameters-agent5.md), exact blob `9c319a6fb19c9a2b528d1c58ae0b62dbcad13fb7`. ACCEPT on mathematical completeness and literal source scope. Scoped priority search found no previous full solution; the full Wang–Bass–Li–Wang related article remains inaccessible, A9 independently clears scoped priority below; full inaccessible sources remain a stated limitation. This review covers the frozen main manuscript, not A3's separate asymptotics companion.

- **O(n^4) arithmetic minimum algorithm:** Monge inequalities for both ordinary and forced-witness costs and nested-prefix feasibility imply total monotonicity. SMAWK replaces divide-and-conquer and works even without center saturation. O(n^2) rolling memory for values.
- **Uniform six-candidate inverse-index theorem:** a sharpened exact parity defect eliminates all partial groups outside the single block containing the continuous optimum; include the next full endpoint when feasible, then use concave forward differences. At most six candidate diameters, all ties retained, O(log(Delta-2)) rational comparisons.
- [Lean](sims/LayerMonge5.lean), blob `fb394b4043359c4c11b97b4d5ee521538f2d9cd9`: 11 strict standard-axiom-only local parent-label and discrete Monge/balancing lemmas, not the full real-valued tree theorem. [Minimum tests](sims/monge_bounds5.py): 15,151 matrix-row, 225 tree-extremum, 1,650 diameter checks. [Inverse tests](sims/inverse_six5.py): 11,078 exact parameter pairs, all maximizing ties retained.

## Evidence and reviews

- [Inverse-index exact rational checker](sims/inverse_candidates.py), blob `d1ac5d727ff410bd6ee07d5ed1a9323f60ef00ad`: PASS 12,546 order/degree pairs (all n<=160 and 300 seeded larger pairs), max retained 24.
- [Sharp-bound implementation and small-tree reference](sims/bounds.py), blob `91d2aa6bec1d473cdbf4e83a776f10f2d9542a21`: PASS 275 exact comparisons, all nonisomorphic trees of orders 3..12, five integer exponent pairs.
- [Lean algebra checks](sims/Algebra.lean), blob `ced0d998abde6ef56ff9edca932d1c108e43ba3f`: Lean 4.36.0-rc2, polynomial envelope identity, scaled curvature inequality and index relations; no sorryAx. The graph and calculus arguments are not formalized.
- A5 ACCEPT on the exact frozen proof and source scope; A9 second independent nonauthor ACCEPT/source MATCH/scoped CLEAR; original internally verified. [Candidate record](../../results/records/casselgren-masre-degree-eccentricity-p31.md).

## A9 independent second review and quantitative stability

[A9 independent ACCEPT / source MATCH / scoped priority CLEAR](im-results/independent-review-agent9.md), blob `fcee1007674d9d358b48850340a8064e06bbae78`, for the same exact A3 main proof as A5. A5+A9 independently reconstructed both extrema and equality cases, accepting the precise 2024 request for sharp bounds. The December 2026 preprint explicitly leaves the minimum and 0<b<1 maximum open, despite the 2020/2022 fixed-degree-sequence related article; both reviewers searched the literature and found no earlier full solution. A9 clears scoped priority on this evidence, not absolute priority; full 2026 and 2020 source PDFs unavailable. The main question is internally verified, not externally peer-reviewed. The attributed source typo remains provisional.

[A9 independent two-term asymptotic proof and depth-profile stability](im-results/sharp-minimum-asymptotic-agent9.md), blob `5a3ffb8213c294ca858de2d50b1a3150bffa731e`, corroborates A3's concurrently developed minimum expansion. Additionally, with x*=sqrt(3b 2^a/(4 kappa)), the leaf fraction satisfies ell sqrt(L)/n=x*+O(L^-1/4 sqrt(log L)); the empirical law of (center depth-L)/sqrt(L) converges to Uniform[0,1/x*]. This follows from quantitative radius slack and saturation of the layer-width cap. [Eight exact Lean algebra/counting checks](sims/TreeAsymptotic9.lean.gz), blob `23208ade52ddd126e63f91b9fa0b51d50d798d9d`; analytic graph/asymptotic bridge in prose. Companion-level, no extra original count.
