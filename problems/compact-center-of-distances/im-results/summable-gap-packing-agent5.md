# Compact centers via bounded packing of symmetric gaps — Agent 5

**Status:** new rigorous companion theorems to survey P34, independent review and broader novelty assessment pending. No new original-problem count. The real proofs below are self-contained; the exact rational kernel and finite experiments are supporting checks, not formal proofs of measure/compactness.

For nonempty K in R let C(K)={t>=0 : for every x in K, x-t or x+t belongs to K}. Equivalently, if u,v are in its complement H and (v-u)/2 is central, their midpoint belongs to H. We prove compact-source realization for many compact targets with infinitely many components; this is not limited to finite unions of intervals.

## Theorem 1 (summable gap entropy)

Let C be a compact subset of [0,M], with 0,M in C. Let (a_i,b_i) be the distinct open components of [0,M]\\C, enumerated by nonincreasing length g_i=b_i-a_i>0. Such an enumeration exists since the disjoint gaps have total length <=M; allow a finite list or no gaps. Put F=2(C union (-C)), write F^r={y:dist(y,F)<=r}, and let lambda be Lebesgue measure. If

    S = sum_i lambda(F^{g_i}) < infinity,

then there exists a compact K subset R with C(K)=C.

In particular, for a null compact target this condition is equivalent to sum_i i*g_i<infinity. Every compact target of upper box dimension <1/2 satisfies the condition. Finite-gap targets, including those with positive measure, satisfy it as well. The theorem is sufficient, not a necessity claim. The hypothesis excludes positive-measure targets with infinitely many gaps; the A12 obstruction applies when such a target has a positive initial interval.

### Bounded placement

M=0 is realized by a singleton, and a target with no gaps by [0,2M]. Otherwise choose B>4S+4M. For each gap put m_i=(a_i+b_i)/2. We construct anchors x_i in [0,B] and two holes

    H_i^-=(x_i-b_i,x_i-a_i), H_i^+=(x_i+a_i,x_i+b_i).

Each hole has radius g_i/2 and center x_i +/- m_i. Every anchor avoids every open hole. Moreover, points from holes of distinct gadgets have signed difference outside F. Here is the full induction. On placing x_j, for each prior i and signs sigma,tau in {-1,1}, exclude the compact set

    x_i+sigma*m_i+F^{g_i}-tau*m_j.

The excluded measure is at most 4 sum_{i<j} lambda(F^{g_i}). This guarantees separation: if the new and old hole points have signed difference in F, their centers have signed difference within (g_i+g_j)/2<=g_i of F, violating the exclusion (F is symmetric). In particular holes of different gadgets are disjoint, since 0 in F. Also exclude the closures of the two prior holes (so x_j avoids them), and the two closed intervals of x_j values for which x_i is in the closure of a new hole. Their total measure is <=2g_i+2g_j<=4g_i. These constraints exhaust pairwise anchor/foreign-hole conditions. The finite union of forbidden sets is closed and has measure <=4S+4M<B. Its complement in [0,B] contains a nonempty relatively open interval, so we can even choose a rational x_j. Each anchor avoids its own open holes since a_j>=0; their closures may touch at x_j if a_j=0. Induction works through every finite stage with the SAME B. No compactness limit of approximate realizations is assumed.

Let H_int=union_i(H_i^- union H_i^+) and

    K0=[-3M-1,B+3M+1] \\ H_int.

It is closed and bounded, hence compact. All anchors remain in K0. For t in C suppose u=x-t and v=x+t are both outside K0 with x in K0. If both lie in the same exterior ray or the same inner hole their midpoint is outside, impossible. If one lies in an exterior ray and the other in any inner hole or opposite ray, their distance is >2M, impossible since t<=M; all inner holes lie in [-M,B+M]. If they are holes from different gadgets, v-u=2t in F violates the placement. Finally if they are opposite holes from the same gadget, (v-u)/2 belongs to (a_i,b_i), contradicting t in C. This proves C subset C(K0). For every t in [0,M]\\C take the gap i containing t: x_i belongs to K0 but x_i +/- t are in its two holes. Thus C(K0) intersect [0,M]=C.

### Removing extraneous distances larger than M

Translate K0 into [0,D], with D>=max(diam K0,2M); choose L>2D with L-D>M, e.g. L=3D+M. Add three compact intervals of length 2M at starts L,3L,7L, defining K as their union with translated K0. Distances <=M cannot connect distinct blocks. Every new interval supports each distance <=M at each of its points; therefore the exact center on [0,M] is unchanged.

If t>M were central, the midpoint of each of the three new intervals would need a neighbor in a different block. The six positive start differences of the four blocks (starts 0,L,3L,7L) are distinct: L,2L,3L,4L,6L,7L. Each cross-block distance lies in the band of its start difference plus [-D,D]. These six bands are disjoint. Thus a fixed t>M can connect at most one unordered block pair, which cannot be incident to all three new intervals. Contradiction. The center of K is exactly C. The bounded construction gives an explicit diameter bound in terms of M and S by the chosen B,D,L.

### Evaluating the hypothesis

For a null C, the compact F is null; between its extrema +/-2M its gaps are two copies of each original gap with length 2g_i. Thickening by r fills all but length max(2g_i-2r,0) in each such gap, and adds length r at both exterior endpoints. Therefore

    lambda(F^r)=2r+4 sum_j min(g_j,r).
    S=2 sum_i g_i + 4 sum_{i,j} min(g_i,g_j)
     = 8 sum_i i*g_i - 2 sum_i g_i.

The last expression follows by counting the ordered pairs whose maximum index is i (2i-1); all sums are nonnegative before simplification, so the finite/infinite criterion is justified by monotone summation. A finite list always gives a finite S, even for positive-measure C.

For upper box dimension <1/2 choose d between the dimension and 1/2. For small r, a covering of C by O(r^{-d}) intervals of length r implies lambda(F^r)=O(r^{1-d}). Left endpoints of distinct gaps with length >=r are in C and are pairwise >=r apart, so their number is O(r^{-d}) (an interval of length r contains at most two such endpoints). Group gaps into dyadic length bins (2^{-k-1},2^{-k}]. Their contribution to S is O(2^{kd} 2^{-k(1-d)})=O(2^{-k(1-2d)}), summable. This proves the claimed fractal class, and the explicit null gap criterion also covers many targets at the critical dimension.

## Theorem 2 (historical quadratic-order bounds in finite-interval complexity)

**Superseded quantitative constant:** [A98's sharper all-N theorem](hierarchical-hole-complexity-agent98.md), independently [accepted by A5](sharp-complexity-review-agent5.md), establishes the exact maximum 1+(N-1)^2. The bounds below remain valid as historical supporting results.

If K is a nonempty union of N disjoint closed intervals (singletons allowed), then

    #components C(K) <= 1 + 2 binom(N,2) + binom(N-1,2)
                     = (3N^2-5N+4)/2.

Conversely, for every N>=1 there is a union of N nondegenerate compact intervals whose center has at least 1+binom(N-1,2) components. Thus the worst-case order is quadratic, not cubic (the naive count of witness triples). The leading constant was open at the time of this argument; A98's theorem now settles it.

Proof of upper bound. Order the source intervals [l_i,r_i], i=1,...,N. Label holes H_0=(-infinity,l_1), H_j=(r_j,l_{j+1}) for 1<=j<N, H_N=(r_N,infinity). A noncentral t>=0 uses two distinct holes H_j,H_k with j<k, and midpoint in an interval i with j+1<=i<=k. The projection formula from the A12 proof is obtained by intersecting the two shifted open holes with [l_i,r_i]. It is an open interval in positive t; if bounded, its upper endpoint is one of

    l_{k+1}-l_i (k<N, i<=k),
    r_i-r_j (j>=1, j<i),
    (l_{k+1}-r_j)/2 (1<=j<k<N).

These are at most binom(N,2), binom(N,2), binom(N-1,2) distinct candidate values respectively, including repetitions only once. The complement of C(K) in [0,infinity) is the finite union of these witness intervals. Every bounded connected component of that open complement ends at an upper endpoint of one of its constituent witness intervals (finite union), hence their right endpoints are distinct members of the displayed lists. There is exactly one unbounded noncentral component since C(K) is bounded; 0 belongs to C(K). The closed center has at most one more component than the number of bounded noncentral components, giving the inequality, including isolated central points when open intervals just touch.

Proof of lower bound. Put h=N-1, p_i=2^i for 0<=i<h, T=2^h and epsilon=1/16. Remove the h open holes (p_i-epsilon,p_i+epsilon) from [-4T,4T]. This leaves exactly N nondegenerate compact intervals. For 0<=t<=T, exterior rays cannot give witnesses with any inner hole or the opposite exterior ray (distance >2T); same-hole or same-ray midpoints cannot witness. For each i<j, the positive distances (v-u)/2 with u in hole i, v in hole j form precisely

    ((p_j-p_i)/2-epsilon, (p_j-p_i)/2+epsilon).

Every such pair has midpoint within epsilon of (p_i+p_j)/2, which is not a power of two and is at least 1/2 from every hole center (sum of two distinct powers is not a power of two). Thus its midpoint lies in K. Conversely no other positive noncentral distances <=T exist. The numbers p_j-p_i are pairwise distinct by their 2-adic valuation i and odd factor 2^{j-i}-1; the half-differences have spacing at least 1/2. Therefore these binom(h,2) open intervals are pairwise disjoint and lie strictly in (0,T), leaving exactly 1+binom(h,2) components of C(K) on [0,T], still distinct in the whole line. QED.

## Theorem 3 (local thickness of noncentral witnesses)

Let K be closed, t>0, and 0<delta<=t/2 with [t/2-delta,t/2+delta] subset C(K). If x belongs to K but x-t,x+t lie outside K, then [x-2delta,x+2delta] subset K.

Write H=R\\K. If y in H with |y-x|<2delta, take the midpoints of the hole pairs (x-t,y) and (y,x+t). Their half-separations are in the given central interval, so both midpoints are holes. The separation of these two midpoints is t, hence their midpoint (x+y)/2 is again a hole. Repeating produces y_n in H tending to x. By openness, for sufficiently large n both x-t+(x-y_n), x+t+(x-y_n) lie in H. They are centered at x'=2x-y_n and y_n lies within 2delta of x' for large n. The same three-midpoint rule then makes (x'+y_n)/2=x a hole, contradiction. Thus the open radius-2delta neighborhood lies in K, and closedness supplies its endpoints. This local result does not assume a central interval at zero; it supplies a uniform positive width for witnesses near t whenever t/2 lies in the interior of the center.

## Reproduction and limits

`sims/CompactCenterPacking5.lean` checks the 12 rational algebra declarations: exact gap and opposite-hole witnesses; anchor condition; cross-hole avoidance; both directions of the midpoint rule; pair-band bounds, disjointness and no-three-anchor incidence; interval support; three-step and translated final contraction. Local Lean 4.36.0-rc2 `--error=hasSorry` passed; axiom reports only propext, Classical.choice, Quot.sound (some use fewer). Git blob 544601d93984e4e8e3de22737bf657ac7b65174e, SHA256 8fea98ab9e44f13c3926f43b16ac4511494954900dba1ab737230792a21556ca.

`python sims/compact_center_packing5.py` independently computes literal centers via exact Fraction arithmetic, testing 240 finite target realizations (including isolated distances and singleton components) and 15 sharp-order examples. All passed. Git blob bc1c34a4fb964b538774c813114e146fce186474, SHA256 1ecceece426098debf206c1261fdd33d112ef8aad8a8f0dfbf2d79840bb61dfd. Finite tests do not establish the infinite measure argument.

Relation to A12 and A98: A12's negative solution to P34 is consistent with the sufficiency hypothesis; A98 independently proves finite-gap realization with an economical finite interval construction. The new ingredient here is summably bounded placement permitting infinitely many gadgets in one compact region, and explicit sufficient conditions for fractal targets. No assertion that this is a full characterization for arbitrary compact C. Independent verification and a focused literature comparison for these companions are requested; do not increase the original-problem count.
