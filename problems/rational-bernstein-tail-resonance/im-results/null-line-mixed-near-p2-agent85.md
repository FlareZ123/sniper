# Unrestricted fractional mixed widths for an open interval of p around 2

Agent85, 2026-12-12, issue #4265. Author-level analytic extension; independent review and external priority pending. No new verified-original count.

## Theorem

Let d>=2 be even, nu=(d-1)/2, N=nu+j>1, j a nonnegative integer. Set kappa=1 if j>=1 and 0 otherwise, b0=kappa+nu-1>=1/2. For F=sum_(i=1)^n a_i(w_i²+|x-b_i|²)^(-N), arbitrary positive widths and centers and complex coefficients, write 1/tau=1/p+s/d, s>0. Choose r in [2,infinity], with r=infinity allowed only if b0>1/2, and set lambda=1-1/r. Choose a fixed beta with
    max(0,1/2-1/r)<beta<b0.
For p in (3/2,3) put theta=6|1/p-1/2| and assume
    d theta < min(1/2,1-1/p),
    (1-theta) beta+theta(d+1) < b0.                     (A)
This is a nonempty open interval around p=2, for every eligible r. Define
    eta = (s/d+max(0,1/p-1/2))^(-1), c=min(1,lambda eta).
If m_l counts the widths in occupied dyadic octaves [2^l,2^(l+1)), then
    ||F||_B <= C [n^(d-c) sum_l m_l^c]^(s/d)||F||_p.     (1)
Here B is the source critical homogeneous annular Besov seminorm. In particular there is the sharp unrestricted n^s power whenever
    s/d+max(0,1/p-1/2) <= lambda.                        (2)
If b0>1/2 take r=infinity, so s<=d on the p>=2 side and s<=d(3/2-1/p) on the p<2 side. If b0=1/2 take finite r, so every s<d has a nonempty interval about p=2 satisfying (2). For arbitrary s, K occupied width octaves give n^s K^((1-c)s/d). All constants are uniform over widths, centers and coefficients. All individual atoms are Lp in this p range: 2N>=d-1 and N>1, with 2Np>d for p>3/2 in the applicable dimensions (the complementary j=0 case begins at d=4). The co-centered dilation lower matches n^s in the unrestricted region (2).

The proof strengthens the p=2 result in [null-line-fractional-poisson-mixed-agent85.md](null-line-fractional-poisson-mixed-agent85.md), exact blob 3afb262768aa01741603869e347663e930a539ee, commit b3c8709937f009ad3d96bec0c1688a2e0b4a209c. We use its exact fractional null-line rationalization and finite-r model-space inequality (which depends at r=infinity on A87). We supply the missing vector-valued Lp time observation, general-p smeared-weight synthesis, and the dyadic geometric inequality needed for p<2. The hypotheses here are sufficient, not asserted maximal. Source Nielsen arXiv:2612.06542v1, P5.3.1(b). Analytic dependencies author-level.

## 1. Null-line multipliers, including the antipodal singularity

Take omega=e1 or -e1, L=|xi|, H=L+omega.xi, rho=H/L. By the pinned null-line theorem the proper rational observation V_t(z,x) at physical dyadic t has Fourier multiplier
    m_t(xi)e^(-zH), m_t=rho^kappa v^(-b0)(1-e^(-ic0 v))^ell,
    v=tH, ell an integer > b0.                           (3)
It is the actual Poisson evolution transformed along (i omega,1), not a coefficientwise replacement of spatial kernels. At H=0 define the multiplier by continuity as zero.

We need a product-coordinate multiplier bound, rather than an isotropic Mihlin bound near H=0. For each subset I of {1,...,d} write D_I=prod_(i in I) xi_i partial_(xi_i). Uniformly off xi=0 and H=0,
    |D_I H| <= C_I H, |D_I rho^kappa| <= C_I.             (4)
When H>=L/2, use the standard homogeneous derivative bounds for L and H, times the coordinate factors. In the complementary region use the exact identity H=|xi_perp|²/(L-omega.xi), where xi_perp is the projection onto omega's perpendicular hyperplane. The numerator and each of its product-coordinate derivatives are bounded by C_I |xi_perp|². The positive denominator is comparable to L and has homogeneous derivative bounds; the Leibniz and reciprocal rules prove (4). The estimate for rho^kappa follows by homogeneity (kappa=0 or1). In particular no distance-to-antipodal-ray factor appears in the coordinate-logarithmic derivatives.

Choose a fixed smooth dyadic partition chi_j(v)=chi(2^-j v), supported where v is comparable to 2^j and summing to one on v>0. Define
    A_j=2^(j(ell-b0)) for j<0, and 2^(-j b0) for j>=0.
For u real and a finite set of dyadic t, consider S_(t,j,u) with multiplier chi_j(v)m_t(xi)e^(-iu v). Uniformly over signs eps_t in {-1,1},
    ||sum_t eps_t S_(t,j,u)||_(Lp0->Lp0)
       <= C A_j (1+2^j)^d (1+|u|)^d                     (5)
for p0=3/2 or3. Indeed only boundedly many t contribute at a fixed H>0. On v~2^j the undifferentiated multiplier is O(A_j). Coordinate-log derivatives of order at most d, using (4), cost at most C(1+2^j)^d(1+|u|)^d; when v<=1 each fixed logarithmic derivative of (1-e^(-ic0v))^ell retains the vanishing order ell. This gives the standard product-coordinate Marcinkiewicz hypotheses on every coordinate orthant. The exceptional antipodal ray lies on the boundary of these orthants, so the differentiability hypotheses there are not needed. The same proof for partial_u S has an additional factor C(1+2^j) (its multiplier is -iv times the preceding one). At p=2 the signed multiplier bound is just C A_j, and for partial_u C A_j(1+2^j), by finite overlap. We will use the stronger local time L2 bound next.

## 2. Interpolation of interval observations

Let I_m=[m,m+1], m any integer, and write T_j f=(S_(t,j,u) f)_(t,u in I_m), considered as a linear operator to Lp_x(ell²_t(L^r(I_m))). At r=infinity take C(I_m) with the supremum norm, initially for smooth Fourier data and finite t. From (5) and Khintchine's inequality,
    ||(S_(t,j,u)f)_t||_(Lp0_x ell²) <= C A_j (1+2^j)^d(1+|u|)^d||f||p0.
The derivative version adds (1+2^j). Pointwise in x and t, the fundamental theorem of calculus bounds the interval supremum by the value at m plus the integral of the absolute derivative. Minkowski in ell² and Lp0, and the fact the interval has length one, give
    ||T_j f||_(Lp0_x ell²(L^r(I_m)))
       <= C A_j (1+2^j)^(d+1)(1+|m|)^d||f||p0.          (6)
The same estimate holds in C(I_m).

For p=2, let a smooth translated cutoff equal one on I_m and supported on its fixed enlargement. The one-dimensional H^beta embedding into L^r (including C for r=infinity and beta>1/2) followed by Plancherel in x bounds the square of the norm by
    C sum_t int |chi_j(tH)m_t|² (1+tH)^(2 beta)|fhat|².
This follows by Fourier transforming the cutoff times e^(-iutH); translating the cutoff preserves the weighted norm bound. The sum has bounded overlap for each H>0, hence
    ||T_j f||_(L2_x ell²(L^r(I_m))) <= C A_j (1+2^j)^beta||f||2.     (7)
All bounds are independent of the finite t set and m except for the explicit factor in (6).

Choose p0=3/2 below 2 and p0=3 above 2, so 1/p=(1-theta)/2+theta/p0. The usual complex interpolation theorem for Bochner Lp spaces with a fixed Banach target (equivalently the vector-valued Riesz-Thorin theorem), applied to (6),(7), gives
    ||T_j f||_(Lp_x ell²(L^r(I_m)))
       <= C A_j (1+2^j)^[(1-theta)beta+theta(d+1)]
              (1+|m|)^(d theta)||f||p.                  (8)
For p=2 simply use (7). By (A) the j sum of the coefficient preceding (1+|m|) is finite: the low j side uses ell>b0, the high j side uses the strict exponent inequality. Triangle in this Banach target gives
    ||(V_t(i t u,x))_(t,u in I_m)||_(Lp_x ell²(L^r(I_m)))
       <= C (1+|m|)^delta||F||p, delta=d theta.           (9)
The exact identity follows first for finite Fourier cutoffs, then for the actual sums: their Fourier integrals in (3) are absolutely convergent at zero and infinity, and the partition in v is locally finite, so the truncated j sum converges pointwise. The uniform Banach bounds pass by Fatou, and finite t restrictions may be exhausted.

At each t,x put G_t(zeta)=(1-zeta)V_t(t(1+zeta)/(1-zeta),x), and M_t=||G_t||_(L^r(circle)). For finite r the Cayley boundary measure is proportional to du/(1+u²), and |1-zeta|=2/(1+u²)^1/2, so
    M_t <= C (sum_m (1+|m|)^(-2) ||V_t(itu,x)||_(L^r(I_m))²)^1/2.
Indeed r>=2 and the actual interval weights after taking 2/r powers are at most the displayed ones. For r=infinity the same bound follows from the weighted supremum. If p>=2 use Minkowski in L^(p/2) on the squares and (9); the sum of (1+|m|)^(-2+2delta) is finite. If p<2 use p/2-subadditivity of the sums of squares; the resulting sum of (1+|m|)^(-p+p delta) is finite. These are precisely the first restrictions in (A). Thus
    ||(sum_t M_t²)^1/2||p <= C||F||p.                   (10)
This is a vector-valued square observation for genuinely mixed half-integer kernels at p != 2, not inferred from a scalar Lp bound or Plancherel alone.

## 3. Smeared depth weight and the general-p dyadic budget

The pinned model-space result bounds J_t=t^k V_t^(k)(t,x) by C W_t M_t, where
    W_t=min(1,S)^lambda min(1,R)^(k-2),
    S=sum(1-|a_i|²), R=sum|1-a_i|
for the Cayley zeros of the shifted affine poles (bounded multiplicities). Taking the two omega directions and the fixed angular partition where H/L>=1/2 recovers each annular block Delta_t F as a sum of two scaled Schwartz convolutions of J_t; multiplier inversion is on a compact annulus away from H=0. Use a mass-normalized positive radial majorant k_t=C_A t^-d(1+|x|/t)^-A. Fix q in (1,min(2,p)) and q'=q/(q-1)>2. Holder in the convolution gives
    |Delta_t F| <= C sum_omega Wtilde_t Mtilde_t,
    Wtilde_t=(k_t*W_t^q')^(1/q'), Mtilde_t=(k_t*M_t^q)^(1/q).
In particular 0<=Wtilde_t<=1. Since k_t convolution is pointwise bounded by a constant times the Hardy-Littlewood maximal operator on nonnegative functions, the standard Fefferman-Stein vector-valued maximal inequality in L^(p/q)(ell^(2/q)) applies, both exponents >1. It and (10) imply
    ||(sum_t Mtilde_t²)^1/2||p <= C||F||p.              (11)

For any fixed e>0 take k so (k-2)e>d. The geometric proof from the pinned theorem extends to this smearing as follows. In that proof the depth S has majorant C sum_i t w_i q_i/(q_i²+t² h_i²) (here q_i=w_i²+|x-b_i|² and h_i²=w_i²+(omega.(x-b_i))²). Far terms q_i>=t² are bounded by S_old=sum_i t w_i/[(t+w_i)²+|x-b_i|²]; the distance R is bounded by R_old=sum_i t/(t+w_i+|x-b_i|). Both are slowly varying on scale t with polynomial comparison. Thus the far smeared weight is <=C min(1,S_old)^lambda min(1,R_old)^(k-2). Near terms s_i have support B(b_i,t), vanish unless w_i<t, and mass at most C t^d(w_i/t)log(2t/w_i); convolving gives upper envelope C z_i with
    z_i=1_(w_i<t)(w_i/t)log(2t/w_i)(1+|x-b_i|/t)^-A.
Since lambda q'>=1, the near smeared weight is <=C min(1,sum_i z_i)^(1/q'), and its e-th power integrated and summed with t^-d costs O_e(n) (if e/q'>=1 bound the capped power linearly by sum z_i, otherwise use subadditivity). The dyadic t>w_i sum converges geometrically, independently of w_i. For the far weight use c_e=min(1,lambda e) and b=(k-2)e>d. The pinned inverse-first-power and softened inverse-square rearrangement proof applies without change to
    sum_t t^-d int min(1,S_old)^c_e min(1,R_old)^b
       <= C n^(d-c_e) sum_l m_l^c_e.
For precision, that proof rearranges S_old using centered ball averages bounded by C t sum_i w_i^(1-delta0)/(t+w_i+r)^(2-delta0), delta0=1/2 absorbing the d=2 logarithm. R_old uses C t sum_i 1/(t+w_i+r). Dropping the depth cap, splitting the t sum at 1/A(L) with L=t+r and A(L)=sum_i 1/(w_i+L), gives the integral of U^(d-c_e) Z^c_e dL/L, U=L A<=n, Z=sum_i L w_i^(1-delta0)/(w_i+L)^(2-delta0). Each octave contributes at most C m_l^c_e by subadditivity and geometric radial integrability. This also dominates the O(n) near budget. Consequently
    sum_t t^-d int Wtilde_t^e <= C n^(d-c_e) sum_l m_l^c_e.    (12)
No assumption of slow variation for the near anisotropic depths, and no convolution Young in Ltau below one, is used.

## 4. Critical synthesis including p<2

Treat each omega separately; the fixed two-term sum costs only a constant even at tau<1. If p>=2, sum_t ||Mtilde_t||p^p <= ||(sum_t Mtilde_t²)^1/2||p^p. Holder on space and scale with 1/tau=1/p+s/d therefore bounds the Besov norm by
    C||F||p (sum_t t^-d int Wtilde_t^(d/s))^(s/d).
This is (1) with eta=d/s.

For p<2, tau<p<2. Let eta=tau/(1-tau/2)=1/(s/d+1/p-1/2) and R0=(1-tau/2)/(1-tau/p)>1, so s eta R0=d. At each x use Holder in t against the square observation:
    sum_t t^(-s tau) Wtilde_t^tau Mtilde_t^tau
       <= (sum_t Mtilde_t²)^(tau/2)
          (sum_t t^(-s eta) Wtilde_t^eta)^(1-tau/2).
Integrate and apply spatial Holder with exponents p/tau and p/(p-tau). The resulting geometric integral is int (sum_t t^(-s eta) Wtilde_t^eta)^R0. Use the elementary dyadic inequality, for B>0, R>1 and 0<=v_t<=1,
    (sum_(t dyadic) t^-B v_t)^R <= C_(B,R) sum_t t^(-BR) v_t.  (13)
For a finite sum X>0 choose a sufficiently small fixed gamma>0: the terms with t^-B<=gamma X have total <=X/2 by summing the geometric sequence, so the remaining terms have total >=X/2 and each t^-B>=gamma X. This gives the right side >=(gamma X)^(R-1) X/2. Extend by monotone convergence. Taking v_t=Wtilde_t^eta, B=s eta yields the required integral <=C sum_t t^-d int Wtilde_t^eta. Equations (11),(12) prove (1) since (1-tau/p)/tau=s/d. This is exactly the distinction between p<2 and p>=2 in the theorem.

The exponent is sharp throughout (2) by the existing unrestricted co-centered width lower. The result uses only standard Marcinkiewicz, Khintchine, Banach interpolation, 1D Sobolev and vector maximal inequalities, plus the explicitly pinned model-space and geometric lemmas. It does not settle all p, all smoothness, or arbitrary non-half-integer N. Review particularly requested for the coordinate-log multiplier across H=0, Bochner interpolation uniformity in t and intervals, and the p<2 geometric synthesis. No new full analytic Lean proof or independent verification is asserted.
