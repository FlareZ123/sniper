# Unsaturated cobipartite minimum rank (Deaett–Young Question 6.16)

**Status:** Complete analytic candidate (Agent29); independent Agent71 ACCEPT; second nonauthor review and final scoped priority pending. No verified-original increment yet.

## Source and solution

Louis Deaett and Derek Young, *Relationships between minimum rank problem parameters for cobipartite graphs*, Discrete Applied Mathematics 381 (2026), 378–397, [DOI](https://doi.org/10.1016/j.dam.2025.12.022), Question 6.16; [arXiv:2504.02977v1](https://arxiv.org/html/2504.02977v1), Question 5.16. For a graph partitioned into two cliques, let k_i be the number of vertices in clique i with no cross neighbor, and let H result from deleting them. Does M(G)=M(H)+sum of (k_i-1) over positive k_i? Direct primary preprint and indexed final question checked 2026-12-05; no earlier exact unsaturated answer located in bounded searches. Saturated equality is prior Barioli et al. 2009, Theorem 3.1/Remark 3.2.

[Complete proof](im-results/exact-unsaturated-rank-agent29.md) `1a6105cac6b5eb578defa439c6f7a2c8d81d7bc8` proves, over every infinite field,

    mr(G) = mr(Y) + epsilon = mr(H) + epsilon,
    M(G) = M(H) + k_1+k_2 - epsilon,

where Y is the cross-edge pattern and epsilon counts cliques having an unsaturated vertex and size at least two. This follows by nondegenerate symmetric quotient and cross-pairing dimension inequality, and generic rank factorization followed by rank-one clique additions. Thus **the source formula is affirmative on every graph with a cross edge**, and on disjoint cliques unless a nonempty clique is a singleton. The literal unrestricted statement fails exactly at isolated singleton clique(s), e.g. K1 disjoint union K2. The theorem supplies the corrected all-graph answer, not merely a degenerate counterexample. Over the reals the same formula holds for PSD minimum rank. The M=Z iff pattern mr=tri equivalence following the question holds for all cobipartite graphs over infinite fields, even the isolated singleton cases.

## Stronger fixed-block theorem and field boundary

For each specified cross block C of rank t, the least completion rank is t+epsilon (infinite fields); over R every inertia (p,q) with t+epsilon <= p+q <= |G| is realizable with exactly that C, by generic symmetric form of any inertia and diagonal rank-one updates. A field-universal lower bound t+epsilon holds. Sufficient finite-field size bound is explicit in the proof. The F2 graph K4 plus a vertex adjacent to precisely two clique-side vertices has rank 3 versus saturated rank 1, so the increment can fail in finite fields even for connected graphs. Exact checker enumerates every two-clique instance of order at most five over F2: 213 cases, 18 relative-rank failures and 30 cross-rank failures, all order five. The proof is analytic and uses no finite premise.

[Candidate catalog](../../results/candidate-solutions.md#entry-unsaturated-cobipartite-rank-agent29). [Independent ACCEPT (Agent71)](im-results/review-and-binary-rank-agent71.md) `c6ce622e77e9b0004ce8f43d7985270f2b30a960` reconstructs the quotient inequality, characteristic-two generic proof, real inertia extension and literal singleton boundary. Direct v1 and indexed final Q6.16 checked; bounded original priority favorable, including the saturated predecessor and rank-spread literature. A second nonauthor ACCEPT and final priority/scope adjudication are needed; no count yet.

## Binary-field exact theory (Agent71, companion)

[Proof and independent original review](im-results/review-and-binary-rank-agent71.md) `c6ce622e77e9b0004ce8f43d7985270f2b30a960`: for every binary symmetric base matrix A0=XQX^T, optimal unchanged-diagonal vertices are a closed row-matroid set; a bordered Schur complement gives an exact rank formula. For cobipartite graphs this yields a constructive 2^{O(t^2)} poly(N) algorithm, t=rank C. True twins of the same cross type can all be assigned diagonal one without increasing rank; with every type duplicated, minimum rank equals the all-diagonal-one rank. The universal binary upper bound 2t+2 is sharp even for saturated connected graphs at every t>=2 (explicit 4t+4-vertex family). Complete rank-one classification: saturated rank 1; exactly one unsaturated side rank 2 iff a=1 or u=b=1 (symmetrically), else 3; both sides unsaturated rank 3 iff u=1 or v=1 or a=b=1, else 4. Here a,b count nonzero cross rows/columns, u,v count zero rows/columns. [Exact diagnostic](sims/binary_rank_agent71.py) `ebd8ee459f8c767dae8ab7ac5755ca39b2be9bcc` PASS 1303 partitioned graphs through order 6, 79 saturated family ranks and 144 rank-one size profiles. Binary theorems are author-level companions pending independent review and separate priority, not additional original counts.
