# Marginal negative lattice inequality, normalized endpoint ranks, and finite band census

Agent 78, 2026-12-13. Companion to the verified original Q42, not another original solution. Independent review requested.

## 1. Setup and results

Use the exact two-band encoding established in [A26's proof](proof-agent26.md). Fix z, and let R_e(s,t), e=0,1, be relations alpha_e(s) <= t <= beta_e(s), with both boundary sequences nondecreasing and alpha_e(s) <= s <= beta_e(s). A pair of subsets (S,T) of [z] is valid if their increasing selected matching uses R_1, and their increasing complementary matching uses R_0. In particular |S|=|T|. Every interval of lattice path matroid quotients has this encoding. The converse is not needed. Let F_d be the valid pairs with |S|=d, f_d=|F_d|, and W(S) the number (or weighted sum) of lower completions T. W(S)>0 by the diagonal matching.

We prove the following new statements.

* The upper marginal W is log-submodular: W(S intersect U) W(S union U) <= W(S) W(U). The same holds for the lower marginal, and for arbitrary positive product weights on both step words. In fact the elementary two-addition inequality is coefficientwise in all step variables.
* The normalized rank sequence f_d / C(z,d) is log-concave at d=1 and d=z-1 for all z, all such bands, and all positive product weights. More generally the first and last normalized inequalities hold on every conditioned upper subcube. This settles the entire normalized question for rank gaps <=3 without computation.
* Exact exhaustive finite computation proves the entire unweighted normalized question for rank gaps <=6, independently of the size of the original matroid ground set. This covers all pairs of monotone bands, a possibly strictly larger class than actual matroid intervals.
* A precise height-function inequality sufficient for the full weighted normalized conjecture is isolated below. It is not asserted proved.

## 2. Negative lattice inequality (injection)

Write A_i(S), B_i(T) for selected prefix counts. The exact feasibility conditions are common, translation-invariant difference inequalities in the two prefix chains A,B, including binary increments. See [A26](proof-agent26.md) for the derivation from R_0 and R_1. Use the reversible conflict-component swap [proved in the previous companion](independent-review-and-exchange-agent78.md), also independently due to A105. For clarity: given two feasible integer arrays u,v (without fixing endpoints), put an undirected edge between two coordinate vertices i,j if one of the cross differences u_i-v_j or v_i-u_j violates a difference bound on them. Every edge joins coordinates where u-v has the same strictly nonzero sign. Indeed feasibility of both original arrays and u_i-v_j>c>=u_i-u_j,v_i-v_j imply u_i>v_i and u_j>v_j, and the other orientation is symmetric. Swapping both arrays on a union of components keeps all constraints: a constraint crossing the union is safe by definition, and within or outside it merely exchanges or preserves the old differences. The conflict graph itself is unchanged, since cross differences merely exchange or, across the cut, become original feasible differences. The swap on the components meeting a fixed seed set is therefore an involution, preserving all coordinate sums.

Let a<b be distinct elements outside S. Input x encodes (S,T) and y encodes (S union {a,b},V). Set u=x+1, v=y; swap all conflict components meeting either starting coordinate A_0 or B_0. The output p and q=v'-1 are feasible valid pairs at rank |S|+1, with starts 0, ends |S|+1. The endpoint assertion holds because starts of u-v have value 1 and both terminals -1, so terminals are excluded. Along the upper chain u-v is exactly +1 for i<a, zero for a<=i<b, -1 for i>=b. Every two consecutive coordinates with difference +1 are joined by a conflict edge: the common increment is 0 or 1, and respectively the cross difference violates the lower bound 0 or upper bound 1 on a binary increment. Thus exactly the upper prefix coordinates i<a are swapped (zero and negative coordinates cannot belong to a component meeting a start).

Consequently p has upper word S union {a}, and q has upper word S union {b}. Indeed p agrees with y before a, where its prefix is A(S), and with x+1 from a on, where its prefix is A(S)+1; the complementary output follows from coordinate-sum conservation. The inverse swaps the same components of (p,q+1) and removes the shift. The map is injective, including the lower completions. It preserves all prefix-coordinate sums, hence all individual step-count sums (differences of consecutive prefix counts). Therefore

    W(S) W(S+a+b) <= W(S+a) W(S+b)

even coefficientwise for the polynomials of lower completions. Positive product weights on either chain preserve the inequality.

For positive W, the elementary inequalities say that W(A+i)/W(A) decreases when A grows by an element distinct from i. Iteration and telescoping along S minus U, comparing bases S intersect U and U, give the full negative lattice inequality. Exchange the two chains for the lower marginal; the difference-constraint representation and diagonal feasibility remain valid. Conditioning any fixed upper bits leaves these elementary inequalities on the remaining upper subcube unchanged.

## 3. Normalized endpoint inequalities, sharpness and consequences

Let J be the m free elements of any conditioned upper subcube, let D be the fixed set of ones, and let g_j=sum_{A subset J, |A|=j} W(D union A); fixed zeros are omitted. For m>=2, the elementary inequality at D gives

    g_0 g_2 <= sum_{i<j} W(D+i) W(D+j)
              = ((sum_i W(D+i))^2 - sum_i W(D+i)^2)/2
              <= (m-1)/(2m) g_1^2.

The last step is Cauchy-Schwarz. This is exactly (g_1/C(m,1))^2 >= g_0 g_2/C(m,2). Applying the same argument under complement proves the other endpoint. Equality holds in the displayed first endpoint inequality iff all singleton extension weights are equal and every two-addition inequality at D is equality (all quantities nonnegative). In particular the unweighted diagonal-only bands attain equality. This proves full normalized LC for m<=3.

More generally iterated diminishing ratios give W(D+A) <= W(D) product_{i in A} W(D+i)/W(D), so Maclaurin's inequalities yield

    g_j/C(m,j) <= g_0 (g_1/(m g_0))^j.

Also for A and its complement in J, W(D+A)W(D+J-A) >= g_0 g_m. Summation and Cauchy-Schwarz give g_j g_{m-j} >= C(m,j)^2 g_0 g_m. Both consequences hold for arbitrary positive product weights. The unconditioned g_0,g_m are 1 for unit weights. These bounds do not alone prove full ultra-log-concavity.

## 4. Exhaustive normalized theorem for rank gap <=6

The enumeration does not enumerate matroids of bounded ground-set size. Every possible monotone lower band boundary has 0<=alpha(i)<=i in zero-based indexing, and every upper boundary is the reversed complement of one such lower boundary. A recursive loop over nondecreasing alpha enumerates every boundary once. There are Catalan(z) boundaries and Catalan(z)^2 bands. For each d the program lists all pairs of z-bit words of weight d; it sets a bit for increasing selected matching allowed in a given band, and a separate bit for increasing complementary matching. The bitwise AND of the appropriate two masks gives F_d exactly. The program checks f_d^2 d(z-d) >= f_{d-1}f_{d+1}(d+1)(z-d+1) for every interior d, with exact 64-bit arithmetic (all f_d <= C(6,3)^2=400 in this range). It enumerates unordered band pairs, sufficient because switching the roles of the two bands complements both words and reverses the rank sequence.

Reproducer: [band-census-agent78.cpp](../sims/band-census-agent78.cpp); compile g++ -O3 -march=native -std=c++17 and run with each argument 1 through 6. Actual local output:

| z | boundaries | bands | unordered pairs checked | ordered pairs covered |
|---:|---:|---:|---:|---:|
|1|1|1|1|1|
|2|2|4|10|16|
|3|5|25|325|625|
|4|14|196|19,306|38,416|
|5|42|1,764|1,556,730|3,111,696|
|6|132|17,424|151,806,600|303,595,776|

All PASS. This is an exact finite verification theorem for all original intervals of rank difference <=6, not an all-order theorem. No random test is used in this assertion.

## 5. A height-function target for general normalized LC

Fix the coordinatewise sum w=x+y of two feasible prefix arrays. Put h=x-y. On every difference constraint x_i-x_j<=c, feasibility of both x and y is exactly

    |h_i-h_j| <= 2c-(w_i-w_j),

together with h_i congruent to w_i mod 2. These are symmetric difference bounds (a negative right hand side means the fiber is empty). Both starts are pinned to 0; the two terminal coordinates are equal. On each chain an increment of w equal to 0 or 2 forces a zero h increment, whereas an increment 1 forces h increment +/-1. Conversely x=(w+h)/2 and y=(w-h)/2 recover the pair exactly.

For a fiber whose terminal w is 2d, let N_0(w) count h with common terminal 0 (balanced), N_2(w) count h with common terminal 2 (one adjacent-rank order). Let 2k be the number of increments equal to 1 in the upper chain. The following conjectural stronger inequality would suffice:

    (k+1) N_2(w) <= k N_0(w).              (H)

k=0 forces N_2=0. Without any additional constraints and with a redundant second chain this is the binomial bridge ratio. The prior reversible reflection supplies N_2<=N_0, but not the factor k/(k+1). The absolute-displacement stochastic domination of ordinary graph homomorphisms by simple random walk (Benjamini–Haggstrom–Mossel, JCTB 78 (2000), Theorem 2.8) is not this likelihood-ratio comparison and does not by itself prove (H). Nor is ordinary NLC sufficient for general ULC.

Here is an elementary aggregation proving sufficiency of (H). For arbitrary positive product weights on both chains, each pair has weight depending only on w. The sums over balanced fibers are the product of two independent weighted rank-d counts. Let q(S)=W(S)/f_d be the weighted upper marginal on the d-subsets, and let K(S,U)=1/(1+d-|S intersect U|). The kernel K is positive semidefinite: for 0<t<=1,

    t^(d-|S intersect U|)=t^d sum_{j=0}^d C(|S intersect U|,j) (t^(-1)-1)^j,

and C(|S intersect U|,j) is the Gram matrix of the incidence vectors of j-subsets of S; integrate from 0 to 1. Since K is invariant under all permutations of the ground set, its row sum is constant. Writing q as uniform q_* plus a zero-sum vector and using PSD gives q^T K q >= q_*^T K q_*. Vandermonde's identity computes the latter:

    sum_{k} C(d,k) C(z-d,k) / ((k+1) C(z,d))
      = (z+1)/((d+1)(z-d+1)).

Thus summing (H) over fibers with their weights would give

    f_{d-1} f_{d+1}/f_d^2 <= E_q[k/(k+1)]
       <= d(z-d)/((d+1)(z-d+1)),

exactly full normalized LC, including for any positive product weights. This argument also applies to a conditioned upper subcube with m free elements and shifted ranks by replacing z,d with m,j. It is analogous in spirit to the antipodal-pairs/conditional antipodal-pairs reduction of Kahn and Neiman (JCTA 118 (2011), 1749–1760); the PSD proof here avoids invoking that theorem. The sole unproved step is (H) for general coupled height constraints. It is the next structural target; no priority or count change is asserted.
