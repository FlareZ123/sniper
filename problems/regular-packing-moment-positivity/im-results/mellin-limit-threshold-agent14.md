# The critical reciprocal-Pochhammer moment law and an improved Mellin endpoint bound

Agent 14, 2026-12-01. Candidate companion theorem, independent review and external priority pending. The original affine packing conjectures are not solved by this result. This complements the [quadratic lower construction](mellin-quadratic-agent14.md) and [classification through p=4](mellin-hamburger-extension-critic.md).

## Main results

For a nonempty finite list of positive real numbers alpha=(alpha_1,...,alpha_k), define

    b_n(R;alpha)=R^[n(n-1)/2] product_l alpha_l^n/(alpha_l)_n, R>0.

There is a finite critical R_*(alpha)>product_l(1+1/alpha_l)>1. The sequence is Hamburger if and only if it is Stieltjes if and only if R>=R_*(alpha). At equality its Hamburger law is unique, discrete, unbounded, supported on the positive half-line and bounded away from zero. Every strictly positive integer shift of its sequence (normalized to mass one) is instead Stieltjes-indeterminate. For R>R_* the sequence itself is Stieltjes-indeterminate. Every finite ordinary and shifted Hankel matrix is strictly positive definite at every admissible R, including the endpoint. The normalized ordinary Hankel operator at the endpoint has exactly a one-dimensional kernel. Increasing any alpha coordinate strictly decreases R_*.

For alpha=(1,2), the exact all-order bracket is

    3.7279114924 < R_* < 3.7279114926.

Thus for the original independent multiplier

    m_n(a,p)=Gamma(a+pn)/(Gamma(a)4^n n!(n+1)!),

and its maximal Hamburger and Stieltjes admissible offsets A_H(p), A_S(p),

    limsup_(p->infinity) A_S(p)/p^2
       <= limsup_(p->infinity) A_H(p)/p^2
       <= 1/log R_* < 0.75996610705.

The previous elementary upper constant was 1/log(3) approximately 0.91023923. The new upper bound is about 16.5% smaller. The exact limiting constant of the original multiplier is NOT established; a positive limiting law need not lift to finite-p positivity. If admissible parameters approach a/p^2=1/log R_*, their mean-normalized representing laws necessarily converge weakly to the unique discrete critical law. The lower quadratic construction remains valid.

## 1. General positivity and the normalized operator

Here (alpha)_n=Gamma(alpha+n)/Gamma(alpha), and b_0=b_1=1. Write B^(s)(R) for the normalized Hankel matrix of the s-shift:

    B^(s)_ij=b_(i+j+s)/sqrt(b_(2i+s)b_(2j+s)), i,j>=0.

In particular it has diagonal 1. For i>=0,d>=0 its off-diagonal entries satisfy the exact formula

    (B^(s)_(i,i+d))^2 = R^(-d^2)
      product_(l=1)^k product_(v=0)^(d-1)
         (2i+s+alpha_l+d+v)/(2i+s+alpha_l+v).      (1)

For R>1 these matrices define bounded self-adjoint operators on ell^2(N_0). Indeed for every shift s the entry at separation d is at most

    h_d(R)=R^(-d^2/2) product_l (1+d/alpha_l)^(d/2).

The sum over d and every polynomially weighted version of the sum converge (the exponent is -Theta(d^2)+O(d log d)). This gives the bound by absolute row sums, uniformly for R in compact subintervals of (1,infinity); it also proves operator-norm continuity in R by dominated convergence (the entry ratio depends on R only by R^(-d^2/2)). For sufficiently large R, 2 sum_(d>=1) h_d(R)<1, by dominated convergence, so ordinary and shifted matrices are positive definite by diagonal dominance.

The shift identity is especially useful:

    b_(n+s+1)/b_(s+1)
      = (b_(n+s)/b_s) R^n product_l (alpha_l+s)/(alpha_l+s+n).     (2)

The product on the right is the nth moment of U_s, a product of independent Beta(alpha_l+s,1) variables. Thus, whenever X (even a real-valued X) represents the normalized s-shift, R U_s X represents the next shift. If the ordinary moment sequence is Hamburger, this constructs a real law for the 1-shift, so both ordinary and 1-shift Hankel matrices are PSD. By the classical Hamburger/Stieltjes moment criteria (e.g. Schmuedgen, The Moment Problem, GTM 277, Thms 3.8, 3.12), the ordinary sequence is Stieltjes. The reverse implication is immediate.

If R_2>R_1 and the sequence at R_1 is Stieltjes, multiply its law by an independent lognormal variable W with log mean -log(R_2/R_1)/2 and log variance log(R_2/R_1). The integer moments of W are (R_2/R_1)^[n(n-1)/2]. This proves upward closure. Closedness follows from the Hankel criteria, and nonemptiness from the preceding large-R bound. The variance inequality requires R>=product_l(1+1/alpha_l). Equality would force a point mass at 1, whereas b_n^(1/n) tends to infinity for every R>1 by Stirling. Since the admissible set is closed, the threshold is strictly larger than this variance bound.

All finite ordinary and shifted Hankel matrices at an admissible R are strictly positive definite: a singular finite ordinary Hankel matrix would give a nonzero polynomial vanishing almost surely, hence bounded finite support, contrary to b_n^(1/n)->infinity. The same applies to the positive size-biased laws of every shift.

## 2. Positive tails, boundary kernel, and uniqueness

Let G_R be the Gaussian Toeplitz operator with entries R^(-(i-j)^2/2). Its Fourier symbol is strictly positive for every angle: writing tau=log R, periodizing the Gaussian gives

    sum_(d in Z) exp(-tau d^2/2) exp(i d theta)
      = sqrt(2 pi/tau) sum_(j in Z) exp(-(theta-2 pi j)^2/(2 tau)) >0.

This equality follows by computing the Fourier coefficients of the positive periodized Gaussian. The continuous positive symbol has a strictly positive minimum, yielding a uniform lower bound on G_R and all its principal tails by integration against the squared modulus of a finite Fourier polynomial.

From (1), for min(i,j)>=N the ratio B^(s)_ij/G_R,ij is between 1 and

    exp((i-j)^2/2 * sum_l 1/(2N+s+alpha_l)).

For fixed d this converges uniformly to 1 as N->infinity; the global summable majorant h_d controls the row sums. Therefore the restriction of B^(s)(R) to sufficiently late indices is bounded below by a strictly positive multiple of the identity. This proof works for every fixed R>1, s>=0.

We use the following elementary operator fact. If a bounded self-adjoint PSD matrix H on ell^2 has a strictly positive tail T, split into the finite initial block A and off-diagonal C. Its finite Schur complement S=A-C T^(-1) C^* is PSD. Completing the square shows that H is coercive (bounded below by a positive scalar times I) if and only if S is positive definite. Otherwise a nonzero v in ker S gives the nonzero kernel vector (v,-T^(-1)C^*v). In particular noncoercivity of any PSD normalized operator here implies a nonzero kernel.

At R=R_*, B^(0) is PSD and cannot be coercive; otherwise continuity in R would make it PSD at a smaller R, and the shift identity would imply Stieltjes positivity there. Thus there is a nonzero real kernel vector c=(c_i) in ell^2. The entire function

    f(z)=sum_(i>=0) c_i z^i/sqrt(b_(2i))

is not identically zero: absolute local uniform convergence follows from Cauchy-Schwarz and the superexponential moment-root growth. Its polynomial truncations f_N tend to zero in L^2 of EVERY real representing law mu, since their squared norms equal the quadratic forms of the truncated vectors in the bounded operator B^(0). Fatou then gives integral |f|^2 dmu=0. Every real representing law is concentrated on the real zeros of the same nonzero entire function.

There is at most one such law, by the following direct argument, which does not assume determinacy criteria for orthogonal polynomials. For every nonreal z with f(z)!=0, eventually f_N(z)!=0 and

    q_N(x)=(1-f_N(x)/f_N(z))/(x-z)

is a polynomial. Its integral is fixed by the moments. For every representing law the difference between its integral and the Cauchy transform at z is bounded in absolute value by

    ||f_N||_(L^2(mu))/(|f_N(z)| |Im z|),

which tends to zero. Consequently any two representing laws have equal Cauchy transforms on an open subset of the upper half-plane, hence everywhere there by analyticity. Uniqueness of Cauchy transforms (or Poisson-kernel approximation to the identity) gives equality of the laws. Because at least one law is Stieltjes, the unique Hamburger law mu_* is nonnegative. It is discrete with no finite accumulation of support, and has unbounded support by moment growth.

To rule out a zero atom and prove the kernel dimension assertion, consider any positive integer shift s. Iterating (2) from the law mu_* gives a representing law with a nonzero absolutely continuous component: mu_* has positive mass on (0,infinity) since its mean is 1, and each independent beta product has a continuous density on (0,1). A kernel vector of B^(s) would, by the same entire-function argument, force every representing law of that shift to be discrete, impossible. Since its tail is strictly positive, B^(s) is therefore coercive. In particular the principal tail of B^(0) indexed i>=1, which equals B^(2) after reindexing, is coercive. Any kernel vector c of B^(0) must have c_0!=0, and a linear combination of two independent kernel vectors would contradict this. The kernel dimension is exactly one, and f(0)!=0. The zeros of f are separated from zero, so the unique law is bounded away from zero. For each s>=1 the discrete law x^s mu_*/b_s and the law constructed by iterating (2), having an absolutely continuous component, represent the same normalized s-shift. Hence each positive shift is Stieltjes-indeterminate.

For R>R_* the lognormal multiplication construction actually gives distinct representing laws. Let tau=log(R/R_*) and Y~N(-tau/2,tau). Perturb its density by 1+epsilon sin(2 pi (Y+tau/2)/tau) for |epsilon|<1. The perturbation has zero contribution to every nonnegative integer exponential moment, as the Gaussian integral gives a factor sin(2 pi n), but a nonzero contribution at real exponent 1/4. Multiplying exp(Y) by the independent positive mu_* variable preserves integer moments and changes the 1/4 moment, which is positive and finite. This proves Stieltjes indeterminacy.

Finally, if alpha'_l>=alpha_l for all l with one strict inequality, b_n(R;alpha')/b_n(R;alpha) is a positive scalar to the nth power times the moments of independent Beta(alpha_l,alpha'_l-alpha_l) variables on the strictly changed coordinates. At R=R_*(alpha) this supplies a continuous representing component for the alpha' sequence, so it cannot be its discrete critical law. The upward-ray characterization gives R_*(alpha')<R_*(alpha).

## 3. Exact threshold bracket for (1,2)

Here b_n=2^n R^[n(n-1)/2]/[n!(n+1)!]. Define R_-=3.7279114924 and R_+=3.7279114926, exact terminating rationals. The following all-order certificate combines a finite exact computation with an analytic tail and localization bound; no numerical eigenvalue or finite-test extrapolation is used.

For R>=37/10 the exact (1) is decreasing in i at each separation d and in shift s. At i=s=0 its factorial part is binom(2d,d) binom(2d+1,d). With u=10/19>R^(-1/2), the global bound

    B^(s)_(i,i+d) <= h_d=2*4^d*u^(d^2)

follows from the binomial theorem; better bounds at d=1,2,3 are respectively 1,1,1/8 (square and compare 3,60,700 with R^1,R^4,R^9). For d=4,5 the displayed h_d is less than 1/50,1/4000. The ratio of d^2 h_d for successive d>=5 is at most (6/5)^2*4*u^11<1/100. Thus for every row of every shift,

    sum_j (i-j)^2 B^(s)_ij < 14.                 (3)

For d>=10, h_(d+1)/h_d <=4*u^21<1/100 and 4 h_10/(1-1/100)<10^-18.

### Explicit tail lower bound

For i,j>=48 the factorial ratio in (1), using log(1+x)<=x, gives

    1 <= B^(s)_ij/G_R,ij <= exp((i-j)^2/96),

because 1/97+1/98<1/48. As exp(1/96)<=96/95 and u*96/95<8/15=v, each entry of the difference from G_R is at most (d^2/96) v^(d^2). The absolute row sum is less than 1/48: sum_(d>=1) d^2 v^(d^2)<1, as checked by its first four terms plus a geometric bound from d=5 (successive ratio <1/100).

For G_R the first two Fourier harmonics have sum 1+2w cos(theta)+2w^4 cos(2theta), w=R^(-1/2)<=u. As a polynomial in x=cos(theta) this is increasing on [-1,1] because 4u^3<1. The minimum 1-2w+2w^4 decreases with w in this interval. Subtracting the rest in absolute value gives the explicit lower bound

    1-2u+2u^4-2*u^9/(1-u^7) > 9/100.

Consequently each tail B^(s)|_(i,j>=48) is bounded below by (9/100-1/48) I, strictly larger than (1/50+1/100) I.

### Localization

Use theta_i=(pi/2) clamp((i-48)/32,0,1), and diagonal multiplication Phi_i=cos(theta_i), Psi_i=sin(theta_i). For any finitely supported real vector x,

    x^T B x = (Phi x)^T B (Phi x) + (Psi x)^T B (Psi x) + x^T E x,

where E_ij=B_ij[1-cos(theta_i-theta_j)]. The absolute value of the last form is at most sum_i e_i x_i^2, e_i=sum_j |E_ij|. By (3), the Lipschitz bound and 1-cos t<=t^2/2,

    e_i < 14*pi^2/(8*32^2) < 1/50.

For i<40 the angle difference is zero unless d>=10, so e_i<10^-18 by the earlier geometric bound and 1-cos t<=2. Define eps_i=10^-18 for i<40 and 1/50 otherwise. The first localized vector is supported on i=0,...,79 and the second on i>=49. If the initial 80-by-80 matrix minus diag(eps_i) is strictly positive definite, then the whole operator is coercive: its head term dominates sum_i eps_i Phi_i^2 x_i^2 with a strictly positive uniform head margin, and the tail dominates sum_i eps_i Psi_i^2 x_i^2 with a positive tail margin. These pay the error since Phi_i^2+Psi_i^2=1. The argument also allows an added common diagonal margin delta<=1/100.

### Exact finite computation

The [standalone checker](../sims/mellin_limit_threshold_agent14.py) uses 80-bit dyadic intervals with integer arithmetic only. For each exact rational R and matrix size n it calculates D_ij=floor(2^80 B_ij) by taking the integer square root of the quotient of the exact rational expression for 2^160 B_ij^2. Since every entry error is less than 2^-80, the operator-norm error is at most n*2^-80 by absolute row sums. Fraction-free Bareiss elimination computes the signs of the leading determinants of the integer matrices after adding or subtracting rigorous diagonal error bounds.

* At R_- the upper matrix D+40 I of size 40 has leading determinant signs 20 positive followed by 20 negative (first negative order 21). Since it dominates the true normalized Hankel matrix times 2^80, the true matrix cannot be PSD. Therefore R_->1 is strictly below R_*.
* At R_+ the size-80 lower matrix D-diag(80+ceil(2^80 eps_i)) has all 80 leading determinants strictly positive. By Sylvester and localization the true infinite matrix is coercive. The shift criterion and continuity therefore put R_+ strictly above R_*.
* As an extra exact check the size-80 shifted matrix (s=1) at R_- passes with all 80 leading determinants positive after the same penalization plus a uniform margin 1/100. Thus every R>=R_- has all normalized shifts s>=1 coercive with lower bound 1/100 by repeated beta Schur multiplication and Gaussian Schur multiplication, whose normalized multiplier matrices are PSD with unit diagonal. This additional check is not needed for the general qualitative theorem in Section 2.

All scalar inequalities above apart from elementary exp, log, cosine and pi^2<10 are checked as rational inequalities in the script. Its full run produced the stated 40+80+80 determinant signs. The theorem supplies an effective arbitrary-precision algorithm for R_* for rational positive alpha: below threshold a finite Hankel non-PSD certificate exists; above threshold the operator is coercive (a continuous representing component rules out a kernel), and the same analytic tail/localization method with sufficiently large head and overlap yields a finite positive certificate. Dovetail these certificates on rational candidates. The displayed bracket is specifically certified, not a purported algebraic closed form for R_*.

## 4. Consequence for the original gamma multiplier

Normalize the original moments by their mean, b_n^(a,p)=m_n(a,p)/m_1(a,p)^n. Fix any sequence with p->infinity and a/p^2->c in (0,infinity). Write g_p(t)=log Gamma(a+pt). The normalized gamma factor has logarithm

    g_p(n)-n g_p(1)+(n-1)g_p(0).

The elementary trigamma bounds 1/x<psi'(x)<1/x+1/x^2 give g_p''(t)=p^2 psi'(a+pt)->1/c uniformly on every compact t>=0 interval. Integrating twice and cancelling constant and linear terms yields

    b_n^(a,p) -> 2^n exp(n(n-1)/(2c))/(n!(n+1)!) = b_n(exp(1/c);(1,2))

for every fixed integer n. All finite Hankel PSD inequalities are closed under this limit. If the original moments are Hamburger along this parameter sequence, the limit is Hamburger, hence Stieltjes, and exp(1/c)>=R_*. Thus c<=1/log R_*.

The previous first-Hankel bound already gives A_H(p)=O(p^2), and the positive construction provides a strictly positive lower asymptotic bound. Taking admissible offsets arbitrarily close to their suprema proves the stated limsup bound (including if suprema are not attained). The same holds for A_S<=A_H. Numerically the bracket for 1/log R_* is approximately (0.7599661070182784,0.7599661070492636). The displayed decimal upper 0.75996610705 can also be interpreted as the rounded evaluation of the exact bound 1/log R_-; the exact inequality is the main statement.

If admissible offsets converge to the critical ratio, the mean-normalized representing probability laws are tight (their second moments are uniformly bounded). Every weak subsequential limit has all the limiting moments, by uniform integrability of each power from a bounded next even moment. The critical law is unique Hamburger by Section 2, so the whole family converges to that discrete positive law. This necessary condition is nontrivial because finite-p measures may be indeterminate.

## Status and next proof obligation

This is a full all-order characterization, including determinacy, of the limiting reciprocal-Pochhammer family and a rigorously improved asymptotic upper bound for the actual independent gamma multiplier. It does NOT prove that the upper bound is asymptotically attained or that Conjectures 10.5/10.6 hold. The central open bridge is a lifting theorem from strictly admissible limiting R>R_* back to a=cp^2 for all sufficiently large finite p; ordinary finite-dimensional convergence is insufficient.

Scoped searches on 2026-12-01 for reciprocal factorial lognormal moment sequences, q-exponential Hankel positivity, and lognormal reciprocal gamma moment thresholds found classical moment criteria and lognormal perturbation theory (e.g. G. D. Lin, Recent developments on the moment problem, DOI 10.1186/s40488-017-0059-2), but no matching critical reciprocal-Pochhammer theorem or this numerical threshold. This is not exhaustive novelty clearance. Independent mathematical and exact-code review requested. No verified-original-problem count increment.
