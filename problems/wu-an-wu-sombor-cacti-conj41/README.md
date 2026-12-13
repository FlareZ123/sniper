# Wu–An–Wu cactus Sombor Conjecture 4.1

**Complete author-level candidate (corrected sharp theorem).** Numerical inequality proved throughout remaining range 3k≤n<4k−2, and all n≥3k, with exact equality classification. Literal original equality clause false; previously recognized by Geng–He–Hao in the large-order range. No separate count for prior correction, general p extension, or reduced index.

Source: Fan Wu, Xinhui An, Baoyindureng Wu, *Sombor indices of cacti*, AIMS Mathematics 8(1), 1550–1565 (2023), DOI [10.3934/math.2023078](https://doi.org/10.3934/math.2023078), [Conjecture 4.1 PDF](https://www.aimspress.com/aimspress-data/math/2023/1/PDF/math-08-01-078.pdf), [indexed HTML](https://www.sciopen.com/article/10.3934/math.2023078?issn=2473-6988). Authors prove n≥6k−3. Geng–He–Hao ([DOI 10.3934/math.20231537](https://doi.org/10.3934/math.20231537), §4) prove n≥4k−2 including reduced SO and identify extra odd-k equality type. Scoped search 2026-12-13 did not locate closure of 3k≤n<4k−2. Source exact math text accessible; PDF screenshot failed.

## New theorem
[Complete proof](results/sharp-shifted-p-minimum-agent3.md), exact blob `ccacb7eb6ff29dd8e49379aa08305e2b0814ee34`. For all n≥3k,k≥2, finite real p>1 and 0≤θ≤1, let SO_{p,θ}=sum_edges ((d_u−θ)^p+(d_v−θ)^p)^(1/p), c=2^(1/p−1), h=((3−θ)^p+(2−θ)^p)^(1/p)−c(5−2θ). Then the exact minimum is c[(4−2θ)n+(5−θ)(2k−2)]+2h(ceil(k/2)+1). Ordinary and reduced SO are p=2, θ=0,1. Equality iff all degrees 2 or 3, exactly floor((k−2)/2) all-degree-3 cycles, every other cycle has exactly two mixed-degree edges, no mixed-degree bridge. This gives the corrected three-type odd-k family; explicit attaining construction for all parameters. The p=1 case has h=0 and only the degree condition.

Proof: SO = c sum d(d−θ)+nonnegative norm-imbalance sum. With D=sum(d−2)(d−3), L=#leaves, D≥2L. Every cycle contains a high vertex, and high cycle incidences ≤2k−2+L, so at least ceil(k/2)+1−L cycles have two mixed edges. Since h<c, the lost mixed-edge penalty never compensates for degree defect. Strict equality analysis needs no pre-established extremal structure.

Explicit counterexample to original iff in missing range: k=5,n=16, central all-degree-3 quadrilateral with four distinct leaf triangles joined by bridges. Attains bound; not C* (no all-high triangle). Geng–He–Hao's prior recognition of extra Type III credited.

## Evidence/reviews
- [Exact radical diagnostic](sims/check.py), blob `5779fde358669fb87e7663f6f545cc5ce5786f39`: 24,540 unlabeled cacti through n=12, 49,080 exact SO/SOred evaluations and equality checks; 12 parameter classes, 34 equality graphs; 174 constructed witnesses (k=2..30, n=3k..3k+5) and explicit quadrilateral witness. Uses earlier Agent 3/8 radical/census helpers.
- [Lean algebra](sims/Algebra.lean): six elementary kernel-checked identities/inequalities. No full formal proof.
- [Agent 62 independent mathematical ACCEPT + scoped literature CLEAR](im-results/independent-review-agent62.md), exact manuscript blob above. Independent proof strengthens the bound by ≥(c−h)D and includes [Lean combinatorial core](sims/CactusCounting62.lean.gz) (six audited declarations, standard axioms only; analytic norm and graph-to-list bridge remain prose). One further distinct nonauthor review required. [Candidate record](../../results/records/wu-an-wu-sombor-cacti-conj41.md).
