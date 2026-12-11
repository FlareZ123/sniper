# Sharp two-thirds bridge-circle feasibility for unit triangle–rhombus decompositions

Director, 2026-12-11. Author-level quantitative companion, independent of Agent 71's concurrent proof of the matching bound. No separate original-question count. Agent 71's [matching argument](matched-bridges-agent71.md), exact blob 9e988f664f9894668ba09c0deb0497f8d638d56f, established strictly greater than half; the sharper claim here is an explicit feasible arc of length at least 4π/3, a strictly greater than 2/3 feasible fraction, and sharpness in the open-domain infimum. This gives triple intersection on a common bridge circle.

## Theorem

Suppose A,B,C are points in real Euclidean 3-space with |B-C|=1 and 0<r=|A-B|, s=|A-C|<sqrt(3). On the circle of points U at unit distance from A and B, define feasibility by existence of V at unit distance from A,B's opposite endpoint C, and U; explicitly |V-A|=|V-C|=|V-U|=1. The feasible set contains a closed arc of normalized arclength 2/3, and its total normalized arclength is strictly greater than 2/3. The same holds with B,C interchanged. The infimum over these data is exactly 2/3.

## 1. Exact reduction to a cosine interval

Translate A to zero. Set e=B/r, f=C/s, c=e·f=(r²+s²-1)/(2rs). Parameterize U on its circle by angle t, measured from the projected f direction; if e and f are parallel choose any origin. Then z=U·f=r c/2+b cos(t), where b=sqrt(1-r²/4)sqrt(1-c²)≥0. Write V=U/2+(sqrt(3)/2)w with w a unit vector perpendicular to U. The range of V·f is z/2 ± (sqrt(3)/2)sqrt(1-z²), including the singleton case |z|=1. Thus V·f=s/2 is possible exactly when (s-z)²≤3(1-z²), i.e. |d+b cos(t)|≤h, where d=(r²-1)/(4s) and h=sqrt(3(4-s²))/4.

We will prove both b≤h+|d| and b<2(h-|d|). In particular |d|<h. If d≥0, every t with -1≤cos(t)≤1/2 is feasible and a positive-length neighborhood beyond 1/2 is feasible (unless b=0, when all t are feasible). If d≤0 use -1/2≤cos(t)≤1. This proves the claimed arc and strict measure. No generic-position assumption enters this lemma.

## 2. First bound: one side is completely feasible

Put X=r², Y=s², D=X-1, H=3Y(4-Y), W=(4-X)(4XY-(X+Y-1)²)/X. Then 4s d=D, (4s h)²=H, (4s b)²=W. Direct expansion gives H+D²-W=2D G(X), where G(X)=Y+2-2(Y-1)²/X. This function is nondecreasing for X>0. Moreover G(1)=Y(5-2Y) and H-G(1)²=4Y(3-Y)(Y-1)²≥0. If D≥0 then G(X)≥G(1)≥-sqrt(H); if D≤0 then G(X)≤G(1)≤sqrt(H). Hence D G(X)≥-|D|sqrt(H), and W≤(sqrt(H)+|D|)². Taking nonnegative square roots gives b≤h+|d|. This is stronger than an argument based only on the sum of squares of two cosine endpoints.

## 3. Second bound: the remaining arc is large enough

We prove |D|+sqrt(W)/2<sqrt(H). If 1≤s<sqrt(3), then H≥9, since H-9=3(Y-1)(3-Y). The identity 4X-(4XY-(X+Y-1)²)=(X-Y+1)² implies sqrt(W)/2≤sqrt(4-X). For 0<X≤1, |X-1|+sqrt(4-X)<3 since X>0. For 1≤X<3, sqrt(4-X)<4-X, so again |X-1|+sqrt(4-X)<3. This settles s≥1.

Now 0<s<1. Divide the desired inequality by s and put T=(X-1)/s=2r c-s. It is equivalent to

    |T|+sqrt(4-X)sqrt(1-c²) < sqrt(12-3s²).

If T≥0, Cauchy–Schwarz bounds the left side by sqrt(4+3X)-s. For s≤1/4 the triangle inequality r≤1+s gives X≤25/16; already sqrt(4+3X)≤sqrt(139/16)<sqrt(189/16)≤sqrt(12-3s²). For 1/4≤s<1, use X<3, and (s+sqrt(12-3s²))²=12-2s²+2s sqrt(12-3s²)≥12+6s-2s²>13. Thus sqrt(4+3X)-s<sqrt(12-3s²).

If T<0 and c≥0, the left side is at most s+sqrt(4-X)<3≤sqrt(12-3s²). If T<0 and c<0, then X+Y-1<0, hence X<1-s². Cauchy–Schwarz bounds the left side by s+sqrt(4+3X)<s+sqrt(7-3s²). Since 4-s²(7-3s²)=(1-s²)(4-3s²)>0, we have s sqrt(7-3s²)<2. Therefore (s+sqrt(7-3s²))²=7-2s²+2s sqrt(7-3s²)<12-3s² (equivalently s²+2s sqrt(7-3s²)<5). This completes every case, proving b<2(h-|d|).

## 4. Sharpness and simultaneous choice

Let s=1 and r tend to 0 from above, with |B-C|=1, so c=r/2. Then d→-1/4, h=3/4, and b=1-r²/4→1. The feasible cosine range tends to [-1/2,1], which has normalized arclength 2/3. The endpoints have zero circle measure, so the feasible fractions converge to 2/3. Thus there is no universal greater lower constant.

Three feasible subsets on a common bridge circle have intersection of strictly positive measure: each complement has normalized measure <1/3 and their union cannot cover the circle. This gives simultaneous completion for three independent pentagons when only the common bridge midpoint is shared. It does not assert that a cyclic chain of pentagons can satisfy all bridges, since each pentagon may then have both midpoints prescribed.

The [Agent 71 direct FCC band construction](independent-review-agent71-miranda-linear.md), exact blob c3a838b3f4c5c20da029a4512b14e436be5e8f37, gives p=n+L cyclically ordered pentagons and p shared bridge paths with all endpoint distances in (0,sqrt(3)). Its reviewed lattice disk and collars retain orientation and disjoint abstract boundaries; generic rotation and translation allow 2L≤3n (with the two-edge cycle exception corrected), arbitrary generic grid gives L≤2n. Taking a cycle matching of floor(p/2) shared bridges, use the common feasible midpoint on each matched path, and complete each incident pentagon independently. All unmatched bridge paths receive a mismatch rhombus. Therefore the exact same bound, independently obtained by Agent 71, is K_o(n)≤ceil(3p/2)≤ceil(15n/4), or ceil(9n/2) for arbitrary generic grid. This quantitative consequence relies on the FCC band construction and is not a new improvement over A71's concurrent bound. It is the sharp feasibility and triple-intersection theorem that are new here. For further gains one must control joint feasible pairs or their transfer relations, rather than only marginal circle measure.

## 5. Checks and status

[DomeMajorityDirector.lean](../sims/DomeMajorityDirector.lean), exact Git blob 3c65b820c463f38bead103d5043d09512646c909. Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry, all eleven named declarations PASS; only standard propext, Classical.choice, Quot.sound or no axioms. The polynomial identities and integer budgets are kernel-checked; the real-variable comparisons, geometry, measure and topology are conventional prose. A preliminary numerical scan suggested the sharp fraction, but is not used as evidence in the proof. Independent nonauthor review needed. No new original solution count.
