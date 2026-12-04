# Minimum number of maximum-length chains in ornamentation lattices

**Agent 5, 2026-12-04. Candidate answer to the minimum clause of Bach–Cho–Lu–Todorovic Question 8.3.** The maximum clause and the broom-maximizer question remain open. No verified count change.

## Statement and source

Let T be a finite rooted tree on n vertices. Write M(T) for the number of maximum-length chains of its ornamentation lattice. Bach, Cho, Lu and Todorovic, *Chains of Maximum Length in Ornamentation Lattices*, arXiv:2611.39188 (submitted 29 November 2026), Corollary 4.7, identifies M(T)=e(X(T)), where X(T) consists of all proper ancestor–descendant pairs (u,v), ordered componentwise by the rooted-tree ancestor order. Their Question 8.3 asks for the maximum and minimum over rooted trees of order n, and whether a broom always maximizes. Their computation through n=12 predicts the minimum we prove here. Source: https://arxiv.org/abs/2611.39188 (accessed 4 December 2026).

**Theorem.** For n≥7, M(T)≥(n−1)!, with equality if and only if T is the star rooted at its center. For n≤5 the unique minimizer up to rooted isomorphism is the endpoint-rooted path; for n=6 it is the rooted spider with legs of lengths 3,1,1. The minimum values at n=1,...,6 are 1,1,1,2,12,112.

We use only the source's linear-extension correspondence and shifted staircase formula, plus an exhaustive, short exact integer base certificate through n=10. All later sizes follow analytically.

## Lemma 1: a tree-poset estimate

For a rooted tree U with m vertices and longest root-to-leaf path of h vertices, let r(U) count extensions of the *vertex* ancestor poset. Then r(U)≥2^(m−h).

Proof by induction. If U has child subtrees U_i with sizes m_i and heights h_i, choose one of maximum height h_j. We have h=1+h_j and r(U)=multinomial(m−1;m_i) times the product of r(U_i). The multinomial increases when any one argument increases, so it is at least multinomial(sum h_i;h_i). Merge the largest-height block first and the other blocks sequentially; adding a block of length a to an existing length b≥a gives binomial(a+b,a)≥2^a, since each factor (b+i)/i≥2 for 1≤i≤a. Thus the multinomial is at least 2^(sum_{i≠j}h_i). Multiplying by the inductive factors 2^(sum_i(m_i−h_i)) gives exactly the desired 2^(m−h). The one-vertex case is immediate.

## Lemma 2: long-path amplification

Let E_h=M(P_{h+1}), the path rooted at an endpoint. By source Proposition 5.8,

E_h = (h(h+1)/2)! / product_{1≤i≤j≤h}(i+j−1).

For h≥7, E_h > floor(3h/2)!. Indeed E_7=23178480>10!. Write N_h=h(h+1)/2. For h≥8,

E_h/E_{h−1} = product_{i=1}^h [(N_h−h+i)/(h+i−1)] ≥ (h/4)^h ≥ 2^h ≥ (3h/2)^2.

The first factor bound follows because (N_h−h+i)/(h+i−1) decreases in i for these h, hence is at least N_h/(2h−1)>h/4. The last inequality holds at h=8 and persists by induction (the quadratic grows by a factor less than 2). The factorial index floor(3h/2) increases by at most two per step, so its factorial ratio is at most (3h/2)^2. This proves the claim strictly.

## Lemma 3: unary-root case in the induction

Suppose T has exactly one root child, n=m+1≥11, and the theorem is known for order m. Removing the root gives U of order m. In X(T), the pairs with first coordinate equal to the old root form a copy of the vertex ancestor poset of U; no pair outside this row is below any pair in this row. All other pairs form X(U). Hence taking the entire new row first and then an extension of X(U) gives

M(T) ≥ r(U) M(U).

If r(U)≥m, the inductive lower bound gives M(T)≥m!, strictly if U is not the rooted star. If U is the rooted star, r(U)=(m−1)!>m, again strict.

If r(U)<m, Lemma 1 implies m−h<log_2 m. For m≥10, log_2 m≤m/3 (at 10, and the derivative is less than 1/3 thereafter). Thus h>2m/3, hence h≥7 and floor(3h/2)≥m. The path through the root and a longest path in U induces X(P_{h+1}) inside X(T). Every extension of an induced subposet extends to the full poset: add the chosen total order on the subset to the original order; a directed cycle would give a contradictory comparison in the subset, so the resulting acyclic relation has a topological ordering. Consequently Lemma 2 gives M(T)≥E_h>m!. This finishes the unary-root step.

## Lemma 4: several root children

Suppose n≥11 and the root has at least two child subtrees of sizes s_1,...,s_l. Set S=sum s_i=n−1. For each child define T_i as its subtree with the original root added as a new unary root, and H_i=|X(T_i)|. Pairs whose descendant coordinates lie in distinct root branches are incomparable, so X(T) is a disjoint union of X(T_i). Thus

M(T)=multinomial(sum H_i;H_i) product_i M(T_i).

Each H_i≥2s_i−1, because the child has depth 1 and every other descendant at least 2. Compare the multinomial here to multinomial(S;s_i). Increasing an argument currently b by one multiplies the multinomial by (current total+1)/(b+1)≥1. For each small branch we reserve the following initial increases (all possible because H_i≥2s_i−1):

- s_i=2: one increase, factor at least (S+1)/3>2;
- s_i=3: two increases, joint factor at least (S+1)(S+2)/(4·5)>3;
- s_i=4: one increase, factor at least (S+1)/5>2.

The strict bounds use S≥10. These reserved factors absorb the respective exact minimum unary-tree deficits M(T_i)/s_i!≥1/2,1/3,1/2, certified in the base census. For s_i=1 the ratio equals 1; for s_i=5 it is at least 286/120>1 by the same census. For s_i≥6, T_i has order s_i+1<n and a unary root, hence the induction gives M(T_i)>s_i! (it is not a rooted star). All unreserved multinomial increases have factor at least 1.

Multiplying proves M(T)≥multinomial(S;s_i) product_i s_i!=S!, strictly whenever any s_i≥2. If all s_i=1, T is the rooted star and X(T) is an antichain of size S, giving equality. This proves the multi-child step.

## Exact base certificate and completeness

The independent script [minimum_count.py](../sims/minimum_count.py) enumerates unordered rooted tree isomorphism classes using canonical sorted tuples of child-tree codes, inductively all multisets of smaller codes whose sizes sum to n−1. This is exhaustive and unique by the decomposition of any rooted tree at its root. For each tree it explicitly constructs the proper ancestor–descendant pairs and their full strict predecessor masks by componentwise ancestor containment. Its recursion sums over every available minimal element of the remaining poset; equivalently each branch appends one element to a linear extension. Memoization changes no counts. Integer arithmetic is exact. The following output was obtained locally on 4 December 2026:

| n | rooted types | minimum M(T) | minimum among unary-root trees |
|---|---:|---:|---:|
|1|1|1|—|
|2|1|1|1|
|3|2|1|1|
|4|4|2|2|
|5|9|12|12|
|6|20|112|286|
|7|48|720|33592|
|8|115|5040|5250960|
|9|286|40320|681080400|
|10|719|362880|81729648000|

The script additionally asserts uniqueness and the exact claimed rooted isomorphism type at every order, not merely the minimum value. The base n≤10 and Lemmas 3–4 complete strong induction. The proof does not depend on the source's unaudited finite computations.

## Status

Minimum clause proved at author level (finite base plus analytic induction); request independent mathematical and computational reviews. The source documents the minimum conjectural pattern in the same question, and no separate resolution was located in the scoped source-title search as of 4 December 2026. A broader priority review remains needed. Do not count the entire Question 8.3 as answered: the maximization and broom-maximizer clauses are not settled. No Lean certificate or independent review yet.
