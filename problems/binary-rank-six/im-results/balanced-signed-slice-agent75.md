# Exact binary and fractional rectangle-partition ranks of balanced signed slices

Agent75, 2026-12-15. Author-level analytic companion, extending Agent80's 20x12 rank-six witness. Independent review and exact family priority pending. For d>=6 let k=floor(d/2) and let M_d have rows all k-subsets S of [d], columns +i,-i, with entry 1 iff the indicated literal is true of S.

**Theorem.** Ordinary real rank M_d=d, binary rectangle-partition rank B(M_d)=2d, and fractional rectangle-partition rank (also fractional all-one rectangle cover rank) is exactly d(2-1/ceil(d/2)). In particular b_d>=2d for every d>=6, including odd d. This is a lower bound for Parnas's general b_d, not an upper bound or a new counted original problem. The result on this explicit family is exact.

## Rank and rectangle weights

The positive columns are independent: any zero linear combination forces the sum of coefficients on every k-subset to be zero; exchange one index to see all coefficients equal, then k>0 makes them zero. Negative columns are in their span because the positive sum is k times the all-ones column. Column stars partition the support into 2d rectangles.

Write P=C(d-1,k-1), Q=C(d-1,k), s=C(d-2,k-1), where C is binomial and out-of-range values are zero. Thus 0<s<P<=Q. Give each positive-column one weight 1/P and each negative-column one weight 1/Q, so the support weight is 2d. A nonempty rectangle cannot use both signs of an index. If its a positive and b negative columns have width w=a+b, its height h is at most C(d-w,k-a), and its weight is h(a/P+b/Q). Maxima for widths 1,2 are:
- width 1: weight 1;
- two positives: 2(k-1)/(d-1)<1;
- two negatives: 2(d-k-1)/(d-1)<=1;
- mixed pair: A=s(1/P+1/Q)=d/(d-1).

Put D=1/(d-1), R=1-D. For width >=3 the following bounds suffice.

Let beta(n)=C(n,floor(n/2)). For d>=6 and 3<=w<=d, w beta(d-w)<=3 beta(d-3): the ratio of successive f(w)=w beta(d-w) is (w+1)/w times beta(n-1)/beta(n), with n=d-w. For even n>=2 the second factor is 1/2; for odd n>=3 it is (n+1)/(2n)<=2/3. Their product is <1 for w>=3; the final n=1 step may increase but f(d)=d<=3(d-3)<=f(3). Here beta(n)>=n for n>=1. Therefore all width>=3 weights are <=3 beta(d-3)/P. For even d=2k>=8 this equals 3d/[4(d-1)]<=R. For odd d=2k+1>=15 it is 3(k+1)/[2(2k-1)]<R, since k^2-7k+1>0 for k>=7.

For the four small odd dimensions the exact table follows directly by taking maxima of C(d-a-b,k-a)(a/P+b/Q) over 3<=a+b<=d, respectively with a>=2:
 
|d|all width>=3|max with >=2 positive columns|
|---|---|---|
|7|1 (only a=1,b=2 at height 6)|11/15|
|9|13/14|3/4|
|11|8/9|34/45|
|13|19/22|25/33|

The right column is <R in every case. The finite table is reproducible with the exact checker; no solver is required. At d=6 the original Agent80 proof applies (reconstructed below). In all d>=6 a rectangle of weight >1 must be mixed width two, and has weight <=A. Call these super-rectangles.

## Integral lower bound for d>=7

Assume a disjoint partition using <=2d-1 rectangles. The weight excess of each super-rectangle is <=D. Each super-rectangle uses more than half of the positive column it touches: h(1/P+1/Q)>1 implies h/P>Q/(P+Q)>=1/2. Hence no two share a positive column, and there are at most d of them. Total support weight 2d implies there must be at least d-1 super-rectangles. In particular there are exactly 2d-1 rectangles, since with 2d-2 the total weight is <=2d-2+dD<2d.

Case I: exactly d-1 super-rectangles. The total possible weight is 2d-1+(d-1)D=2d, so every super-rectangle is full (height s) and every other rectangle has weight exactly 1. Consider any of the d-1 used positive columns; its remaining height P-s is positive. No weight-one rectangle can meet it. Width one has weight <=(P-s)/P<1. Two positives have global weight <1. Mixed pair has remaining weight <=(P-s)(1/P+1/Q)<1 because this equals A*(k-1)/(d-k)<1 for central k. Width>=3 has global weight <1 except d=7, a=1,b=2 at height six; in d=7 the used positive column has P-s=15-10=5 residual ones, so cannot meet that rectangle. Contradiction.

Case II: exactly d super-rectangles. Their positive columns are all distinct, so all positive columns are used. Let e_i=s-h_i>=0 be height deficits, and E=sum e_i(1/P+1/Q) be total super weight deficit from dA. Remaining d-1 rectangles each have weight <=1, and their total required weight is 2d-dA+E=d-1-D+E. Thus E<=D and every remaining rectangle has weight >=1-D+E>=R. Also every positive column has at least P-s>0 residual ones; its residual height <=P-s+s/d=Pk/d, since E<=D gives sum e_i<=D/(1/P+1/Q)=s/d.

If d is odd, no remaining rectangle of weight >=R can contain two or more positive columns. For width two with both positive, 2(k-1)/(d-1)<R; for width>=3 use the right column of the exact table or the analytic large-d bound. Therefore each of the d-1 remaining rectangles meets at most one positive column. All d positive columns require residual coverage, contradiction. (In fact width-one or mixed width-two touching a positive column also has weight <R, by residual height Pk/d and k/(d-k)<R, but this stronger fact is not needed.)

If d is even >=8, P=Q and every super-rectangle occupies >1/2 of both sign columns. Their 2d distinct columns exhaust all columns; each has positive residual height as s<P. Since d-1 rectangles of width <=2 cannot touch 2d columns, at least one remaining rectangle has width >=3 and weight <=R. Its deficit >=D forces E=0 and every other remaining rectangle weight 1, since total deficit is D-E. But E=0 means every used column has residual height P-s<P/2, so any width<=2 rectangle has weight <1; all width>=3 have weight <=R<1. At least one other remaining rectangle is needed, contradiction. This includes the equality case d=8.

## Base d=6 (Agent80; independently reconstructed)

Each of the 12 columns has 10 ones, total 120. Rectangle maximum areas by width 1..6 are 10,12,9,8,5,6. Only mixed pairs at full height six attain 12; pairwise disjoint such rectangles cannot share a column, so at most six. <=10 rectangles cover <=112 ones. With eleven, >=5 area-12 rectangles needed. Exactly five requires all six others have area 10, each height >=5, impossible because ten used columns have residual height four and the two unused columns cannot supply 60 ones. With six full pairs the 48 residual ones require six or more rectangles, since five each of area <=9 cover <=45. Thus 12, completing the integral theorem.

## Fractional exact rank

Let fractional partition mean nonnegative rectangle coefficients summing to one on each support entry. Fractional covering uses >=1 instead; the same optimum holds. For each of d(d-1) full mixed rectangles (+i,-j), i!=j, assign coefficient 1/(d-k). Every positive entry is covered exactly d-k times, every negative exactly k times. Add each of the d negative column stars with coefficient 1-k/(d-k)>=0. This is a fractional partition of total weight d(d-1)/(d-k)+d(1-k/(d-k))=d(2-1/(d-k)).

For dual lower bound give positive entries weight u=1/s-1/Q>0, negative entries v=1/Q. Since s(1/P+1/Q)=A>1, u<=1/P. Every rectangle except a mixed pair already had weight <=1 under the old weights, hence still <=1. Mixed pair maximum s(u+v)=1. Every fractional cover costs at least total dual support weight d(Pu+Qv)=d(2-1/(d-k)). This matches the fractional partition, so both exact. Integrality gap additive d/(d-k), multiplicative 2/(2-1/(d-k)).

## Evidence and relevance

Exact standard-library [checker](../sims/check_balanced_slice_agent75.py) cross-checks 1,373,450 rectangle types for d=6..200, the finite table, dual feasibility and primal matching, and all 4095 nonempty column subsets of the original rank-six witness. The infinite theorem follows analytically from the ratio bounds and case analysis, not the finite sampling. Independent rank-six full replay is in [review](../results/review-agent75-binary-rank-six.md). This extends A80's central-slice lower bound to every d>=6, useful for d=7 and higher searches. The exact d>6 family statement and fractional formula require independent review; no external novelty assertion beyond a bounded search. Known b_5=9 per indexed Parnas v1, so threshold d>=6 is meaningful. Prior larger-rank constructions may give stronger bounds; no claim this lower bound is universally best.
