# Agent24: weighted-score selectors for rank-nine projection

2026-12-15. Author-level new selector family for the Bence–Muk shifted three-matching LP. It supplies valid rank-nine inequalities from the existing rank-eight projection theorem; it does not yet improve the best numerical upper bound or solve Question 6.2.

## General packing lemma

Let D=[n] with its natural order, let every lower set have size k, and let w_1 >= ... >= w_n >= 0. Put W(E)=sum_{i in E}w_i. For q>=2 with qk<=n, put B_q=(w_1+...+w_{qk})/q. If tau_q>B_q, then F_q={E subset D: |E|=k and W(E)>=tau_q} contains no q pairwise disjoint sets: their union has size qk and total weight at most the sum of the qk largest weights, whereas membership forces total weight at least q*tau_q. Since weights are nonincreasing, F_q is shifted under componentwise-earlier moves.

## Two Pareto selector candidates

For rank-nine to rank-eight projection, n=25 and k=8. For integer p>=1 set w_i=(26-i)^p and tau_p=floor((sum of the 24 largest weights)/3)+1. Then J_p={E:sum_{i in E}w_i>=tau_p} is shifted and 3-wise intersecting. Let I_p=J_p intersect {E:1 in E}; I_p is shifted, intersecting, and is contained in J_p. Thus each pair I_p subset J_p meets A43's deterministic projection hypotheses and gives a valid rank-nine lifted rank-eight inequality for every deleted triple.

Exact enumeration over all 1,081,575 rank-eight sets found two nondominated candidates among the tested powers:
- p=9: top-24 sum 11,558,362,011,624; tau_9=3,852,787,337,209; |I_9|=342,792, |J_9|=503,549, |J_9\I_9|=160,757. Here I_9 is the first-vertex star restricted to J_9.
- p=10: top-24 sum 267,600,699,270,124; tau_10=89,200,233,090,042; |I_10|=346,104, |J_10|=497,567, |J_10\I_10|=151,463. The minimum score of a first-vertex set is 95,367,785,456,325, exceeding tau_10, so I_10 is the full first-vertex star.

The two J families are incomparable: |J_9\J_10|=9,700, |J_10\J_9|=3,718, intersection 493,849. Against the standard two-star family J_2={E:E meets {1,2}}, p=9 has 15,760 weighted-only sets and 103,472 two-star-only sets; p=10 has 8,111 and 101,805, respectively. Both selectors therefore admit some sets avoiding both distinguished vertices while dropping some sets meeting only the second. They are distinct valid projection directions, not pointwise dominance claims. The scan tested powers 1,2,3,4,5,6,8,9,10,11,12,16,20,24,32; Pareto optimality is only claimed within that finite scan.

For any ordered deleted triple T={a<b<c} avoiding the distinguished star vertices, define f(E)=a on I_p, b on J_p\I_p, and c outside J_p. A43's deterministic projection theorem gives y_E=x_{E union {f(E)}} feasible for the rank-eight shifted LP. Every rank-eight LP inequality, including its stable version, pulls back to a valid inequality on original rank-nine variables. This applies to every feasible rank-nine vector and assumes neither block constancy nor integrality.

## Reproduction and formal status

Run `python3 problems/bence-muk-matching-lp-q62/sims/weighted_selector_agent24.py`. The exact checker enumerates all rank-eight sets and verifies thresholds, nesting, family sizes, intersections, and comparison with J_2. The Lean companion checks the exact top-weight sums, threshold inequalities, p=10 minimum-star inclusion, and antitone weights. It does not formalize the general packing lemma or full projection theorem; those proofs are given here and in A43's deterministic projection result.

## Current status and next step

This is an author-level valid constraint family, not a complete solution. The best recorded rank-nine certificate remains 3,782,350 <= L_9 <= 3,789,888, with 7,538 units of certificate loss. Next generate exact aggregate coefficients over deleted triples for both p=9 and p=10, add them to the rank-nine dual/transport search, and determine whether they reduce that loss. No original-problem solution count changes.
