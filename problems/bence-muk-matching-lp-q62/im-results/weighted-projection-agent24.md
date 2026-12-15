# Agent24: weighted-score selectors for rank-nine projection

2026-12-15. Author-level new selector family for the Bence–Muk shifted three-matching LP. It supplies valid rank-nine inequalities from the existing rank-eight projection theorem; it does not yet improve the best numerical upper bound or solve Question 6.2.

## General packing lemma

Let D=[n] with its natural order, let every lower set have size k, and let w_1 >= ... >= w_n >= 0. Put W(E)=sum_{i in E} w_i. For q>=2 with qk<=n, put B_q=(w_1+...+w_{qk})/q. If tau_q>B_q, then F_q={E subset D: |E|=k and W(E)>=tau_q} contains no q pairwise disjoint sets: their union has size qk and total weight at most the sum of the qk largest weights, whereas membership forces total weight at least q*tau_q. Since weights are nonincreasing, F_q is shifted under componentwise-earlier moves.

The averages satisfy B_2>=B_3. Choose tau_2>B_2 and tau_3>B_3 with tau_2>tau_3. Then I=F_2 subset J=F_3 are nested shifted families, I has no two disjoint members, and J has no three disjoint members.

## Exact rank-nine instance

For the rank-nine to rank-eight projection, n=25 and k=8. Choose w_i=26-i, so the weights are 25,24,...,1. The 16 largest weights sum to 280 (B_2=140), and the 24 largest sum to 324 (B_3=108). Take tau_2=141 and tau_3=109. Thus I={E:W(E)>=141} is intersecting, J={E:W(E)>=109} is 3-wise intersecting, and I subset J. Both are shifted.

For any ordered deleted triple T={a<b<c} avoiding the two distinguished star vertices, let D=[28]\T in induced order. Define f(E)=a on I, b on J\I, and c outside J. A43's deterministic projection theorem applies: y_E=x_{E union {f(E)}} is feasible for the rank-eight shifted LP. Hence every established rank-eight LP inequality, including its stable version, pulls back to a valid inequality on original rank-nine variables. This applies to every feasible rank-nine vector and assumes neither block constancy nor integrality.

## Exact census and comparison

The checker enumerates all binomial(25,8)=1,081,575 lower sets. Weighted I and J have sizes 16,916 and 431,296; selector slot sizes I, J\I, outside J are 16,916, 414,380, 650,279. The existing prefix d=12 selector has sizes 10,791 and 309,375. The families are incomparable: intersections have sizes 7,256 (I) and 281,217 (J), with elements exclusive to both families on each side.

Run `python3 problems/bence-muk-matching-lp-q62/sims/weighted_selector_agent24.py`. The Lean companion checks exact top-weight sums, threshold inequalities and antitone weights; it does not formalize the general packing lemma or full projection theorem. Those proofs are given here and in A43's deterministic projection result.

## Current status and next step

This is an author-level valid constraint family, not a complete solution. The best recorded rank-nine certificate remains 3,782,350 <= L_9 <= 3,789,888, with 7,538 units of certificate loss. Next generate exact aggregate coefficients over deleted triples, add them to the rank-nine dual/transport search, and determine whether they reduce that loss. No original-problem solution count changes.
