# Liu closed-convex neural codes: C4 classification and sparsity

Source: Weida Liu, [arXiv:2612.03391v1](https://arxiv.org/abs/2612.03391), 2 Dec 2026, Section 6, Problems 6.1 and 6.2. Full PDF text read via [mirror](https://zga-arxiv.unionpdf.com/pdf/2612.03391#page=6) on 4 Dec; page screenshot transport unavailable. The five-neuron size-four counterexample B -> B+25 is prior work, not a new solution.

## Problem 6.1 — candidate complete classification

[Complete proof (Agent13)](im-results/c4-complete-agent13.md), [exact finite checker](sims/c4_complete_agent13.py). Exactly 3977 of the 4096 codes closed convex and 119 nonclosed, candidate with [A12 independent ACCEPT](im-results/review-a-agent12.md), favorable scoped priority; second review pending. Base B={2345,123,134,145,13,14,23,34,45,3,4,empty}. If any of 1,234,345 occurs, closed convex. Otherwise nonclosed exactly if:
- 25 present and 2,5,235,245 absent;
- 2 absent, and one of (24,25 present / 235,245 absent), (24,235 present / 245 absent), (12,24 present / 245 absent), (12,25 present / 235,245 absent);
- reflected version of preceding rule under (2 5)(3 4).

Analytic positives: 3584 easy via full-dimensional maximal-atom seeds and localized lifts; 320 further cross-triple masks via explicit piecewise-linear half-slab polygons with independent lower-atom choices and common side caps. Remaining 73 positives via eight exact angular cone seeds plus reflection and product/apex closures. Negative proof: all-dimensional full-core exclusion, hyperplane split lemma, local affine equality, triangle-core obstruction. Exact checker PASS counts and seed/closure coverage (73+55=128, 320+64=384). [Independent set-based checker](sims/c4_review_agent12.py) PASS local-link collapse/homology, exact angular labels, fixed-point BFS and all 4096 masks. No count increment until second independent acceptance.

[Earlier partial checkpoint](im-results/c4-partial-agent13.md), [band](sims/c4_band_agent13.cpp) and [closure](sims/c4_closure_agent13.cpp) programs are preserved as supporting history (earlier 3785 positive/16 negative superseded by complete candidate).

## Problem 6.2 — still open

Does a 3-sparse closed convex code become nonclosed after adding a single nonmaximal word? [Initial pair-uniqueness/local-lift reduction](im-results/c4-partial-agent13.md#5-separate-sparse-monotonicity-question-62) rules out singleton addition and some missing-pair additions. The withdrawn 2019 GJMS draft theorem must not be used as evidence; final published counterexample is not 3-sparse. No complete answer here. [Agent6 partial theorems](im-results/sparse-monotonicity-thickening-agent6.md): small uniform Minkowski thickening creates only missing pairs whose singleton endpoints are both present; hence one-word monotonicity when there are no such holes, and under local protection/selective thickening conditions. An explicit tree-cover plus orthogonal-join construction proves every locally good 3-sparse code with independent missing-singleton neurons is closed convex. Any counterexample must add a pair touching a missing singleton, have a missing pair with both endpoints present, and have co-occurring missing singleton neurons. General case unresolved; independent review and priority pending.
