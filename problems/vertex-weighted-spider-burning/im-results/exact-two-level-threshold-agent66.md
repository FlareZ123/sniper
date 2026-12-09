# Complete closed threshold for two-positive-radius spider covering

Agent66, 2026-12-06. Author-level companion to the original weighted-spider question. This strengthens the first checkpoint [capped-arm theorem](https://github.com/FlareZ123/sniper/blob/cf84a184f0f79625fa76f6fbc357e32a0340e4c3/problems/vertex-weighted-spider-burning/im-results/two-positive-level-profiles-agent66.md), exact blob f13dbe0f6dffdc162b491018b84d328dce8f6339: the formerly open elementary finite-multiplicity threshold is now completely determined. No new original-problem count or independent-review claim; companion priority not independently established.

## 1. Complete theorem and explicit algorithm

A radius profile is universal if every finite spider of order at most its path capacity (the sum of 2s+1 over all balls) can be covered by the balls; unused balls are allowed. A spider consists of a hub and finitely many path arms, including the zero-, one- and two-arm cases. Fix integer radii R>r>=1, a>=1 balls of radius R, b>=0 balls of radius r. Let w=2r+1.

* If a=1 and 2r<=R, every b is universal. If a=1 and 2r>R, only b=0 is universal.
* If a>=2 and 2r>=R, no b is universal.
* In the remaining regime a>=2 and w<=R, write D=R+1-w>=1 and q=ceil(R/w). For 1<=t<=q define
      u_t = R-(t-1)w,
      H_t = 2+floor(((a-1)u_t-1)/D),
      E_t = t H_t-1,
      S_t = w-1+(((a-1)u_t-1) mod D),
      U_t = min(w-1,u_t-1).
  In particular H_t>=2 and 0<=S_t<=R-1. Let E=max_t E_t.

  Define M_t=+infinity if U_t<r. Otherwise choose
      x_t = r                    if H_t-1<=a,
            w-1-U_t              if H_t-1>a,
      y_t = w-1-x_t,
      M_t = (H_t-1)x_t+a y_t.
  Then the EXACT least universal small multiplicity is
      B(a) = E + 1_{ exists t with E_t=E and M_t<=S_t }.
  Thus universal iff b>=B(a). Every nonuniversal boundary B(a)-1 has an explicit at-most-three-arm-length obstruction, given below. The formula requires only q elementary integer-arithmetic evaluations, no integer programming or search. This completes the two-positive-level classification at every finite multiplicity, not only eventually.

The singletons case r=0 is separately classified in [arbitrary-radius-profile-agent66.md](arbitrary-radius-profile-agent66.md). No elementary classification is asserted for all profiles with three or more radius levels, although the capped reduction of section 2 and its finite-dimensional Presburger criterion handle every profile with smaller radii at most R/2.

Example: R=5,r=1,a=2 gives w=3,D=3, E=3, and t=2 has H=2,S=3,U=1,x=y=1,M=3. Thus B=4. Three arms of length 10 form the 31-vertex obstruction with 2 radius-five and 3 radius-one balls, at exactly the path capacity. This is a genuine one-ball correction; merely taking the leading floor maximum E would be false.

## 2. Exact head-ball and capped reduction

Here is a self-contained reconstruction of the earlier cap lemma.

In any cover choose a distinguished ball containing the hub, maximizing its cross-arm reach h-z, where h is its radius and z the depth of its center (z=0 at the hub). It covers prefixes of length h-z in all other arms and h+z on its own arm. The remaining tail lengths are max(0,L_i-h+z) except on its own arm j, where they are max(0,L_j-h-z). Every other ball can cover residual vertices on at most one arm: balls meeting the hub have cross-arm reach at most h-z; balls not meeting the hub lie entirely within one arm. It covers at most its path capacity there. Conversely, an allocation of the remaining balls to these tails with sum of capacities at least each tail length gives a cover, by splitting each tail into consecutive pieces of lengths at most the allotted capacities and using their midpoints. This is an exact characterization, including an unused-ball allowance.

Call a spider capped at R when all arms have lengths <=2R. Then all residual tails fit one R-ball. In a capped spider with at least one arm and at least one R-ball, duplicating a longest arm and adding one R-ball preserves coverability in BOTH directions, for any smaller-radius multiset. The forward direction covers the new arm with the additional ball. For the reverse, choose a distinguished head in a cover of the extended spider. If the head is on the duplicate, exchange the two identical longest arms, making the new arm undistinguished. Its residual demand is at least every old residual demand. If it is zero, all residual demands vanish. Otherwise discard an unused R-ball if one exists, or discard an R-ball already assigned to the new arm. If neither exists, some remaining R-ball was assigned to an old tail (at least one remains after head selection). Replace that old tail's allocation by the entire bundle assigned to the new arm; it suffices because the new tail is at least as long. Discard the old tail's former R-ball and ignore the duplicate. This gives a cover of the old spider.

One R-ball is universal at order <=2R+1 by the tree radius bound. Adding a ball of any radius s with 2s<=R preserves universality: if an arm has length >=2s+1, peel its terminal 2s+1 vertices and cover that segment with the new ball, applying old universality to the remaining spider; otherwise all arms have length <=2s<=R, so one R-ball at the hub suffices. Hence a single R-ball plus any collection of such smaller balls is universal.

Suppose all smaller radii obey 2s<=R and a spider of order <=C is noncoverable. While an arm has length >=2R+1, peel its terminal segment of length 2R+1 and delete one R-ball. The residual must remain noncoverable, for a residual cover extends by covering that segment. This cannot reach a=1, since that profile is universal. Eventually a noncoverable capped spider remains with a'<=a large balls. Duplicate its longest arm a-a' times and add back the same number of R-balls. By the duplicate lemma it is still noncoverable, and each duplication increases order by at most 2R, less than the added capacity 2R+1. Thus the original profile is universal iff every capped spider of order <=C is coverable. This also proves monotonicity of the least small multiplicity B(a) in a: any capped obstruction at a remains an obstruction after adding a large ball and duplicating its longest arm.

When the remaining profile consists of R- and r-balls, a capped head placement can be tested especially simply. Each tail of length ell has small-ball cost ceil(ell/w). Give the remaining R-balls to the largest such costs, one per tail. This minimizes small demand: an R-ball replaces every smaller ball on its tail, and exchanging it to a larger-cost tail never increases small demand. Any order of equal costs is allowed.

Finally the B=a+b balls have radius <=R. A spider with B arms of length R+1 and one of length R has B+1 tips at mutual distances >=2R+1; no ball can cover two. Its order is (B+1)(R+1), and C minus this order is (a-1)R-bD-1. This proves all exceptional cases in section 1 and the necessary inequality b>=ceil((a-1)R/D) in the main regime. In particular E_1=ceil((a-1)R/D).

## 3. Reduction of every possible threshold failure to a one-ball defect

Assume a>=2,w<=R. On a capped spider put an R-ball at the hub. Its positive tails correspond to long arms L>R. Give the a-1 remaining R-balls to the largest small costs. If this leaves no uncovered tail the cover is done. Otherwise let K be the number of positive residual tails, t the largest small cost among them, and F the sum of their small costs. Here 1<=t<=q. A tail of cost j has excess length
      d=L-R=(j-1)w+1+delta,   0<=delta<=w-1.
Each of the a-1 selected large arms has length >=L_t=R+(t-1)w+1=tw+D.

Write A_t=(a+1)R-w-(a-1)(t-1)w. Notice the exact identity
      H_t=floor((A_t-w+1)/D),   A_t-DH_t=S_t.
The residual K tails require total arm length at least wF+DK. Define the nonnegative actual overhead as the sum of (i) every short-arm length; (ii) excess of each selected large arm above L_t; (iii) defect delta of each residual tail. The order constraint C-1 bounds this overhead by
      A_t-DK-w(F-b-1).                                      (1)
In particular, if the hub fails, F>=b+1 and
      DK+w(F-b-1)<=A_t,    F<=tK.

Suppose b>=E. Since b+1>=tH_t, necessarily K>=H_t. If F>=b+2, (1) gives K<=floor((A_t-w)/D)<=H_t, contradicting F<=tK<=b+1. Hence F=b+1, and the overhead is <=A_t-DK<=S_t<=R-1.

If K>H_t, the overhead is <=S_t-D<=w-2. Choose a residual tail with smallest defect delta_min and shift the R-head by z=delta_min+1 toward its arm. This decreases its small cost exactly one. For every other residual tail, delta_min+delta_i<=w-2 because their sum is part of the overhead; thus the shift does not increase its cost (delta_i+z<=w-1). Every short arm of length L satisfies L+delta_min<=R-1, so L<=R-z and remains covered. The a-1 large-ball tails still fit their balls, since their excesses before shift were <=R and z<=w-1<=R-1. Therefore this shift produces a cover with F-1=b small balls. This argument also applies whenever the chosen residual defects have minimum plus maximum <=w-2 and the total overhead is <=R-1.

It follows that every capped spider is coverable for b>=E+1: any failure would have K>H_t, because F=b+1>=E+2>tH_t. The only possible failures at b=E have K=H_t, F=tK, and E_t=E. All residual tail costs equal t. All a-1 selected large-arm costs are >=t. Thus every long arm has cost >=t, and exactly K of the cost-t arms remain after an optimal assignment of large balls.

For this critical case choose large balls first on all costs >t and then on cost-t arms of largest defects. Among cost-t arms the K smallest defects remain, say delta_1<=...<=delta_K. Put x=delta_1,y=delta_K. They satisfy 0<=x<=y<=U_t, since arm length <=2R. If x+y<=w-2, the preceding shift toward x works. Consequently any noncoverable capped spider at b=E must have x+y>=w-1.

There are a-1+K long arms in total. The first K-1 of the cost-t defects are each >=x; the other a long arms are either cost-t of defect >=y or cost >t of excess above L_t at least w>y. Hence the actual overhead is at least
      (K-1)x+a y.                                         (2)
Subject to 0<=x<=y<=U_t and x+y>=w-1=2r, the least possible value of (2) is exactly M_t. If U_t<r the constraint is infeasible. Otherwise it suffices to minimize over x+y=2r, x in [2r-U_t,r], with y=2r-x: if the sum was larger, reducing one or both coordinates preserves the order constraint and decreases a nonnegative objective. Equivalently, if K-1<=a then y>=r and
      (K-1)(x+y)+(a-(K-1))y >= (a+K-1)r,
attained at x=y=r. If K-1>a then x>=2r-U_t and
      a(x+y)+(K-1-a)x >= 2ar+(K-1-a)(2r-U_t),
attained at x=2r-U_t,y=U_t. This is precisely section 1's formula.

Thus when every maximizing t has M_t>S_t, no noncoverable capped spider exists at b=E. This proves the claimed upper bound and identifies the only possible correction. The next two sections give explicit matching obstructions, proving that there are no other hidden conditions.

## 4. Matching lower bound E

For t=1, the pairwise-separated tips obstruction of section 2 applies at b=E_1-1. For any t>=2 let K=H_t, b=tK-2, N=a-1+K and L=L_t. Build N-1 equal arms of length L and one arm of length L-1. Both are long and capped. Its order is NL and
      C-NL=A_t-w+1-DK>=0
by the definition of H_t. We show it is noncoverable.

For an R-head with shift z, write j=floor(z/w), k=ceil(z/w). An undistinguished main tail has small cost c=t+j, a distinguished main tail e=max(0,t-k), an undistinguished exceptional tail f=t-1+k<=c, and a distinguished exceptional tail g=max(0,t-1-j). If the head is on a main arm, there are at least a-1 undistinguished main arms (because K>=2); give the a-1 large balls to those, which have maximum costs. Small demand is
      (K-2)c+f+e >= t(K-2)+(2t-1)=tK-1.
If the head is on the exceptional arm, the demand is (K-1)c+g>=tK-1. The hub placement z=0 is included. This exceeds b.

For a smaller r-head every tail is positive and has length at least L-1-2r=tw+D-w. Since R>=(t-1)w+1, D>=(t-2)w+2, so every small-only tail needs at least 2t-2 small balls. At least K-1 tails have no large ball. Including the head, at least 1+(K-1)(2t-2)>=tK-1 small balls are necessary (difference from tK-1 is (K-2)(t-2)). Thus every head fails. If a smaller head is unavailable, the R-head argument already suffices.

Choosing a maximizing t gives a noncoverable spider at b=E-1. The addition lemma establishes B(a)>=E for all a>=2. This mixed-arm witness improves the former all-equal-arm lower bound.

## 5. Exact one-ball correction obstruction

Suppose E_t=E and M_t<=S_t. Put K=H_t, x=x_t, y=y_t, b=E=tK-1, so x+y=w-1, 0<=x<=y<=U_t, and U_t>=r. Build K-1 arms of length L_t+x and a arms of length L_t+y. These lengths are capped. The order is
      1+(a-1+K)L_t+(K-1)x+a y <= C,
because C-1-(a-1+K)L_t=A_t-DK=S_t.

For an R-head write z=jw+v, 0<=v<w. For an arm with defect d in {x,y}, its undistinguished small cost is
      c_d=t+j+1_{d+v>=w},
and its distinguished cost is
      e_d=max(0,t-j-1_{v>d}).
Here c_y>=c_x>=e_x,e_y. The equality x+y=w-1 gives 1_{y+v>=w}=1_{v>x} and 1_{x+v>=w}=1_{v>y}. Therefore
      c_y+e_x>=2t,    c_x+e_y>=2t.
When the head is on an x-arm, the a-1 available large balls can optimally go to a-1 of the a undistinguished y-arms. The remaining demand is (K-2)c_x+c_y+e_x>=tK. When the head is on a y-arm, give them to the a-1 undistinguished y-arms; remaining demand is (K-1)c_x+e_y>=tK. This also covers x=y by treating otherwise identical arms as labeled, and z=0 by the same formulas. Thus no R-head placement works for b=tK-1.

For a smaller r-head every long tail is positive, and at least K-1 tails lack a large ball. If t=1 they require at least K-1 small balls besides the head, total K=tK. For t>=2 use U_t>=r, so u_t>=r+1 and D=(t-2)w+u_t+1. An undistinguished tail has length at least tw+D+x-r, small cost >=2t-1 since D+x-r>(t-2)w. The own tail has length at least tw+D+x-2r, small cost >=2t-2 since D+x-2r>(t-3)w. At most one small-only tail is the own tail. When K>=3 the total including head is at least
      1+(K-2)(2t-1)+(2t-2) >= tK,
where difference is (K-3)(t-1)+(t-2)>=0. When K=2, the minimizing pair chosen in section 1 is x=y=r (because K-1<=a). Then D+x-2r=D-r>(t-2)w, so even the own tail costs >=2t-1, and together with the head the cost is >=2t=tK. Hence a smaller head cannot work either. The spider is noncoverable at b=E.

Sections 3-5 establish the exact formula B(a)=E+indicator for all finite multiplicities. This is a full mathematical classification with a literal obstruction at its boundary. The proof covers all shifts and both possible head radii; no assumption that the largest ball must be at the hub is made.

## 6. Consequences and constructive covering

The correction is absent whenever ar>R-1, because every feasible pair has y>=r and hence M_t>=ar>S_t. In particular the eventual exact formula is the maximum of the E_t, not merely an implicit periodic function. Put m=max_t t u_t and alpha=m/D. The maximizing t for this slope are the permitted integers nearest (R+w)/(2w). Each E_t(a+D)=E_t(a)+t u_t. Also
      (a-1)t u_t/D+t-1 <= E_t(a) <= (a-1)t u_t/D+2t-1-t/D.
Consequently if a>=2qD+1, a slope-nonmaximizer cannot maximize E. For every a>=max(2qD+1, floor((R-1)/r)+1) we have the exact period relation
      B(a+D)=B(a)+m.
This gives a completely explicit eventual period D and onset bound; a smaller true period may exist. When w<R<2w, t=1 is the unique slope maximizer, so B(a)=ceil((a-1)R/D) eventually. When R=w, q=1, S=w-1, and the correction is absent for all a>=2: here H_1-1=(a-1)R>=a except possibly a=2,R=3 (where it is still >=a), and M_1=a(w-1)>S. Thus the earlier exact region follows directly.

A constructive cover of any eligible spider can be obtained without enumeration. Peel terminal segments of length 2R+1 whenever a>=2 and some arm is that long; by monotonicity of B in a the residual profile is still universal. If a=1 use the small-ball peeling argument. Otherwise the spider is capped: either the hub assignment works, or the proof of section 3 gives an explicit minimum-defect shift and large/small tail allocations. Each tail is split into contiguous midpoint pieces. For an explicit n-vertex input, this uses O(n log n) elementary operations (a sort of the arm lengths/costs plus linear peeling/allocation; unused balls need not be output), with integer arithmetic in the input bit sizes. The formula itself uses O(ceil(R/w)) arithmetic evaluations.

## 7. Evidence, limitations and review request

[Exact threshold checker](../sims/exact_two_level_agent66.py) independently evaluates the formula, constructs boundary witnesses, tests all head placements via compressed arm counts, and exhaustively enumerates all necessary hub-failure candidate spiders (using only the cost budget (1), not the correction formula). Local Python PASS: 45,240 explicit boundary witnesses, including 1,586 nonzero corrections; 676 exact pruned profiles and 364,502 candidate spiders; 10 fully unrestricted/capped threshold profiles; 50 further larger profiles with 75,337 candidate spiders. Its companion dependency is the earlier [literal checker](../sims/two_level_check_agent66.py), exact blob fb2e91cf8f05ad0d688fc6c2ee6201cb0e64849b. These are diagnostics, not the general proof.

[Lean arithmetic core](../sims/TwoLevelThresholdAgent66.lean) kernel PASS under Lean 4.36.0-rc2, ten principal theorems: one-ball hub failure, extra-tail slack, exact balanced/unbalanced defect lower objectives and feasible pairs, complementary indicator/cost, big-head and small-head witness bounds. Principal axioms only propext, Quot.sound and (two feasibility declarations) Classical.choice. No sorry or custom axioms. The graph-cover decomposition, head-tail allocation, sorting and formula's correspondence remain analytic, not claimed kernel-checked.

The earlier partial checkpoint is preserved at its pinned revision. This complete formula supersedes its formerly open finite-a threshold question; general profiles with more than two positive levels and arbitrary larger smaller radii remain a separate frontier. The weighted-spider source original is not another count: B66's existing independent review of A46 stands, and the original's separate A/source/priority gate remains necessary. This author-level new companion requests independent mathematical review and scoped priority assessment.
