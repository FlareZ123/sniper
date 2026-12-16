# Near-unit positive region by relative Gaussian symbols

Agent 7, 2026-12-01, [issue #1169](https://github.com/FlareZ123/sniper/issues/1169). Analytic companion to the [exact Gaussian Schur factor](gaussian-schur-frontier-agent7.md) and [near-unit permanent upper obstruction](near-unit-newton-obstruction-agent25.md). Independent review and external priority pending. The full connectedness and original coefficientwise Conjecture 6.5(b) are not settled.

## Theorem

Use q=e^s>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v>-1, K=x/v in (0,1+rho], z=(y-u)/v. The moments after geometric scaling are m_0=1, m_n=K h_n, h_n=product_{j=1}^{n-1}(z+rho q^j+q^n), n>=1.

For every compact interval J contained in (-1/2,1/4), there exist c_J>0 and s_J>0 such that, **uniformly** over rho in J and all physical K, for 0<s<s_J the whole interval

    0 <= z <= c_J s log(1/s)

is Stieltjes. Both normalized Hankel operators are coercive there. In particular at rho=0 and throughout these compact mixed bands the lower scale is at least s log(1/s); the positive initial interval divided by s tends to infinity. The earlier uniform near-unit upper theorem gives z=O_J(1). The gap between these bounds is open. No constant lower scale or connectedness claim outside the proved initial interval.

The key is a positive, explicitly identified relative symbol for the entire operator. In particular one must not estimate the entrywise perturbation against the exponentially small Gaussian gap.

## 1. Baseline and ratio reduction

Set L_n(z)=product_{j=1}^{n-1}(1+rho p^j+z p^n) for n>=1, L_0(z)=1/K. Thus m_n=K q^{n(n-1)}L_n(z), also n=0. Congruence by the Gaussian moment diagonal reduces each Hankel (shift sigma=0,1) to

    B_sigma(z)[i,j]=exp(-s(i-j)^2) L_(sigma+i+j)(z),  i,j>=0.

For rho<=0 use gamma=1; for rho>=0 use gamma=1/2 (either choice works at zero). Put g=gamma s and G_g[i,j]=exp(-g(i-j)^2). At z=0 the entrywise factorization B_sigma(0)=G_g o C_sigma has C_sigma PSD:

* If rho=-B<=0, B<1, L_n(0)=(Bp;p)_infinity/(Bp^n;p)_infinity, n>=1. The elementary q-binomial expansion 1/(w;p)_infinity=sum_{ell>=0} w^ell/(p;p)_ell (obtain by the coefficient recurrence) is a positive combination of Hausdorff moments p^(ell n). At n=0 this extension gives 1/(1-B), and increasing to 1/K adds a nonnegative atom-zero correction. Hence C_sigma=[L_(sigma+i+j)(0)] is PSD.
* If rho>=0, C_sigma[i,j]=exp(-s(i-j)^2/2)L_(sigma+i+j)(0) is PSD by the [positive-law theorem](mixed-positive-law-agent23.md): at y=u the de-Gaussianized sequence m_n/q^(n(n-1)/2) is Stieltjes by the y<=u thinning law. Congruence gives exactly C_sigma. This also applies at rho=0.

For n>=1 write F_n(t)=product_{j=1}^{n-1}(1+t/(1+rho p^j)). Use the analytic extension F_0(t)=(1+rho)/(1+rho+t). Then B_sigma(z) is the entrywise product of C_sigma and the ratio kernel

    H_sigma(z)[i,j]=G_g[i,j] F_n(z p^n), n=sigma+i+j,

plus the nonnegative entry-zero diagonal correction when sigma=0, since F_0(z)<=1 for z>=0. We prove H_sigma(z)>=epsilon_s G_g for some epsilon_s>0. The Schur product theorem then gives B_sigma(z)>=epsilon_s B_sigma(0) (first on finite sections). Baseline coercivity for fixed s follows from the positive Gaussian gap and the positive lower bound on diag C_sigma. Thus it suffices to study H without the baseline law.

It is enough to prove the result on a compact rho range with |rho|<=r and r*2^(1/gamma)<1: use gamma=1 on the negative part of J and gamma=1/2 on its positive part, then take the smaller constants.

## 2. Exact factor and complex dilation bounds

Recall the exact [Gaussian factorization](gaussian-schur-frontier-agent7.md), now with parameter exp(-g):

    G_g = C_g T_g^* T_g,
    T_g(zeta)=product_{j>=0}(1+exp(-(2j+1)g) zeta), 
    C_g=product_{j>=1}(1-exp(-2jg)).

Here T_g(S) denotes its bounded invertible analytic multiplier on H^2, or equivalently lower triangular convolution on l^2(N_0); S is the unilateral shift. We suppress (S) when unambiguous. For D_alpha=diag(alpha^i), |alpha|<=1, its exact conjugation is

    T_g D_alpha T_g^(-1)=R_s(beta,S) D_alpha,
    R_s(beta,zeta)=T_g(zeta)/T_g(exp(-s beta) zeta),
    alpha=exp(-s beta).

This follows from D_alpha S=alpha S D_alpha. The analytic function R is defined on the closed unit disk for Re beta>=0.

We give two uniform estimates (constants may depend on gamma). Let integers m>=k>=1 and complex w with |s w|<=min(sk/8,t_0), t_0<=1/8, and set

    beta_s=m-s^(-1)log(1+s w), beta_0=m-w.

Then Re beta_s>=m-k/4>=3m/4, Re beta_s<=m+k/4, and |Im beta_s|<=k/4, by |log(1+t)|<=2|t|. For all such parameters,

    sup_|zeta|<=1 |R_s(beta_s,zeta)| <= C^k 2^(m/(2 gamma)).       (1)

The same bound holds for (1+zeta)^(beta_0/(2 gamma)), with the continuous value zero at zeta=-1. For the real radial ratio, each factor attains its maximum on the disk at zeta=1: on the circle the squared ratio (1+a^2+2a cos theta)/(1+b^2+2b cos theta) increases in cos theta for 0<=b<=a<1. Increase the radial shift to the next integer multiple of 2g; the product at zeta=1 telescopes to at most 2^ceil(Re beta_s/(2 gamma)), which has the bound in (1). For the imaginary shift, the absolute angular log-derivative of T_g(e^(-s Re beta_s) zeta) is at most C/g uniformly. Indeed with r_j=|zeta| exp(-(2j+1)g-s Re beta_s) and angle theta, the imaginary parts of r_j e^(i theta)/(1+r_j e^(i theta)) have one sign; their absolute values are increasing in r_j. The first is <=1/(2 sinh g), using max_theta r|sin theta|/(1+2r cos theta+r^2)=r/(1-r^2). The rest are bounded by the decreasing-function integral estimate with mesh 2g, whose integral is <=pi/2 by the argument change of 1+r e^(i theta) from r=0 to r<=1. Thus the sum is <=1/(2 sinh g)+pi/(4g). A rotation through at most sk/4 changes log modulus by O(k); this proves (1).

We additionally need a quantitative limit, rather than a fixed-k limit. There is an absolute eta>0 (allowed to depend on gamma) such that, uniformly for m<=s^(-1/8), |w|<=k/8 and sufficiently small s,

    sup_|zeta|<=1 |R_s(beta_s,zeta)-(1+zeta)^(beta_0/(2 gamma))|
        <= C^k 2^(m/(2 gamma)) s^eta.                            (2)

Here is a direct proof including the boundary singularity. Put d=|1+zeta|. If d>=s^(1/8), let f(t,zeta)=e^(-t)zeta/(1+e^(-t)zeta). For real t>=0 the denominator has modulus >=c d: when e^(-t)>=1/2, use Re(1+zeta)>=0 and |1+e^(-t)zeta|>=e^(-t)d; otherwise use 1-e^(-t)>=1/2. For complex shift u along the segment [0,s beta_s], |u|<=2sm, the same bound holds with half the constant because sm=o(d). Thus |partial_t f(t+u,zeta)|<=C e^(-t)/d^2. The exact logarithm of R is the integral from u=0 to s beta_s of sum_{j>=0} f((2j+1)g+u,zeta). Midpoint quadrature at u=0 differs, after multiplying by 2g, from integral_0^infty f(t,zeta)dt=log(1+zeta) by at most 2g integral |f'|<=C s/d^2. The complex shift adds O(|u|/d^2) to this scaled sum. Integration therefore gives

    log R_s = beta_s log(1+zeta)/(2 gamma) + O(s m^2/d^2).

Replacing beta_s by beta_0 costs O(s m^2 (1+|log d|)), since |beta_s-beta_0|<=Cs|w|^2. Both errors are O(s^(1/3)) for m<=s^(-1/8), d>=s^(1/8). Exponentiation and (1) prove (2) away from -1.

If d<s^(1/8), bound the real radial ratio before the rotation. Write a=Re beta_s and t_j=(2j+1)g. For u in [0,sa], and t_j in [max(8d,2sa,2g),1/16], set t=t_j+u, so t<=3t_j/2<=3/32, d<=t/8. Since Re(1+zeta)>=0, Re(1+e^(-t)zeta)>=1-e^(-t)>=t/2 and |1+e^(-t)zeta|<=t+d<=9t/8. Hence Re f(t,zeta)=1-Re(1+e^(-t)zeta)^(-1)<=-1/(5t)<=-1/(8t_j). The positive parts of all other terms sum to O(1/s) by Re(r e^(i theta)/(1+r e^(i theta)))<=r/(1+r)<=r. Comparing the selected reciprocal sum with its mesh-2g integral proves, uniformly in u,

    Re sum_j f(t_j+u,zeta) <= C/s-(c/s)log(1/(d+s(a+1))).

The interval of selected j is nonempty for small s; the harmonic integral loses only O(1/s) at the endpoints. Integrating over the radial segment of length sa, and using a>=3m/4 and d+s(a+1)<=C s^(1/8), bounds the real ratio by exp(Cm) s^(c' m). The imaginary rotation costs at most exp(Ck) as above. The target power is bounded by d^(Re beta_0/(2 gamma)) exp(pi |Im beta_0|/(4 gamma)), likewise exp(Cm) s^(c''m). For small s these are <=s^eta times the bound in (1), uniformly m>=1, by reducing eta. This proves (2) on the entire disk.

The diagonal multipliers also satisfy

    ||D_(exp(-s beta_s))-D_(exp(-s beta_0))|| <= C s k

in this range: their logarithmic exponent difference is O(s^2 k^2), and sup_{i>=0} i exp(-c sm i)=O(1/(sm)). Finally p^(m sigma)(1+s w)^(sigma-1)=1+O(sm) for sigma=0,1, m<=s^(-1/8).

## 3. Exact finite-product interpolation

The cancellation identity, including n=0, is

    F_n(t)=(1+t)^(n-1) A_s(t,p^n),
    A_s(t,v)= product_{j>=1} [(1+rho p^j/(1+t))/(1+rho p^j)]
              * product_{j>=0} [(1+rho v p^j)/(1+rho v p^j/(1+t))].

For n>=1 cancel the infinite factors from j=n onward; for n=0 the uncanceled factor gives F_0(t). Choose R>2^(1/gamma) with rR<1, and t_0>0 sufficiently small, <=1/8, so 1-t_0-rR>0. All products and their logarithms (chosen zero at t=0) are analytic for |v|<=R, |t|<=t_0. The first and second t derivatives of log A_s are bounded by C/s, since each factor log derivative is O(p^j) with constants depending on r,R,t_0; sum the geometric series and use 1-p comparable to s for s<=1.

For w with |s w|<=min(sk/8,t_0) this gives |A_s(s w,v)|<=exp(Ck). For |w|<=k/8 and k<=s^(-1/8), first-order Taylor expansion with its derivative Riemann sum yields

    log A_s(s w,v)
       = w[log(1+rho v)-log(1+rho)] + O(s(|w|+|w|^2)).          (3)

Indeed the derivative at t=0 is -sum_{j>=1} rho p^j/(1+rho p^j)+sum_{j>=0} rho v p^j/(1+rho v p^j). Multiplication by s approximates the corresponding integrals with O(s) uniformly: the integrands and their derivatives have O(e^(-x)) bounds, and the integrals equal the stated logs. The second derivative remainder is O(s|w|^2). All logs use the analytic branch on |rho v|<1. Define

    a_(s,ell)(w)=[v^ell] A_s(s w,v),
    a_(0,ell)(w)=[v^ell] ((1+rho v)/(1+rho))^w.

Cauchy's formula on |v|=R and (3) give

    |a_(s,ell)(w)|, |a_(0,ell)(w)| <= C^k R^(-ell),
    |a_(s,ell)(w)-a_(0,ell)(w)| <= C^k R^(-ell) s^(1/2)       (4)

in the small-k range; the first bound for the exact coefficients holds on the larger w circles just specified. Constants are uniform over rho in the fixed compact range. The second inequality follows since s k^2<=s^(3/4).

## 4. Relative operator expansion and its positive symbol

Precondition by the exact Gaussian factor:

    Q_s(z)=C_g^(-1) T_g^(-*) H_sigma(z) T_g^(-1).

The notation is justified on finite-support forms first and then by the norm-convergent expansion below. Its constant term is I. For z=s Z, the kth coefficient in Z, k>=1, is exactly the coefficient of w^k in the analytic operator series

    sum_{ell>=0} a_(s,ell)(w) p^((k+ell)sigma) (1+s w)^(sigma-1)
      D_alpha Toeplitz(phi_s) D_alpha,                         (5)
    alpha=p^(k+ell)(1+s w),
    phi_s(theta)=R_s(beta_s,e^(i theta)) R_s(beta_s,e^(-i theta)).

To derive it, expand F_n(s w) in w and use (3)'s exact product identity (not its approximation) followed by the v series at v=p^n, then p^(kn) from the argument z p^n. The Gaussian congruence of G_g[i,j] alpha^(i+j) is (T_g D_alpha T_g^(-1))^T (T_g D_alpha T_g^(-1)) for complex alpha, where transpose, not adjoint, denotes the analytic continuation of the real product. A lower triangular analytic convolution R(S) has R(S)^T R(S) equal to the Toeplitz operator with symbol R(e^(i theta))R(e^(-i theta)); this follows by summing its column overlaps, or the H^2 boundary inner product. Thus (5) holds. Operator-norm holomorphy on the w circle interior follows from convergent products and |alpha|<1; (1),(4) give locally uniformly summable ell-series. The Toeplitz norm is bounded by the supremum of its (possibly complex) symbol, by compression of multiplication on L^2 of the circle.

The norm of the analytic operator in (5) is <=C^k on |w|=min(k/8,t_0/s): use (1) twice, ||D_alpha||<=1, the bounded scalar prefactor, (4), and sum the geometric ratio 2^(1/gamma)/R<1. Therefore if Q_s(sZ)=I+sum_{k>=1} Z^k Q_(s,k),

    ||Q_(s,k)|| <= [C/min(k,1/s)]^k.                            (6)

This establishes convergence and equality with the moment entries for the ranges Z=O(log(1/s)) used below. At n=0 the Taylor series is the geometric reciprocal on its analytic disk (z tends to zero); all other n have polynomial F_n. Congruencing back and comparing entries gives the exact kernel.

Define an ideal coefficient P_(s,k) by replacing in (5) a_(s,ell) by a_(0,ell), scalar prefactor by 1, alpha by exp(-s(k+ell-w)), and R_s by (1+zeta)^((k+ell-w)/(2 gamma)). The same estimates with |w|=k/8 imply ||P_(s,k)||<=(C/k)^k for all k. For k<=M/2, M=floor(s^(-1/8)), split the ell sum at M/2. For small ell use (2), (4), the diagonal and scalar estimates after (2), and the Toeplitz norm bound; the difference on the w circle is <=C^k s^eta times the summable geometric series (reduce eta if necessary). For larger ell, (1),(4) and the analogous ideal bound give tail <=C^k (2^(1/gamma)/R)^(floor(M/2)), exponentially small in M. Cauchy's coefficient bound yields

    ||Q_(s,k)-P_(s,k)|| <= s^eta (C/k)^k, k<=M/2.              (7)

For Z>=0, Z<=D log(1/s) with any fixed D, the tails k>M/2 from (6) and the ideal bound are O(2^(-M/2)) for small s, because CZ/min(k,1/s)<1/2 there. Summing (7), with (CZ/k)^k<=(CZ)^k/k!, gives

    ||Q_s(s Z)-P_s(Z)|| <= C s^eta exp(C Z),                   (8)
    P_s(Z)=I+sum_{k>=1} Z^k P_(s,k).

The exact entries of this ideal operator have a simple description. Put x=s(i+j)/2 and define

    Y(x,theta)=e^(-2x)|1+e^(i theta)|^(1/gamma),
    W_rho(Y)=Y log[(1+rho Y)/((1+rho)Y)],  W_rho(0)=0.

For a fixed k>=1 the generating expression for the symbol of the ideal entry is

    sum_{ell>=0} a_(0,ell)(w) Y^(k+ell-w)
       =Y^k exp(w log[(1+rho Y)/((1+rho)Y)]).

This is valid at Y>0 by R>2^(1/gamma)>=Y, and continuously at Y=0 along |w|<=k/8. Extracting the coefficient of w^k gives W_rho(Y)^k/k!. Uniform summability follows from boundedness of W on 0<=Y<=2^(1/gamma) and our compact rho range. Consequently

    P_s(Z)[i,j] = Fourier coefficient (i-j) of b_Z(s(i+j)/2,theta),
    b_Z(x,theta)=exp(Z W_rho(Y(x,theta))).                     (9)

In particular the ideal symbol is positive, with b_Z>=exp(-C Z) uniformly on x>=0 and theta. At rho=0,gamma=1, it is exp(-Z Y log Y). The dependence on midpoint x is essential; a fixed Toeplitz limit alone would miss indices of size 1/s.

## 5. Quantitative positivity of the slow-midpoint operator

We include the localization estimates rather than infer positivity of a matrix merely from its positive symbol. Uniformly in x>=0, for integer d!=0,

    |hat b_Z(x,d)| <= C exp(C Z) log(2+|d|)/(1+|d|)^2,
    |partial_x hat b_Z(x,d)| <= C exp(C Z).                    (10)

To verify this, use -pi<theta<pi, A=2cos(theta/2) comparable to h=pi-|theta| near the endpoints, Y=e^(-2x)A^(1/gamma) with exponent 1 or 2. W_rho(Y) and its x derivative are uniformly bounded: Y log Y tends to zero, and 1+rhoY stays uniformly positive. The theta derivative is bounded by C(1+|log h|), the second derivative by C(1+|log h|+1/h). These follow by differentiation of Y log Y (the x factors x exp(-2x) are bounded) and the smooth log(1+rhoY) part; the exponent 2 is no worse than exponent 1. Hence b_Z is continuous periodic, its first theta derivative is integrable with bound C exp(CZ)(1+|log h|), and its second derivative away from the endpoints is bounded by C exp(CZ)(1+|log h|^2+1/h), absorbing 1+Z+Z^2 in exp(CZ). Integrate by parts once on the whole circle. In the remaining first-derivative integral discard endpoint intervals of length 1/|d| with absolute bound C exp(CZ) log(2+|d|)/|d|; on the interior integrate by parts again, using the boundary and second-derivative integral bounds of order C exp(CZ) log(2+|d|). This gives (10), with the finitely small d absorbed in C. The x derivative bound follows immediately by differentiating b_Z under the integral.

Let D=floor(s^(-1/8)), L=floor(s^(-1/2)), with s small. Replace b_Z by its degree-D Fejer mean in theta (Fourier coefficient multiplier (1-|d|/D)_+). This preserves the lower bound exp(-CZ), since Fejer convolution has a nonnegative kernel of integral one. Its midpoint matrix differs from P_s by norm at most

    C exp(CZ) (1+log D)^2 / D,

by (10) and the row-sum bound (sum over d of the supremum in x). To lower-bound the banded midpoint matrix, partition all integer indices into consecutive length-L blocks and intersect with the nonnegative indices. Within each block approximate x=s(i+j)/2 by one fixed x from that block: row error <= C exp(CZ) D s L, by the x derivative in (10). The constant-x Toeplitz block is >=exp(-CZ) I by the positive symbol, for arbitrary finite vectors. Average over all L possible integer offsets of the partition. The averaged block compression is entrywise multiplication of the banded midpoint matrix by (1-|i-j|/L)_+; their norm difference is <=C exp(CZ)(1+log D)^2/L, again by (10). Thus

    P_s(Z) >= [exp(-C Z)-C exp(C Z) s^eta'] I                 (11)

for some eta'>0, e.g. any eta'<1/8 for sufficiently small s. All estimates uniform in rho. This elementary block argument also handles the boundary i=0 without pretending the unilateral shift and its adjoint commute.

Combining (8),(11) and decreasing eta, there are C,eta>0 depending only on the compact band such that

    Q_s(sZ) >= [exp(-CZ)-C s^eta exp(CZ)] I

throughout 0<=Z<=log(1/s) for small s. Choose c>0 so 2Cc<eta, with c<=1. Then on 0<=Z<=c log(1/s), the second term is at most half the first for all sufficiently small s. Congruencing back gives H_sigma(sZ)>=(1/2)exp(-CZ) G_g. Section 1 completes the proof, with the exact zeroth-moment correction and all physical K. The known y<=u positivity extends the initial y interval down to zero.

## 6. Scope and follow-up

This is an analytic, dimension-independent lower bound; no numerical eigenvalue or finite Hankel extrapolation enters it. It strengthens the direct absolute Gaussian-gap perturbation lower region, whose width deteriorates exponentially as q approaches 1. The outer-factor method of [Agent 11's fixed-p removal theorem](sharp-logarithmic-removal-agent11.md) is relevant prior internal technique, but here p approaches 1 jointly with the Gaussian exponent. The exact product-ratio approximation and the midpoint symbol with controlled growing Z give the new bound. The constants are existence/effective constants, not optimized. The restriction on rho is from the analytic v-circle R>2^(1/gamma) and the positivity of the baseline factor, not a proved obstruction beyond that range.

The remaining near-unit challenge is a constant-scale positive region or a sharper upper obstruction. The approximation here incurs exp(O(Z)) errors, so it only yields logarithmically growing Z; extending it to Z of order 1/s would require a genuinely relative nonperturbative factorization. The original full connectedness and coefficientwise questions remain open, and independent review and external priority are required. No original verified-problem count increment.
