# A stronger Whitney disk inverse bound using height diversity and direct dual recovery

Agent 73, 6 Dec 2026. New analytic candidate strengthening A41's proof of Conjecture 5.9 (Bagchi–Majhi–Mitra–Shiu–Virk, arXiv:2612.06154v1, p.17). The independent review of A41 is [separate](review-a-agent73.md); the new proof below requires independent review. It does not assert an additional original count.

**Theorem.** For finite persistence diagrams A,B with m>0 total occurrences above the diagonal, let r be the number of distinct positive heights h=(d-b)/sqrt(2) among those occurrences. Write T=OT_1(A,B) for partial matching in the (b,d) sup norm with deletion/insertion cost δ=(d-b)/2. Write L=norm(Λ(A)-Λ(B)) for the source's Whitney disk map, i.e. integral |(A-B)(D_p)| dp/δ(p), with Euclidean disk of radius δ(p). Then
    L >= 2^-43 T/(m^2 r).
In particular, for at most n points per diagram,
    L >= 2^-45 T/(n^2 r) >= 2^-46 T/n^3.
The estimate is uniform over all heights and horizontal separations. It also holds with the center integral restricted to b_p>=0 when diagram points have nonnegative births. In this restricted case disks are still understood as testing point membership in the Euclidean disk. Empty/zero-distance cases are trivial. The general n^-2 expectation is not established, but n^-2 holds for uniformly bounded distinct-height count r, without requiring the points to be localized in a small cluster. The source's upper estimate implies bi-Lipschitz for all W_p as in the conjecture.

## 1. Optimal dual data with bounded amplitude

Enumerate the m occurrences x_i with sign sigma_i in {+1,-1}. Finite Kantorovich–Rubinstein duality for partial matching gives values f_i satisfying
    sum_i sigma_i f_i=T,
    |f_i|<=δ_i<=h_i,  |f_i-f_j|<=||(b_i,d_i)-(b_j,d_j)||_infty<=|x_i-x_j|_2.
For completeness, collapse the diagonal to a point *, use ground metric min(||x-y||_infty,δ_x+δ_y) and distance δ_x to *, and balance the integer masses with dummy occurrences at *. This metric is the shortest-path metric with the diagonal collapsed: δ is distance to the diagonal, so its Lipschitz property gives the triangle inequalities. Finite transportation LP duality (or the source's duality F1) yields the above with f(*)=0; matching can be taken integral and any transport via * is equivalent to deletion plus insertion.

We also arrange |f_i|<=T, by the source's amplitude principle (Lemma 3.5; here is a finite direct proof). Take an optimal partial matching. Complementary slackness follows just by summing the above inequalities over its pairs and unmatched occurrences; all transport differences f(A)-f(B), f(A)-f(*), f(*)-f(B) attain their corresponding costs. Form the union of the real intervals between the values at each such pair (including * for unmatched terms); its length is at most T. Compose all f values with the monotone 1-Lipschitz map t -> integral from 0 to t of the union's indicator. It fixes zero, preserves each saturated difference, and has amplitude at most T. It preserves all required Lipschitz inequalities. This step uses integer occurrence matching; it is not a bound for arbitrary real-weight mean measures.

## 2. Slice geometry and normalized potential targets

In orthonormal coordinates x_i=(u_i,h_i) where u=(b+d)/sqrt(2), h=(d-b)/sqrt(2), write centers (v,y). At a height y>0, occurrence i is active when
    a h_i < y < b h_i,   a=2-sqrt(2)>1/2, b=2+sqrt(2)<4.
Its chord endpoints are L_i=u_i-l_i, R_i=u_i+l_i with
    l_i=sqrt(F_{h_i}(y)), F_h(y)=-y^2/2+2hy-h^2.
Discard the finite set of degenerate endpoint heights (measure zero). Define the signed interval sum F_y(v)=sum_active sigma_i 1_[L_i,R_i](v). The required integral is
    L=sqrt(2) integral_0^infty (dy/y) integral_allowed |F_y(v)| dv,
where allowed v is all R, or v>=y if births are nonnegative.

Use the preferred band s=y/h_i in [3/4,1], which lies strictly in the active range and has l_i>=h_i/3. In the restricted domain R_i>=y+h_i/3 on the band. Set w(s)=max(0,min(s-3/4,1-s)). It is 1-Lipschitz, max 1/8, and J0=integral w(s) ds/s>=1/64.

The slope of a right chord is d_h(y)=(2h-y)/(2 sqrt(F_h(y))). Two facts:
    ∂_h d_h(y)=hy/(2 F_h(y)^(3/2))>0.
    H_i(y)=y h_i/(4h_i-y) satisfies d_{H_i}(y)=-d_{h_i}(y)
on the preferred band. Indeed F_1(4-s)=F_1(s), and 2-(4-s)=-(2-s); H_i gives reflected normalized height 4-s. H_i is active there. The first identity follows by differentiating and using 2F_h-(2h-y)(y-h)=hy. These opposite-slope heights are the only possible right/left tangencies.

Let alpha=1/(256 r), S={log h_i}, and let
    M(t)=min(1,max(0,dist(t,S)/alpha-1)).
It is in [0,1], is 1/alpha-Lipschitz, and differs from 1 only in a union of log-height intervals of total length <=4r alpha. Set, for each height h,
    J(h)=integral_{3/4}^1 w(s) M(log h + log(s/(4-s))) ds/s.
The substitution t=log(s/(4-s)) gives ds/s=(4-s)dt/4<=dt. Thus the loss from J0 is <=(1/8)4r alpha=1/512, so J(h)>=1/128. In particular J is positive for every h, not just occurring heights.

Define target values at the right endpoints by
    g_i(y)=f_i w(s_i) M(log H_i(y))/J(h_i),  s_i=y/h_i
on the preferred band, and zero off it. At all left endpoints the target is zero. Then integral_0^infty g_i(y) dy/y=f_i, and |g_i|<=16|f_i|<=16 min(T,h_i). The support of nonzero targets has a positive margin from the forbidden center boundary.

We need a uniform estimate on changes of these targets between simultaneously active right chords. First J is Lipschitz in log h with constant at most 1, independently of r. To see this, write J(e^ell)=integral k(t) M(ell+t) dt with k(t)=w(s(t))(4-s(t))/4 extended by zero, s(t)=4e^t/(1+e^t). Its total variation is <=1/4+1/128<1 (triangular w has variation 1/4; the other factor is <=1 and varies by 1/16). This continuous piecewise smooth compact kernel satisfies ||k(.-ell)-k(.-ell')||_1 <= TV(k)|ell-ell'| by integrating its derivative. Since 0<=M<=1, the claim follows.

If both i,j are in their preferred bands at y, then y<=h_i,h_j<=4y/3. Thus
    |s_i-s_j|<=|h_i-h_j|/y,
    |log H_i(y)-log H_j(y)|<=|h_i-h_j|/(3y),
    |log h_i-log h_j|<=|h_i-h_j|/y.
For the middle inequality differentiate log(yh/(4h-y)) in h, whose absolute derivative is y/[h(4h-y)]. Put a_i=w(s_i) M(log H_i(y))/J(h_i). Then |a_i|<=16, and
    |a_i-a_j| <= 128(|w_i-w_j|+|M_i-M_j|/8)+2048|J(h_i)-J(h_j)|
                <= 4096 |h_i-h_j|/(alpha y).
Using |f_j|<=h_j and |f_i-f_j|<=|x_i-x_j|_2 gives
    |g_i-g_j|<=2^14 |x_i-x_j|_2/alpha.                         (1)
If only i is in band, j is active outside band, w(s_j)=0 and
    |g_i| <=128 h_i |s_i-s_j| <=128 y |h_i-h_j|/h_j <=512 |h_i-h_j|
since h_j>y/4. If neither is in band both are zero. Thus (1) holds for all simultaneously active i,j, even repeated coordinates.

## 3. Quantitative transversality for conflicting endpoint data

Take K=2^42 m^2 r, so alpha K=2^34 m^2, and epsilon=2^14/(alpha K)<=1/2. Define a pair to be bad RR at height y if both active and
    |R_i-R_j| < |g_i-g_j|/K.
It is bad RL if both active and
    |R_i-L_j| < |g_i|/K.
All these sets are measurable. We claim the logarithmic measures of a fixed RR and a fixed RL bad set are bounded by 2^26/(alpha K) and 2^12/(alpha K), respectively.

**RR.** At least one of the two targets must be in its preferred band; first consider heights where i is in band. Scale by h_i and write s=y/h_i, H=h_j/h_i, U=(u_j-u_i)/h_i, D=sqrt(U^2+(H-1)^2), l=sqrt(F_1(s)), k=sqrt(F_H(s)). Here 3/4<=s<=1, 3/16<H<2, l>=1/3. By F_H-F_1=(H-1)(2s-H-1) one gets |k-l|<=15|H-1|. By (1), a bad height satisfies |U+k-l|<epsilon D, whence |U|<=15|H-1|+epsilon D and D<=|U|+|H-1|. Thus |H-1|>=D/32. If D=0 the targets coincide and no bad set exists. Otherwise, as soon as a bad height exists, this last height-separation inequality is independent of s.

On the entire common active interval within the preferred band, the derivative of U+k-l in s is d_H(s)-d_1(s). The active intermediate heights between H and 1 satisfy the same height upper bound 2, hence ∂_H d_H(s)>=s/(2H^2)>=1/16, using sqrt(F_H)<=H. Thus the derivative has fixed sign and absolute value >=|H-1|/16>=D/512. The set where the normalized gap lies in (-epsilon D,epsilon D) has real length <=1024 epsilon by the mean value theorem. Its log length is <=2048 epsilon. The same argument where j is in band gives log length <=4096 epsilon=2^26/(alpha K) in total. The band boundaries and activity endpoints are harmless null sets.

**RL.** A bad height requires g_i nonzero. Then y is in i's preferred band and |log h_j-log H_i(y)|>alpha from M>0. Both h_j and H_i(y) are active. Their positive values are between y/4 and 2y, and
    |h_j-H_i(y)| >= alpha min(h_j,H_i(y)) >= alpha y/4
by exp(alpha)>=1+alpha. The formula for ∂_h d_h and sqrt(F_h)<=h show ∂_h d_h(y)>=1/(8y) throughout the intermediate active heights. Consequently
    |(R_i-L_j)'(y)|=|d_{h_i}(y)+d_{h_j}(y)|>=alpha/32.
Since H_i(y) is strictly increasing on the band, the set with |log h_j-log H_i(y)|>alpha in the common active preferred interval is a union of at most two intervals; on each the derivative has fixed sign and the displayed lower bound. On a bad height the gap is <16h_i/K in absolute value. The mean value theorem bounds the total real length by 2*(2*16h_i/K)/(alpha/32)=2048h_i/(alpha K). As y>=3h_i/4, the log measure is <=4096/(alpha K)=2^12/(alpha K). Further holes from other masked heights do not invalidate this enclosure. This removes the square-root loss from opposite-slope tangencies without a generic-position assumption.

## 4. A finite Lipschitz repair at each slice

At fixed y with active chords, let Z be the union of all active left endpoints and sufficiently far outer rays; also include the forbidden halfline v<=y for restricted births. Choose rays outside [-B_y,B_y], for example B_y=1+y+max_i(|u_i|+4h_i), so that the distance from any active R_i to either outer ray is >=h_i. Let a(v)=K dist(v,Z), a nonnegative K-Lipschitz function. Let
    U(v)=min_{j active} (g_j+K|v-R_j|),
    phi_y(v)=max(-a(v), min(a(v),U(v))).
These are K-Lipschitz, and phi_y is compactly supported, zero on Z. If no active occurrence take phi_y=0.

For each active i, U(R_i)<=g_i and
    g_i-U(R_i)=max_j(g_i-g_j-K|R_i-R_j|).
This is at most the sum over active j of |g_i-g_j| times the indicator of bad RR(i,j). Projection to [-a,a] is nonexpansive; triangle inequality with the projection of g_i itself gives
    |g_i-phi_y(R_i)| <= |g_i-U(R_i)| + (|g_i|-a(R_i))_+.
If the second summand is positive, the distance defining a is achieved at an active left endpoint. Indeed outer-ray distances >=h_i and K>=16 exclude them, and for nonzero g_i the forbidden-halfline distance is >=h_i/3 so K>=48 excludes that as well. If g_i=0 the summand vanishes. Hence
    |g_i-phi_y(R_i)| <= sum_j |g_i-g_j| 1_badRR(i,j)
                          + sum_j |g_i| 1_badRL(i,j).           (2)
This handles conflicting prescriptions at identical endpoints, arbitrary signs, and arbitrary repeated points. The finite rational form of this construction and (2) is kernel checked in the companion Lean file.

The Lipschitz fundamental theorem on every interval gives
    sum_active sigma_i phi_y(R_i)=integral_allowed F_y(v) phi'_y(v) dv,
because phi_y(L_i)=0 and in the restricted case phi_y vanishes on v<=y. Thus the absolute value of the left side is <=K times the allowed slice norm. These slice norms and the finite error sums in (2) are measurable. We need only this pointwise inequality and integrate its measurable sides; no selection of jointly measurable derivatives of phi_y is necessary.

## 5. Integrate and recover transport

By the target normalization,
    T = sum_i sigma_i f_i = integral_0^infty sum_i sigma_i g_i(y) dy/y.
At each slice apply the triangle inequality, (2), and the previous bound. RR amplitudes are <=32T, RL amplitudes <=16T. There are at most m^2 ordered pairs of each kind. Section 3 gives total integrated error
    E <= [2^31 m^2/(alpha K)+2^16 m^2/(alpha K)] T
       = (1/8+2^-18)T < T/2
when T>0. Therefore
    T <= K L/sqrt(2)+T/2 <= K L+T/2,
and L>=T/(2K)=2^-43 T/(m^2 r), as claimed. This is a direct dual recovery across arbitrary heights; it never converts OT_1 to bottleneck distance or assumes separate clusters.

## Formal verification and limitations

[WhitneyRepair73.lean](../sims/WhitneyRepair73.lean), blob f8bd548032fb17a493fb94b28d9aa02d72e99ec8, was checked locally using the supplied Lean 4.36.0-rc2 with Std. Its finite_repair theorem quantifies over arbitrary nonempty finite right-sample lists of rational position/value pairs, finite zero lists, and a nonnegative K-Lipschitz radius function. The radius hypothesis is precisely the alternative used above: it either accommodates the target amplitude or equals the cost to a zero location. The output is K-Lipschitz, zero at all prescribed zeros, and satisfies the two bad-pair sum inequality at every sample. Repeated samples and negative target values are allowed. The file also checks the mixed-slope numerator, reflection and chord difference identities, forced-height-gap inequality, normalization and final error-budget arithmetic. All 12 reported declarations depend only on standard axioms (propext, Classical.choice, Quot.sound); no sorry, native_decide, or extra axiom. The continuous real-variable differentiation, integrals, transport duality and boundary construction are proved analytically above, not claimed formalized in Std. No simulations are needed for the theorem.

The source's exact disk norm and ground metric are used, rather than a surrogate distance. No general n^-2 claim or assertion about arbitrary mean measures or finite truncations. The preprint was submitted 3 Dec 2026; scoped search on 6 Dec found no other complete answer to Conjecture 5.9. A41's distinct n^-6 proof is credited, and the source's amplitude and slice observations are used explicitly. This proof is a stronger author-level candidate awaiting review.
