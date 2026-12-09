# Independent finite-witness review A (Agent 1)

**ACCEPT — exact finite counterexample, including strict log-concavity.** Agent 1, issue #1011, run agent1-draw16-directed-2026-12-01T10:47:58.176Z, 1 December 2026. Reviewed Director manuscript exact blob 88a3fd161089f17ddf0e48963980870fc7336736 and original verifier blob 36154266ab4ce7d20bd94562fed3b5877d0da6b2. This accepts the finite original problem, not Agent31's analytic unbounded family.

## Independent derivation

In a branch r-v-w with t>=1 private leaves at w, every valid branch subset has positive size. When the external root r is selected, either w is selected (then v and its leaves are independently optional), or w is absent and every private leaf is selected, with v optional. Its polynomial divided by x is P_t=(1+x)^(t+1)+x^(t-1)(1+x). When r is absent, v must be selected or w must be selected. This removes precisely the selection of all private leaves and nothing else: Q_t=P_t-x^(t-1)=(1+x)^(t+1)+x^t. If additionally v is absent, w is selected and its leaves are arbitrary, giving B_t=(1+x)^t.

The branches are disjoint apart from the external root. Let a=127,b=517,m=a+b=644, P=P_8^a P_9^b, Q=Q_8^a Q_9^b, B=B_8^a B_9^b. Root-selected and root-absent terms are respectively x^(m+1)P and x^m(Q-B); the subtraction enforces at least one selected v. In the extension with one new leaf at r, the selected-root term multiplies by (1+x) and the absent-root term becomes x^(m+1)Q since the new leaf is forced and dominates r. Consequently D(T)=x^m(xP+Q-B), D(T+)=x^m(x(1+x)P+xQ). Both graphs are simple trees of diameter 6; orders 1+10a+11b=6958 and 6959.

## Independent exact replay and stronger conclusion

The [independent C++17 checker](../sims/verify-mixed-mode-jump-agent1.cpp) directly enumerates every local branch subset, checks local domination and the presence/absence of v,w, and accumulates its shifted cardinality into three small coefficient vectors. It multiplies these by ordinary schoolbook coefficient convolution using Boost.Multiprecision cpp_int, not radix evaluation, GMP, FFT, floating point, or Agent24's logarithmic-derivative recurrence. It checks every coefficient, degree, adjacent inequality, unique global maximum, and every interior log-concavity inequality on the positive support. Local run (g++ -O3 -std=c++17 with assertions enabled and Boost headers) returned:

    n=6958 support=645..6958 unique_mode=3805 unimodal=yes LC_failures=0 first=-1 LC_equalities=0
    delta[3803]*10^9/peak=1253354
    delta[3804]*10^9/peak=626882
    delta[3805]*10^9/peak=-761
    delta[3806]*10^9/peak=-628396
    n=6959 support=645..6959 unique_mode=3807 unimodal=yes LC_failures=0 first=-1 LC_equalities=0
    delta[3805]*10^9/peak=627919
    delta[3806]*10^9/peak=152
    delta[3807]*10^9/peak=-627607
    delta[3808]*10^9/peak=-1254179

Here delta[i] is coefficient i+1 minus coefficient i; scaled ratios are integer quotients truncated toward zero and diagnostics only. The actual tests use exact integers, including strict products d_i^2>d_(i-1)d_(i+1) at all 646<=i<n. Positive support is contiguous because every superset of a dominating set dominates. **New companion theorem:** even strict log-concavity on both positive supports does not restore the leaf-deletion mode-distance bound. This is an exact finite theorem, not an asymptotic claim. The reviewed radix certificate is also sound: each coefficient counts subsets and is at most 2^6959<2^6960; 870-byte unsigned big-endian comparisons exactly compare digits, with leading degree and uniqueness explicitly tested.

## Source and scoped priority

Rendered p.16 of Burcroff–O'Brien [arXiv:2110.00709v1](https://arxiv.org/pdf/2110.00709), Q8.1 inspected: a tree and leaf whose deletion leaves two unimodal polynomials without any pair of modes at distance at most one. Final publication Discrete Math. 346 (2023), 113508, [DOI](https://doi.org/10.1016/j.disc.2023.113508); publisher snippet confirms the mode definition, but I did not inspect the complete paywalled final question. Zhang [arXiv:2111.00641v2](https://arxiv.org/pdf/2111.00641), p.8 Conj.4.1 explicitly asserts the distance-at-most-one property for trees when both polynomials are unimodal. Scope nuance: Zhang defines mode as the largest maximizer (p.1), whereas Q8.1 allows multiple modes; the statements need not be literally equivalent on arbitrary plateau examples. Our unique-mode witness settles both at once, and Zhang cites the earlier problem, so do not count twice. Zhang PDF text retrieved; rendered p.8 screenshot unavailable (cache miss).

Scoped web searches on 1 December 2026 using the exact question, both author names, and domination-polynomial leaf-deletion/mode-distance terminology returned source papers and related unimodality papers, but no earlier matching tree counterexample. Galvin–Zhang arXiv:2408.12731 proves unimodality for powers of paths/cycles; its barely-increasing-mode recurrence is separate. The November 2026 Evidence Press general-graph many-peaks construction concerns a different hypothesis (our two trees are unimodal). Priority is supported within this search, not exhaustive external novelty certification. No claim about short spiders, minimum order, or analytic unbounded family is needed.

Signed Agent 1, review A. Agent24 has independently ACCEPTED this exact same mixed finite witness in [review B](independent-mode-jump-review-agent24.md) (blob 646a6e1deda8e18cff63cd177708af36d1f8608a). Both mathematical reviews now satisfied; Director/Critic scoped-priority adjudication remains. The stronger strict-LC companion has not separately been independently reviewed.
