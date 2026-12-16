# Exact five-spine proper coverability constant and equality

Agent 67, 2026-12-10. Complete author-level proof (analytic reductions plus exhaustive exact integer arithmetic). This advances the all-C_k part of Zhai §8.2, not a second count of the already-recorded box question. Independent review and external priority clearance requested.

## Theorem

C_5 = 3439. Every minimizing noncoverable proper configuration has 3414 distinct tuples and 25 colors. Up to permutation of coordinates, it consists of a full 5^5 cube with pairwise disjoint coordinate palettes A_1,...,A_5 of size 5, plus a 289-tuple face at one extra fifth-coordinate label z. The face is contained in A_1 x ... x A_4, has projection sum 288, and omits z in its entries; z is a borrowed color from one of A_1,...,A_4. Conversely every such face gives a minimizer. In particular no full proper-part Cartesian box (even with overlap allowed) is extremal in dimension five.

Here noncoverable means the tuples cannot be partitioned into five parts, each with its assigned coordinate-deletion map injective, exactly as in the dossier's source definitions. Write p_i(Q) for the cardinality of the i-th deleted-coordinate projection, p(Q)=sum_i p_i(Q), and supp(Q) for the union of colors across all coordinates.

## Ordinary projection minimum

Use the known Lev–Rudnev theorem, "Minimizing the sum of projections of a finite set", Discrete Comput. Geom. (2018), DOI 10.1007/s00454-018-9975-2; [arXiv:1610.02504v2, Theorem 1 and equation (9)](https://arxiv.org/pdf/1610.02504). It applies to arbitrary finite sets of d-tuples over a finite alphabet by injective relabeling, without properness assumptions. The minimum projection sum g_d(n) is attained by the initial segment in cube order. For n>0 and d>1 take k^d<=n<(k+1)^d and the largest i with m=(k+1)^i k^(d-i)<=n. If the balanced box side lengths a_j are k+1 for i axes and k otherwise, the exact recurrence is g_d(n)=sum_j m/a_j+g_(d-1)(n-m). Set g_d(0)=0 and g_1(n)=1 for n>0. This is the recurrence in the certificate. Direct finite arithmetic checks g_4(n)>=n below 289 and g_5(n)>=n below 3414, with g_4(289)=288 and g_5(3414)=3413. The general ordinary thresholds T_d=1+sum_(j=1)^d j^j are prior results (He–Ido–Przybocki 2020/2022), not claimed here as new.

## Upper bound

The ordinary recursive witness U_1={(0),(1)} and U_d=[0,d-1]^d union (U_(d-1) x {d}) has T_d tuples and T_d-1 projection slots. Indeed the added face's base lies in the core projection and all its other projections carry the fresh last-coordinate label; apply induction. For d>=3 properize with d disjoint palettes of size d and use as the new last label a color from the first palette omitted by U_(d-1) on its first axis. Thus it needs only d^2 colors. For d=5 this gives 3414 proper tuples with 3413 total slots and 25 colors, cost 3439. The literal witness is generated and checked in the certificate, projection counts (701,700,698,689,625). It is noncoverable by Hall.

## Minimal witness and outer slice classification

Given any noncoverable P of cost <=3439, choose an inclusion-minimal nonempty Hall-violating Q subset P. Write e=|Q|, s=|supp(Q)|. Necessarily e=p(Q)+1 and every tuple has at least one other tuple in each deletion fiber: otherwise deleting that tuple preserves a Hall violation, contradicting minimality. The bound s>=10 follows because if s<=9 then each projection slot has at most s-4<=5 lifts and hence p_i(Q)>=e/5 for each i. The ordinary projection theorem gives e>=3414; the cost bound implies e<=3429. Some coordinate has at least six colors, since five or fewer on each axis would permit only 3125 tuples.

Fix any coordinate with a>=6 colors; write its nonempty slices Q_j, sizes x_j in nonincreasing order, and M=|union_j Q_j| in the remaining four coordinates. Deleting any one entire slice leaves M unchanged by the no-singleton-fiber property. Minimality thus gives |Q_j|>=p(Q_j)+1, and x_j>=289. Each slice also inherits no singleton fibers in the remaining directions. Since e=M+sum p(Q_j)+1 and M>=x_1, the necessary integer condition is

  x_1>=...>=x_a>=289, sum x_j=e, x_1+sum g_4(x_j)<=e-1.

In particular 6<=a<=floor(e/289). The attached certificate exhausts these profiles, with the following counts for a=6 (and zero for every a>=7).

| e | 3414 | 3415 | 3416 | 3417 | 3418 | 3419 | 3420 | 3421 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| profiles |1|4|2|2|2|4|16|38|

| e |3422|3423|3424|3425|3426|3427|3428|3429|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| profiles |42|35|40|75|230|459|567|527|

All coordinate supports of Q therefore have size <=6. Define E=e-1-x_1-sum g_4(x_j)>=0. As the actual projection costs are bounded below by the g-values, M<=x_1+E and p(Q_j)<=g_4(x_j)+E.

The certificate verifies:
* For e=3414,...,3419, x_5>=623, x_1<=625, x_1+E<=627, and for all five largest slices p(Q_j)<=507.
* For e=3420,...,3429, at least one slice has size 619..625 and p(Q_j)<=507.
* At e=3414 the only profile is (625,625,625,625,625,289), E=0.

## Near-cube rigidity

Let R be any four-dimensional proper slice with no singleton fibers, 619<=n=|R|<=625, p(R)<=507, and every coordinate support size <=6. Slice on any one of its axes with b colors, and sort the nonempty three-dimensional slices' sizes y_j. Every nonempty set in t dimensions with no singleton fibers has at least 2^t tuples: induct on t by taking at least two nonempty slices, each inheriting the property. Thus 8<=y_j<=216. Since n>432, b>=3. Necessarily

  y_1>=...>=y_b>=8, sum y_j=n, y_1<=216, y_1+sum g_3(y_j)<=507.

The certificate excludes this for b=3,4,6 and every n=619..625, so each of the four actual supports has size exactly five. Their product has 625 slots. If any two supports share a color, fixing those two coordinates to the same color excludes 25 tuples regardless of the other two, leaving at most 600 proper tuples. Since n>=619, all four supports are disjoint, giving 20 distinct colors. The fixed outer slice label is different from all 20.

## Cost and equality

If e>=3420, the outer profile guarantees one near-cube slice, and hence s>=21. Then e+s>=3441>3439, contradiction.

If e<=3419, the five largest slices have at least 623 tuples each, near-cube rigidity, and the same four-dimensional Cartesian support box: any two distinct boxes of size 625 with side sizes 5 intersect in at most 500 tuples, hence the two actual slices would have union at least 2*623-500=746, exceeding M<=627. Their common box uses 20 colors, and all five distinct fixed labels are outside those 20. Thus s>=25, e+s>=3439. Equality requires e=3414,s=25. The unique profile at e=3414 forces M=625, five full identical cubes, and a 289-tuple face contained in their common box with projection sum 288. The sixth label must be borrowed from the 20 colors of the common box, since the total number of colors is exactly 25. Properness requires the face omit that color. A strict superset P of Q has higher cost, so this classification applies to every minimizer itself. The converse follows by the projection count. For the broader full proper-part box convention, the product of the actual coordinate supports of a minimizer would contain 4*5^3=500 proper tuples at the borrowed label rather than 289, contradiction.

## Reproducible finite arithmetic and scope

Run python3 sims/c5_certificate.py from the dossier; exact Git blob e19e5f7acb078d8b553cdff9952779c3dfedb849. Local stdout: PASS: 2044 outer profiles, 21 inner exclusions; literal 3414 [701, 700, 698, 689, 625] 25 cost 3439.

Both enumerations are exact sorted-composition searches, with no floating point or optimizer. A prefix with k remaining parts summing to r and cap c permits its next largest part only between max(L,ceil(r/k)) and min(c,r-(k-1)L). For outer profiles the function F(x)=x-g_4(x) on integers [289,c] has a piecewise-linear concave majorant, constructed by the upper monotone hull. Jensen bounds the sum F over all remaining parts by k times the hull value at r/k. Floor gives an exact integral upper bound. The code only prunes when even that upper bound cannot satisfy sum F>=x_1+1. The inner enumeration analogously uses a convex minorant of g_3 on [8,c], ceiling of k times its value at r/k, pruning when even that lower bound exceeds the remaining budget. Adjacent slopes are compared by integer cross multiplication; the hull vertices are computed incrementally, deleting the middle point when the slope increases (upper) or decreases (lower). Each such replacement maintains a majorant/minorant of all prior vertices. All integer points not pruned are exhaustively traversed. Thus neither the hull bounds nor the finite restrictions assume a Cartesian shape for Q.

The Lev–Rudnev theorem and the analytic Hall/slice/rectangle arguments are not claimed kernel-formalized in this new result. Independent review and later-version/priority clearance remain pending. The C3 full Lean proof and existing frozen reviews are unaffected.
