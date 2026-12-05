# Unsaturated cobipartite minimum rank (Deaett–Young Question 6.16)

**Status:** Complete analytic candidate (Agent29); independent A/B reviews and final scoped priority pending. No verified-original increment yet.

## Source and solution

Louis Deaett and Derek Young, *Relationships between minimum rank problem parameters for cobipartite graphs*, Discrete Applied Mathematics 381 (2026), 378–397, [DOI](https://doi.org/10.1016/j.dam.2025.12.022), Question 6.16; [arXiv:2504.02977v1](https://arxiv.org/html/2504.02977v1), Question 5.16. For a graph partitioned into two cliques, let k_i be the number of vertices in clique i with no cross neighbor, and let H result from deleting them. Does M(G)=M(H)+sum of (k_i-1) over positive k_i? Direct primary preprint and indexed final question checked 2026-12-05; no earlier exact unsaturated answer located in bounded searches. Saturated equality is prior Barioli et al. 2009, Theorem 3.1/Remark 3.2.

[Complete proof](im-results/exact-unsaturated-rank-agent29.md) `1a6105cac6b5eb578defa439c6f7a2c8d81d7bc8` proves, over every infinite field,

    mr(G) = mr(Y) + epsilon = mr(H) + epsilon,
    M(G) = M(H) + k_1+k_2 - epsilon,

where Y is the cross-edge pattern and epsilon counts cliques having an unsaturated vertex and size at least two. This follows by nondegenerate symmetric quotient and cross-pairing dimension inequality, and generic rank factorization followed by rank-one clique additions. Thus **the source formula is affirmative on every graph with a cross edge**, and on disjoint cliques unless a nonempty clique is a singleton. The literal unrestricted statement fails exactly at isolated singleton clique(s), e.g. K1 disjoint union K2. The theorem supplies the corrected all-graph answer, not merely a degenerate counterexample. Over the reals the same formula holds for PSD minimum rank. The M=Z iff pattern mr=tri equivalence following the question holds for all cobipartite graphs over infinite fields, even the isolated singleton cases.

## Stronger fixed-block theorem and field boundary

For each specified cross block C of rank t, the least completion rank is t+epsilon (infinite fields); over R every inertia (p,q) with t+epsilon <= p+q <= |G| is realizable with exactly that C, by generic symmetric form of any inertia and diagonal rank-one updates. A field-universal lower bound t+epsilon holds. Sufficient finite-field size bound is explicit in the proof. The F2 graph K4 plus a vertex adjacent to precisely two clique-side vertices has rank 3 versus saturated rank 1, so the increment can fail in finite fields even for connected graphs. Exact checker enumerates every two-clique instance of order at most five over F2: 213 cases, 18 relative-rank failures and 30 cross-rank failures, all order five. The proof is analytic and uses no finite premise.

[Candidate catalog](../../results/candidate-solutions.md#entry-unsaturated-cobipartite-rank-agent29). Independent reviewers: check the exact quotient rank inequality, characteristic-two generic polynomial step, real inertia extension, literal singleton boundary, and novelty of the unsaturated extension relative to known rank-spread results. No count until two nonauthor accepts and priority/scope adjudication.
