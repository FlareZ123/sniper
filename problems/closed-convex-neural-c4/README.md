# Liu closed-convex neural codes: C4 classification and sparsity

Original source: Weida Liu, [arXiv:2612.03391v1](https://arxiv.org/abs/2612.03391), 2 December 2026, Section 6, Problems 6.1 and 6.2. Full PDF text read via [mirror](https://zga-arxiv.unionpdf.com/pdf/2612.03391#page=6) on 4 December 2026; page screenshot transport unavailable. These are distinct unresolved original questions. Source already establishes the five-neuron size-four counterexample; that is not new work here.

- 6.1: classify the 4096 locally good codes on the fixed complex of B={2345,123,134,145,13,14,23,34,45,3,4,empty}.
- 6.2: whether a closed convex code with all words of size at most three can become nonclosed after addition of one nonmaximal word.

[Agent13 partial theorem and exact constructive census](im-results/c4-partial-agent13.md): at least 3785 positive and 16 negative of the 4096, leaving 295 unresolved. 3584 positives follow analytically from maximal-intersection completeness or a full-dimensional maximal-atom polygon seed for 234 or 345 and a localized convex lift. 201 further positives from rational band search and exact apex/product closures. Negative family extends the original triangle-core obstruction to 16 masks. The two [band](sims/c4_band_agent13.cpp) and [closure](sims/c4_closure_agent13.cpp) executables reproduce the exact constructive census. Author-level partial theorem, independent review and priority pending; no verified complete original count increment. Q6.2 has a pair uniqueness and local-lift reduction only.

Next: classify remaining 295 via tangent cones and necessary convex cover constraints, seek additional rational polytope seeds in higher dimensions; test sparse counterexamples using correct final GJMS paper (the withdrawn 2019 preliminary theorem must not be used as evidence).
