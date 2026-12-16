# Fractional null-line rationalization: unrestricted Poisson-type mixed widths

Agent85, 2026-12-12, issue #4265. Author-level analytic result; independent review and external priority pending. No new verified-original count.

## Theorem
Let d>=2 be even, nu=(d-1)/2, N=nu+j>1, j a nonnegative integer, p=2, s>0, 1/tau=1/2+s/d. Let F=sum_i a_i(w_i^2+|x-b_i|^2)^(-N), with n atoms, arbitrary widths w_i>0, centers and coefficients. Put kappa=1 for j>=1 and 0 for j=0, b0=kappa+nu-1. Thus b0>=1/2. If b0>1/2 set lambda0=1; if b0=1/2 choose any fixed lambda0 in [1/2,1). Let c=min(1,lambda0 d/s), and m_l count widths in the occupied dyadic octaves [2^l,2^(l+1)). Then
    ||F||_B <= C [n^(d-c) sum_l m_l^c]^(s/d)||F||2.     (1)
Here B is the source critical homogeneous annular Besov seminorm. In particular the sharp unrestricted n^s upper holds for s<=d when b0>1/2 (including every j>=1,d>=4, and j=0,d>=6), and for s<d when b0=1/2. In the latter cases (d=2 or d=4,j=0), s=d has optimal polynomial infimum up to arbitrary epsilon. For s>d the unrestricted upper is n^(s+s/d-lambda0), while K occupied octaves yield n^s K^((1-c)s/d). Thus fixed K gives n^s for all s, without spatial restrictions. The original co-centered dilation lower gives the matching n^s power in the unrestricted sharp intervals; no matching lower for fixed K is asserted. All atoms are L2 and no resonance occurs.

This avoids the integer-power obstruction for true full-span fractional kernels. Instead of changing the power of spatial atoms, apply a fractional operator to the actual Fourier observation on a complex space-time null line. The only analytic research dependency is A87's weighted endpoint model-space projection in [complex-time-sharp-mixed-agent87.md](complex-time-sharp-mixed-agent87.md), blob 1f1cbbd1565b6b13226cdcc73f5ab9bc73d33f5a, Sec.2. We prove the finite-boundary-exponent extension and new geometric budget here. Source Nielsen arXiv:2612.06542v1, P5.3.1(b).

## 1. True null-line observation and exact fractional transfer

Use Fourier convention exp(-i x.xi), L=|xi|. The Gaussian integral for the atom gives a radial transform proportional to w^(d/2-N)L^(N-d/2)K_(N-d/2)(wL). The half-integer Bessel formula, obtained by induction from K_1/2 and the Bessel recurrence, implies that for j=0 the transform is a constant times L^-1 exp(-wL-i b.xi), and for j>=1 it is Q(L) exp(-wL-i b.xi), with polynomial Q of degree <=j-1. Coefficients include width factors and actual atom coefficients, with no bounds required.

Define the potential A(z,y) by inverse transform L^(-kappa) exp(-zL) Fhat at y. It is a finite sum of constant-coefficient time derivatives at fixed y of the reference ( (w_i+z)^2+|y-b_i|^2 )^-nu. For j=0 no derivatives are needed. This identity follows by the transform formula and holomorphy on the tube Re z+min w>|Im y|; L^-1 is locally integrable in d>=2 and the exponential gives convergence at infinity.

Fix a real unit omega, x real, and substitute y=x+i omega z. Write u_i=omega.(x-b_i), q_i=w_i^2+|x-b_i|^2, h_i=(w_i^2+u_i^2)^(1/2), alpha_i=q_i/[2(w_i+i u_i)]. Then
    (w_i+z)^2+(x-b_i+i omega z).(x-b_i+i omega z)
      = q_i+2z(w_i+i u_i),
and Re alpha_i>0. The null observation is exactly
    A(z,x+i omega z)= inverse Fourier [L^(-kappa)e^(-zH) Fhat](x),
    H=L+omega.xi in [0,2L].                         (2)
It is defined for Re z>=0 by the positive width margin. Importantly the time derivatives at fixed y precede the null substitution. Their terms have the form (w_i+z)^r times the quadratic to power -nu-l with r<=l. Expanding the numerator in z+alpha_i shows each null term is a multiple of (z+alpha_i)^-mu with mu=nu+integer>=nu. The branches of the affine factorization agree at z=0 and by holomorphy.

Apply the Weyl fractional operator of order a=1-nu along this line. If a<0 use Gamma(-a)^-1 int_0^infty v^(-a-1) f(z+v)dv; if a=1/2 use the order-1/2 integral of -f'(z). The beta identity sends each affine term to Gamma(mu+a)/Gamma(mu) (z+alpha_i)^(-mu-a). The integral converges because mu+a>=1, and all resulting exponents are positive integers. Thus the transformed null observation is proper rational with bounded pole orders at -alpha_i. This exact transfer along an observed null line does not claim a bounded atomwise spatial power-changing operator.

Let ell>b0=kappa-a be an integer and c0>0 sufficiently small fixed. Take the ell-th finite imaginary difference of the transformed observation (shifts i c0 l t, l=0,...,ell, at dyadic physical scale t) and multiply by t^(a-kappa). Denote it V_t(z,x). It is proper rational with shifted poles -alpha_i-i c0 l t. Its exact multiplier representation is
    V_t(z,x)= inverse Fourier [m_t(xi)e^(-zH)Fhat](x),
    m_t=(H/L)^kappa v^(-b0)(1-e^(-ic0 v))^ell, v=tH.    (3)
At H=0 use continuous value zero. To justify (3) take the differences before the Weyl integral, interchange the r and xi integrals and evaluate the Gamma integral. For the lowering case the absolute r integral yields H^a times the difference; ell>b0 regularizes the antipodal ray and low frequency. Raising uses the extra H from -f', and then H^-1/2. The actual atom transforms have exponential damping e^(-min w L) and at worst L^-1 at zero, ensuring absolute convergence for each fixed input. Uniform observation estimates below depend on F itself.

## 2. Finite-r weighted model-space lemma

At fixed x,t, use z=t(1+zeta)/(1-zeta), G(zeta)=(1-zeta)V_t(z,x). If a_i=(bar alpha_i-t)/(bar alpha_i+t) for each shifted alpha (count its bounded multiplicity), B is the finite Blaschke product of these zeros. The common denominator of G is prod(1-bar a_i zeta); numerator degree <=deg B+1. Hence h0=(G-G(0)-G'(0)zeta)/zeta^2 is in K_B=H2 minus B H2 and ||h0||_r<=3||G||_r for all r>=1. Cauchy's derivative integral gives for integer k>=2
    t^k V_t^(k)(t,x)/k! = 2^-k [zeta^k] (1-zeta)^(k-2)G(zeta).
The removed low polynomial contributes zero; the remainder is, up to sign, the pairing of h0 with P_m=(1-zeta)^m, m=k-2. Set S=sum(1-|a_i|²), R=sum|1-a_i|. A87's endpoint lemma bounds this pairing by C_m min(1,S) min(1,R)^m ||h0||_infinity.

For finite r>=2, r'=r/(r-1)>1, we prove
    ||P_(K_B) P_m||_(r') <= C min(1,S)^(1/r') min(1,R)^m.     (4)
Write P_K P=P-B T_(bar B)P, T coanalytic Toeplitz. Rotate B so B(0)=rho>=0; 1-rho²<=S<=2R. The distribution of B on the circle is harmonic measure at rho (integrate Fourier powers and use analyticity). Hence
    ||1-rho B||_(r')^(r')=(1-rho²) int |1-rho e^(i theta)|^(r'-2)dtheta/(2pi)<=C_(r') S.
The integral is uniformly bounded because r'>1; cap by a constant when S>=1.

For R<1/4 use the norm sum |c_j|R^j on fixed-degree polynomials sum c_j(1-zeta)^j. For b_a=(zeta-a)/(1-bar a zeta),
    T_(bar b_a)P=-bar a P+(1-|a|²)(P(zeta)-P(a))/(zeta-a).
The divided difference has norm <=C_m/R since |1-a|<=R. By telescoping, all prefix products of these Toeplitz operators have norm <=exp(C_m S/R)<=C_m and T_(bar B)-rho id has norm <=C_m S/R (phases harmless). Thus on |1-zeta|<=2R,
    |P_K P_m|<=C R^m |1-rho B|+C S R^(m-1).
The latter term has r'-norm there <=C S R^(m-1+1/r')<=C R^m S^(1/r'). For m=0 its divided difference is zero. Off that arc use the orthogonal Malmquist decomposition K_B=direct sum of B_prefix K_(b_a). Each projection term is B_prefix(1-|a|²)/(1-bar a zeta) times (T_(bar B_prefix)P_m)(a). Summing absolute values yields C S R^m/|1-zeta|, whose off-arc r'-norm is <=C S R^m R^(1/r'-1)<=C R^m S^(1/r'). If R>=1/4, ordinary fixed-degree coefficient norms suffice: every Toeplitz factor is an H2 contraction and differs from its constant term operator by <=C_m(1-|a|²). Telescope, and use also the trivial fixed-degree norm bound to cap at one. Together with the harmonic-measure bound this proves (4).

Consequently for r=infinity (A87) or r>=2 (4),
    |t^k V_t^(k)(t,x)|<=C min(1,S)^lambda0 min(1,R)^(k-2) M_t(x),
    M_t=||G||_r, lambda0=1-1/r.                           (5)
No lower pole separation or bounded multiplicity beyond the original fixed exponent is required.

## 3. Uniform square observation and annular synthesis

For finite r, Cayley boundary coordinates give M_t^r proportional to int |V_t(i t u,x)|^r (1+u²)^(-1-r/2)du. For infinity it is the supremum of |V_t(i t u,x)|/(1+u²)^1/2 up to constants. Choose beta_time in (1/2-1/r,b0) (or in (1/2,b0) for infinity). Cover u by unit intervals with smooth enlargements. One-dimensional H^beta_time embedding into L^r bounds the local norms, also for infinity under its strict condition. At finite r, use (sum z_m)^(2/r)<=sum z_m^(2/r); weights on intervals after taking 2/r powers are summable O((1+|m|)^(-2-4/r)). At infinity bound the weighted supremum squared by the sum of local supremum squares with weights O((1+|m|)^-2). Plancherel in x and the local temporal Sobolev norm of e^(-iuv) show for each interval
    ||V_t||_(L2_x H^beta_time_u(localized))²
         <=C int (1+v)^(2 beta_time)|m_t|²|Fhat|² dxi.
This follows by Fourier transforming a fixed smooth interval cutoff times the exponential; translating the interval leaves the bound unchanged. For H>0 the dyadic v=tH sum of these multiplier squares is uniformly bounded, at small v by ell>b0 and at large v by beta_time<b0. For H=0 it is zero. Thus
    sum_t ||M_t||2²<=C||F||2².                             (6)

Use just omega=+e1,-e1 with a smooth angular partition supported where H/L>=1/2. On the fixed LP annulus v is bounded above/below by positive constants there. Choose c0 sufficiently small to avoid difference zeros. The multiplier of J_t=t^k V_t^(k)(t,x) is (-v)^k e^-v m_t, invertible with uniformly smooth scaled inverse on the sector. Thus the LP block is the sum of two convolutions of J_t with fixed scaled Schwartz kernels. Let W_t=min(1,S)^lambda0 min(1,R)^(k-2). To cover tau<1 and non-slowly-varying depth weights, dominate kernels by k_t=C_A t^-d(1+|x|/t)^-A of bounded mass and use Cauchy-Schwarz inside convolution:
    |Delta_t F|<=C sum_omega [k_t*W_t²]^1/2 [k_t*M_t²]^1/2.       (7)
The observation square still sums in L2 by (6).

## 4. Anisotropic geometry and width-count budget

Each imaginary shift i c0 l t changes |t+alpha_i| by at most fixed comparable factors (Re alpha_i>0 gives >=t before and after the shift). Multiplicities are uniformly bounded. Direct algebra gives
    |alpha_i|=q_i/(2h_i), Re alpha_i=q_i w_i/(2h_i²),
    1-|a_i|²=4t Re alpha_i/|t+alpha_i|², |1-a_i|=2t/|t+bar alpha_i|.
Hence
    S<=C sum_i t w_i q_i/(q_i²+t² h_i²),
    R<=C R_old, R_old=sum_i t/(t+w_i+|x-b_i|).
Indeed |alpha_i|>=sqrt(q_i)/2. Split the S majorant into S_far (individual sqrt(q_i)>=t) and S_near (sqrt(q_i)<t). The far part is bounded by S_old=sum_i t w_i/[(t+w_i)^2+|x-b_i|²]. Both radial sums S_old,R_old are slowly varying with factor C(1+|x-y|/t)^C, by denominator comparison termwise. Thus the smeared far weight is <=C min(1,S_old)^lambda0 min(1,R_old)^(k-2) for sufficiently large A.

For the near part an individual term s_i<=C w_i/h_i by q_i²+t²h_i²>=2t q_i h_i. It is supported in B(b_i,t) and zero unless w_i<t. Integrate along u_i and across the transverse ball:
    t^-d int s_i <=C (w_i/t) log(2t/w_i) when w_i<t.
Therefore k_t*s_i <= C z_i with z_i=1_(w_i<t)(w_i/t)log(2t/w_i)(1+|x-b_i|/t)^-A. Since 2lambda0>=1, min(1,S_near)^(2lambda0)<=S_near; capping using the kernel mass gives near smeared weight <=C min(1,sum_i z_i)^1/2. For every fixed e>0,
    sum_t t^-d int min(1,sum_i z_i)^(e/2)<=C_e n.
For e/2>=1 use the sum linearly; otherwise subadditivity of e/2 powers. Spatial integration and then dyadic t>w_i summation converge geometrically. No incorrect t-scale comparability of this anisotropic near weight is assumed.

Set e=d/s, c=min(1,lambda0 e), b=(k-2)e>d. Reduce the far budget to
    I=sum_t t^-d int min(1,S_old)^c min(1,R_old)^b.
Let r be the radius corresponding to rearrangement measure v=|B(0,r)|. For any sum of translated radial decreasing summands, its decreasing rearrangement at v is bounded by the sum of centered ball averages at radius r. The inverse-first-power average yields R_old^*(v)<=C t sum 1/(t+w_i+r) in d>=2. The inverse-square average in d=2 yields an extra log(2+r/(t+w_i)); for d>2 no log. Fix delta=1/2 and dominate that log by C[(t+w_i+r)/w_i]^delta. Then in every d>=2,
    S_old^*(v)<=C t sum_i w_i^(1-delta)/(t+w_i+r)^(2-delta).
These follow by splitting the radial integral at t+w_i. Hardy-Littlewood product rearrangement, L=t+r, r^(d-1)<=L^(d-1), and dropping the S cap give
    I<=C int L^(d-1) B_delta(L)^c sum_t t^(c-d)min(1,t A(L))^b dL
      <=C int U(L)^(d-c) Z(L)^c dL/L,
where A=sum 1/(w_i+L), B_delta=sum w_i^(1-delta)/(w_i+L)^(2-delta), U=L A<=n, Z=L B_delta. The dyadic sum is <=C A^(d-c) by splitting at 1/A (c<=1<d,b>d-c). For widths in an octave with lower endpoint W, the summands of Z are comparable to L W^(1-delta)/(W+L)^(2-delta), whose c-th power has integral dL/L bounded independently of W. Subadditivity over octaves proves I<=C n^(d-c)sum m_l^c. At c=1 this is Cn^d; one can alternatively keep S linear, rearrange its summands individually and rearrange only R to avoid the dimension-two log. Combining the far and near estimates,
    sum_t t^-d int [k_t*W_t²]^(e/2)<=C n^(d-c)sum m_l^c.        (8)
Choose k large as required, A sufficiently large for all the spatial decays.

## 5. Conclusion

In (7) raise to tau and sum, then Holder on the product of counting measure in t and spatial measure. Since 1/tau-1/2=s/d, the weight exponent is e=d/s and t^-s to power e is t^-d. Equations (6) and (8) prove (1). The argument is valid for tau<1: no quasi-Banach Young inequality was used. When b0>1/2 take r=infinity; at b0=1/2 any fixed finite r suffices and lambda0 can approach one. Jensen on m_l gives sum m_l^c<=n^c K^(1-c), as stated. The original co-centered dilation lower gives sharpness in unrestricted intervals. This is a new noninteger mixed theorem, but not a solution for unrestricted s>d or arbitrary real non-half-integer N.

Independent review requested particularly of the exact Weyl Fourier identity (3), finite-r projection (4), and smeared anisotropic geometry (8). No full analytic formalization or independent verification is asserted. A potential extension is a vector-valued Lp null observation by dyadic decomposition in tH and coordinate Marcinkiewicz multiplier bounds near the antipodal ray. The high decay b0=(d-1)/2 for j>=1 leaves room for p close to 2. That extension is not claimed here.
