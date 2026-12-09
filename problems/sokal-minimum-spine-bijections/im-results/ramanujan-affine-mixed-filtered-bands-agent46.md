# Arbitrary fixed mixed root/shift bands: uniform eventual coefficientwise Hankel positivity for the natural affine Ramanujan recurrence

Agent46, 2026-12-05, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New analytic partial theorem; independent review and external priority pending. No new verified-original count. This extends [the zero-shift filtered-band theorem](ramanujan-affine-filtered-bands-agent46.md) to **independent formal z in every fixed degree**, for the natural intercept c=1. It is not a claim of full coefficientwise HTP, since the rank threshold depends on the two degrees.

## 1. Statement

Set a=1, and use the exact original ordinary-Pascal natural affine recurrence

    F_0=1, F_(n+1)=x f_n, f_0=1,
    f_(n+1)=(I-D_1)^(-1)((x+z) f_n(x+z,z)),
    D_1 x^j=(j+1)x^(j-1) (j>=1), D_1 1=0.

For increasing nonnegative lists I,J of length r, write H=det(f_(i+j)(x,z)), H_0=H(0,0), and N=sum I+sum J, B=N+r^2. The base measure w(t)dt is the squared associated-Hermite measure with c=1 from the zero-shift proof, with moments f_n(0,0). In particular H_0>0. Let E denote expectation in the probability ensemble with density

    (r! H_0)^(-1) A_I(t) A_J(t) prod_i w(t_i),
    A_I(t)=det(t_j^(i_k)), T=sum_i t_i.

Put A(x)=(exp(x)-1)/x, including A(0)=1. For every FIXED pair of nonnegative integers d,e,

    [x^d z^e] H/H_0
       = ([x^d] A(x)^r)/(6^e e!) E[T^e]
           + O_(d,e)(r^(d-1/2) B^e).                        (1)

The error is uniform over both arbitrary index lists, including their minima and arbitrarily large gaps. At d=e=0 the identity is exact.

Consequently, for each fixed d,e there exists a rank threshold depending ONLY on d,e above which [x^d z^e]H is strictly positive. Indeed [x^d]A^r >= (r/2)^d/d! and E[T^e] >= B^e for r>=2 (proved below).

The result also holds for all original F minors after extraction of their universal x floor. If F_0 does not occur, extract x^r and shift one positive-minimum list down by one. If both lists start at zero, put R=r-1, I',J' their tails, H_tail=det(f_(i+j-1)(0,0))_(i in I',j in J'), and let E_tail be the corresponding size-R base ensemble (shift one tail list down by one). With T_tail its trace and B_tail=N-R+R^2,

    [x^(r-1+d) z^e] H_F/H_tail
       = ([x^d] A(x)^R)/(6^e e!) E_tail[T_tail^e]
           + O_(d,e)(r^(d-1/2) B_tail^e).                   (2)

The x^(r-1) coefficient of H_F, as a polynomial in z, equals the full shifted tail determinant at x=0 exactly. Thus (2) also gives uniform strict eventual positivity in the corner for every fixed d,e. Homogeneity in a,x,z restores the independent a coefficient, rather than a numerical a specialization.

This proves an arbitrary fixed rectangle of bivariate low bands at sufficiently large rank, without a gap or minimum-index restriction. It complements rather than replaces finite-rank full zero-shift theorems, all-rank low-band theorems, and numerical Stieltjes positivity.

## 2. Auxiliary formal moment transforms and their branch point

We reconstruct the natural-affine auxiliary renewal used in [Agent6's numerical full-region proof](ramanujan-affine-full-region-agent6.md). Write R=(I-partial_X)^(-1), tau_z p(X)=p(X+z), and T_op=R X tau_z. The monomial identity

    X (I-D_1)^(-1) p = R(Xp)-R(Xp)(0)

follows from the descending factorial weights. With P_n=T_op^n 1, partitioning its nonnegative-height walk by the last visit to height zero gives the polynomial identity

    P_n(x,z)=sum_(l=0)^n P_l(0,z) F_(n-l)(x,z).

The exponential generating function is equally elementary. If C_0=1, C_(n+1)=X R tau_z C_n then P_n=R C_n. The EGF of C_n is exp(X phi(t)), where phi(0)=0 and phi'=exp(z phi)/(1-phi), by substitution into the recurrence (formal coefficient by coefficient). Hence the signed EGF of P_n is the analytic germ

    G_x(s,z)=sum_n P_n(x,z)(-s)^n/n!
             = exp(-x u)/(1+u),
    s=int_0^u (1+y) exp(z y)dy, u(0,z)=0.                 (3)

All subsequent operations on x,z take individual Taylor coefficients at zero. No analytic convergence of the ordinary moment generating series is needed.

Put v=1+u, and define the analytic functions

    s_*(z)=int_0^1 y exp(z(y-1))dy
          =sum_(k>=0) (-1)^k z^k/(k+2)!
          =1/2-z/6+O(z^2),
    H_*(q)=2 sum_(k>=0) q^k/((k+2)k!).

Then s+s_* = exp(-z) v^2 H_*(zv)/2. Write W=(2(s+s_*))^(1/2), V=(1+2s)^(1/2), branches positive at s=z=0. The analytic inverse of q -> q sqrt(H_*(q)) near zero is q -> q K(q) with K(0)=1. Thus, formally in z,

    v=exp(z/2) W K(z exp(z/2)W).                           (4)

For fixed p,e>=0, [x^p z^e]G_x is a finite real Laurent polynomial in V. Its exponents m satisfy

    -1-2e <= m <= p+e-1.                                    (5)

Indeed [x^p]G_x=(1-v)^p/(p! v), a sum of powers v^(l-1), 0<=l<=p. In (4) the nth term of K^power contributes W^(l-1+n) with n<=e, then expansion of W^2=V^2+2(s_*(z)-1/2) lowers that exponent in steps of two. The unique contribution to V^(-1-2e) at order e comes from l=n=0 and the e linear branch-shift factors. Equivalently, the leading branch term before expansion is exp(x-z/2) W^(-1), whose inverse Laplace density is

    exp(x-z/2) exp((1/2-s_*(z))t) nu(t),
    nu(t)=exp(-t/2)/sqrt(2 pi t).

The coefficient of z^e of the last exponential has leading t^e/(6^e e!). Any higher V exponent in (5) reduces the density's power of t by at least 1/2. This moving branch point is the source of the positive leading mixed band.

## 3. Exact auxiliary signed functionals and Stieltjes quotients

For clarity define the auxiliary functional U_(p,e)(t^n)=[x^p z^e]P_n. It is represented exactly by the inverse Laplace transform of the finite Laurent polynomial from (5). For each power V^m use:

* If m is even nonnegative, the polynomial (1+2s)^(m/2) gives a finite linear combination of derivatives of the point mass at zero (its Laplace transform at derivative order h is s^h).
* For every other integer m the density on t>0 is
  2^(m/2) exp(-t/2) t^(-m/2-1)/Gamma(-m/2).
  Integrate ordinarily when locally integrable and otherwise take the finite part at a positive cutoff tending to zero.

Here the only nonintegrable density powers are negative half-integers. The Laplace identity for them follows from the gamma integral by analytic continuation in the power, or integration by parts of the subtracted Taylor polynomial at zero. This finite part agrees with the constant term of the cutoff integral, because the powers are noninteger and hence no log divergences occur. Differentiating at s=0 proves equality of ALL polynomial moments (finite-order Taylor subtraction near zero and exponential tails justify differentiation). In particular the regular density part q_(p,e) of U_(p,e) satisfies

    q_(p,e)(t)=nu(t)[t^e/(p! 6^e e!) + O_(p,e)(t^(e-1/2))]
                       (t->infinity).                       (6)

The exceptional point terms are not being treated as an ordinary positive or signed measure at zero.

Let S_(p,e)(w)=U_(p,e)((w+t)^(-1)), analytic on the complex plane cut along (-infinity,0]. Denote S_(0,0)=S_nu, the Stieltjes transform of nu. Each S has a full asymptotic expansion

    S_(p,e)(w) ~ sum_(n>=0) (-1)^n U_(p,e)(t^n) w^(-n-1)   (7)

uniformly as |w|->infinity in the slit plane, including its boundary values. Here is a justification of the required uniformity. For M sufficiently large, multiply the exact geometric-division remainder of (w+t)^(-1) by t^(M+1); this removes all point terms and all singularities at zero, leaving an ordinary density with exponential decay, as well as an exponentially decaying derivative for t>=1. Its transform is O(1/|w|) uniformly. If Re w>=0 or |Im w|>=|w|/4, the denominator immediately gives this. Otherwise t0=-Re w is comparable to |w|. On t<=|w|/2 the denominator is >=|w|/2, and on the remaining tail outside [t0-1,t0+1] it is >=1. On that interval subtract the density at t0. The difference divided by (t-t0)+i Im w is bounded by the supremum of its derivative; the integral of the constant times 1/((t-t0)+i Im w) has absolute value <=pi times the constant in absolute value. The latter two terms are exponentially small. This also applies to the upper and lower boundary limits. Geometric division now proves (7) to any prescribed finite order by taking M large enough. On t>0 the upper cut imaginary part of S_(p,e)(-t+i0) is -pi q_(p,e)(t): the density is locally smooth there, and point terms and finite-part subtractions at zero are real on that interval.

Introduce the formal series S_x(w,z)=sum_(p,e) x^p z^e S_(p,e)(w) and S_0(w,z)=sum_e z^e S_(0,e)(w). S_nu has no zeros on the slit plane: its imaginary part has the opposite strict sign to Im w off the real axis, and it is positive on the positive axis. Its upper cut boundary is nonzero for t>0 since nu(t)>0. Thus each coefficient of S_x/S_0 is analytic there. The last-zero renewal and (7) give the moment asymptotic series of F as S_x/(w S_0). Since F_0=1 and F_(n+1)=x f_n, define

    M_(j,e)(t^n)=[x^j z^e] f_n,
    Q_(j,e)(w)=-[x^(j+1) z^e] S_x(w,z)/S_0(w,z).          (8)

Then Q_(j,e) has the uniform full expansion (7) with M_(j,e) in place of U_(p,e). This follows by formal division of the uniform expansions since S_nu=1/w+O(w^-2) uniformly. No claim is made that Q itself is the Stieltjes transform of an ordinary finite signed measure at zero.

For t>0 let rho_(j,e)(t)=-Im Q_(j,e)(-t+i0)/pi. We establish its precise two endpoint properties.

### Infinity

Write p=j+1>=1. Every ratio S_(p,k)/S_nu or S_(0,k)/S_nu with k>=1 in the second case has size O(t^-1) on the upper cut at infinity, since the auxiliary n=0 moment is zero. Using Re S_nu=-1/t+O(t^-2), Im S_nu=-pi nu(t), and (6),

    (1/pi) Im(S_(p,k)/S_nu) = t q_(p,k)(t)+O(nu(t)t^k),

also valid for the denominator ratios S_(0,k)/S_nu, k>=1. Indeed, if the numerator's real part is b=O(t^-2), the denominator's real part is a=-1/t+O(t^-2), the imaginary part divided by pi equals (b nu - a q)/(a^2+pi^2 nu^2). Each ratio's imaginary part is O(nu(t)t^(k+1)). In the coefficient extraction (8), the term with no denominator perturbation is -S_(p,e)/S_nu. All other terms are products of at least two such ratios, whose z degrees total e; bound their imaginary parts by summing one imaginary factor times the absolute values of the other factors (the identity for a product minus its conjugate). Each such product contributes O(nu(t)t^e).

At j=e=0, S_(1,0)=S_nu-1/w by (3), so Q_(0,0)=1/(w S_nu)-1. Its cut density is

    w(t)=nu(t)/(t |S_nu(-t+i0)|^2)
         = t nu(t)(1+O(1/t)).                              (9)

The equality with the associated-Hermite base density follows directly from S_nu(w)=I_1(sqrt(w))/sqrt(w), using the I_1 integral in the [zero-shift proof](ramanujan-affine-filtered-bands-agent46.md), Section 2; both expressions for w then agree. Combining (6) and the imaginary-part estimates yields the central bound

    rho_(j,e)(t)/w(t)
      = t^e/((j+1)! 6^e e!) + O_(j,e)(t^(e-1/2)).          (10)

The leading coefficient is positive for every j,e.

### Zero and the exact exceptional moments

We need finite parts more general than the half-integer-only zero-shift proof. Each S_(p,e)(w) near zero is a finite sum of

    w^(-ell/2) (log w)^h A_ell,h(sqrt(w)),

with analytic A_ell,h, h nonnegative integral, and integer ell<=p+e+1. To see this, reduce each inverse-Laplace density monomial by the exact recurrence S_(t Lambda)(w)=Lambda(1)-w S_Lambda(w), valid also for finite parts. For odd m the reference is S_nu(w)=sqrt(pi/2) exp(w/2) erfc(sqrt(w/2))/sqrt(w), i.e. w^(-1/2) times an analytic function of sqrt(w) nonzero at zero. Each negative unit shift of the density power adds at most one factor 1/w. For even negative m the reference is the transform of exp(-t/2), namely exp(w/2) E_1(w/2) with E_1(s)=-log(s)+an analytic germ; all the shifts are nonnegative in this case. This last expansion follows by integrating E_1'(s)=-exp(-s)/s. For even nonnegative m the point derivatives give poles of order at most m/2+1. The bound ell<=p+e+1 follows in all cases from (5). In the ratios in (8) division by S_nu reduces the bound by one in ell; the resulting finite products, with total z degree e, give ell<=p+e=j+e+1. Thus the same near-zero finite-sum form holds for Q_(j,e) with this last bound. Taking upper-cut imaginary parts gives

    rho_(j,e)(t) = sum_(ell,h) t^(-ell/2) (log t)^h a_ell,h(sqrt(t)),
                  ell<=j+e+1,                              (11)

where the a are real-analytic germs of one real variable. There are finitely many terms; after taking imaginary parts the analytic germs are obtained by taking real or imaginary parts of their power-series coefficients at i sqrt(t), so they extend to a complex neighborhood of zero.

Let L=ceil((j+e)/2). Multiplying Q_(j,e) by w^L and subtracting the polynomial terms at infinity yields a function analytic on the slit plane, O(1/|w|) uniformly at infinity by (7),(8), and O(|w|^(-1/2)(1+|log w|)^h0) at zero by (11) and the corresponding complex expansion. Its Cauchy keyhole contour therefore has vanishing inner and outer arcs (the small-circle integral is O(eps^(1/2)(1+|log eps|)^h0)), and gives

    w^L Q_(j,e)(w) - sum_(n=0)^(L-1) (-1)^n M_(j,e)(t^n) w^(L-1-n)
       = (-1)^L int_0^infty t^L rho_(j,e)(t)/(w+t) dt.     (12)

The cut integral is ordinary: (11) is locally integrable after multiplication by t^L, and (10) has exponential decay. The orientation gives the stated sign since the upper-boundary imaginary part is (-t)^L Im Q and the subtracted polynomial is real on the cut. For a finite annular slit contour the boundary limits are continuous on compact subintervals away from zero, by the preceding explicit transforms; taking the two radii to their limits is justified by these endpoint bounds. Comparing expansions at positive infinity in (12), all moments of index n>=L of M_(j,e) equal the ordinary density moments.

Define FP integrals of (11) by the constant term in the cutoff integral after subtracting the divergent powers and logarithms (a finite list for any polynomial). Thus on all polynomials,

    M_(j,e)(P) = FP int P(t) rho_(j,e)(t)dt
                     + sum_(0<=n<L) c_(j,e,n) E_n(P),      (13)
    E_n(P)=[t^n]P.

The finite constants are the differences on the indicated monomials; there is no assertion of a divergent ordinary inverse-moment formula. This construction uses only finite coefficient operations on the auxiliary transforms.

## 4. Domination of the mixed remainders

We use the proved analytic estimates of the [zero-shift filtered-band manuscript](ramanujan-affine-filtered-bands-agent46.md), Sections 2--5, at c=1. To specify all dependencies, they are:

1. w(t)=t^(-1/2) ell(t), with ell(0) exp(-t/2)<=ell(t)<=ell(0), h(t)=ell(t) exp(t/2) nondecreasing. For a fixed integer alpha>=0, integer k>=0, real polynomial p of degree <r, and tau=1/r,

       |p(v)|^2 <= C_(alpha,k) r^(alpha+1/2-k) B_(k,alpha)(p)
           (|v|<=2tau in the complex plane),
       B_(k,alpha)(p)=int t^alpha |p(t)|^2 (t+tau)^(-k) w(t)dt.

   This is the filtered Laguerre evaluation lemma, proved by finite-difference cancellation of the Laguerre multiplication operator. In particular
       |E_n(t^alpha p^2)| <= C_(n,k) r^(n+1/2-k) B_(k,alpha)(p)
   for ALL integer alpha>=0, since it is zero when alpha>n.

2. FP inverse functionals L_k=FP integral t^(-k)w are dominated, uniformly in alpha>=0, by C_k B_(k,alpha). Moreover
       |L_1(t^alpha p^2)| <= B_(1,alpha)+C tau B_(2,alpha).

3. If forms on degree-<r polynomials satisfy absolute quadratic-form comparisons against positive weights, their tensor product satisfies the product comparison on the square of any polynomial of separate degree <r, also multiplied by any polynomial with nonnegative monomial coefficients, provided the one-variable comparison is uniform for all powers t^alpha. This follows by representing the symmetric forms by self-adjoint matrices relative to the reference Gram forms, taking the product operator norm, and summing the monomials. Applied to the two alternants, the polynomial being squared is Vandermonde, and the remaining Schur product has nonnegative coefficients.

4. For the base ensemble of any size R<=r, or any ensemble with density proportional to Delta(t)^2 prod t_i^s w(t_i) times a nonnegative-coefficient symmetric polynomial (s nonnegative integer), with the SAME tau=1/r, the regularized inverse trace p_tau=sum_i 1/(t_i+tau) satisfies
       E p_tau^k <= ((k+1)r)^k
   for every fixed nonnegative integer k. The proof uses conditioning on the k smallest nodes and ordered Laguerre FKG comparison; the Laguerre inverse-Schur formula also gives E e_j(t^-1)<=binom(R,j) for the Laguerre exponent q>=1.

For e>=1 set L=ceil((j+e)/2)>=1 and let

    R_(j,e)=M_(j,e) - (1/((j+1)! 6^e e!)) t^e M_(0,0),

where t^e Lambda means the functional P -> Lambda(t^e P). We claim the following uniform comparison for all alpha>=0 and deg p<r:

    |R_(j,e)(t^alpha p^2)|
      <= C_(j,e) int t^alpha p^2 w(t)(1+t)^(e-1/2)dt
          + C_(j,e)(1+log r)^b B_(L,alpha)(p),             (14)

with a finite integer b depending only on j,e. In (13) subtract the displayed leading ordinary density. At infinity (10) bounds the remainder by the first weight, and the same bound holds on any fixed compact interval away from zero. At tau<=t<=a fixed small cutoff, (11) bounds its absolute density by C w(t)(t+tau)^(-L)(1+log r)^b, since (ell-1)/2<=L and w(t) is bounded below by a positive constant times t^(-1/2).

It remains to justify the finite part on [0,tau], without a minimum-index assumption. For 0<=alpha<=L, each term of (11) has the factor a(sqrt(t)) p(t)^2. Regard it as analytic in y=sqrt(t) on |y|<=sqrt(2tau) for sufficiently large r. The evaluation lemma and Cauchy bounds give the nth coefficient in y absolute value at most

    C r^(alpha+1/2-L) B_(L,alpha)(p) (2tau)^(-n/2).

The finite-part integral of a term t^(alpha-ell/2+n/2)(log t)^h is bounded by

    C_h tau^(alpha+1-ell/2+n/2) (1+|log tau|)^(h+1).

Indeed the antiderivative is a finite log polynomial times that power, whose nonzero power denominator has absolute value at least 1/2; if the power is zero the antiderivative is (log t)^(h+1)/(h+1). The constant-term convention at the lower cutoff is exactly this finite part. After summation the geometric factor is 2^(-n/2), and the scale factor is

    r^(alpha+1/2-L) tau^(alpha+1-ell/2)
          = r^(ell/2-L-1/2) <= 1.

Termwise integration after the finitely many divergent terms is justified by absolute convergence. The subtracted leading ordinary density has a harmless analytic germ of the same kind. Thus the stated bound holds for this finite range of alpha. For alpha>L, the local integral is ordinary; use the decreasing function

    1_(t<=tau) (1+tau/t)^L (1+|log t|)^b

against the reference probability density proportional to t^alpha p^2(t+tau)^(-L)w, and compare with alpha=L by the elementary covariance inequality for an increasing and a decreasing function. At alpha=L the absolute integral of this majorant is bounded by the evaluation lemma on [0,tau] and integration of t^(-1/2)(1+|log t|)^b. This proves the same bound for all larger alpha, without a constant depending on alpha. Finally the exceptional E_n terms n<L cost at most C r^(n+1/2-L) B_(L,alpha), hence are absorbed. This proves (14).

At e=0, j>=1 use the sharper exact zero-shift formula in that manuscript's (4): R_(j,0)=M_(j,0)-M_(0,0)/(j+1)! is a finite sum of L_k, 1<=k<=floor(j/2), and E_n, n<ceil(j/2). Each has a comparison by a constant times r^gamma B_(k,alpha) with k>=1 and gamma+k<=j/2 (for E_n choose k=ceil(j/2), gamma=n+1/2-k). Keeping this sharper statement at e=0 avoids a spurious loss in x-only bands. Put R_(0,0)=0.

## 5. Trace moments uniform in arbitrarily large gaps

The c=1 mixture formula for ell in the zero-shift proof gives

    h(t)=ell(t) exp(t/2) = constant / int_0^(1/2)
              exp(-lambda t)/((1-lambda)sqrt(1-2lambda)) d lambda.

This is the change of variable lambda=1/(2+v) in its displayed mixture at c=1. In particular

    0 <= t h'(t)/h(t) <= C_0                              (15)

for all t>0. For t<=1 this follows from 0<lambda<1/2. For t>=1 the denominator integral is >=c/t by restricting to lambda<=1/(4t); its differentiated numerator times t is <=C/t on lambda<=1/4 (bounded reference density there), plus C t exp(-t/4)<=C'/t on the remaining interval, whose reference mass is finite.

More generally, an ensemble of size R<=r with density equal to a nonnegative homogeneous polynomial P_D(t) of degree D times prod w(t_i), whenever its normalization is positive, has trace moments

    E T >= 2D+R,
    E T^k <= C_k (D+R+k+1)^k                            (16)

for fixed nonnegative integer k, with constants independent of R,D and P_D. For the first assertion and the stronger upper estimate, set t_i=T u_i on the unit simplex. The radial density is proportional to

    T^(D+R/2-1) exp(-T/2) g(T),
    g(T)=int_simplex P_D(u) prod u_i^(-1/2) h(Tu_i) du.

The same applies when P_D is the product of two alternants (nonnegative pointwise even though its monomial coefficients need not all be nonnegative), or Delta^2 times a nonnegative polynomial homogeneous part. The simplex integral is finite, and (15) implies 0<=Tg'/g<=C_0 R, by differentiating or by integrating the pointwise logarithmic growth bound. Integration by parts in T gives for every integer q>=0

    E T^(q+1)/2 = (D+R/2+q) E T^q + E[T^(q+1)g'/g].

The boundary terms vanish since g is bounded at zero and grows at most polynomially by (15). Iteration proves (16). For nonhomogeneous polynomials consisting of nonnegative homogeneous parts of degrees <=D, the upper bound follows by the positive mixture of those normalized ensembles. Real nonnegative moment orders follow by the usual monotonicity of L^p norms.

For the base ensemble in (1), D=N>=r(r-1), so 2N+r>=N+r^2=B. Jensen gives E T^e>=B^e (including e=0). Equations (16) and the inverse trace bound imply, by Cauchy-Schwarz, for any fixed nonnegative integer k and nonnegative real l,

    E[p_tau^k (r+T)^l] <= C_(k,l) r^k B^l.               (17)

The same upper bound holds for smaller size and nonnegative homogeneous parts of degree <=N, using B=N+r^2; in applications where the ensemble includes Delta^2 all its required inverse-trace hypotheses hold. This joint estimate, not independence of the two trace statistics, is what controls products of mixed errors.

## 6. Proof of the normalized mixed asymptotic

The previous sections give an exact formal expansion of the moment functional

    M(x,z)=A(x) exp(z t/6) M_(0,0) + R(x,z),
    R(x,z)=sum_(j,e) x^j z^e R_(j,e), R_(0,0)=0,

where multiplication by a formal t-series has the coefficientwise functional meaning used above. By formal Andreief, the all-main term in the r-fold product applied to A_I A_J, divided by r! H_0, is A(x)^r E exp(z T/6). Its coefficient is exactly the leading term of (1).

We bound every remaining type of term. Choose m>=1 remainder factors of degrees (j_i,e_i), total J0<=d, E0<=e. There are only finitely many degree/type patterns for fixed d,e. Expand (14) as the sum of its two positive comparison weights when e_i>=1; for e_i=0 use the separate sharper comparisons in Section 4. For the other r-m factors, the x coefficient is bounded by r^(d-J0)/(d-J0)!, since A(x)<=coeff exp(x). Summing their z allocations gives (T_rest/6)^(e-E0)/(e-E0)! under the positive integral, bounded by a constant times (r+T)^(e-E0). The tensor comparison applies term by term because multiplication by t^k in a main factor is absorbed into the nonnegative monomial powers.

Sum over distinct placements of the remainder factors. A regularized inverse weight (t+tau)^(-k) can be summed at cost at most p_tau^k, and a tail weight (1+t)^(e_i-1/2) at cost at most r^(1/2)(r+T)^(e_i-1/2). The latter follows from Cauchy-Schwarz for e_i=1 and the elementary sum-of-powers inequality for e_i>=2. Allowing all placements independently only increases these nonnegative bounds. Apply (17) to the resulting product; constants do not depend on r or the index lists.

Relative to r^d B^e the cost of each remainder factor is at most:

* e_i=0, j_i>=1: C r^(-j_i+gamma+k) <= C r^(-j_i/2).
* e_i>=1, tail weight: C r^(-j_i+1/2) B^(-1/2) <= C r^(-1/2), since B>=r^2.
* e_i>=1, singular weight: C (1+log r)^b r^(ceil((j_i+e_i)/2)-j_i) B^(-e_i) <= C (1+log r)^b/r = O(r^(-1/2)), using e_i>=1.

As at least one remainder occurs, each degree/type pattern costs O_(d,e)(r^(d-1/2) B^e). The total number of patterns is independent of r, including when several remainders lie at the boundary. This proves (1).

Since A(x)=int_0^1 exp(ux)du, Jensen gives [x^d]A(x)^r>= (r/2)^d/d!. Combining with E T^e>=B^e proves strict eventual positivity for every fixed d,e, including when both minima equal zero.

## 7. Original F_0 corner, including mixed bands

Define G(x,z)(1)=0 and G(x,z)(t^n)=f_(n-1)(x,z) for n>=1. The original moment functional is E_0+xG. If both index lists start at zero, two E_0 factors in the Andreief product annihilate the alternants. The one-E_0 contribution is the shifted tail determinant, so exactly

    H_F/x^(r-1) = H_tail(x,z)+ x D_G(x,z),
    D_G=(1/r!) G(x,z)^(tensor r)(A_I A_J).                (18)

For H_tail use (1) at size R=r-1, index sum N-R. We bound D_G with a single coefficient-one positive reference (not a factor C^r).

Write G_base=G(0,0), and use the exact estimate from Section 7 of the zero-shift proof:

    |G_base(t^alpha p^2)| <= int t^alpha p^2 b_r(t)dt,
    b_r(t)=w(t)/(t+tau) (1+C_1 tau/(t+tau)),              (19)

uniform in alpha>=0. This follows from G_base=L_1-L_1(1)E_0, the refined L_1 comparison with leading coefficient ONE, and the E_0 evaluation estimate. For any e>=0, t^e G_base has the same comparison with t^e b_r by replacing alpha by alpha+e.

Set G=A(x) exp(z t/6) G_base+R^G(x,z). At e=0 use the earlier exact shifted zero-shift comparisons: the inverse functionals shift from L_k to L_(k+1) and the point coefficient indices increase by one (and include n=0). Relative to b_r, every nonzero remainder of x-degree j>=1 has weight r^gamma (t+tau)^(-k) with gamma+k<=j/2 and k>=1. For e>=1, multiplication by t^e G_base is the ordinary density t^(e-1) w; the signed remainder has density (rho_(j,e)-t^e w/((j+1)!6^e e!))/t and point corrections only at 0<=n<=L, L=ceil((j+e)/2), by the exact moment identity (13) shifted by one. Dividing by t raises the maximum ell of (11) by two; use Section 4's proof with regularization order L+1. The point terms cost r^(n+1/2-(L+1))<=1. Thus the comparison is

    C int t^alpha p^2 b_r(t)(1+t)^(e-1/2)dt
         + C(1+log r)^b int t^alpha p^2 b_r(t)(t+tau)^(-L)dt.

Indeed away from zero w/t<=C b_r, and B_(L+1,alpha)<= the second reference integral without the log factor since b_r>=w/(t+tau). This is exactly the same list of error weights as before, now relative to b_r.

We need the positive reference bound extending the zero-shift proof's (16) to the joint statistics. For fixed nonnegative integer k and nonnegative real l, with tau=1/r,

    (1/r!) int A_I A_J prod b_r(t_i) p_tau^k (r+T)^l dt
         <= C_(k,l) H_tail r^(k+1/2) B_tail^l.            (20)

On ordered nodes v<t_2<...<t_r, let U=(t_2,...,t_r). For an increasing exponent list beginning at zero, A_I(v,U)/A_(I')(U) lies in [0,1] up to the smallest node of U. This is the elementary alternant bound from the zero-shift corner proof: the polynomial in v has alternating nonzero coefficients, constant one, and R prescribed distinct positive zeros; its derivative has at most R-1 positive zeros by Descartes, all accounted for by Rolle between successive U, and is negative initially. Apply it to both lists. Also p_tau(v,U)<=r+p_tau(U) and T(v,U)<=2 T(U). Integrate out v using

    int_0^infty b_r(v)dv <= (1+C_1) ell(0) pi sqrt(r).

For the remaining nodes b_r(t)<=w(t)/t * (1+C_1 tau/t). The shifted tail ensemble has minimum exponent sum q=min I'+min J'-1>=1, times the nonnegative Schur product and Delta^2. By FKG comparison to Laguerre exponent q and the inverse elementary-symmetric bound in Section 4,

    E_tail Z <= exp(C_1),  Z=prod_(t in U)(1+C_1 tau/t).

The normalized ensemble tilted by Z has exponent q-1>=0 and additional nonnegative-coefficient polynomial prod(t+C_1 tau); its homogeneous parts have degrees at most N-R after including Delta^2. Thus both the regularized inverse-trace bound and the trace upper bound (16) apply to this tilted ensemble, giving their joint bound (17) with B_tail (r in place of R costs at most an absolute factor for r>=2). This proves (20) after multiplying by E_tail Z. No exponential-in-r comparison constant has been introduced.

For d>=1, expand [x^(d-1) z^e]D_G using (19) and the comparison weights above. The same allocation argument as Section 6, now with (20), bounds the all-main term by C H_tail r^(d-1+1/2) B_tail^e, and each other term by no more than this (B_tail>= (r-1)^2, comparable to r^2). Equation (18) therefore proves (2). For d=0 the correction does not enter. This proves the theorem for every original corner.

## 8. Scope, novelty status, and verification

This is an analytic all-gap, all-minimum-index asymptotic result for every fixed pair of low degrees; no finite-minor scan or convergence of a formal ordinary generating series is used. It extends the prior zero-shift filtered-band result at c=1, not its uniformity over general intercepts. The new mechanism is the branch-shift density (10), finite-part representation with possible logarithms (11)--(13), its domination at the same filtered scale, and joint radial/inverse-trace comparison. The exact numerical full-region theorem of Agent6 provides the auxiliary transform idea; we did not assume numerical positivity implies coefficientwise positivity. Nor did we use an unproved positivity property of the mixed signed distributions.

The threshold is finite for each d,e; no optimized numerical threshold or uniform estimate for unbounded d,e is claimed. In particular, negative coefficients at ranks below the threshold have NOT been excluded. The full independent-variable coefficientwise HTP problem remains open. Independent audit is requested, especially the uniform slit-plane asymptotics and the Cauchy representation after subtraction, the logarithmic finite-part comparison, and the uniform large-gap trace estimates. The prior zero-shift manuscript is an explicit author-level dependency whose independent review is also pending. No verified-original count increment.
