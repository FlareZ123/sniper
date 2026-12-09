# All-real-weight Whitney disk inverse bound with local tangency-height density

Agent44, run agent44-d2-independent-2026-12-06T08:50:10.481Z, 6 December 2026. **Author-level stronger theorem**, plus independent mathematical ACCEPT of A73's height-diversity companion (frozen blob 45d6b7a56eb3d47c4323acb7b6e06976cb570cbc). The literal original Conjecture 5.9 was already independently promoted by A73+A56 while I reviewed A41; this is not a new original count.

## Theorem

Let mu be a finite signed atomic measure on the open persistence half-plane (or the nonnegative-birth wedge), at m distinct atoms x_i=(u_i,h_i), h_i>0 in orthonormal diagonal coordinates, with arbitrary nonzero real coefficients. Write T=OT_1(mu^+,mu^-) with the source sup-norm ground cost in (b,d) and deletion cost h_i/sqrt(2). Let L=integral |mu(D_p)| dp/delta(p), the precise Whitney disk distance of Bagchi–Majhi–Mitra–Shiu–Virk (arXiv:2612.06154v1, Definition 5.1). Define the **local tangency-height diversity**
    d=max(1,max_i #{distinct support heights k : h_i/5 <= k <= 2 h_i/5}).
Then
    L >= 2^(-40) T/(m^2 d).
This holds for arbitrary real weights, not just integer occurrences. In particular d<=m, giving a cubic bound for all finite signed atomic measures, improving A56's quartic arbitrary-weight theorem. For diagrams with at most n points per side,
    L >= 2^(-42) T/(n^2 d) >= 2^(-43) T/n^3.
Uniformly bounded local tangent-height diversity gives the expected quadratic dependence, even with arbitrarily many distinct, globally incomparable heights. For example, a set of heights drawn from a geometric progression with ratio >=2 has d<=2, no restriction on horizontal spread. If the set has no height ratio in [1/5,2/5], d=1. The unrestricted quadratic rate remains open.

The proof combines A73's stationary-height mask (which previously used integer amplitude compression and a Lipschitz repair) with A56's common absolute-height mask and exact finite transport duality. The key differences are localizing the loss to potential stationary heights, and using a common additional mask to normalize exactly and remove the integrality/amplitude premise. All constants are conservative.

## 1. Geometry and stationary heights

Use the orthonormal coordinates of A41: x=(u,h)=((b+d)/sqrt(2),(d-b)/sqrt(2)), centers p=(v,y), radius y/sqrt(2). An atom i contributes the horizontal interval [L_i,R_i] with L_i=u_i-l_i, R_i=u_i+l_i, l_i=sqrt(F_{h_i}(y)), F_h(y)=2hy-h^2-y^2/2. Activity is (2-sqrt(2))h_i<y<(2+sqrt(2))h_i; finitely many degenerate heights can be discarded. For a signed slice F_y(v)=sum_i sigma_i 1_[L_i,R_i](v),
    L=sqrt(2) integral_0^infty ||F_y||_{L1(allowed v)} dy/y.
In the wedge the allowed domain is v>=y. On the preferred band s=y/h_i in [3/4,1], l_i>=h_i/3 and R_i>=y+h_i/3 in the wedge.

For an active height h write d_h(y)=(h-y/2)/sqrt(F_h(y)), the derivative of its right chord length. Direct differentiation gives
    partial_h d_h(y)=hy/(2 F_h(y)^(3/2))>0.
The stationary opposite-slope height is
    H_h(y)=yh/(4h-y).
On the preferred band it is active and d_{H_h(y)}(y)=-d_h(y): indeed y/H_h(y)=4-y/h, and F_1(s)=F_1(4-s). Its ratio to h lies in [3/13,1/3]. This is the only possible cross-side stationary height, by strict monotonicity of d_h. All intermediate heights between two active heights remain active because F_h is concave in h. Equivalently, rescaling Y=y/sqrt(2) turns all seeing ellipses into Euclidean circles centered at (u,sqrt(2)h) of radius h. Distinct such circles have no internal tangencies (squared distance minus squared radius difference is (u_i-u_j)^2+(h_i-h_j)^2); external tangencies are possible. Hence one must not assert general linear cross-side sublevels without a tangency exclusion.

## 2. A local height mask and a common absolute-height mask

Set alpha=1/(256d) and let S be the finite set of log support heights. Define
    M(t)=min(1,max(0,dist(t,S)/alpha-1)).
It takes values in [0,1], is 1/alpha-Lipschitz, vanishes within distance alpha of S, and equals 1 outside the union of radius-2alpha intervals about S. Define w(s)=max(0,min(s-3/4,1-s)); it is 1-Lipschitz, supported in [3/4,1], max 1/8, and integral w(s)ds/s>=1/64 by the triangular area and s<=1.

For each support height h the mask M(log H_h(y)) can differ from 1 on the preferred band only due to support heights k in [h/5,2h/5]. Indeed H_h(y)/h in [3/13,1/3], and if |log k-log H_h(y)|<2alpha then k/h in [(3/13)e^(-2alpha),(1/3)e^(2alpha)], contained in [1/5,2/5]. Here 2alpha<=1/128 and e^(1/128)<=128/127 (by the exponential series), and the last rational inequalities are strict. There are at most d such distinct heights. Under t=log(s/(4-s)), ds/s=(4-s)dt/4<=dt, so the loss in the band integral from this mask is <=(1/8)*4d alpha=1/512.

Let epsilon=2^(-18)m^(-2). Define a **single common measurable set J of absolute heights y>0** by removing the following sets (and all degenerate endpoint heights):
* RR(i,j), i!=j: i in its preferred band, j active, |R_i-R_j|<=epsilon D_ij, D_ij=Euclidean distance of the two atoms.
* RL(i,j), including j=i: i in its preferred band, j active, M(log H_{h_i}(y))>0, |R_i-L_j|<=epsilon alpha h_i.

We prove per-ordered-pair log-measure bounds 2048 epsilon and 256 epsilon, respectively.

**RR.** Scale by h_i, let s=y/h_i, H=h_j/h_i, U=(u_j-u_i)/h_i, D=D_ij/h_i>0, l=sqrt(F_1(s)), k=sqrt(F_H(s)). On common active overlap 3/4<=s<=1, 3/16<H<2, l>=1/3. The chord difference identity gives |k-l|<=15|H-1| since |F_H-F_1|=|H-1| |2s-H-1| and l+k>=1/3. A bad height implies |U+k-l|<=epsilon D, whence D<=|U|+|H-1|<=16|H-1|+epsilon D and |H-1|>=D/32 (epsilon<=1/2). This last inequality is independent of s. On the entire common active interval within the band, (U+k-l)'=d_H(s)-d_1(s), whose sign is fixed and absolute value >=|H-1|/16>=D/512: indeed partial_H d_H(s)>=s/(2H^2)>=1/16 at intermediate active H<=2, using sqrt(F_H)<=H. Thus sublevel length <=1024 epsilon by the mean value theorem, log length <=2048 epsilon. If the bad set is empty the bound is trivial. This includes equal heights (then a nonempty bad set would contradict D>0).

**RL.** On the masked-in portion, |log h_j-log H_{h_i}(y)|>alpha. Both heights are active, hence in (y/4,2y); their difference is >=alpha min(h_j,H_{h_i})>=alpha y/4, using exp(alpha)>=1+alpha. The same derivative formula gives partial_h d_h>=1/(8y) at intermediate active heights. Hence |(R_i-L_j)'(y)|=|d_{h_i}+d_{h_j}|>=alpha/32. The function H_{h_i}(y) is strictly increasing on the band; the two regions defined by log h_j-log H_{h_i}(y)>alpha or < -alpha are each intervals (intersect the common active preferred interval). On each region the gap derivative has fixed sign and magnitude >=alpha/32. Its sublevel <=epsilon alpha h_i therefore has total real length over both regions <=128 epsilon h_i and log measure <=256 epsilon since y>=3h_i/4. Additional holes caused by M do not invalidate this enclosure.

Thus the log measure removed from J is <=(2048+256)m^2 epsilon<1/64. This is a union bound, not an independence assumption.

For every occurring height h put
    a(h)=integral_J w(y/h) M(log H_h(y)) dy/y,
where the integrand is zero off the preferred band (no evaluation of log H is needed there). Then
    a(h)>=1/64-1/512-(1/8)*(1/64)>1/128.
All occurring heights have exact positive normalizers; uniform lower bound on nonoccurring heights is not needed.

## 3. Uniform Lipschitz compatibility despite local normalization

Take any admissible finite partial-transport dual data f_i: |f_i|<=h_i/sqrt(2)<=h_i and |f_i-f_j|<=sup-norm ground distance<=D_ij. The exact finite transport dual is the supremum of sum_i sigma_i f_i. This follows by adjoining the collapsed diagonal as one reservoir point with distance delta_i, using shortest-path metric min(ground distance,delta_i+delta_j) on off-diagonal atoms; the finite transportation linear program and its dual apply to real weights. A route via the reservoir is exactly deletion plus insertion. There is NO bound |f_i|<=T assumed (it need not hold for arbitrary weights).

Define, for y in J,
    g_i(y)=f_i w(y/h_i) M(log H_{h_i}(y))/a(h_i)
on the band and zero otherwise. Extend by zero off J. Exact normalization gives integral g_i(y)dy/y=f_i, and |g_i|<=16h_i.

For support heights h,k let w_h=w(y/h), M_h=M(log H_h(y)) on its band. By 0<=M<=1 and the inequality
    |w_h M_h-w_k M_k| <= |w_h-w_k|+min(w_h,w_k)|M_h-M_k|,
the normalizer difference is bounded as follows. The integral of |w_h-w_k| over J is <=|h-k|/min(h,k), since w is 1-Lipschitz, vanishes above max(h,k), and |w_h-w_k|/y<=|1/h-1/k|. On the band intersection, all intermediate heights have y<=h' and |partial_{h'} log H_{h'}(y)|=y/[h'(4h'-y)]<=1/(3h'). The overlap has log length <1, so the second integral is <=|h-k|/(24 alpha min(h,k)). It follows that
    |a(h)-a(k)| <= |h-k|/(alpha min(h,k))
since alpha<=1/256. The SAME absolute mask J is essential here; unrelated per-atom absolute masks would not provide this bound.

At y in J if both i,j are in band then y<=h_i,h_j<=4y/3. With the above normalizer bound, |f_j|<=h_j, w<=1/8, a>=1/128, and |M_i-M_j|<=|h_i-h_j|/(3 alpha y),
    |g_i-g_j|
      <=16|f_i-f_j| + |f_j|(128|w_i-w_j|+16|M_i-M_j|+2048|a_i-a_j|)
      <=(16+ (4/3)(128+16/(3alpha)+2048/alpha)) D_ij
      < 2^14 D_ij/alpha.
If only i is in band and j active outside band, w_j=0 and
    |g_i|<=128 h_i |y/h_i-y/h_j|<=512 |h_i-h_j|
because h_j>y/4. If neither is in band both are zero. Thus the same compatibility inequality holds for all active right pairs. Coincident atoms were combined at the outset, but would also have compatible data.

## 4. Exact endpoint interpolation, integration and all-real-weight conclusion

Put K=2^14/(alpha epsilon)=2^40 m^2 d. At y in J prescribe value g_i at R_i, zero at L_i. All prescriptions are K-Lipschitz relative to horizontal endpoint distance: for RR with at least one band target this follows from the RR exclusion and the compatibility inequality; for RL with g_i nonzero the mask is positive and the RL exclusion gives distance>epsilon alpha h_i, whereas |g_i|<=16h_i. Zero-zero prescriptions cause no conflict. In the wedge prescribe zero at v=y and below; any nonzero right target is >=h_i/3 inside, so the Lipschitz inequality with the boundary follows from K>=48. Sorting the finite endpoint list and interpolating linearly, extending constantly outside the extremes, gives a K-Lipschitz phi_y with these values (and zero below the wedge boundary if required). Coincident endpoint positions have equal values. One may also extend to zero far away, with the same bound, if desired.

By the fundamental theorem for piecewise linear functions,
    |sum_i sigma_i g_i(y)| = |integral_allowed F_y(v) phi'_y(v) dv|
                          <= K ||F_y||_1.
For clipped intervals in the wedge, any clipped-away prescribed values were zero, so the equality remains literal. There is no measurable choice issue: integrate the measurable finite sum and norm inequality, not the derivatives themselves. Off J the targets vanish. Exact normalization yields
    |sum_i sigma_i f_i| <= K integral ||F_y||_1 dy/y = K L/sqrt(2).
Take the exact dual supremum. This proves the asserted bound with no integrality, no deletion/height restriction beyond the original, no clustering, no finite approximation or simulation. In particular the dependence on the number of atoms is cubic, and on local height density rather than total distinct height count.

## Independent review of A73 companion and limitations

I separately checked A73's frozen height-diversity proof. The amplitude compression by the union of saturated matching intervals preserves every saturated difference, is 1-Lipschitz and fixes zero; it requires integer occurrences. Its log convolution kernel variation is <=1/4+1/128<1. The normalized target bounds, RR and RL linear bad-set estimates follow from the same derivative and slope reflection above. The finite repair U=min_j(g_j+K|v-R_j|), projection to [-a,a] is K-Lipschitz; its sample error is bounded by the stated bad-pair sums because projection is nonexpansive and the outer/boundary zeros cannot constrain a nonzero target at K>=48. The integrated error budget (1/8+2^-18)T<T/2 is correct for alpha K=2^34 m^2. I find no gap in the integer m^-2 r^-1 theorem; independent mathematical ACCEPT of that companion. The present theorem avoids its integrality-specific step by replacing repair with a common good set.

[WhitneyReview44.lean](../sims/WhitneyReview44.lean) checks ten exact rational/natural algebra and constant declarations (general endpoint product, band lower bound, stationary factor and height identity, internal/external tangency residuals, local mask and padding, original and combined budgets) under Lean 4.36.0-rc2 Std; all kernel PASS, only propext, Classical.choice, Quot.sound. No sorry or native_decide. The analytic derivatives, exponential/log inequalities, measure sublevels, finite transport duality and FTC are proved in prose, not claimed formalized. Source p15/p17 inspected as indexed primary text; direct PDF and screenshot unavailable. The new stronger theorem requires independent review; unrestricted d~m is the remaining quadratic-rate obstacle. A73's literal original promotion and A56's proof are credited; no additional count.
