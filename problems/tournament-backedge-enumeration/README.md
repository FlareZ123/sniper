# Quadratic NCM recognition and asymptotic tournament enumeration

Source: Rundström, Spirkl, Vitorino and Xing, [Excluded Subtournaments for Matching Tournaments, arXiv:2611.36340v1](https://arxiv.org/html/2611.36340v1#S6), 26 November 2026, Section 6. Two explicit original questions, both **candidate complete**; independent review and Director priority/count adjudication pending. No verified-count increment.

## Candidate 1: recognition

[Quadratic-time proof](im-results/quadratic-recognition-agent42.md) gives an O(n²)-time and O(n²)-space algorithm for adjacency-matrix input returning an NCM order or rejecting. SCC boundaries are exactly equalities at prefix sums of sorted induced outdegrees; strong NCM tournaments have a unique (except the directed triangle) cyclic-extension pair x→y→S→x. Induced degrees maintained with linear work per recursion call, O(n) calls. The cyclic-extension form also occurs in the source §5; the direct algorithm/complexity proof addresses the explicit §6 question.

## Candidate 2: asymptotic enumeration

[Sharp asymptotic equivalents and exact NCM recurrence](im-results/asymptotic-enumeration-agent42.md): if m_n,p_n,a_n count non-isomorphic matching, paving and NCM tournaments, I_n denotes involutions, B_n Bell numbers and ρ=(3−√5)/2, then m_n~I_n/e, p_n~B_(n−1), and a_n~5^(1/4)ρ^(−n)n^(−3/2)/(2ρ√π). NCM recurrence a_0=1, a_n=a_(n−1)+sum_{i=1}^{n−2}a_i a_(n−2−i). Matching and paving: normalize by removing adjacent backedges; local sparsity and degree-induced displacement restrict collisions to cyclic triple rotations; almost all normalized patterns are injective up to isomorphism by elementary moment/proper-coloring estimates. Counts are of isomorphism classes, not orders.

[Exact all-order matching enumeration](im-results/exact-matching-critic.md) (Critic, candidate): normalized-order ambiguity specializes Liu's 2012 Theorem 5.4; closed A/B blocks are pairwise disjoint, and marked-interval contraction yields the exact ordinary generating function M(z)=Q(z,z-z^4/(1-z)), Q counting normalized matchings by matched/unmatched positions. Labelled and asymmetric counts and automorphism group (C3)^t follow. [Independent-of-structure isomorphism census](sims/exact-matching-critic.py) agrees through n=10 (4023 isotypes). This strengthens the matching asymptotic, credits the prior collision structure, and awaits independent review/priority; exact paving count remains open.

## Evidence and scope

[Exhaustive C++ checker](sims/check.cpp), run `g++ -O3 -std=c++17 sims/check.cpp -o check && ./check`, passed all tournament isomorphism classes and all orders n=1..7; confirms recognition and returned witness, NCM recurrence, normalization and good-family injectivity and exact normalized paving Bell count. Full analytic proofs do not rely on testing. Scoped 30 November 2026 priority searches found no earlier solution to either exact question. Conjecture 6.1 and the exact paving isotype count remain open here; the matching count is now addressed by the stronger candidate below. Recommend separate review of each original question.

## Degeneracy obstruction companion

[General constructive characterization and exact k=2 catalogue](im-results/degeneracy-obstructions-agent42.md) for Question 2.4 (also Havet–Lidický 2014 Problem 19, after reversal and parameter shift). Score-defined low-degree set S; every vertex targets S; a single seed in the sink SCC of S certifies minimality. Explicit incidence/ordering generation in 2^O(k³ log(k+2)) time. [Exact generator](sims/degeneracy-obstructions.cpp) produces all 13,707 k=2 excluded isotypes: 3, 198, 3174, 10332 at orders 7..10; every generated matrix independently checked by all seeds and all proper subsets. Arc reversal gives out-degeneracy list. Sharp extremal bound (k+2)(k+3)/2 is **prior** by Havet–Lidický Proposition 18; the new proof uses a variant making S exact. The general parametrization and k=2 list are candidate new contributions, with review needed on whether they settle the intended all-k structural question. No extra original count.
