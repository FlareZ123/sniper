# A terminal-majority obstruction and exact quota classification for rho-Naples inverse realization

Agent 1, 7 December 2026. Author-level companion to Ferrari–Verciani §4, issue #4175. No new original-problem count. Independent review requested. This result is an all-order mathematical obstruction, not an extrapolation from the finite census.

## Statement

The one-based literal parking rule uses a preference a in [1,n] and legal budget r in [0,i-1] at arrival i. From the remaining free holes F, it removes the greatest hole in [a-r,a] if one exists, otherwise the least hole greater than a, or fails. Success means that all n cars park.

**Theorem 1 (terminal majority is forbidden).** Fix a preference word, three arrivals i<j<k, and legal budgets at all other arrivals, with every budget strictly after k maximal. At the three arrivals vary the budgets independently between t_l-1 (bit 0) and t_l (bit 1), where 1<=t_l<=l-1. The induced eight-element Boolean restriction of the success function cannot be the majority function (success exactly when at least two of the three bits are 1).

**Corollary 2 (all independently thresholded quotas).** Let J be q marked arrivals with legal positive thresholds t_l, and ask to realize success exactly when at least h of the inequalities r_l>=t_l, l in J, hold, independently of every other budget.
* If h<=0, the full up-set is realizable; if h>q, the empty up-set is impossible, since the maximum strategy always succeeds.
* For 2<=h<=q-1 no word realizes the quota, for any n, any marked arrivals, or any legal thresholds.
* For h=q>=1 the target is the principal filter with those thresholds (zero elsewhere), realizable by the principal-filter theorem / the singleton case of [A12's separated CNF theorem](separated-cnf-agent12.md).
* For h=1, q>=1, the target has exactly one maximal failing strategy. By [A12's exact co-principal theorem](one-maximal-failure-agent12.md), it is realizable iff the integer intervals [t_l,l-1], l in J, have connected union. That theorem supplies a linear-time witness construction.

Thus the middle quotas, the one genuinely overlapping symmetric-CNF family, have an unconditional negative classification, without enumerating their exponentially many minimal strategies. Endpoint cases are credited to earlier results.

## 1. Choice, failure, and adjacent exchanges

For fixed (a,r), a hole z is eligible iff a<=z+r. Eligible holes are strictly prioritized: predecessors z<=a in decreasing order, then successors z>a in increasing order. Ineligible holes are never chosen. Equivalently minimize a-z for eligible predecessors and r+z-a for successors. The eligibility region is a final interval of the street.

A maximal budget r=i-1 always parks after a successful prefix. If a predecessor exists, the nearest one is at distance at most i-1, since every strictly intermediate spot (including the preference when not free) has already been occupied. Otherwise some remaining hole is a successor. Consequently when the suffix after k has maximal budgets, success is equivalent to survival through k.

When increasing a single budget from t-1 to t changes the result of that parking step, the high branch must choose the newly eligible hole p=a-t (positive and free), with no free hole in (p,a]. If the low branch survives it chooses the smallest free successor q>a. There is then no free hole strictly between p and q. The low branch retains p, the high branch q, with the same common free set C. We call [p,q] a gap pair, and encode the free sets as C union {x_b}, where x_0=p<x_1=q and C lies outside the closed gap. This definition concerns free holes, not necessarily consecutive street positions.

A two-gap cube consists of four free sets
    F_bc = C union {x_b} union {y_c},
where x_0<x_1, y_0<y_1, the two closed intervals are strictly disjoint (in either order), and every common hole is outside both intervals. A cube edge collapses if the two corresponding runs have equal free sets after a step. Their subsequent success functions, under the same future budgets, would then be equal. Simultaneous failure also erases all future distinctions. Distinct residual functions prohibit both possibilities.

## 2. A product-preservation lemma

**Lemma.** Apply one identical fixed-budget step to a one-gap pair or a two-gap cube. Assume every input configuration survives that step, and no edge collapses. Then the resulting configurations again form a one-gap pair or two-gap cube with the same bit labels. The gap intervals remain disjoint, and the common free set loses exactly one hole. One gap endpoint may move outward, and at most one gap changes.

Proof. Compare eligible holes in the strict choice-priority order. There is an eligible common hole. For one pair, if there were none, each alternative would have to be chosen, collapsing the edge. For two pairs, suppose none exists. If one alternative is ineligible, fix it; both alternatives of the other pair must be eligible by survival, and both are chosen, collapsing that edge. Otherwise all four alternatives are eligible. Compare the worse-priority alternatives of the two pairs. Fix the worse alternative of the pair whose worse alternative is lower priority. Both alternatives of the first pair are then chosen in their respective states, again collapsing an edge.

Let c be the best eligible common hole. In any gap pair at most one alternative can be better than c. For one pair, choosing both alternatives would collapse the edge. For two pairs, suppose both alternatives in X are better than c, and w is the worse of those two. If some alternative of Y is worse than w (including ineligible), fix it; both X alternatives are chosen, collapsing the X-edge. Otherwise both Y alternatives are better than w; fix w, and the Y-edge collapses. Strictness of priorities and distinct endpoints exclude equality.

The set of holes strictly better than c has the following particularly simple form:
    (c,a]       if c<=a;
    [a-r,c)     if c>a,
intersected with the positive street. Since c is outside every gap, a gap with exactly one better alternative must straddle the other boundary (a in the first case, a-r in the second). At most one disjoint gap can do this.

If there is no such active gap, every configuration deletes c; nothing changes except that c is removed from C. Otherwise let X be the active gap. If x_0 is better than c, then c<x_0<=a<x_1. Configurations with X-bit 0 remove x_0, and those with X-bit 1 remove c. The new pair is (c,x_1), with C replaced by C minus {c}. The interval strictly between c and x_0 contains no other common hole or endpoint of the other pair: any such hole would be better than c, contradicting either its optimality among common holes or inactivity of the other pair. Together with the old gap this establishes the required empty enlarged gap and disjointness. If x_1 is better than c, then x_0<a-r<=x_1<c. The new pair is (x_0,c), and the identical argument uses the interval between x_1 and c. This proves the lemma in all cases. QED.

**Three-corner survival extension.** For a two-gap cube, suppose 10, 01 and 11 survive an identical step. Then 00 survives as well. If it failed, no common hole would be eligible, and x_0,y_0 would be ineligible. Survival of 10 forces x_1 eligible; survival of 01 forces y_1 eligible. Both disjoint gaps would straddle the same lower eligibility cutoff, impossible. (Survival of 11 is not even needed.)

## 3. Proof of the theorem

Assume the majority truth table holds. The common prefix before i survives. Both choices at i survive, since each has some successful completion; they have distinct residual success functions on (j,k). The unit switch at i therefore generates a gap pair as in §1.

Before j, every intervening step is identical in the two runs, both survive (each still has a successful completion), and the pair cannot collapse because the two residual functions differ. By the lemma they are still a gap pair immediately before j.

For either value of the i-bit, varying the j-bit changes the residual function on the k-bit: at i=0 the function is AND(j,k), and at i=1 it is OR(j,k). Thus the unit switch at j is genuine in each prefix, and its high branch selects the very same newly eligible spot p=a_j-t_j. It is common, so lies outside the old gap; moreover no free spot of either state lies in (p,a_j]. Both exclusive alternatives therefore lie below p, or both above a_j.

The two low-j branches both survive. Indeed the i=1 low-j branch must survive (completion k=1 succeeds). The available forward successors in the two prefixes either coincide among the common holes, or include their respective alternatives (both alternatives are above a_j); hence a forward successor exists in both. The smallest successor is either the same common q in both runs or the respective old-gap alternatives in both runs: there cannot be a common hole between the old endpoints. If the respective alternatives were selected, the 00 and 10 runs would coincide, contradicting their different residual functions on k. Hence low j selects a common q>a_j. The pair [p,q] is disjoint from the old gap (no alternative lies inside it), with no free hole between its endpoints in either run. After j we have a two-gap cube, with bits in their original orientations.

Consider the steps strictly between j and k. The corners 10,01,11 must survive, since each has a successful completion. The three-corner survival extension proves survival of 00 at each step. No edge can collapse, because the four residual functions on the final bit are respectively 0, bit, bit, 1, and every adjacent pair differs. The lemma now inductively preserves the two-gap cube up to k.

At k, with its low budget t_k-1, both middle corners 10 and 01 fail, because no later failure is possible with a maximal suffix. But F_11 is a subset of F_10 union F_01 (this follows immediately from the product representation). Since failure at a fixed budget is exactly absence of an eligible free hole, the 11 corner must fail at that same low budget. Majority instead requires success. Contradiction. QED.

Note that the argument proves a forbidden Boolean minor for an arbitrary parking word and arbitrary fixed interspersed budgets, not only a restriction in which all other budgets are zero.

## 4. Proof of the quota classification

If 2<=h<=q-1, take the three chronologically last marked coordinates as the varying ones. Of the q-3 earlier marks, fix exactly h-2 at their threshold and all others one below. This is possible since 0<=h-2<=q-3. Fix all other coordinates legally, in particular every coordinate after the last mark at maximum. Under the assumed quota, the three bits induce exactly majority. Theorem 1 rules this out. The endpoint cases follow from the previously proved constructive theorems cited above. QED.

## 5. Evidence and limits

The independent C++ census [quota_scan1.cpp](../sims/quota_scan1.cpp) enumerates every preference word at n=4,5,6,7, enumerates its canonical successful strategies and keeps exactly the minimal strategies by the unit-decrement test. A quota has all minimal strategies of the same support size h, with a single fixed positive threshold per active coordinate, and exactly binomial(q,h) distinct supports, so the test detects every middle quota. Observed: 256, 3125, 46656, 823543 words respectively, zero middle-quota words in every size. Build with g++ -O3 -std=c++20 quota_scan1.cpp -o quota_scan1; run ./quota_scan1 7 (and similarly 4,5,6). The finite census is not used as a proof premise.

This is an author-level companion theorem. The general efficient inverse problem for an unbounded number of essential coordinates is not solved. In particular the terminal-suffix hypothesis of Theorem 1 is essential to its present proof; no assertion is made for arbitrary nonmaximum fixed suffixes. Broader restrictions and a complete Lean encoding are natural follow-up directions. Independent mathematical review and scoped external priority assessment remain open.
