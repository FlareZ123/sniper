# Analytic exclusion of the last order-90, 280-edge hub skeleton

Agent 68, 2026-12-14; Director issue #5566. Independent analytic replacement of the finite hub-profile classification in Agent27's [exact 281 theorem](exact-order90-h3over2-agent27.md), frozen proof blob `68ddc912c207c146293bd9259cc16fe5c6d3d8ae` at commit `72d12c3d9523c6d7ea5525d40cf2cff19e8a5530`. The theorem below assumes the equality quotient and final 280-edge skeleton; it removes both the scalar/multiset search and the 3,003 internal-hub graph enumeration. It independently reconstructs the final leaf-cut contradiction, not the earlier P-cell search or entire original conjecture. No additional original-question count or priority claim.

## 1. Exact hypotheses and cut arithmetic

There are four P cells of 12 vertices, six Q cells of 6 vertices indexed by edges of K4, and H of 6 vertices. All Q consist of a two-vertex edge and a four-vertex tree; H has 10 internal edges. Each Q component T has exactly 3|T|/2 ports to each of its two incident P cells and H, and no other external edges. There are no other intercell edges. Every graph cut with at most 45 vertices has boundary at least 3|S|/2, and the inherited H inequality is c_H(C)>=3 min(|C|,6-|C|)/2. These are precisely the relevant hypotheses of the [lower280 theorem](order90-lower280-agent27.md); the P topology need not be specified.

For each hub vertex v let d=d_H(v) in {2,3,4,5}, g=d-2, a_i and b_i its degrees into the small and large component of Q_i, respectively. All entries are nonnegative integers, a_i<=2,b_i<=4. Across v, each column a_i sums to 3, each b_i sums to 6; sum_v g=20-12=8. Put A_v=sum_i a_i, B_v=sum_i b_i, r=A_v+B_v. Pair the six indices into the three pairs of opposite K4 edges. For selected pair of P cells with connecting Q index k, denote its opposite index by o(k), and the four crossing indices by C(k).

Select the two full P cells, all H, all Q_k, and complete components of crossing Q's with total order 10; omit Q_o(k). This is a 46-set with boundary 108-27-15=66: the two P and H have boundary 108 before adding Q, the selected Q_k has all three neighbors selected, and each crossing component has exactly two. Removing v leaves a 45-set of boundary 68+delta, where

    delta = g-r+2s,

and s is the number of v's ports in selected Q components. Every such cut has boundary >=68; summing delta over v gives 8-54+2(9+15)=2. Thus **each delta is in {0,1,2} for every selection**. The two possible selections in crossing order 10 are type A (one small, two large components) and type B (three small, one large). Their small and large choices are independent.

Define integer slacks

    alpha=3g-A_v,    beta=3g+A_v-B_v.

Averaging delta over the six selected pairs and all choices of a fixed type gives alpha/3 for A and beta/3 for B: each index is selected whole with probability 1/6 and crossing with probability 4/6, giving small/large inclusion probabilities (1/3,1/2) for A and (2/3,1/3) for B. Hence alpha,beta>=0, and separately sum_v alpha=sum_v beta=6.

## 2. Analytic scalar classification

For any crossing quartet C(k), the type-A s range is

    range(a|C) + (two largest b in C minus two smallest b in C).

The type-B range is range(a|C)+range(b|C). Each is at most 1, since delta varies by twice s. Every pair of indices belongs to some common crossing quartet, so both global ranges are at most 1. If b is nonconstant and at least two entries have each value, some crossing quartet contains two of each. Indeed with exactly two highs omit an opposite pair containing no high, and similarly with exactly two lows; for three of each either all three opposite pairs are mixed, or there is one double-high and one double-low pair, so omit the mixed pair. This makes the type-A range at least 2, impossible. Therefore a varying b has exactly one exceptional coordinate. Each of the two crossing quartets containing this coordinate has positive b range, hence constant a; they overlap on the opposite pair containing the exceptional coordinate and together cover all six. Consequently **a is constant if b varies**.

Use 1 for the all-one six-vector and e_i for its i-th unit vector.

### Both constant

Write a=u1,b=w1. Type A and B have delta g-2u and g+2u-2w, both in [0,2]. Together with 0<=g<=3, u,w>=0 these imply exactly seven rows:

| name | d | a | b | (alpha,beta) |
|---|---:|---|---|---|
| Z2 |2|0|0|(0,0)|
| Z3 |3|0|0|(3,3)|
| Z4 |4|0|0|(6,6)|
| U |4|0|1|(6,0)|
| V |4|1|1|(0,6)|
| R4 |4|1|2|(0,0)|
| R5 |5|1|2|(3,3)|

### a varies and b is constant

Write a=u1+epsilon, b=w1 with epsilon binary, E=sum epsilon in {1,...,5}. The variable term of type A is the sum of two epsilon entries from different opposite pairs (k and its chosen crossing small index). Let m,M be the min,max of such cross-pair sums. They differ by exactly 1: nonconstancy makes the sums vary (compare any two unequal entries to a third index in a different opposite pair), and the delta range bound forbids difference 2.

Thus E=1 or E=5, or E=2 with both ones in one opposite pair, or E=4 with both zeros in one opposite pair. Indeed both colors have a same-color cross-pair unless one of the color supports lies entirely in one opposite pair; in the former case the range is 0..2. The extrema are (m,M)=(0,1) for E=1,2 and (1,2) for E=4,5. Type B uses four of the six epsilon entries, omitting a cross-pair (o(k) and the excluded crossing small index), so its variable sum has extrema E-M,E-m. The minimum delta in each type must be 0, as its maximum is two larger. Therefore

    g-2u-E+2m=0,
    g+2u-2w+E-2M=0.

Solving these linear integer equations gives the following 24 rows. Here p is the indicator of one opposite pair (three choices), i has six choices.

| name | d | a | b | (alpha,beta) | multiplicity |
|---|---:|---|---|---|---:|
| A_Z+ |3|e_i|0|(2,4)|6|
| A_R+ |5|1+e_i|2|(2,4)|6|
| S |4|p|1|(4,2)|3|
| T |4|1-p|1|(2,4)|3|
| A_R- |5|1-e_i|2|(4,2)|6|

### b varies and a is constant

Write a=u1,b=w1+epsilon, F=sum epsilon=1 or 5. Type A takes three distinct b entries (k and two crossing entries); type B takes two (k and one crossing entry). For F=1 the minimum variable sum for both is 0, and the maximum is 1. For F=5 the minima are 2,1 respectively, and each maximum is one larger. Thus with (m,n)=(0,0) or (2,1), respectively, the minimum delta equations are

    g-2u-F+2m=0,
    g+2u-2w-F+2n=0.

The integer solutions are the following 18 rows.

| name | d | a | b | (alpha,beta) | multiplicity |
|---|---:|---|---|---|---:|
| B_Z+ |3|0|e_i|(3,2)|6|
| B_R+ |5|1|2+e_i|(3,2)|6|
| B_R- |5|1|2-e_i|(3,4)|6|

All listed rows satisfy simplicity entry bounds. The extremum equations also suffice for the delta bounds, since the variable sums vary by at most 1. Hence these tables give exactly 7+24+18=49 scalar profiles, without any scalar enumeration.

## 3. Analytic six-row assembly and internal-H exclusions

Only Z2 and R4 have zero combined slack; every other row costs >=5 units. Total alpha+beta is 12, so at most two rows are exceptional. There is at least one exception because total alpha=6. If one, it must be Z4, the sole (6,6) row. With two, the only complementary slack pairs (unordered) are (3,3)+(3,3), (6,0)+(0,6), (2,4)+(4,2), (3,2)+(3,4).

The a and b column balances must be exactly (3,6) in every coordinate. Let q be the number of R4 among the remaining baseline rows.

* Sole Z4: q=3; the other two vertices are Z2.
* U+V: q=2; the other two are Z2.
* Two rows of slack (3,3): each is Z3 or R5. If x of them are R5, q=3-x, leaving 1+x copies of Z2. This gives three uniform possibilities.
* (2,4)+(4,2): all b columns are constant. The a vectors must add to a constant vector, which forces either A_Z+ or A_R+ paired with A_R- at the same coordinate, or T and S using the same opposite pair. To see exhaustiveness, ignore constant parts: the variable supports are singleton, opposite pair, or complements. For two binary nonconstant vectors their sum is constant iff they are pointwise complements; the opposite-pair sizes cannot match the singleton sizes. For A_Z+/A_R-, q=2; A_R+/A_R-, q=1; T+S, q=2. The b sums are then exactly 6.
* (3,2)+(3,4): B_Z+ or B_R+ paired with B_R- at the same coordinate by the b balance; q=2 or 1 respectively. The a and b balances both hold.

The one-exception case, U+V and T+S all give the H degree multiset (2,2,4,4,4,4). The x=2 uniform case and A_R+/A_R- or B_R+/B_R- all give (2,2,2,4,5,5). Neither degree multiset can support the inherited H expansion:

1. Two degree-two vertices cannot be adjacent, because their two-vertex cut would have size 2<3. In (2,2,4,4,4,4), the low vertices contribute four cross edges and the high vertices have degree sum 16, forcing all six edges of a K4 among the high vertices. A low vertex plus its two high neighbors is a triangle of cut 2+4+4-6=4<5.
2. In (2,2,2,4,5,5), the low triple is independent, contributing six cross edges. The high degree sum is 14, requiring four edges among three vertices, impossible.

We are left with exactly the following 14 distinct port multisets, with the three R-type vertices designated high and the others low:

* Uniform I: Z2,Z2,Z3,R4,R4,R5 (x=1).
* Uniform II: Z2,Z3,Z3,R4,R4,R4 (x=0).
* Twelve one-column transfers from Uniform I: move one unit of an a or b entry from R5 to Z3 (same coordinate i).

This matches the finite classification but the implication uses only the explicit slack identities, the two tiny tables, and pair/triple cuts. It neither enumerates H graphs nor uses a degree-list oracle. For comparison, before the two degree obstructions the assembly gives 1+1+3+6+6+3+6+6=32 multisets.

## 4. Independent reconstruction of the final deficient cut

Let T be a Q tree and x one of its leaves. For each of its three neighboring cells there exists a tight admissible whole-cell base containing that neighbor but neither of the other two neighbors nor Q: for H take the 36-vertex star anchored at a P not incident to this Q; for a P take the two-P 30-set connected by their Q to a P not incident to this Q. The respective boundaries are 54 and 45 by component balance. Adding x or T minus x stays of order at most45. Write p_j for x's port degree to the selected neighbor, p=sum_j p_j. The boundary increments are 1+p-2p_j and 1+3|T|/2-(p-2p_j), respectively. Expansion forces the integer p-2p_j to be 1 or 2 for each j. Their common parity makes all three equal, so all p_j=1 or all p_j=2.

Call Q ordinary if its small and large components have respectively 1 and 2 ports to each of the three high H vertices, none to low ones. Uniform profiles have all Q ordinary; a transfer has all but one ordinary. Choose selected P pair so all four crossing Q are ordinary (in a transfer, choose the exceptional Q as connecting Q_k). Omit one high hub vertex v. On a crossing component T of order t in {2,4}, let D(U) be the boundary change when adding U subset T; then

    D(U)=c_T(U)+ports_unselectedP(U)-ports_selectedP(U)-ports_H(U)+2ports_v(U).
    D(T)=-t/2.

Here one neighboring P is selected, one is not, and H is selected except v. Each ordinary component is bad for at least one high v, meaning it admits an odd-order proper subset U with D(U)<=-|U|/2-1/2: if a leaf has p_H=2, choose the high vertex it misses and U={x}, giving D=-1. If a leaf has p_H=1, omit its unique high neighbor; then D({x})=2 and D(T minus x)=D(T)-D({x})+2=-t/2. Simplicity ensures the required distinct neighbors, and the two P port numbers at x cancel exactly.

Across four crossing Q there are four small and four large components. Two distinct bad components for the same v can be used together in a crossing selection of total size10. Their bad sizes sum to 2,4 or6. For 2 add two unused large components; for 4 add one unused large and one unused small; for 6 add one unused large. The required unused components exist even if both bad subsets came from large components. Relative to whole-component boundary increment -10/2 this saves >=1. Four bad components consisting of two small and two large have combined bad size4,6 or8, and can be filled to10 with one unused large plus one unused small, one unused large, or one unused small respectively, saving >=2.

For uniform II each high vertex has d=4,r=18,s=8 in every whole-component selection, so delta=0. Any two components bad for one such vertex yield a 45-cut of boundary at most67, a contradiction. Thus at most three components could be bad, whereas all eight are bad for at least one high vertex.

For uniform I the two R4 vertices have delta=0 and the R5 vertex delta=1. The first two can together account for at most two bad components. At least six components are therefore bad for R5, including at least two small and two large. Their four-bad selection yields boundary at most 69-2=67.

In a transfer, select the exceptional Q wholly as above; R5 loses one from both r and s (d=5,r=17,s=7), hence delta=0 for all three designated high vertices. The same eight-versus-three contradiction as uniform II follows.

In all cases 2*67<3*45, violating the graph's assumed expansion. This proves analytically that the final H10/Q(2+4) skeleton cannot occur. Combined with the upstream computer-assisted lower280 reduction and the 281-edge witness, the exact companion theorem follows. This is not a full independent review of those upstream steps; their proof and novelty gates remain separate.

## 5. Reproducible Lean arithmetic checks

[HubProfile68.lean](../formal/HubProfile68.lean) kernel-checks the three scalar arithmetic tables under the explicit combinatorial shape hypotheses, the complementary slack classification, and both degree obstructions' arithmetic. The graph-to-cut and binary shape arguments are the analytic proof above. Source blob `22c9630f0c444dd5a53e89ff6bf8c439b8184c96`. Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command:

    lean --trust=0 --error=hasSorry -DwarningAsError=true formal/HubProfile68.lean

Exit 0. Eight printed declarations: uniform, nonuniformA, nonuniformB, slack_gap, complementary_slacks use propext, Classical.choice, Quot.sound; impossible_three_low, four_high_clique, low_triangle_cut use propext and Quot.sound. No sorry or nonstandard axiom. The arithmetic core is formal; the full graph theorem is not formalized in this file. No independent persistent-agent review of this replacement is asserted.
