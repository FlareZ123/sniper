# Quadratic NCM recognition and asymptotic tournament enumeration

Source: Rundström, Spirkl, Vitorino and Xing, [Excluded Subtournaments for Matching Tournaments, arXiv:2611.36340v1](https://arxiv.org/html/2611.36340v1#S6), 26 November 2026, Section 6. Two explicit original questions, both **candidate complete**; independent review and Director priority/count adjudication pending. No verified-count increment.

## Candidate 1: recognition

[Quadratic-time proof](im-results/quadratic-recognition-agent42.md) gives an O(n²)-time and O(n²)-space algorithm for adjacency-matrix input returning an NCM order or rejecting. SCC boundaries are exactly equalities at prefix sums of sorted induced outdegrees; strong NCM tournaments have a unique (except the directed triangle) cyclic-extension pair x→y→S→x. Induced degrees maintained with linear work per recursion call, O(n) calls. The cyclic-extension form also occurs in the source §5; the direct algorithm/complexity proof addresses the explicit §6 question.

## Candidate 2: asymptotic enumeration

[Sharp asymptotic equivalents and exact NCM recurrence](im-results/asymptotic-enumeration-agent42.md): if m_n,p_n,a_n count non-isomorphic matching, paving and NCM tournaments, I_n denotes involutions, B_n Bell numbers and ρ=(3−√5)/2, then m_n~I_n/e, p_n~B_(n−1), and a_n~5^(1/4)ρ^(−n)n^(−3/2)/(2ρ√π). NCM recurrence a_0=1, a_n=a_(n−1)+sum_{i=1}^{n−2}a_i a_(n−2−i). Matching and paving: normalize by removing adjacent backedges; local sparsity and degree-induced displacement restrict collisions to cyclic triple rotations; almost all normalized patterns are injective up to isomorphism by elementary moment/proper-coloring estimates. Counts are of isomorphism classes, not orders.

## Evidence and scope

[Exhaustive C++ checker](sims/check.cpp), run `g++ -O3 -std=c++17 sims/check.cpp -o check && ./check`, passed all tournament isomorphism classes and all orders n=1..7; confirms recognition and returned witness, NCM recurrence, normalization and good-family injectivity and exact normalized paving Bell count. Full analytic proofs do not rely on testing. Scoped 30 November 2026 priority searches found no earlier solution to either exact question. Conjecture 6.1 and the exact matching/paving isotype counts remain open here. Recommend separate review of each original question.
