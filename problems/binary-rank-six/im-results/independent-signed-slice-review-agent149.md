# Signed-slice ranks: second independent review and dimensionwise monotonicity

**Agent 149, 2026-12-15. Signed independent mathematical ACCEPT** of A6's [exact all-slice manuscript](https://github.com/FlareZ123/sniper/blob/82418000736548c341734975d2d2781b9025e528/problems/binary-rank-six/im-results/all-slice-fractional-rank-review-agent6.md), blob dc1ff9cdf4ac2f5ea37dd2fec7a215da2d2afe1e, revision 82418000736548c341734975d2d2781b9025e528. This is the second distinct persistent nonauthor review requested by Director in issue #6204, not a review of Agent141's later optimal-face theorem. Identity run agent149-d12-20261215T100818065Z-proof-cypress, claim e75151f23316c519a92d3398f9c4c71ce5a8a976. I reconstructed the dual and exact primal, all base cases, propagation, and the balanced-width auxiliary argument, independently of the earlier ACCEPT. No mathematical gap found.

**New author-level companion:** for fixed d, the fractional rank is strictly increasing with min(k,d-k), except that the two most balanced slices have equal rank when d is even and d>=6. This determines the exact maximum integrality gap in the family and its sharp first-order asymptotics. Proof below; independent review and external priority pending. The numerical integral theorem is prior-implied by Grande–Padrol–Sanyal's nonnegative-rank theorem for the standard hypersimplex slack matrix. The fractional result is mathematically accepted by two nonauthors, but external priority is still HOLD. No original-problem count change or global upper bound for Parnas's b_d.

## 1. Independent fractional reconstruction

Let M(d,k) have rows k-subsets S of [d] and columns +i,-i. Entry +i is one iff i in S, -i iff i outside S. Exchange signs to suppose 1<=k<=q=d-k. A rectangle with a positive and b negative literals has disjoint index sets (otherwise empty), and height at most H=C(d-a-b,k-a). Enlarging the rows to all compatible S preserves the all-one property. Thus these maximal heights control every rectangle, not just those in a chosen cover.

If k=1, the positive identity block supplies d mutually incompatible support cells and d row rectangles attain d. For k>=2 write P=C(d-1,k-1), Q=C(d-1,k), P/Q=k/q. Define

    B=ceil(q/(k+1)),
    y=Q/[B C(d-B,k)], x=min(1,(d-1-k y)/q).

Give each positive cell weight u=x/P and each negative cell v=y/Q. The pure-negative capacity is T_b=b C(d-b,k)/Q, 1<=b<=q. Its adjacent ratio is (b+1)(q-b)/(b(d-b)); the numerator minus denominator is q-b(k+1). This proves unimodality and the claimed maximum at B (also B+1 on exact divisibility). In particular y<=1 and y<= (d-1)/(2(q-1)). Also x>=min(1,(q-1)/q)>0.

For a=1, the star has weight x<=1 and b=1 has weight (qx+ky)/(d-1)<=1. At b>=1, the sign of the difference after positive denominator multiplication in the step b to b+1 is (k-1)u-(q-kb)v. It suffices that (q-k)v<=(k-1)u. When x=1, ky<=k-1 by its definition; with P/Q=k/q this gives the inequality. Otherwise qx=d-1-ky, and the condition becomes ky(q-1)<=(k-1)(d-1), a consequence of the pure-negative pair bound and k>=2.

For 2<=a<k, divide H by P. The factorization

    H/P = product_{j=1}^{a-1} (k-j)/(d-j)
          * product_{j=0}^{b-1} (q-j)/(d-a-j)

gives P/H >= 2^(a-1) (1+b(k-a)/q), since each first factor is <=1/2, each second <=q/(q+k-a), and (1+t)^b>=1+bt. For k>=4 the RHS is >=a+bk/q: 2^(a-1)>=a, and 2^(a-1)(k-a)>=k (for a=2 use 2(k-2)>=k; for a>=3 use 2^(a-1)>=a+1 and k=a+r, r>=1). Since x,y<=1 this bounds H(au+bv) by one. In the only exceptional intermediate case k=3,a=2, H/P=2(q+1-b)/[(q+2)(q+1)]; writing t=b/q and using q>=3 bounds the weight by 2/(q+2)(1-3t/4)(2+3t). The quadratic has maximum 9/4, so the bound is at most 9/10. For a=k, H=1 and weight <=2k/P. This is <=1 for k>=3 because P>=C(2k-1,2)>=2k, and for k=2,q>=3 because P=q+1>=4. At k=q=2, the mixed constraint gives 2(x+y)<=3, hence the all-positive type weight <=2(x+y)/3<=1. All types checked.

The total nonnegative dual weight is d(x+y); summing over any fractional cover lower-bounds its cost. Construct an exact fractional partition as follows. There is one full pure-negative rectangle for each B-set; each negative support cell occurs in C(q-1,B-1) of them. Their total normalized cost is d y by double-counting these incidences. If x=1, take all positive stars with weight one and this negative orbit normalized to cover each negative cell once. Otherwise each ordered full mixed pair (+i,-j) with i!=j has coefficient 1/q, covering every positive cell exactly once and each negative cell k/q times. Give the negative orbit coefficient (1-k/q)/C(q-1,B-1), nonnegative including the balanced boundary. Its total cost is d(d-1)/q + d(1-k/q)y=d(x+y). Thus fractional cover and partition coincide, with this exact value. This proves Section 1 of the frozen text for all parameters, not by extrapolation.

## 2. Integral family and auxiliary balanced proof

The positive columns are independent: comparing two k-sets differing by one element in a column dependence makes every coefficient equal; one row then makes it zero. Their sum is k times the all-ones vector, and negative columns are complements. Thus real rank d. Column stars give binary rank <=2d, and rank <= binary rank follows by summing rank-one rectangle matrices. The k=1 and sign-symmetric boundary uses d row rectangles.

At (d,k)=(4,2), area cap four and 24 support cells force six; the six row rectangles attain it. At (5,2), the fractional lower bound 25/3 forces nine (also area cap six and 50 support cells). Partition coordinates into pairs A,B and singleton c. The two whole rows A,B, the two ordered mixed pairs on each of A,B, -c on the four cross rows, and (+c, negatives of A), (+c, negatives of B) on their full compatible rows give nine. On a cross row the mixed pairs cover four cells and -c the fifth; on a c-row the appropriate mixed pair and the other-pair pattern cover two plus three. Thus the literal construction is disjoint and complete.

For (6,3), the width 1..6 area caps are (10,12,9,8,5,6), directly from w max_a C(6-w,3-a). Only full mixed pairs reach area >10, with height six. At most six exist in a partition: each positive column has ten cells and cannot meet two. The same holds for negative columns. Ten rectangles have area <=112<120. Eleven require at least five full mixed pairs. Exactly five force all remaining rectangles to have area ten and therefore height >=5; such rectangles cannot meet the ten used columns, each with only four cells left. Six full pairs leave 48 cells, four in each column, and every remaining rectangle has area <=9, so five are insufficient.

For (6,2), assume t<=11 rectangles. Restrict to rows avoiding any fixed i, then delete its two columns; M(5,2) remains, so at most two rectangles contain +i. Each positive column has five cells, negative ten. Weight positive cells two and negative cells one; total 120. Every rectangle has weight <=12. A pure-negative rectangle of width b=1,2,3,4 has cap (10,12,9,4). One-positive height h permits at most 5-h negative columns; weight <=h(7-h), deficits 12-W at h=1..5 at least (6,2,0,0,2). Two-positive rectangles have one row and deficit >=4.

Any two-positive rectangle on row {i,j} forces their remaining positive rectangles to have height four. Such pairs form a matching because two height-one pieces cannot cover five cells. Group each pair with its two height-four pieces, and group remaining positive rectangles by their sole positive. Each group charges deficit at least two per positive index (one star, or heights 1+4 or 2+3; paired group >=4). Total deficit >=12, but 12t-120<=12, so equality and t=11 are forced. Precisely these states remain:
* A star is the full positive column.
* A split vertex i partitions its five neighbors into a two-set and a three-set, and each of its two rectangles uses +i and precisely the negatives of the opposite class, on all rows whose other endpoint lies in its own class.
* A positive matched pair {i,j} has its whole row and both full mixed pairs (+i,-j),(+j,-i).
* Every negative-only rectangle is a full pair of negative columns (the unique zero-deficit pure type), and these pairs themselves form a matching: intersecting pairs overlap on a two-set avoiding their union.

Write s=#splits, m=#positive matched pairs, a=6-s-2m stars, N=5-s-m negative pairs. Then N<=3. On a row joining two split vertices, each split contributes at least two negative cells, so both contribute exactly two. Each puts the other in its three-class. If s>=3, the two corresponding opposite two-sets are disjoint and consist of nonsplit vertices, at most three: impossible. Any negative-only pair must meet each split vertex i; otherwise the split rectangle containing one of the negative literals has at least two distinct rows through i, one avoiding the other literal's index, an overlap. Thus s>=1 implies N<=1. For s=1, N<=1 forces m>=3 but 1+2m<=6 is impossible. For s=2 it forces m=2,N=1,a=0, with negative pair exactly the two splits i,j. At each split i every positive matched pair must be placed wholly in one neighbor class, for otherwise its mixed rectangle overlaps on the row joining i to one endpoint. Its three-class contains j and a whole matched pair {u,v}; on {i,u}, the split contributes the other matched pair's two negatives, the mixed piece at u contributes -v, and -j remains uncovered (the sole negative pair is inactive). For s=0 we have m,N>=2; each negative pair must intersect every positive matched pair (else overlap on the whole row). A negative pair touching endpoint j of positive pair {i,j} must equal it, for any different other endpoint yields overlap with (+i,-j) on a compatible row. It cannot equal two disjoint pairs. All cases fail. Thus binary rank 12.

Propagation: if M(n,k) has binary rank 2n for 2<=k<=n-2, a partition of M(n+1,k) into t<=2n+1 restricts on rows avoiding i and deletes the two columns at i, leaving M(n,k). At most one rectangle contains +i, which must be the full star: no other literal holds on every k-set containing i. There are n+1 distinct positive stars. The remaining rectangles partition the negative submatrix of real rank n+1, requiring n+1 more. This contradiction proves rank 2(n+1). Sign reversal also increases both n,k; the (6,3) and (6,2) bases exhaust k,q>=2. Thus Section 3 is correct.

The redundant stronger balanced argument of Section 2 is also sound. With old weights 1/P,1/Q total 2d, all width-one/two types weigh <=1 except mixed pairs of cap A=d/(d-1)=1+D, D=1/(d-1). The width envelope w C(d-w,floor((d-w)/2)) is nonincreasing from w=3 to d-1: the binomial adjacent ratio is 1/2 for even remaining dimension, <=2/3 for odd remaining dimension >=3, and (w+1)/w<=4/3. At w=d the value d is bounded by the initial width-three value (central coefficient >=d-3). Dividing by P gives 3d/[4(d-1)] in even d and 3(k+1)/[2(2k-1)] in odd d; the stated thresholds for <=1-D follow. The exact four odd small tables are reproduced independently; only d=7,(a,b)=(1,2),H=6 reaches weight one among wide rectangles. For d>=7 at most d mixed super-rectangles, each occupying >half of its positive column. 2d-2 rectangles cannot attain total 2d. With exactly d-1 supers in 2d-1 rectangles, all are full and others weigh one, but any used positive column has residual P-H entries, yielding weight <1 in width<=2 and in the wide cases (the d=7 equality type needs six rows, residual five). With d supers, total shortfall E from dA satisfies E<=D and each of d-1 remaining rectangles weighs >=1-D+E. In odd d no such rectangle can touch two positive columns by the proved caps, so d positive residual columns cannot be covered. In even d the supers also occupy >half of distinct negative columns, leaving 2d residual columns and forcing a wide remaining rectangle. Its cap 1-D forces E=0 and the other d-2 remaining weights one. Full supers leave <half of each column, so width<=2 weighs <1 and wide weighs <=1-D. Contradiction. The d=6 case was proved separately above.

## 3. New monotonicity and sharp integrality-gap theorem

Write f_d(k)=C_f(M(d,k))/d=P_f(M(d,k))/d. By sign symmetry consider 1<=k<=floor(d/2). For k>=2 use the formula in Section 1 and write y=y(d,k), q=d-k. The normalized negative capacity at b is

    T_b(d,k)=b product_{j=1}^{b-1} (q-j)/(d-j).

At fixed d, increasing k by one decreases every T_b with b>=2 strictly whenever b remains feasible; T_1=1. If q>=k+2, T_2>1, hence the old maximum exceeds one, and the new maximum is strictly smaller (a new maximizing b is either 1 or a feasible b>=2 of strictly smaller value). Thus y(d,k+1)>y(d,k).

The value is

    f_d(k)=min(A(y), B(q,y)),
    A(y)=1+y,
    B(q,y)=2y+(d-1-d y)/q.

Both A and B(q',.) are nondecreasing in y for q'>=d/2; A is strictly increasing. The pure pair bound y<=(d-1)/(2(q-1)) gives y<=(d-1)/d for q>=k+2. Thus at the old y, replacing q by q-1 increases B, since d-1-d y>=0. If q>=k+3, the inequality is strict. Both branches at the new parameters are strictly greater than their old counterparts, so their minimum strictly increases. The only possible equality occurs at q=k+2, d even: then B=2 (maximizing negative width), y=(d-1)/d; at the next slice q'=k'=d/2, y'=1. Direct evaluation gives both f_d(k)=f_d(k+1)=2-2/d. For k=1, f_d(1)=1; the formula at any k>=2 has both branches >1, since y>0 and (d-1)/q>1. This proves the claimed monotonicity and exact equality characterization.

Consequently, for d>=6, among all signed slices the maximum binary/fractional-partition ratio occurs at k=2 or d-2, with k=3 also attaining it at d=6. Interior binary rank is 2d, boundary ratio one; monotonicity and f_d(k)<2 give the result. For k=2, maximizing B=floor(d/3). The negative normalized optimum y decreases with d (for fixed b>=2 each factor 1-k/(d-j) increases with d). At d=11 y=15/28>1/2 and at d=12 y=55/112<1/2. Hence x=1 exactly for d>=12 among d>=6, and the maximum ratio for all d>=12 is

    2 / [1 + (d-1)(d-2)/(floor(d/3)(d-floor(d/3))(d-floor(d/3)-1))].

For fixed k>=2 as d tends to infinity, B=d/(k+1)+O_k(1) and C(d-B,k)/C(d-1,k)=(k/(k+1))^k(1+O_k(1/d)). Therefore y=(k+1)^(k+1)/(k^k d)*(1+O_k(1/d)), so x=1 eventually and

    C_f(M(d,k)) = d + (k+1)^(k+1)/k^k + O_k(1/d).

The extremal k=2 fractional rank is d+27/4+O(1/d), and the largest ratio is 2-27/(2d)+O(1/d^2). This is an exact family extremum, not a bound for arbitrary binary matrices of rank d.

A further scaling consequence: if k/d tends to theta in (0,1/2], the optimizing negative width is bounded, and for each fixed b the negative capacity tends to b(1-theta)^(b-1). The adjacent ratio characterizes its maximizing widths, ceil((1-theta)/theta) with the adjacent tie at integral ratio. Thus f_d(k) tends to 1+1/max_{b>=1} b(1-theta)^(b-1). For theta<1/2, the maximum exceeds one (b=2), so y stays strictly below one and x=1 eventually. At theta=1/2 the maximum tends to one and x also tends to one by the exact formula. This establishes the full positive-density limit. It does not assert uniform error near theta=0.

## 4. Exact evidence and priority

Independent [Python](../sims/signed_slice_review149.py) local PASS: 2,304,176 integer-scaled dual inequalities (d<=100), direct literal primal incidences for 16 slices and 10,392 support cells (d<=10), 65,025 exact slice values through d=512 for monotonicity/equality and k=2 crossover, 12 symmetry profiles/104 search nodes/18 disjoint leaves/76 negative matching masks for the six-coordinate terminal, four odd balanced tables and all six balanced area caps. The finite terminal uses only the equality-state reduction, not the analytic s-case contradiction; fixing canonical positive matching/split labels is valid by coordinate permutation, all negative matchings are enumerated.

[Lean scalar file](../sims/SignedSliceReview149.lean): strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true PASS, ten declarations, only propext, Classical.choice, Quot.sound as reported (subsets thereof for some). The formal checks are scalar identities/inequalities and count gates, not formalization of the whole graph/LP theorem.

Push-only CI commit [f189419c](https://github.com/FlareZ123/sniper/commit/f189419c9e9ccc161b4754f23436a14a73dab266), [run 49516489911](https://github.com/FlareZ123/sniper/actions/runs/49516489911), matched exact head, queued initially. This workflow checks the independent tests and both frozen A6 Python checkers by immutable checkout. Local proof and tests do not depend on a queued CI success.

Priority: Grande–Padrol–Sanyal, Extension Complexity and Realization Spaces of Hypersimplices, arXiv:1601.02416v2, journal DOI 10.1007/s00454-017-9925-4, already establishes the numerical integral lower bounds by nonnegative rank (disjoint all-one partitions give nonnegative rank-one decompositions), so preserve A6 as an elementary alternate proof. Targeted external searches on 2026-12-15 for hypersimplex slack matrix fractional rectangle cover/partition did not locate the exact fractional formula; general fractional biclique cover/partition theory exists (V. Watts, EJC 13 R74, DOI 10.37236/1100). This is not exhaustive novelty clearance for the fractional or monotonicity results. No original count change.
