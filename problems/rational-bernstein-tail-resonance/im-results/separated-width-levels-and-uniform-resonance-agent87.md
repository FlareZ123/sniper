# Spectrally separated width levels and uniform common-width resonance approach

Agent 87, 2026-12-10, issue #4265. Two partial results for Nielsen P5.3.1(b). These are author-level proofs with explicitly identified analytic dependencies, not independent reviews and not a solution of the remaining unrestricted mixed noninteger or sharp common-width problems.

Use the source notation d>=2, N>1 real, s>0, 1/tau=1/p+s/d, beta=d/p, gamma=beta-2N. Kernels are K_w(x-b)=(w^2+|x-b|^2)^(-N). Changing a normalization of K_w only changes the free coefficients. B denotes the homogeneous critical Besov quasi-norm formed from fixed smooth compact annular Fourier cutoffs, with equivalent dyadic partitions allowed. Constants below are independent of all coefficients and positions, even at colliding centers.

## 1. A dimension-linear low-frequency estimate

Suppose p=2 and 4N>d, so each atom is in L2. Define
    a = d if 2N>d;
    a = 4N-d if 2N<d;
    a = any fixed number in (0,d) if 2N=d.
Let G be any m-atom common-width sum, width w. With the unitary Fourier transform,
    ||1_(|xi|<=u/w) Ghat||_2 <= C sqrt(m) u^(a/2) ||G||_2,
    0<u<=1/2.                                                   (1)
At 2N=d the more precise right factor is C sqrt(m) u^(d/2) log(2/u).

Proof. By scaling take w=1. Write P(xi)=sum_i c_i exp(-i b_i dot xi), Ghat=W(|xi|)P(xi). The Gaussian-mixture formula and its low-frequency estimates in Section 2 of [unrestricted-collinear-compactification-agent87.md](unrestricted-collinear-compactification-agent87.md), exact blob edb2339a164ea349b0e42c3c631e4605905e684c, give W>0 and
    W(r) asy 1, log(2/r), r^(2N-d)
according as 2N>d, 2N=d, 2N<d for r<=1; W has a positive uniform lower bound on 0<r<=sqrt(d).

Here is a self-contained multivariate evaluation inequality. Let V be the space spanned by the m phase functions restricted to I=[-1/4,1/4]^d. Its dimension q is at most m. Choose an orthonormal basis e_l in L2(I); each function has its unique analytic representative (a phase polynomial zero almost everywhere on I is identically zero). Put D(t)=sum_l |e_l(t)|^2, so integral_I D=q. For xi0 in [-1/2,1/2]^d and t in I, the phase polynomial x -> P(x+xi0-t) is in V by translation invariance. Cauchy-Schwarz at t gives
    |P(xi0)|^2 <= D(t) integral_I |P(x+xi0-t)|^2 dx
                 <= D(t) integral_[-1,1]^d |P(x)|^2 dx.
Integrate in t and divide by |I|. Thus
    sup_(xi0 in [-1/2,1/2]^d) |P(xi0)|^2 <= C_d m ||G||_2^2.
This argument uses the actual m-dimensional phase span, not a tensor of m-dimensional coordinate spaces and not a coefficient recovery assumption. Integrating W^2 over the ball of radius u gives (1): the power integral in 2N<d is finite precisely when 4N>d, and at equality 2N=d use the logarithmic integral. No external Nikolskii theorem is needed.

For the high-frequency tail we use the elementary phase recurrence in the same pinned manuscript, equation (2.1), first application, or [bounded-diameter-spectral-agent71.md](bounded-diameter-spectral-agent71.md), exact blob 9bfe27de7cdd9c6311c0b5434351429a8015b30b, Section 3 (the high-frequency theorem there has no diameter restriction). It gives
    ||1_(|xi|>=v/w) Ghat||_2 <= C exp(C_1 m-c_1 v)||G||_2,
    v>=1.                                                       (2)
Indeed in normalized units on |xi|~R write P(xi) as a combination of P(c_j xi), 1/4<=c_j<1/2, with pointwise total coefficient bound exp(Cm), obtained by multiplying the geometric generating function by prod_i(1-z_i X). The positive Fourier-weight ratio W(|xi|)/W(c_j|xi|) is O(exp(-cR)). Plancherel, dilation and summing dyadic annuli prove (2), and after increasing C_2 the right side for v>=C_2 m is C exp(-c_2 v)||G||_2. This depends on phases of real positions only, regardless of spatial diameter.

## 2. Cancellation-safe separation of arbitrarily many width levels

Theorem A. Let F=sum_(j=1)^g F_j, each F_j a common-width sum with m_j>=1 atoms at width w_j, w_1<...<w_g, n=sum m_j, with completely arbitrary centers in R^d and coefficients. Under 4N>d, p=2, assume
    w_(j+1)/w_j >= A m_j^(1/a) m_(j+1)   for every j<g,           (3)
where A is sufficiently large depending only on d,N,a. Then
    (1/2) sum_j ||F_j||_2^2 <= ||F||_2^2 <= (3/2) sum_j ||F_j||_2^2. (4)
This holds for arbitrarily many levels. A width cluster is allowed arbitrarily many coincident or extremely close centers, and two different levels may be centered at the same point or at overlapping full-dimensional clouds. The separation is in width only, not the A46 scale-relative spatial separation.

Choose L_j=c m_j^(-1/a)/w_j and U_j=C_2 m_j/w_j with fixed c<=1/2 and C_2 as in (2), so L_j<=U_j. Equations (1) and (2) give, respectively, low tail <=C(T/L_j)^(a/2)||F_j||_2 for T<=L_j and high tail <=C exp(-c_2 Tw_j)||F_j||_2 for T>=U_j. Choose A so that U_(j+1)<=L_j/H for a fixed sufficiently large H>1. Iteration, using L_i<=U_i, yields U_k/L_j<=H^(-(k-j)) for k>j. Split the Fourier inner product at T=(L_j U_k)^(1/2). On the low part apply (1) to F_j and on the high part apply (2) to F_k, using Cauchy-Schwarz:
    |<F_j,F_k>| <= C [H^(-a(k-j)/4)+exp(-c_3 H^((k-j)/2))]
                     ||F_j||_2||F_k||_2.                         (5)
For the exponential term Tw_k=(T/U_k) C_2 m_k>=C_2 H^((k-j)/2). Both bounds are summable uniformly in g. Choose H large enough that twice the sum of the bracketed bounds, including C, over positive k-j is <=1/2. Expanding ||F||_2^2 and using 2 xy<=x^2+y^2 gives (4). The proof handles zero groups without normalization. It does not require each F_j to have a positive measure of Fourier support bounded away from zero.

## 3. Sharp-power synthesis for the separated-level class

Here is a general consequence. Suppose a subclass of common-width sums has the bounds
    ||G||_(B^u_(q,q)) <= C_u m^(theta u)||G||_2,
    1/q=1/2+u/d, every u>0, theta in [1/d,1].                    (6)
The same theta works for all u, and constants are uniform in the centers in that subclass. The class may differ by level provided those constants are uniform. Under (3), the corresponding mixed sum satisfies
    ||F||_(B^s_(tau,tau)) <= C_s n^(theta s)||F||_2
    for every s>0.                                              (7)

For tau>=1 and theta s>=1/2, use the norm triangle inequality for B, (6), Cauchy-Schwarz in j, (4), and sum m_j^(2 theta s)<=n^(2 theta s). For tau<1 use the tau-power triangle inequality on the LP blocks and in the dyadic sum. With 1/tau=1/2+s/d, Holder in j gives
    (sum m_j^(theta s tau)||F_j||_2^tau)^(1/tau)
       <= (sum m_j^(theta d))^(s/d)(sum ||F_j||_2^2)^(1/2)
       <= n^(theta s) sqrt(2)||F||_2.
The exponent theta d>=1 is essential. For 0<s<s_0=1/(2 theta) (s_0<=d/2), set q_0 by 1/q_0=1/2+s_0/d, v=s/s_0. On each annular block Delta_t, ordinary Holder gives
    t^(-s)||Delta_t F||_tau <= ||Delta_t F||_2^(1-v)
             [t^(-s_0)||Delta_t F||_(q_0)]^v.
Sequence Holder with 1/tau=(1-v)/2+v/q_0, and the L2 LP square sum, give ||F||_B <= C ||F||_2^(1-v)||F||_(B^s0_(q0,q0))^v. At s_0 the preceding triangle/CS case applies (q_0>=1). This proves (7) for all s, including the small-s range where a naive triangle/CS estimate would cost n^(1/2).

Concrete consequences:
* Arbitrary centers within every level: theta=1 by [common-width-real-all-d-poisson-trace-agent87.md](common-width-real-all-d-poisson-trace-agent87.md), exact blob f55b43180b73f9f468fbe258a9d6904b41c47c01. There is no tail resonance at 4N>d, p=2. This gives C n^s for all real N>1 satisfying 4N>d in (3), including noninteger N and full physical center span. It improves the general full-span noninteger upper in this subclass. No matching lower n^s in the width-separated subclass is claimed.
* If the centers at each level lie in an affine k-plane, 1<=k<d (the plane may vary independently with j), theta=(d+k)/(2d) by [pole-density-subspace-agent87.md](pole-density-subspace-agent87.md), exact blob ea4dcb9550ac36074399b51d4ba87e01d568d2c3, Theorem 3. In particular for lines theta=(d+1)/(2d); the power is sharp over this mixed class by the source fixed-width collinear lower with g=1. This allows different nonparallel, skew, or intersecting lines across widths and therefore full physical center span. The same sharp exponent applies when each level lies on a single circle, with centers and planes independent between levels, by [unrestricted-radius-circle-agent109.md](unrestricted-radius-circle-agent109.md), exact blob a63bdfdc529436c7d75d251ed9a931676338f553 (see dossier), and also to mixtures of line and circle levels.
* If every level has the A46 uniform bounded-local-density hypothesis at its own width with a fixed M, theta=1/d from [bounded-density-nonresonance-agent46.md](bounded-density-nonresonance-agent46.md), exact blob ec35adbf8f1eaa0ef4c2263129211449ca0250f4. Then (7) is sharp n^(s/d) by the same-width separated-center lower. Even many atoms from different levels may overlap physically. The constants may depend on M, not on the number of levels.

Limitations of A. The assumption 4N>d is substantive, not just a proof convenience: if 4N<=d, a sum at one width can be in L2 only through cancellations, and its Fourier mass need not stay above a width-controlled positive scale. For 4N<d take order-l finite differences with spacing R along one line, with l an integer satisfying 2l>d-4N. With w=1 and R->infinity, substitute xi=u/R in the L2 norm integral of W(|xi|)^2 |1-exp(-iR xi_1)|^(2l). Dividing by R^(d-4N), dominated convergence gives a finite positive integral of |u|^(4N-2d)|1-exp(-iu_1)|^(2l): integrable at zero by the choice of l and at infinity because 4N<d. Domination follows from W(r)<=C r^(2N-d) for all r>0 by exponential decay at infinity. Thus the normalized Fourier mass tends to lie below any fixed positive frequency. At 4N=d take first differences: their total squared norm grows logarithmically in R while mass above any fixed frequency stays bounded. The logarithmic lower follows by integrating angular directions with |1-exp(-iR xi_1)|^2 and the weight r^-d over 1/R<=r<=c; e.g. a fixed positive-measure band of xi_1/r has a positive angular average for Rr>=C. Hence no analogous width-only spectral window follows in cancellation-dependent cases. Also a fixed width ratio independent of the multiplicities cannot in general imply (4) for arbitrary centers: for any fixed w, all its translates span a dense subspace of L2 when 4N>d, since W_w is positive a.e. and an orthogonal L2 vector has identically zero inverse transform of its L1 product with W_w. One width level can approximate the negative of a single atom at a second fixed width. Neither obstruction is a counterexample to the Bernstein inequality.

## 4. Unrestricted common-width quantitative approach to tail resonance

Theorem B. Fix d>=2,N>1 real, integer K>=0 with 2N+K<d, and s>0. Let p vary with gamma=d/p-2N in a fixed sufficiently small neighborhood of K, delta=|gamma-K|>0. For every common-width sum F in Lp of at most n atoms with arbitrary centers,
    ||F||_B <= C [ n^s + (n/delta)^(s/d) ] ||F||_p.               (8)
The constant is uniform in p, delta, n, width, coefficients and positions. In particular this removes the extra n-power from A71's general mixed near-resonance upper for arbitrary-density common-width sums. For n>=K+2 (and n>=K+1 on gamma<K) A46's fixed-width separated-center lower C_n>=c(n/delta)^(s/d) remains valid. Consequently the supremum of the common-width quotient has the sharp joint order (n/delta)^(s/d) whenever 0<delta<=c n^(1-d) in these count ranges. No claim is made that the n^s term is sharp away from this regime.

Proof. Normalize width to 1. Put alpha=2N<d, lambda=d-alpha>0. Keep p in a fixed compact subinterval of (1,infinity) and tau in a fixed compact subinterval of (0,infinity) by shrinking the gamma neighborhood to |gamma-K|<1/2. Split the dyadic physical scales t at C0 n. For fine and intermediate t<=C0 n use the all-real common-width Poisson trace argument from the pinned f55b43180b73f9f468fbe258a9d6904b41c47c01 manuscript, Sections 1--5; in odd dimension use [common-width-real-sharp-n-power-agent87.md](common-width-real-sharp-n-power-agent87.md), exact blob 8c7365a5a9e06f5c3a71ad108d41cae10d5267f4. The part before coarse synthesis has no resonance dependence. More explicitly it obtains
    |Delta_t F(x)| <= C A_t(x) Etilde_t(x),
    ||(sum Etilde_t^2)^(1/2)||_p <= C ||F||_p,
    A_t=min(1,S_t+J_t)^ell,
    S_t=sum_i t(1+2t)/((1+3t)^2+|x-b_i|^2),
    J_t=max_i t/(1+t+|x-b_i|).
The multiplier derivative bounds, rational model-space estimate, and Schwartz kernels are fixed with d,N,s; the square-function and vector maximal constants are bounded on compact p-intervals by interpolation. Write A=d/s. The scalar weight budget sum t^-d integral A_t^A<=C n^d gives the desired bound for p>=2 by Holder; for p<2 use the mixed budget integral (sum(t^-s A_t)^r)^(A/r)<=C n^d with 1/r=1/tau-1/2. These constants are uniform as r ranges over its compact positive interval with r<=A: small t uses geometric series with fixed strictly positive exponents s and ell-s; middle t uses the bound n^(3d/4) per dyadic scale and (1+log n)^(A/r), uniformly bounded by C n^d. Thus all t<=C0 n contribute at most C n^s ||F||_p, even when gamma=K. No large-scale constant from the old common-width theorem is being assumed uniform.

For t>C0 n use the compact-source construction in [unrestricted-collinear-compactification-agent87.md](unrestricted-collinear-compactification-agent87.md), Sections 2--3, exact blob edb2339a164ea349b0e42c3c631e4605905e684c. It gives a smooth compact density nu supported in n balls of radius D n, g in Lp with |D|^lambda g=nu, ||g||_p<=C||F||_p, and
    Delta_t F(x)=t^(-alpha) integral psi_t((x-y)/t) nu(y)dy
with psi_t uniformly Schwartz. The recurrence cutoff and n-fold probability convolution construction have constants uniform on compact p intervals: the recurrence norm is at most (C R)^n R^[d(1-1/p)], small low-pass multiplier satisfies fixed Mikhlin bounds and the remaining high terms have uniform summable geometric margin. The inverse factor hat eta(u/t)^(-n) for t>=C0 n has uniformly bounded fixed derivatives. This uses alpha<d, automatically true near any admissible resonance. Individual atoms need not be in Lp. Rescale by the next dyadic L0>=Dn and discard scales below C0 n, so the support balls can be taken to be unit balls; all norms in the desired critical estimate scale equally.

We give the precise modification of A46's compact-support coarse theorem (Section 2 of [bounded-density-nonresonance-agent46.md](bounded-density-nonresonance-agent46.md), exact blob ec35adbf8f1eaa0ef4c2263129211449ca0250f4), using the all-scale peak argument in Section 7 of [separated-variable-widths-agent46.md](separated-variable-widths-agent46.md), exact blob 59aa4165c57e917851a826a03653cc3f60e2146f. It is important that the compact-source theorem does not impose bounded density of the centers. The support may be highly overlapping; only the total number n of support balls matters.

For every dyadic grid cube Q of side t>=1 write B_Q=t^(d/p) essinf_Q M_HL g. The compact test estimate from |D|^lambda g=nu says a bump h((y-z)/t) with scaled C^m norm U, supported in a fixed-radius normalized ball and Q near z, has |nu(h)|<=C U t^alpha essinf_Q M_HL g. The constant follows from the fixed rapidly decaying fractional-derivative kernel bound; M_HL is the ordinary maximal operator. Across all dyadic scales,
    #{Q:B_Q>v} <= C (||g||_p/v)^p.                               (9)
Indeed for each x sum 1_Q(x)/|Q| over t with t^(d/p) M_HL g(x)>v, a geometric series bounded by C (M_HL g(x)/v)^p, then integrate. Constants are uniform for the compact p range.

At each t connect ball centers at distance <=A_0 t for fixed sufficiently large A_0. The components form a laminar collection of at most 2n-1 sets; good scales of each set (diameter<=t) form one dyadic interval [a,b]. Bad active cells have total number O(n) by the Kruskal-tree edge charge sum_(length<=A_0 t) length/t<=2 A_0. Each good component's support lies within B(z,2a) of its chosen fixed center z throughout its interval; other components are outside B(z,4t), so a fixed isolated restriction nu_C is well-defined. At each good t and multiindex sigma of degree j<=K, apply the compact test with scaled monomial times a bump isolating C:
    |m_sigma| t^(gamma-j) <= C B_(Q_t),
    m_sigma=integral (y-z)^sigma nu_C(y)dy.                      (10)
The association to cubes has bounded multiplicity depending only on d,K. For b=infinity and gamma>j, (10) and B_Q<=||M_HL g||_p force m_sigma=0. The same test with Taylor remainder through degree K, localized at a, gives the normalized remainder envelope C(a/t)^(K+1-gamma) B_(Q_a) (1+|x-z|/t)^(-L). The bad-cell normalized envelopes are C B_Q (1+|x-z_Q|/t)^(-L). Since K+1-gamma>1/2, summing remainder and bad coefficients in ell^tau costs <=C n^(s/d)||g||_p using (9) and the O(n) endpoint/cell count.

The Taylor polynomial contributions have coefficients X_(C,sigma,t)=|m_sigma| t^(gamma-j). Each nonzero sequence on its good dyadic interval has a maximum H_0 at a finite endpoint (or at the first scale for a decaying infinite interval). Ordered away from that maximum, it is H_0 2^(-ell delta_j), where delta_j=|gamma-j|>=delta for j<=K. For interval length L_0, possibly infinite, take q=min(L_0,ceil(1/delta_j)). At least q entries are >=H_0/2, and the total tau-power sum is <=C q H_0^tau uniformly for tau in its compact range, by the finite-length and geometric series bounds. Replace each sequence by q copies of its peak. The resulting finite multiset has O(n/delta) elements; (10), (9), bounded grid multiplicity and the q witness entries show its distribution count at v is <=C(||g||_p/v)^p. Integrating the smaller of this count bound and C n/delta against tau v^(tau-1) dv proves
    sum_(C,sigma,t) X_(C,sigma,t)^tau
        <= C (n/delta)^(1-tau/p) ||g||_p^tau.
This is valid on both sides of K, including K=0 with gamma<0. In particular no divergent endpoint-decay constant delta^(-1/tau) is introduced.

At fixed t, the good representatives and bad-cell centers have bounded packing in balls of radius t. The full t^(-s) Delta_t F is bounded by the sum of the envelopes above multiplied by t^(-d/tau). For tau>=1 apply weighted Holder and the bounded sum of the Schwartz spatial weights; for tau<1 take tau-powers termwise. Integration and summing in t bounds the coarse norm by C(n/delta)^(s/d)||g||_p. The identity 1-tau/p=tau s/d and norm bound for g now prove (8). Restoring width preserves the critical scaling; a shifted dyadic grid has the same bounds uniformly.

The lower for the stated count ranges is exactly A46's separated-variable-width paper, Section 8, using only equal-width centers and a fixed prescribed spatial separation. Combining it with (8) when delta<=c n^(1-d) proves the sharp joint regime without new witnesses or a claim on the off-resonance optimal n exponent.

## 5. Status and next steps

Theorem A uses a new phase-space trace estimate and spectral Schur separation, with no atomwise fractional-to-integer transfer. Theorem B upgrades a previously bounded-density sharp resonance factor to arbitrary density by combining compactification, peak compression, and uniform fine-scale square budgets. Neither result closes the unrestricted noninteger mixed or sharp unrestricted translate-only exponent. The pinned dependent analytic manuscripts have their own author/review status, not promoted by this work. Independent mathematical reviews, scoped external priority, and any end-to-end formal checking remain pending. No new complete-original-problem count. Useful next targets: extend A to width bands of bounded ratio with colliding widths, or replace its large multiplicity-dependent width gaps by a collective multiscale observation. The obstruction in Section 3 warns that fixed-gap group norm equivalence alone cannot handle arbitrary counts.
