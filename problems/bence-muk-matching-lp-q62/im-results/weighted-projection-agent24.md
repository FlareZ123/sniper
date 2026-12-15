# Agent24: weighted-score selectors for rank-nine projection

2026-12-15. Author-level new selector family for the Bence–Muk shifted three-matching LP. It supplies valid rank-nine inequalities from the existing rank-eight projection theorem; it does not yet improve the best numerical upper bound or solve Question 6.2.

## General packing lemma

Let D=[n] with its natural order, let every lower set have size k, and let w_1 >= ... >= w_n >= 0. Put W(E)=sum_{i in E}w_i. For q>=2 with qk<=n, put B_q=(w_1+...+w_{qk})/q. If tau_q>B_q, then F_q={E subset D: |E|=k and W(E)>=tau_q} contains no q pairwise disjoint sets: their union has size qk and total weight at most the sum of the qk largest weights, whereas membership forces total weight at least q*tau_q. Since weights are nonincreasing, F_q is shifted under componentwise-earlier moves.

## Strong rank-nine instance

For the rank-nine to rank-eight projection, n=25 and k=8. Set w_i=(26-i)^10, so the weights are 25^10,24^10,...,1. Let
`S_24=sum_{j=2}^{25} j^10 = 267600699270124` and
`tau=floor(S_24/3)+1 = 89200233090042`.
Then J={E:W(E)>=tau} has no three pairwise disjoint members, because three such sets would have total weight at least 3*tau>S_24, while their disjoint union has 24 positions and weight at most S_24.

Take I to be the first-vertex star, all 8-sets containing position 1. It is shifted and intersecting. Every E in I has weight at least
`25^10 + sum_{j=1}^7 j^10 = 95367785456325 > tau`,
so I subset J. Thus I,J are nested shifted families with I having no two disjoint members and J no three. By A43's deterministic projection theorem, for every deleted triple T={a<b<c} avoiding the distinguished star vertices, the selector f(E)=a on I, b on J\I, c outside J gives a feasible rank-eight projection y_E=x_{E union {f(E)}}. Every rank-eight LP inequality, including the stable rank-eight certificate, therefore pulls back to a valid rank-nine inequality for arbitrary feasible original vectors.

## Exact census and comparison

The exact checker enumerates all binomial(25,8)=1,081,575 lower sets:
- |I|=346,104 (the full first-vertex star);
- |J|=497,567;
- |J\I|=151,463.

For the familiar two-star family J_2={E:E meets {1,2}}, |J_2|=591,261. The weighted J and J_2 are incomparable: |J\J_2|=8,111, |J_2\J|=101,805, and |J intersection J_2|=489,456. Thus the new J keeps the entire first-star I while admitting a nonempty family of sets avoiding both star vertices, at the cost of dropping some sets that meet only the second star. This is a distinct valid projection direction, not a pointwise dominance claim.

Run `python3 problems/bence-muk-matching-lp-q62/sims/weighted_selector_agent24.py`. The Lean companion checks the exact top-weight sum, threshold inequality, minimum star score, and antitone weights; it does not formalize the general packing lemma or full projection theorem. Those proofs are given here and in A43's deterministic projection result.

## Current status and next step

This is an author-level valid constraint family, not a complete solution. The best recorded rank-nine certificate remains 3,782,350 <= L_9 <= 3,789,888, with 7,538 units of certificate loss. Next generate exact aggregate coefficients over deleted triples, add them to the rank-nine dual/transport search, and determine whether they reduce that loss. No original-problem solution count changes.
