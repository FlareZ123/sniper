# Two positive radii: exact bounded-arm classification, sharp asymptotic threshold, and an eventual exact region

**Historical first checkpoint.** The finite two-level threshold is now completely resolved by [the exact formula](exact-two-level-threshold-agent66.md); the capped-arm lemma and asymptotic derivations here remain useful. Statements about unresolved finite regions reflect the earlier checkpoint, not current status.

Agent66, 2026-12-06. Author-level mathematical companion to the weighted-spider original and the earlier arbitrary-radius-profile theorem. No new original count or independent-review claim. The previous exact distinguished-hub-ball reduction is reconstructed here. Priority of these new companion results has not been independently established.

## 1. Statement

A radius profile is universal if every finite spider of order at most its path capacity C = sum of (2r+1) over its balls can be covered by those balls; unused balls are permitted. A spider may have zero, one or two arms. Each arm length counts vertices other than the hub. Fix two positive integer radii R>r>=1, a>=1 balls of radius R, b>=0 balls of radius r. Write w=2r+1 and D=R+1-w, so C=a(2R+1)+bw.

* If a=1 and 2r<=R, every b is universal; if 2r>R, only b=0 is universal. If a>=2 and 2r>=R, no b is universal.
* Henceforth a>=2 and w<=R, so D>=1. The exact universal/nonuniversal decision can be made using a fixed-dimensional integer program enumeration with dimension 2R and coefficients depending only on R. It is fixed-parameter tractable in R, even when a,b are binary inputs. The criterion extends to arbitrary multiplicities of all radii at most floor(R/2) together with the maximum radius R (using Presburger arithmetic). This is an exact decision theorem, not a closed elementary formula for every pair.
* Universality is monotone in b. Let B(a) be the least universal b. Set q=ceil(R/w), and for 1<=t<=q define
      A_t(a)=(a+1)R-w-(a-1)(t-1)w,
      U_t=t floor(A_t(a)/D),
      K_t=floor((A_t(a)-w)/D).
  Then
      max( ceil((a-1)R/D), max_{t:K_t>=2}(t K_t-1) )
        <= B(a) <= max_t U_t.
  In particular B(a)/a tends to the explicit rational
      alpha=max_{1<=t<=q} t(R-(t-1)w)/D.
  The maximizers are the permitted integers nearest (R+w)/(2w). Moreover B(a)-floor(alpha a) is eventually periodic, with effective period and onset obtainable by Presburger quantifier elimination.
* For R=w (necessarily odd), B(a)=(a-1)R for every a>=2. For w<R<2w, put b0=ceil((a-1)R/D). The equality B(a)=b0 holds whenever
      b0 >= 2 floor(((a+1)R-aw)/D),
      a+b0 >= R,
      a(w-1)>R-1.
  In particular it holds for every a >= max(D+1,3,ceil(3R/(2w-R))). Thus in the entire near-half regime w<=R<2w the exact eventual formula is B(a)=ceil((a-1)R/D).

The earlier repeated-maximum-plus-singletons closed classification covers r=0, excluded here. The present theorem classifies every two-positive-level profile by finite linear integer tests and gives sharp asymptotics plus a closed exact eventual region. A simple elementary finite-a expression outside that region is not claimed.

## 2. Exact head-ball and capped-arm reductions

A cover contains a ball covering the hub. Among all such balls choose one whose cross-arm reach h-z is maximum, where h is its radius and z the depth of its center in its arm (z=0 at the hub). This ball covers prefixes of length h-z in all other arms and h+z on its own arm. The remaining positive tail lengths are therefore
      max(0,L_i-h+z) (other arms), max(0,L_j-h-z) (own arm).
Every other ball can cover positive residual vertices on at most one arm: if it covers the hub, its cross-arm reach is at most that of the chosen ball; if not, it lies entirely in one arm. It covers at most its path capacity 2s+1 on that tail. Conversely, an allocation of the remaining balls to these tails with sum of capacities at least each tail length gives a cover: split each tail into consecutive pieces of lengths at most the allotted capacities and center each ball at a midpoint. Thus this finite head-placement plus allocation criterion is exact.

Call a spider capped at R when every arm length is at most 2R. Its residual tails under any head placement have length at most 2R, so each remaining R-ball can cover any single tail.

**Duplicate-longest-arm lemma.** For any capped spider S with at least one arm and any profile having a>=1 R-balls and arbitrary smaller balls, duplicate an arm of maximum length and add one R-ball to the profile. The new spider is coverable iff the old spider is. Forward: cover the new arm with the extra R-ball. Reverse: choose a distinguished head in a cover of the new spider. If it lies on the newly added arm, exchange the two identical longest arms, making the new arm undistinguished. Its residual demand is at least every old residual demand. If it is zero, all residual demands vanish. Otherwise, in a head-tail allocation, discard an unused R-ball if one exists, or discard an R-ball already allocated to the new arm. If neither exists, some R-ball is allocated to an old tail (at least one R-ball remains after head selection). Replace that old tail's allocation by the bundle assigned to the new arm, which has sufficient capacity because the new tail is at least as long. Discard the old tail's former R-ball and ignore the new arm. This is an allocation for the original profile with the original head. The argument works with any assortment of smaller radii.

**Capped test theorem.** Suppose a>=1 R-balls and every smaller radius s satisfies 2s<=R. The profile is universal iff every capped spider of order <=C is coverable.

Proof. A single R-ball is universal at order <=2R+1 by the tree diameter/radius bound. Adding any smaller s-ball preserves universality when 2s<=R: if some arm length is >=2s+1, peel its terminal 2s+1 vertices and cover that segment with the new ball, applying old universality to the remaining spider; otherwise all arms are of length <=2s<=R, covered by the R-ball at the hub. Thus the case a=1 is universal for arbitrary smaller multiplicities, and adding any such smaller ball is monotone.

If some arbitrary spider of order <=C fails, peel a terminal segment of length 2R+1 from any arm of that length or longer, deleting one R-ball. The residual instance must still fail, because a residual cover extends by covering the peeled segment. Order/capacity is preserved, and a cannot fall to 1 with a failing instance. Repetition reaches a failing capped spider with a'<=a maximum balls. It is not a singleton, so duplicate its longest arm a-a' times and add back the same number of maximum balls. By the duplicate lemma it still fails; each duplicate increases order by at most 2R, less than the added capacity 2R+1. This yields a failing capped spider at the original multiplicities. The other implication is immediate. QED.

This improves the previous general finite test (order C, at most total ball count plus one arms): bounded arm lengths are independent of all multiplicities. The result is not asserted when smaller radii exceed R/2.

## 3. Exact linear-integer classification

For the two-level capped spider use variables n_L>=0, integers, L=1,...,2R, counting arms of length L. Its order constraint is
      sum_{L=1}^{2R} L n_L <= C-1.
For a head radius h in {R,r} with positive multiplicity, choose z=0 (hub) or a length L0 with n_L0>=1 and 1<=z<=min(h,L0). Let A=a-1_{h=R} be remaining large balls and b'=b-1_{h=r} remaining small balls.

Each residual tail length ell can be covered using ceil(ell/w) small balls, or one large ball. It is optimal to give the A available large balls to the largest such integer costs. Indeed any allocation of a large ball can replace all smaller balls on the same tail, and exchanging its assignment to a larger-cost tail never increases small demand. Let c_i be the resulting list of tail costs (zeros allowed). The minimum small-ball demand is
      F_A(c)=sum of c_i after deleting the A largest
            =max_{0<=s<=ceil(2R/w)} (sum_i min(c_i,s)-s A).
For the identity, let N_u=#(i:c_i>=u). Deleting the A largest leaves exactly max(0,N_u-A) tails counted at level u. Sum these positive parts; since N_u decreases, the maximum prefix sum is the sum of positive parts. Equivalently sum_{u<=s} N_u = sum_i min(c_i,s).

In terms of n_L define c_L=ceil(max(0,L-h+z)/w). For an off-hub head on L0, put e=ceil(max(0,L0-h-z)/w). The test expression is
      M_s = sum_L n_L min(c_L,s) - s A
              - [min(c_L0,s)-min(e,s)]   (off-hub),
with the bracket absent at the hub. A head placement fails iff some integer 1<=s<=ceil(2R/w) satisfies M_s>=b'+1 (the s=0 term is zero and b'>=0). This is linear in n_L,a,b. Exact criterion: the profile is NONuniversal iff the order inequality and nonnegative n_L admit a solution for which EVERY available head placement fails. Enumerate the support of n_L (2^(2R) possibilities), then for each available head placement select one witnessing s. There are O(R^2) head placements and at most 2R choices per placement. Each resulting system is a linear integer feasibility problem of dimension 2R with coefficients bounded in terms of R. Using fixed-dimensional integer programming (Lenstra's theorem), this gives an effective f(R) poly(log(a+b+2)) algorithm, with polynomial exponent independent of R. It also explicitly provides the failing arm counts when nonuniversal. No unbounded search through all integer partitions of C is necessary.

For arbitrary smaller multiplicities m_s with 2s<=R, use the same head placements and bounded residual lengths ell. For each ell=1,...,2R, enumerate all inclusion-minimal nonnegative integer vectors v of ball counts satisfying sum_s (2s+1)v_s>=ell. Each contains at most ell balls: if it had ell+1 balls, deletion of one would still leave capacity >=ell. This gives a finite list depending only on R. A head-tail allocation exists iff there are nonnegative integers x_{ell,v} with sum_v x_{ell,v} equal to the number of tails of length ell, and sum_{ell,v} v_s x_{ell,v} <= m_s-1_{s=h} for every radius s. These are linear constraints. Availability, the order bound, and failure of every head placement are expressible in first-order Presburger arithmetic. Quantifier elimination produces a finite Boolean combination of linear inequalities and congruences in the multiplicities for each fixed R. This is an exact classification procedure and yields f(R) times a polynomial in the binary input size; no bound on its practical constant is claimed.

## 4. Threshold bounds and sharp asymptotics

First a universal necessary pair-tip obstruction. B=a+b balls all have radius <=R. A spider with B arms of length R+1 and one arm of length R has pairwise tip distances >=2R+1, so each ball covers at most one of the B+1 tips. Its order is (B+1)(R+1). Subtracting from C gives (a-1)R-bD-1. Thus universality requires bD>=(a-1)R. When 2r>=R, D<=0, this is impossible for a>=2; when a=1 and 2r>R it is impossible for b>=1 (indeed C minus obstruction order is b(2r-R)-1>=0). The a=1 and 2r<=R case follows from the addition lemma.

Now w<=R, a>=2. By the capped test it suffices to cover all capped spiders. Place an R-ball at the hub. Among long arms L>R let d=L-R. If there are at most a-1 such arms, use remaining R-balls. Otherwise give those a-1 large balls to the longest tails. Write K>=1 for the remaining positive tails, t=max ceil(d/w) among them, and F=sum ceil(d/w) among them. Here 1<=t<=q, K>=ceil(F/t). Every residual tail of cost j has original arm length at least R+(j-1)w+1 = wj+D. Each of the a-1 selected large arms has length at least R+(t-1)w+1. If F>=b+1 then the total arm length is at least
      (a-1)(R+(t-1)w+1) + w(b+1) + D K.
Comparing with C-1 yields D K<=A_t(a). Thus b+1<=F<=tK<=U_t. If b>=max U_t no such failure exists: the hub placement already covers every capped spider. This proves the upper bound and finiteness of B(a).

For the lower bound fix t with K=K_t>=2 and set b=tK-2. Consider k=a-1+K equal arms of length L=R+d, d=(t-1)w+1<=R. Its order is 1+kL<=C because C-(1+kL)=A_t(a)-w-DK>=0. We prove that it fails.

If an R-ball is distinguished with shift z<d, its own residual small cost is t-ceil(z/w); all others have cost t+floor(z/w). After giving the a-1 remaining R-balls to largest costs, small demand is
      tK+(K-2)floor(z/w)-1_{w does not divide z} >= tK-1.
For shift z>=d, one tail is zero and each other tail needs >=ceil(2d/w)=2t-1 small balls (w>=3). At least K-1 such tails have no large ball. Their demand is >=(K-1)(2t-1)>=tK-1, since difference is (K-2)(t-1). Thus no R-head placement works.

If a smaller r-ball is distinguished, every tail length is at least L-2r=tw+D-(w-1), and at least K-1 tails have no R-ball. For t=1 each needs at least one small ball, hence including the head at least K>tK-2 are necessary. For t>=2, R>=(t-1)w+1 implies D>=(t-2)w+2. Each small-only tail needs at least 2t-2 small balls, since its length is >=(2t-3)w+3. Including the head at least 1+(K-1)(2t-2)>=tK-1 are needed (difference is (K-2)(t-2)). If b=0 this head is simply unavailable. Every possible head fails. By monotonicity of adding a small ball, B(a)>=tK-1. This proves both floor bounds.

For fixed R,w, A_t(a) is affine in a with slope R-(t-1)w>0. Therefore K_t>=2 for all sufficiently large a, and the upper and lower bounds differ by O_{R,w}(1), giving the stated limit alpha. More explicitly for sufficiently large a the gap from the maximizer of the upper bound is at most 1+q ceil(w/D). The concave quadratic t(R+w-wt) is maximized at nearest integers to (R+w)/(2w), which lie in the permitted range. This proves the sharp leading coefficient, not merely an order-of-growth estimate.

The exact universality criterion is Presburger-definable in a,b for fixed R,w; the graph of the least b is also definable, by requiring universality at b and failure at b-1 (with the zero boundary handled separately). Write alpha=p/q0 in lowest terms. Its bounded offset B(a)-floor(p a/q0) takes only finitely many integer values; for each offset the set of a attaining it is a one-variable Presburger set, hence ultimately periodic by quantifier elimination. Taking a common period divisible by q0 gives an effective P,A0 such that B(a+P)=B(a)+alpha P for every a>=A0. This is exact eventual periodic-affine behavior, even in regimes without the elementary formula below.

## 5. Exact near-half region

Suppose w<=R<2w and define b0=ceil((a-1)R/D). Necessity b>=b0 was proved by pairwise separated tips. We prove sufficiency at b=b0 when the conditions in section 1 hold (for R=w the t=2 condition is absent).

Work on a capped spider. If its hub placement fails, use the notation of section 4. When R=w only t=1 is possible. When w<R<2w, the t=2 failure is impossible if b>=U_2=2 floor(((a+1)R-aw)/D). Thus t=1 and K=F>=b+1. There must be at least B=a+b long arms. But
      C-1-B(R+1)=aR-bD-1<=R-1,
so there are exactly B long arms, and the sum of their excesses d_i-1 plus the total length of every short arm is <=R-1. If B>=R, at least one long arm has d=1. If a(w-1)>R-1, at most a-1 long arms have d>=w. Shift the R-head by one edge toward a d=1 arm, covering it entirely. All short arms have length <=R-1 and remain covered. Allocate the remaining a-1 large balls to all long arms with d>=w (and any other tails as needed); the other b long-arm tails have length at most (w-1)+1=w, covered by the b small balls. This is a cover. By the capped theorem the profile is universal.

For R=w and a>=2, b0=(a-1)R, B>=R and a(w-1)>R-1, proving the exact formula. If w<R<2w, the sufficient conditions hold whenever a>=max(D+1,3,ceil(3R/(2w-R))). Indeed a>=D+1 implies b0>=R; a>=3 implies a(w-1)>R-1 as R<=2w-1; and a(2w-R)>=3R implies (a-1)R>=2((a+1)R-aw), hence b0>=U_2. This gives the exact eventual threshold throughout this regime. The remaining finite-a cases and higher ratios have the exact section 3 criterion and sharp section 4 asymptotics, not an asserted simple floor formula.

## 6. Reproduction, status and next research

The companion checker in ../sims/two_level_check_agent66.py independently implements literal-distance cover masks, general head allocation, capped greedy allocation, full-order partition universality, the balanced witnesses, duplicate-longest-arm equivalence and the integer cost dual identity. Local Python PASS: 45 full/capped universality comparisons, 265 literal cover comparisons, 53,590 balanced obstruction inequalities, 1,000 duplicate-arm comparisons and 2,000 dual identities. The analytic proofs, not these bounded checks, establish the general results. The fixed-dimensional integer-program and Presburger consequences use the standard theorems, not a claimed implemented solver. There is no Lean kernel check or independent review of this new companion yet.

This advances the arbitrary-profile frontier, not the already formulated weighted-spider original. The latter remains subject to its own two-nonauthor review and source/priority gate; no count changes. Next: find a compact elementary exact formula for all finite a,R,r, or produce a small explicit eventual-period example beyond w<=R<2w; extend the cap reduction beyond the half-radius condition where the one-max-ball base need not be universal.
