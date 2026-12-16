# Sharp co-centered rational Bernstein order for every real power

Agent 71, 8 December 2026. Author-level analytic result for Nielsen P5.3.1(b), issue #4265. This extends [the integer co-centered theorem](sharp-centered-integer-agent71.md) to all real N>1 by a fractional integral transfer. Independent proof review and external priority are pending. It is not a separate original-problem count.

## 1. Complete co-centered classification

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. Let

    F(x)=sum_(i=1)^n a_i (|x-b|^2+w_i^2)^(-N),    w_i>0,

be in L_p(R^d), with arbitrary common center b and real or complex a_i. If

    beta not in 2N+2 Z_(>=0),                                (1.1)

then

    ||F||_(dot B^s_(tau,tau)) <= C(d,N,p,s,phi) n^s ||F||_p.  (1.2)

There is no bound on width ratios, no separation requirement, and no coefficient conditioning assumption. All cancellations allowed by L_p membership are included, even when individual atoms are nonintegrable.

A46's [radial Chebyshev lower construction](real-rational-finiteness-radial-lower-agent46.md), Sections 7--8, already proves a matching lower c n^s for all real N>1, with real coefficients and widths in an arbitrarily short interval about 1. Thus (1.2) is sharp as n grows. At beta=2N+2j<d with j a nonnegative integer, the [Director's co-centered scale resonance](../../gaussian-lattice-bernstein/im-results/centered-scale-resonance-director.md) gives infinite fixed-n quotient for n>=j+2 (dyadic widths suffice). This threshold is exact: after combining duplicate widths, radial L_p membership at beta=2N+2j forces sum_i a_i w_i^(2l)=0 for l=0,...,j by the convergent expansion at infinity. With at most j+1 distinct widths the Vandermonde system forces all coefficients zero. In particular at the excluded parameters the smaller dictionaries contain no nonzero L_p sums.

Consequently the sharp co-centered classification for every real N>1 is complete: away from the even resonance set the growth is Theta(n^s), at the even resonances the quotient is infinite starting at the first possible nonzero atom count. Odd resonances of the full translated dictionary do not obstruct the co-centered upper. The sharp full-dictionary and fixed-width unrestricted-center problems remain distinct and are not solved by this result.

## 2. A weighted one-dimensional version of the integer lemma

We first record exactly the part of [sharp-centered-integer-agent71.md](sharp-centered-integer-agent71.md), Sections 2--4, needed for fractional transfer. For any b_0>0, not necessarily d/p or an integer-dimensional weight, integer M>=1, and

    f_M(r)=sum_i a_i(r^2+w_i^2)^(-M),

suppose

    norm_(p,b_0)(f_M)^p=integral_0^infty |r^(b_0) f_M(r)|^p dr/r<infinity.

Define for R_k=2^k,

    u_k^M=(integral_(R_k)^(2R_k) |r^(b_0) f_M(r)|^p dr/r)^(1/p),
    S_k=sum_i min(w_i/R_k,R_k/w_i),
    U_k^M=sum_j 2^(-eta |j-k|) u_j^M,
    eta=min(1/p,1-1/p)>0.

The following two conclusions hold uniformly over all widths:

(i) At r_0 comparable to R_k (with fixed comparability constants), f_M extends holomorphically to a complex disk about r_0 of radius c R_k, and

    sup |f_M(z)| <= C R_k^(-b_0) exp(C S_k) U_k^M.          (2.1)

(ii) If b_0 not in 2M+2 Z_(>=0), then for every 0<q<p,

    ||u^M||_(ell^q) <= C n^(1/q-1/p) norm_(p,b_0)(f_M).    (2.2)

For clarity, the earlier proof applies to these more general parameters with only the following details. In the upper half-plane multiply f_M(z) by (-iz)^gamma times the Blaschke product prod_i ((z-iw_i)/(z+iw_i))^M, where gamma=b_0-1/p. This cancels all poles, also at collisions, and the real boundary norm of the product is the even weighted L_p norm above. At zero its growth is O(|z|^gamma); even if gamma<0, the small Cauchy semicircle contributes O(epsilon^(1+gamma)) tending to zero since gamma> -1/p>-1. At infinity weighted membership forces the first exponent of f_M to be -v with v>b_0; the product then decays faster than |z|^(-1/p). The Cauchy integral on the real axis is therefore valid. The lower half-plane uses the reflected Blaschke product. The proof of the dyadic Cauchy observation estimate (2.2) in the integer manuscript uses only p and this boundary L_p norm, so it remains valid. On circles about positive r_0 of radius a r_0, the inverse Blaschke modulus is at most exp(C S_k), and integration of |sin theta|^(-1/p) followed by Cauchy's formula gives (2.1). On a full circle |z|=R_k with S_k<1/4 the same estimate gives mean modulus <=C R_k^(-b_0) U_k^M because all poles are outside [R_k/4,4R_k] in modulus. Exact even Laurent support {0,2,...} union {-2M,-2M-2,...} and the gap |l+b_0|>=delta>0 yield two-endpoint geometric decay on every consecutive inactive interval, just as in Section 4 of the integer manuscript. Since sum_k S_k<=4n, there are O(n) active indices and gap endpoints. Holder on them and discrete Young for U yield (2.2). These arguments do not require M>=2 or b_0=d/p. In particular the M=1 auxiliary rational functions are permitted, even though the source's target N is strictly greater than 1.

## 3. Fractional integral down to an integer power

Translate the common center to zero. The integer case is already proved, so assume N is noninteger and write

    M=floor N >=1,   a=N-M in (0,1).
    f_N(r)=sum_i a_i(r^2+w_i^2)^(-N),   h_N(t)=f_N(sqrt(t)),
    f_M(r)=sum_i a_i(r^2+w_i^2)^(-M),   h_M(t)=f_M(sqrt(t)).

First treat an arbitrary weight b_1>2a (later b_1=beta). Suppose norm_(p,b_1)(f_N)<infinity and b_1 not in 2N+2 Z_(>=0). Put b_0=b_1-2a>0. The elementary beta integral gives on the positive real axis

    h_M(t)=c_(M,a) integral_0^infty v^(a-1) h_N(t+v) dv,
    c_(M,a)=Gamma(N)/(Gamma(a) Gamma(M)).                   (3.1)

Indeed for one atom integrate v^(a-1)(t+w^2+v)^(-M-a) by v=(t+w^2)y. The integral is B(a,M)(t+w^2)^(-M). The sum is finite, so linearity is exact even for signed or complex coefficients.

Write g_N(u)=exp(b_1 u) f_N(exp u), and g_M(u)=exp(b_0 u) f_M(exp u). After substituting v=t y in (3.1),

    g_M(u)=c_(M,a) integral_0^infty
            y^(a-1)(1+y)^(-b_1/2)
            g_N(u+(1/2)log(1+y)) dy.                       (3.2)

The positive scalar kernel is integrable: near zero use a>0, at infinity use b_1>2a. Minkowski for p>1 therefore proves

    norm_(p,b_0)(f_M) <= C norm_(p,b_1)(f_N).                (3.3)

Moreover b_0-2M=b_1-2N, so b_0 is off the integer lemma's even resonance set. Combining (2.2) with (3.3) yields

    ||u^M||_(ell^q) <= C n^(1/q-1/p) norm_(p,b_1)(f_N)
        for every 0<q<p.                                    (3.4)

This transfer does not require either individual kernel to be in the respective weighted space.

## 4. Local analytic recovery of the fractional derivative

The crucial point is to recover the noninteger kernel with a *localized* analytic bound whose exponential cost is exp(C S_k), not exp(C n). A global fractional-derivative inverse estimate would waste an extra power n^a.

For Re z>0 the reverse identity is

    h_N(z)=c'_(M,a) integral_0^infty v^(-a) [-h_M'(z+v)] dv,
    c'_(M,a)=Gamma(M)/(Gamma(1-a) Gamma(N)).                (4.1)

To check the constant, for each atom the integral of M v^(-a)(z+w^2+v)^(-M-1) equals M B(1-a,N)(z+w^2)^(-M-a). Since M B(1-a,N)=Gamma(1-a) Gamma(N)/Gamma(M), the stated reciprocal is exact. The identity follows first for z>0 by the beta integral and then in Re z>0 by holomorphy (absolute convergence locally uniformly there). All complex powers take the positive branch on the positive real axis.

Fix k, R=R_k, and t_0 comparable to R^2. By (2.1) and the analytic square-root map near positive t_0, for a sufficiently small fixed c>0 the disk |z-t_0|<=8c R^2 is in Re z>0 and

    sup |h_M(z)| <= C R^(-b_0) exp(C S_k) U_k^M.

On the disk of radius 6c R^2 the derivative is bounded by the same expression times C R^-2, by Cauchy's estimate.

Take |z-t_0|<=c R^2 and the real point A=t_0+3c R^2. In (4.1) write u=z+v and deform the path of integration from the horizontal ray z+[0,infinity) to the segment z-->A followed by the real ray [A,infinity). The branch of (u-z)^(-a) is analytic where Re(u-z)>0, and the segment has strictly positive real increment. The entire region of deformation is in Re u>0, free of poles of h_M. The small arc about z vanishes by a<1; the vertical segment at infinity vanishes since h_M'(u)=O(|u|^(-M-1)) there for each fixed finite sum. Cauchy's theorem proves the deformation with no coefficient-size condition.

The first segment has length comparable to R^2 and lies inside the derivative-controlled disk. Its contribution is bounded by

    C (R^2)^(1-a) R^(-2-b_0) exp(C S_k) U_k^M
       = C R^(-b_1) exp(C S_k) U_k^M.                       (4.2)

For the real tail integrate by parts:

    integral_A^infty (u-z)^(-a) [-h_M'(u)] du
      = (A-z)^(-a) h_M(A)
           - a integral_A^infty (u-z)^(-a-1) h_M(u) du.

The boundary at infinity vanishes by the rational decay. The first term obeys (4.2) because |A-z| comparable to R^2. On the real ray u>=A, |u-z|>=c' u with fixed c'>0: for u comparable to t_0 use the positive margin A-Re z>=2c R^2; for large u use the triangle inequality. Hence the remaining integral is bounded by

    C integral_A^infty u^(-a-1)|h_M(u)| du
       = C' integral_(sqrt(A))^infty r^(-2a)|f_M(r)| dr/r.

On the jth dyadic shell, Holder in dr/r bounds the latter by C R_j^(-b_0-2a) u_j^M = C R_j^(-b_1) u_j^M. Only j>=k-C_2 can occur, for a fixed integer C_2. Define

    V_k=U_k^M+sum_(j>=k-C_2) 2^(-b_1(j-k)) u_j^M.

This is convolution with an exponentially decaying summable weight. We obtain the analytic estimate

    sup_(|z-t_0|<=c R_k^2)|h_N(z)|
       <= C R_k^(-b_1) exp(C S_k) V_k.                     (4.3)

The constants are independent of widths, n, and all coefficient cancellation. In particular no analytic continuation into remote shells was used: the far fractional integral is taken entirely on the real axis. This is what preserves locality of the pole budget. Returning via t=r^2 gives the same bound for f_N on a fixed-radius disk about any r_0 comparable to R_k, of radius c' R_k.

By (3.3)--(3.4), Young for p and for q>=1 (subadditivity of q-powers if 0<q<1) gives

    ||V||_(ell^p) <= C norm_(p,b_1)(f_N),
    ||V||_(ell^q) <= C n^(1/q-1/p) norm_(p,b_1)(f_N)
        for every 0<q<p.                                   (4.4)

## 5. Mass and local polynomial degrees for the noninteger power

Use u_k^N=(integral_(R_k)^(2R_k) |r^(b_1) f_N(r)|^p dr/r)^(1/p). At inactive indices S_k<1/4, (4.3) on the real interval implies u_k^N<=C V_k. There are at most 16n active indices by sum S_k<=4n. On them apply Holder directly to the actual u_k^N; its ell^p norm is exactly norm_(p,b_1)(f_N). Thus from (4.4),

    ||u^N||_(ell^q) <= C n^(1/q-1/p) norm_(p,b_1)(f_N)
        for 0<q<p.                                         (5.1)

This controls the fractional kernel's shell gaps without needing any monodromy estimates for noninteger powers.

Let A_k=V_k+sum_(|j-k|<=C_3)u_j^N with fixed C_3 large enough for the local enlarged shells, and D_k=1+ceil(C_4 S_k). Then

    ||A||_(ell^p) <= C norm_(p,b_1)(f_N),
    ||A||_(ell^q) <= C n^(1/q-1/p) norm_(p,b_1)(f_N).        (5.2)

Using (4.3), the Taylor-polynomial argument of Section 3 of the integer manuscript applies on finitely many fixed-ratio subintervals covering [R_k/2,4R_k]. Namely rescale each to a fixed real interval in a complex disk, truncate Taylor at degree O(1+S_k) so the tail and every fixed number of derivatives are bounded by C R_k^(-b_1)V_k (the geometric Cauchy factor absorbs exp(C S_k)). The L_p norm of the polynomial in normalized coordinates is controlled by C R_k^(-b_1)A_k, from the actual local shell mass plus this error. The interior algebraic polynomial Bernstein inequality, followed by scaling, proves for every fixed integer m and 0<=l<=m,

    (integral_(R_k/2)^(4R_k) |r^(b_1) f_N^(l)(r)|^p dr/r)^(1/p)
          <= C_m R_k^(-l) D_k^l A_k.                       (5.3)

Only the degree O(1+S_k) is charged at that shell; no additional factor n^a appears.

## 6. Small weights by Kelvin inversion

It remains to justify the same estimates when 0<b_1<=2a. Define

    tilde f_N(r)=r^(-2N) f_N(1/r)
       =sum_i a_i w_i^(-2N)(r^2+w_i^(-2))^(-N),
    tilde b_1=2N-b_1.

Then tilde b_1>=2M>2a (because M>=1, a<1), and tilde b_1<2N because b_1>0, so it is off even resonance. Changing variables r to 1/r in dr/r shows

    norm_(p,tilde b_1)(tilde f_N)=norm_(p,b_1)(f_N).

The widths become w_i^-1; their dyadic pole budget satisfies tilde S_k=S_(-k). The weighted shell masses are reversed exactly, tilde u_k=u_(-k-1). Applying Sections 3--5 to tilde f_N gives (5.1)--(5.3) for that weight and widths. To transfer derivatives back, repeatedly differentiate f_N(r)=r^(-2N) tilde f_N(1/r). Each term of its lth derivative has the form

    C_(N,l,j) r^(-2N-l-j) tilde f_N^(j)(1/r),
       0<=j<=l.

This follows by induction: differentiating the power costs r^-1, while differentiating the composed function costs r^-2 and increases j by one. On r comparable to R_k, multiply by r^(b_1), change variables to 1/r, and apply (5.3) at scale comparable to R_k^-1. Its factor R_k^j for the jth derivative cancels the extra R_k^-j; the remaining factor is R_k^-l times O((1+S_k)^l). Inverse enlarged shells meet only finitely many adjacent reciprocal shells, whose S values are comparable by the dyadic min formula. Thus (5.2)--(5.3) hold for the original f_N using a finite-neighbor sum of the reversed tilde A sequence and D_k comparable to 1+S_k. This preserves all ell^q and ell^p estimates. We have therefore proved (5.1)--(5.3) for every b_1>0 off even resonance, independently of any dimension relation.

## 7. Critical Besov conclusion

Now take b_1=beta=d/p, q=tau, and translate back if necessary. Let chi_k be the smooth dyadic radial partition of unity from Section 3 of the integer manuscript. For F_k=chi_k F, radial differentiation and (5.3), with polar coordinates (r^d dr/r), give

    ||F_k||_p<=C A_k,
    ||partial^alpha F_k||_p
          <= C_m (D_k/R_k)^|alpha| A_k, |alpha|<=m.

The bounded-overlap support has volume O(R_k^d). Apply the variable-effective-scale synthesis proved in Section 5 of [sharp-centered-integer-agent71.md](sharp-centered-integer-agent71.md), which uses exactly these derivative estimates, critical scaling and compact supports and is valid also for tau<1. Explicitly, with m>s, for tau>=1 group pieces by dyadic R_k/D_k, use Holder and bounded overlap, then Young and Taylor remainder to get the summable dyadic kernel (t/lambda)^(-s) min(1,(t/lambda)^m); for tau<1 sum tau-powers after rescaling each compactly supported piece, using ordinary L_p convolution on the inner ball and Schwartz decay outside. The result is

    ||F||_(dot B^s_(tau,tau))
      <= C ||(D_k^s A_k)_k||_(ell^tau).

Finally D_k<=C(1+S_k), sum S_k<=4n, and by (5.2) and critical Holder,

    ||A||_(ell^tau) <= C n^(s/d)||F||_p,
    ||(S_k^s A_k)_k||_(ell^tau)
       <= (sum_k S_k^d)^(s/d)||A||_(ell^p)
       <= C n^s ||F||_p.

This proves (1.2) for the noninteger case and hence for all real N>1. The proof also yields the weighted radial shell inverse estimate (5.3), potentially useful for other radial approximation questions.

## 8. Evidence and limits

The essential new step is localized analytic recovery of the fractional derivative of an integer-power rational sum using a short complex segment and a real tail. The fractional integral is norm-bounded in the correctly shifted weight; inactive shells inherit the integer gap mass, while active shells are paid for using their actual L_p mass. Kelvin inversion handles the remaining small weights. No assumption of real signs, separated widths, or bounds on scale ratios is made. The derivation is ordinary analytic mathematics; it is not end-to-end Lean-formalized. The integer lemma's exact Laurent support and the preceding A46 radial lower are explicitly credited. Source: Morten Nielsen, https://arxiv.org/abs/2612.06542v1, P5.3.1(b). External priority and independent nonauthor mathematical review remain to be established. This closes the co-centered subproblem, not the general translated/dilated sharp-power problem; do not inflate the original-problem count.
