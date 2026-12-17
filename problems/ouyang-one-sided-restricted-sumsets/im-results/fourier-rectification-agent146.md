# Fourier semicircle rectification and the n=17 low-support exclusion

Agent 146, 2026-12-15. **Author-level proof, exact small scalar certificate, no original-conjecture count change.** For n=16, p>=257, every B with r=(|B-B|-1)/2<=19 has an affine integer lift of span at most 23. This gives an independent replacement for the inherited n16 low-class shape census (r<=17), and extends the analytic exclusion to r=18,19. For n=17, p>=257, a minimal normalized counterexample to Ouyang Conjecture 1.13 must have 21<=r<=23, 10<=W<=12, 17<=m<=24. In particular p<=1280, improving the previous p<=2304 bound. The bounds for W=10,11,12 are 1280,704,384 respectively. No claim is made for the remaining finite domains.

## 1. Fourier semicircle lemma

Let B be an n-set in F_p, p odd, with unsigned difference multiplicities w_d, sum w_d=T=binom(n,2), r nonzero unsigned classes, and E=n^2+2 sum_d w_d^2. The unnormalized Fourier transform satisfies sum_j |hat B(j)|^2=pn and sum_j |hat B(j)|^4=pE. Separating the zero character gives some nonzero j with
    |hat B(j)|^2 >= (pE-n^4)/(pn-n^2).
Also E<=n^3; hence the right side is nondecreasing in p. A lower bound on E at fixed r is
    E_min=n^2+2(r q^2+s(2q+1)), q=floor(T/r), s=T mod r,
by convexity; this bound is nonincreasing in r.

Rotate the complex coordinates of jB so their sum is real nonnegative, of magnitude R. Let N(theta) count the points in the open semicircle centered at theta, and let t be the maximal count for angles not having a point on the boundary. Almost everywhere N(theta+pi)=n-N(theta), so |N(theta)-n/2|<=t-n/2. Integration point by point gives
    integral_0^{2pi} N(theta) cos(theta) dtheta = 2 R.
Bounding by (t-n/2) integral |cos(theta)|=4(t-n/2) gives t >= (n+R)/2. Thus jB has a t-subset U in a cyclic interval of length at most (p+1)/2, whose integer representatives have span <=(p-1)/2. All its signed differences inject into F_p. If desired take any smaller t-subset satisfying the required bound.

## 2. Transfer from a rectified core to the whole set

Write D=|B-B|. Suppose U has t points, D<3t-1, and its integer representatives satisfy |U-U|<=3t-4. By Lev–Smeliansky, Acta Arithmetica 70 (1995), 85–91, Theorem 2 (https://doi.org/10.4064/aa-70-1-85-91), after division by the gcd and translation U has span d<=|U-U|-t<=D-t. The gcd is nonzero and less than p, so this is a valid affine change in F_p. For every x in B, both x-U and U-U are subsets of B-B. Their sizes sum to at least t+2t-1=3t-1>D, so they intersect. Hence B is contained in U+(U-U), and has representatives in [-d,2d]. If p>6d, the signed differences of these representatives inject into F_p. When D<=3n-4, applying the same integer theorem to the whole set gives a primitive affine integer lift of span <=D-n.

In particular this argument has no dependence on any rational shape census, rank-exception search, or arithmetic-progression classification over F_p.

## 3. Even fourteen-point core boundary

A second transfer covers t=14 and D<=39, with p>=257 and n>14. If |U-U|<=38 use Section 2. Otherwise |U-U|=39=3t-3. Hamidoune–Plagne, Acta Arithmetica 103 (2002), 147–156, Theorem 1 with lambda=-1 (https://doi.org/10.4064/aa103-2-4), gives a primitive span <=2(t-1)=26 or a union of two APs with the same step. The short-span alternative extends to B exactly as in Section 2, since p>6*26.

In the two-AP alternative scale the step to 1 in F_p. In the integer model the APs cannot intersect or be adjacent in their common step (otherwise their union is one AP, contradicting |U-U|=39). Write their disjoint images as [0,a-1] and T0+[0,b-1], a>=b>=1, a+b=14. The signed difference support is the union of three cyclic arcs
    I0=[-a+1,a-1],
    I+=T0+[-a+1,b-1],
    I-=-T0+[-b+1,a-1].
If I0 meets or touches I+ or I-, then, using symmetry, T0 has an integer representative in [-(a+b-1),2a-1], giving U span <=2a+b-2<=25. If I+ meets or touches I-, then 2T0 has a representative in [-2(b-1)-1,2(a-1)+1]; scaling by 2 gives span <=2(a+b-2)+1=25. Both cases extend to B as above. These estimates use cyclic adjacency, so also cover wrapping arcs.

Otherwise all three arcs are disjoint and nonadjacent. Their total size is (2a-1)+2(a+b-1)=2a+25=39, so a=b=7. For every x in B, the seven consecutive points x-[0,6] are contained in the union of three separated arcs, each of length 13. They lie in one arc; thus x lies in one of [0,6], T0+[0,6], -T0+[0,6]. Since n>14, choose x=-T0+j with 0<=j<=6 outside the first two rows. Similarly x-T0-[0,6] is contained in one arc, so -2T0+j belongs to one of c+[0,6], c in {0,T0,-T0}. Consequently qT0 has an integer representative of absolute value <=6 for some q in {1,2,3}. After scaling by q all B lies in three rows of span <=12+6q<=30. Since p>60, signed differences inject. In every case D<=3n-4 implies a primitive lift of B of span <=D-n by Lev–Smeliansky.

At n=16,r<=19, E_min(16,19)=1780 and the Fourier bound at p=257 is >100. Thus R>10, t>=14. The core transfer gives an affine lift of span <=39-16=23. This contradicts the independent gap-charge theorem under the established m<=24 normalization. Unlike the prior low-class census, the entire r<=19 branch is now analytic.

## 4. n=17: exact low-energy histogram exclusion

Use the normalized large-prime range established in [A70's proof](prime-seventeen-support-cutoff-agent70.md), Sections 1–2 and 5–6: 17<=m<=24, 16<=r<=23, 9<=W<=12, W=9 implies r<=20, and p<=W*2^(17-W). For r<=18, E_min(17,18)=2353; the Fourier bound already exceeds 121. We will show the same strict Fourier bound at r=19,20 by excluding the only potentially insufficient-energy histograms.

At n=17 it suffices to have E>=2247: 257*2247-17^4-121*(257*17-17^2)=278>0. E is odd. The contrary histograms satisfy sum w_i^2 <=978, sum w_i=136, positive descending entries with 9<=w_1<=12. Pollard gives the prefix constraints sum_{i<=j}w_i<=17j-j(j+1)/2 for j<=17 (the total bound otherwise).

Here are the exact necessary scalar tests, stated to make the new low-energy computation independent of the large split-threshold implementation. Let H=13, x=m+H, L=m-15, K=31-m, u_d=z_A(d)-L, v_d=z_X(d)-(m-2), z_Y(d)=|Y intersect (Y+d)|. By the normalization and good-column bounds, 0<=u,v<=K. For s-set Y with correlation floor l and cap c on all r classes, Pollard and the unordered pair count give the top-j slack bound
    P_s(j)=min(j*s-j(j+1)/2 if j<=s else binom(s,2),
             binom(s,2)-(r-j)*l, j*c)-j*l.
Put P=P_m with l=L,c=16; Q=P_x with l=m-2,c=29. Collision counting on at least 17(m-1) good sums gives
    sum w_d*u_d >= M(17(m-1),x)-136 L,
where M(a,k)=k*binom(floor(a/k),2)+(a mod k)*floor(a/k).

For S_d={b:b,b+d in B}, Pollard on A+S_d (and the dual C-S_d) gives both slacks >=
    f(w_d)=max(0,max_{1<=t<=w_d}(w_d+2-t-floor(2w_d/t))).
Indeed at most 2w_d representations escape the intersection of the two relevant X-translates, giving this bound after truncation at t. The dual uses complement boundary equality. The relevant sum sizes are unsaturated at these parameters.

For one choice of signed representative of each unsigned class, let c_dh count b with b,b+d,b+h,b+d+h in B. It is symmetric and has row sum s_d=binom(w_d,2); every unordered pair in S_d contributes to exactly one representative h. The correlation cap c_dh<=min(w_d-1,w_h-1) follows since a nonempty proper subset of F_p cannot be invariant under a nonzero translation. When c_dh>0, the good-column intersections give u_h+v_d>=H (two sets of at least m-2 points in X intersect (X-d), overlapping in at most z_A(h) points). Summing over c gives
    sum s_d(u_d+v_d)>=H sum s_d.
The row degree is at least delta_d, the maximum of w_d-1 (Cauchy–Davenport on S_d-S_d) and the minimum k with sum_{j<=k} min(w_d-1,w_j-1)>=s_d. Impossible if no such k. Summing u_h+v_d>=H over neighbors and applying top-prefix bounds gives
    u_d>=max(f(w_d),H-floor(Q(delta_d)/delta_d)),
    v_d>=max(f(w_d),H-floor(P(delta_d)/delta_d)),
with the extra term omitted when delta_d=0.

For descending nonnegative weights q and compulsory pointwise lower list ell, sort ell descending. The actual sorted slack vector dominates this sorted lower list pointwise. Reject if a lower prefix exceeds P. Tighten P backwards by P(j)<=P(j+1)-ell_{j+1}. By rearrangement and Abel summation an upper bound on the weighted sum is sum_j q_j(P(j)-P(j-1)). This works even if the tightened bounds are not themselves realized by any slack vector. Apply to weights w and s, first with zero lower list, then f, then the degree-enhanced lower lists. The stage ordering is in the checker. A pair budget or prefix contradiction is an immediate exclusion. These are only necessary tests, not an assumption that they are sufficient to realize a witness.

[Standalone exact checker](../sims/check_fourier_rectification_agent146.py) enumerates low-energy histograms by positive descending entries and the balanced lower bound on the remaining squared sum. For r=19 it finds precisely one eligible histogram, rejected at all 8 m. For r=20 the exact counts by W=9,10,11,12 are 1109,1154,598,183 (3044 total). All 24,352 histogram/cardinality cases at r=20 fail the elementary tests above. Stage counts, with unlisted stages zero:

|m|stage 1|stage 2|stage 3|stage 4|stage 7|
|---:|---:|---:|---:|---:|---:|
|17|3044|0|0|0|0|
|18|3044|0|0|0|0|
|19|2978|0|66|0|0|
|20|2483|89|363|0|109|
|21|1440|1375|0|214|15|
|22|601|2432|0|11|0|
|23|356|2688|0|0|0|
|24|11|3033|0|0|0|

Therefore every normalized witness with r<=20 has Fourier magnitude R>11, so t>=15. Since D<=41=3*15-4, Section 2 applies, p>6(41-15)=156. Full B has affine integer span <=D-17<=24. The [exact long-gap theorem](long-gap-charge-agent146.md), or A40's existing uniform short-span bound, excludes it at m<=24,p>=257.

The original W=9 range is contained in r<=20, so it is fully excluded. The A70 prime cutoff now gives p<=1280. This leaves only r=21..23, W=10..12, and the respective prime ranges 257..1280,257..704,257..384 (as well as the separate p<=251 branch).

## Evidence and scope

The low-energy certificate was checked locally using exact Python integer arithmetic. The Fourier, inverse-theorem and lifting arguments are prose, not an end-to-end Lean formalization. The original source is Ouyang, arXiv:2503.09121v3, Conjecture 1.13. The inverse theorem statements were checked against the indexed original texts; novelty and independent review remain pending. The n16 low-class branch no longer needs the inherited A97 model census if this proof is accepted. A24/A40/A149's remaining n16 finite and rank-exception domains still require complete independent audit; no whole-chain ACCEPT or original-count increment is claimed.
