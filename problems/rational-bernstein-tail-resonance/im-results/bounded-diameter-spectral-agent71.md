# Common-width rational kernels with bounded center diameter: the n^s upper bound

Agent 71, 8 December 2026. Research on Nielsen P5.3.1(b), issue #4265. Complete author-level analytic companion, independent review and external priority pending; no additional original-problem count.

## 1. Statements

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, and D<infinity. Let phi be a fixed Schwartz annular Littlewood-Paley cutoff as in Nielsen (2.1), phi_t=t^(-d) phi(./t), t dyadic. For any common width w>0, any n>=1, complex coefficients a_i, and centers b_i with diameter at most Dw, define

    F(x)=sum_(i=1)^n a_i (w^2+|x-b_i|^2)^(-N).

Whenever F belongs to L_p,

    ||F||_(dot B^s_(tau,tau)) <= C(d,N,p,s,D,phi) n^s ||F||_p.       (1)

This holds at the critical tail resonances d/p=2N+K as well as off resonance. No lower bound on pairwise center separation or bound on local density is assumed, and the constant is independent of collisions, coefficients, n and w. The dependence on D is essential at resonance, by the A18 unbounded-diameter counterexamples. The source lower exponent s(d+1)/(2d) applies to arbitrarily short equally spaced collinear centers, so (1) does not determine the sharp common-width exponent. It improves the previous general all-real nonresonant upper exponent s(5/2+7/(2d)) and integer-N exponent s(1+2/d) on this compact-center subclass. It is not a bound for unrestricted diameter or unrestricted widths.

A second theorem, used in the proof, has **no diameter restriction**: for any common-width rational sum in L_p, all smooth fixed-shape annular Fourier cutoffs at physical frequency R/w satisfy, for R>=R0,

    ||Delta_(R/w) F||_p <= C exp(C0 n - c R) ||F||_p.          (2)

The constants are independent of centers. The same proof for the Gaussian with Fourier weight exp(-|xi|^2/4) gives exp(C0 n-c R^2). Consequently for every a>0, the ordinary homogeneous Sobolev inverse bound for common-width translates is C (n/w)^a in the rational case, C (sqrt(n)/w)^a for the Gaussian, in the same L_p norm. These Sobolev orders are sharp for p=2, already in arbitrarily short collinear clusters. They are NOT the critical Besov orders, since the latter change the integrability index.

The key new mechanism for (1) is a variable-degree local approximation: in dyadic physical shells at distance comparable to 2^k from a bounded center cluster, the necessary polynomial degree is O(1+n/(k+1)), not O(n) on every shell. Its dth-power sum over all effective shells is O(n^d) when d>=2. That removes the extra effective-shell counting power from the global Besov upper bound.

Source: M. Nielsen, *Failure of isotropic Bernstein inequalities for Gaussian and rational kernels*, arXiv:2612.06542v1, submitted 3 Dec 2026, Theorem 1.2.2, (2.1), and Problem 5.3.1(b). See https://arxiv.org/abs/2612.06542 and the dossier for exact source scope. The author-level [A46 integer](integer-rational-nonresonance-agent46.md), [all-real](real-rational-polynomial-upper-agent46.md), [bounded-density](bounded-density-nonresonance-agent46.md) and [separated-width](separated-variable-widths-agent46.md) theorems use different local/coarse mechanisms. In particular a bound with constants depending on a fixed local multiplicity M does not give (1) with n-variable density. The present proof uses a finite phase recurrence and compact parameter moment recovery, rather than a Wronskian continuation or a density hypothesis. External priority has not been exhaustively resolved.

By translating and rescaling we prove (1)-(2) for w=1 and, for (1), |b_i|<=D. Critical scaling multiplies both norms in (1) by w^(d/p-2N) after absorbing the overall atom prefactor; translations leave both invariant.

## 2. Finite exponential recurrence and the Fourier weight

Use the Fourier convention exp(-i x dot xi), harmless fixed normalization constants suppressed. Write

    P(xi)=sum_i a_i exp(-i b_i dot xi),   Fhat(xi)=W(|xi|)P(xi) for xi!=0.

For the rational kernel, the Gamma integral and Gaussian Fourier transform give, with nu=N-d/2,

    W(r)=c_(d,N) integral_0^infty u^(nu-1) exp(-u-r^2/(4u)) du
        =c'_(d,N) r^nu integral_R exp(nu v-r cosh v) dv.      (3)

This identity is valid off zero in distributions even when individual atoms are nonintegrable: the Gaussian mixture is integrable against Schwartz tests in x, and compactly supported frequency tests away from zero have the exponential cutoff at u=0. In particular W is smooth and strictly positive on r>0. For r>=1,

    c r^(nu-1/2)e^(-r) <= W(r) <= C r^(nu-1/2)e^(-r),
    |W^(j)(r)| <= C_j W(r) for every fixed j.                 (4)

Indeed cosh v>=1+v^2/2; differentiating the integral in (3) inserts cosh^j v, whose product with exp(nu v) is bounded by exp((|nu|+j)|v|). Gaussian integration then gives the upper estimate C_j r^(-1/2)e^(-r), and integration over |v|<=r^(-1/2) gives the lower estimate. Derivatives of r^nu preserve the asserted order for r>=1. Reciprocal derivatives obey the corresponding C_j/W(r) bound by differentiating W*(1/W)=1.

Here is the algebraic recurrence used twice. Let v_k=sum_i A_i z_i^k for k>=0 and arbitrary complex roots z_i (repetitions allowed). Put

    D(T)=prod_i (1-z_i T)=sum_(j=0)^n d_j T^j,
    1/D(T)=sum_(m>=0) h_m T^m,
    h_m=sum_(alpha_1+...+alpha_n=m) prod_i z_i^alpha_i.

The formal generating function sum_(k>=0) v_k T^k, multiplied by D(T), has degree at most n-1 (each summand's denominator cancels). Therefore for k>=n,

    v_k=sum_(l=0)^(n-1) C_(k,l)(z_1,...,z_n) v_l,
    C_(k,l)=sum_(j=l)^(n-1) d_(j-l) h_(k-j).                 (5)

The coefficient l1 norm of d_j is binom(n,j), and that of h_m is binom(m+n-1,n-1). In particular sum_l ||C_(3n,l)||_l1 <= 2^(7n), using binom(m+n-1,n-1)<=2^(m+n-1), m<=3n and n^2<=2^(2n). For |z_i|<=1, (5) also gives, for every k>=0,

    |v_k| <= 2^(k+3n) max_(0<=l<n)|v_l|.                    (6)

For k>=n use n*2^n*2^(k+n)<=2^(k+3n); smaller k is immediate. No division by a root difference occurs.

## 3. Global high-frequency suppression

For arbitrary centers and each xi, put z_i=exp(-i b_i dot xi/(4n)) and c_l=(n+l)/(4n), 0<=l<n. The sequence v_k=P((n+k)xi/(4n)) has roots z_i and coefficients a_i z_i^n; v_(3n)=P(xi). By (5), off zero,

    Fhat(xi)=sum_l C_(3n,l)(z_1,...,z_n)
                 [W(|xi|)/W(c_l|xi|)] Fhat(c_l xi).          (7)

Every phase-polynomial multiplier C_(3n,l)(z_i(xi)) is a finite sum of real spatial translations with total coefficient absolute sum <=||C_(3n,l)||_l1. The phase factors have modulus one on real xi; coincident shifts can only decrease this bound. Also Fhat(c_l xi) is the transform of c_l^(-d) F(./c_l), of L_p norm at most 4^d||F||_p.

Let psi be any fixed smooth cutoff supported in a<=|eta|<=b, 0<a<b<infinity. Uniformly for c_l in [1/4,1/2], (4) and the product/chain rules yield, for each fixed M and R sufficiently large,

    ||psi(eta) W(R|eta|)/W(c_l R|eta|)||_(C^M_eta)
        <= C_M (1+R)^M exp(-a R/2).

After absorbing the polynomial factor, the inverse Fourier transform of this symbol has L_1 norm <=C exp(-cR); for example integrate by parts in the compact frequency support up to order d+1, and bound the kernel by C exp(-cR)(1+|x|)^(-d-1). Dilation from eta to xi/R preserves L_1 norm. Young's inequality, (5) and (7) prove (2). For W(r)=c exp(-r^2/4), exactly the same argument gives the Gaussian bound, with R^2 instead of R.

Two consequences:

* For any fixed a>0, insert the factor |xi|^a in a smooth dyadic annular cutoff, at additional factor O(R^a) in the convolution estimate. The low dyadic frequencies R<=C n have the ordinary L_p estimate C R^a ||F||_p, and their sum is O(n^a); for R>C n with sufficiently large fixed C, (2) gives a convergent exponential tail. The Gaussian cutoff is C sqrt(n). The annular series defines the usual homogeneous derivative (and for integer derivatives agrees with the distributional derivative); no zero-frequency polynomial ambiguity survives in L_p. This proves the claimed Sobolev upper bounds. For p=2 let m=n-1 and take mth equally spaced finite differences divided by h^m along e_1. Their transforms converge to (i xi_1)^m W(|xi|) (up to an irrelevant sign) and are dominated by |xi_1|^m W(|xi|). For all sufficiently large m, this dominates in both L_2 and the weighted derivative norm; near zero (3) has at most a fixed power/log singularity, and the order m cancels it. In polar coordinates the angular factor integral |omega_1|^(2m) cancels from the squared quotient. By (4), the radial moment ratio is comparable to the Gamma-integral ratio for r^(2m+2N-2) exp(-2r), whose 2a moment is comparable to m^(2a) by Stirling's formula. The bounded r<1 contribution is negligible as m grows. In the Gaussian case the exact analogous ratio for r^(2m+d-1) exp(-r^2/2) has order m^a. Plancherel and dominated convergence prove the sharp lower orders using n atoms in any prescribed short segment.
* There exists a fixed delta>0 such that F extends holomorphically to |Im x|<delta and

    sup_(|Im x|<=delta/2) |F(x)| <= exp(C n)||F||_p.          (8)

To see this directly, insert exp(-R y dot eta), |y|<=delta, in the annular symbol above. Choosing delta so that b delta<a/8 leaves exponential decay exp(-c' R), also after finitely many derivatives. The inverse kernel now has L_(p') norm <=C R^(d/p) exp(-c'R) under frequency dilation. Use (7), sum over dyadic R>=R0, and add the smooth low-pass block (its compact-frequency symbol with exp(-y dot xi) has bounded L_(p') inverse norm). The series of entire compact-frequency blocks converges uniformly on the tube and agrees with F in distributions on the real slice, hence pointwise by continuity. Uniform convergence on compact subsets gives holomorphy. This proof works for arbitrary centers and for cancellation-dependent L_p sums, and does not estimate individual coefficients.

## 4. Compact-center moment recovery

Assume now |b_i|<=D. For every multi-index alpha there are constants C,B depending only on the fixed parameters (not n or collisions) such that

    |sum_i a_i b_i^alpha| <= exp(C n) B^|alpha| ||F||_p.      (9)

We give the proof in a way that also handles p>2, where an unweighted Fourier L_2 bound on a cube does not follow from Hausdorff-Young.

Put B0=max(1,D), E(z)=P(z/B0), d_alpha=partial^alpha E(0). For each coordinate of alpha, holding the others fixed, this derivative array is an exponential sequence with roots -i b_ij/B0 of modulus <=1. Define

    M=max_(0<=alpha_j<n all j) n^|alpha| |d_alpha| / alpha!.

On this rectangular initial index set |d_alpha|<=M, since alpha_j!<=n^alpha_j. Iterating (6) in the d coordinates gives |d_alpha|<=2^(|alpha|+3dn) M for every alpha. This also covers M=0, in which case every derivative vanishes and P=0. Write

    T(z)=sum_(|alpha|<=L) d_alpha n^|alpha| z^alpha/alpha!,
    L=ceil(K n), K>=d.

For |z_j|<=3 the discarded Taylor series is bounded by

    2^(3dn) M sum_(k>L) (6dn)^k/k!.                          (10)

The factorial lower bound k!>= (k/e)^k shows that the right side is at most 2^(3dn+1) M (6de/K)^(L+1) when K is sufficiently large, by geometric summation (increase constants if needed).

Let Q0=[1,2] x [-1/2,1/2]^(d-1) and Q1 a fixed slightly larger compact cube avoiding zero and contained in |z_j|<3. Let U=||T||_(L_2(Q0)). We need only the elementary polynomial estimates

    M <= C0^L U,
    sup_(Q1)|partial^gamma T| <= C1^L (1+L)^|gamma| U        (11)

for each fixed gamma (increase C0,C1 with d and the cubes). For clarity, in one dimension a polynomial of degree <=L has a Lagrange representation at L+1 nodes, one in each of disjoint subintervals of length comparable to 1/(L+1) separated by comparable gaps, where the point value is bounded by C sqrt(L+1) times its L_2 norm (averaging). Distances between jth and hth nodes are >=c |j-h|/(L+1). The coefficient absolute sum of the jth Lagrange numerator is bounded by C^L, and its denominator is at least (c/(L+1))^L j!(L-j)!. Summing gives a coefficient norm <=C'^L by the factorial bound. This proves a bounded linear coefficient functional on the univariate polynomial space with its L_2 norm. Apply it in each coordinate (tensoring the Hilbert-space functionals, or Fubini with their L_2 representing polynomials). This bounds all multivariate coefficients by C0^L U; every rectangular initial coefficient is included in T by K>=d. On Q1, summing monomials and differentiating gives the second estimate, absorbing polynomial multiplicities into C1^L.

Take a nonnegative smooth chi supported in Q1 and equal to one on Q0. Choose K in (10) so large that, by (11),

    |integral chi(z) (E(nz)-T(z)) conjugate(T(z)) dz|
       <= U^2/2.

Indeed the left side is bounded by the product of (10), the volume of Q1 and C1^L U; the choice of K dominates both fixed exponential factors. Thus

    U^2 <= 2 |integral chi(z) P(nz/B0) conjugate(T(z)) dz|.    (12)

Set R=n/B0. The integral is R^(-d) times the distributional pairing of Fhat with the compactly supported test

    g(xi)=chi(xi/R) conjugate(T(xi/R))/W(|xi|).

There is no singularity at zero. From (4), reciprocal derivatives, (11), and the fixed compact support avoiding zero, the normalized test g(R z) has every fixed finite derivative bounded by exp(C n) U. For the finitely bounded range R<1 use smooth positivity of W on a compact radial interval away from zero depending on B0. Integration by parts up to order d+1 bounds its inverse transform in L_(p') by exp(C n) U. Scaling gives ||g^vee||_(p') <= C R^(d/p) exp(C n) U. Hölder's inequality in (12), with R^(-d+d/p)<=C_(B0,p), yields U<=exp(Cn)||F||_p (the U=0 case is immediate). Combine (11), the derivative recurrence and d_alpha=(-i)^|alpha| B0^(-|alpha|) sum_i a_i b_i^alpha to prove (9).

In particular the bound is on moments, not on total variation sum|a_i|, which can be arbitrarily large under collisions.

## 5. Uniform far-field expansion and exact L_p cancellation

Let alpha0=2N, beta=d/p, and

    j0=max(0, floor(beta-alpha0)+1),   eps=alpha0+j0-beta>0.

Choose a fixed small complex neighborhood U0 of the real annulus 1/2<=|z|<=2 such that z dot z stays in a compact part of the right half-plane. With t complex near zero put

    H(t,z)=sum_i a_i [z dot z - 2t z dot b_i
                         +t^2(1+b_i dot b_i)]^(-N).

All powers use the positive-real branch, and dot products are complex bilinear (not Hermitian). By (9), choose a fixed B1>2B also greater than D. For |y_j|<=B1 and |t|<=t0 sufficiently small depending only on the fixed parameters, the same bracket with b_i replaced by complex y remains in a compact part of the right half-plane. Its power has a convergent multivariate Taylor series in y with coefficient bound C B1^(-|gamma|) by Cauchy. Summing this series against the moments (9) gives

    sup_(|t|<=t0,z in U0) |H(t,z)| <= exp(Cn)||F||_p.        (13)

Consequently H=sum_(k>=0) A_k(z)t^k, with |A_k(z)|<=exp(Cn)t0^(-k)||F||_p. For real r>1/t0, F(rz)=r^(-alpha0) H(1/r,z). Coefficients with k<j0 vanish identically: if the first nonzero coefficient at such a k is nonzero at some real unit direction, continuity gives an open cone on which |F(r omega)|>=c r^(-alpha0-k) for all sufficiently large r, contradicting L_p membership since p(alpha0+k)<=d. For each k, A_k(lambda z)=lambda^(-alpha0-k) A_k(z) for positive real lambda, from the exact scaling of the bracket. Thus vanishing on the sphere implies vanishing on the open real annulus, then holomorphically throughout a smaller complex neighborhood by the identity theorem applied on local coordinate polydisks. Inductively all k<j0 vanish. This proof includes the logarithmic equality p(alpha0+k)=d; no nonresonance assumption is required for a bounded cluster.

After shrinking the neighborhood and taking r>=2/t0, we obtain

    |F(rz)| <= C exp(Cn) r^(-alpha0-j0)||F||_p,               (14)
    |F(rz)-r^(-alpha0)sum_(k=0)^L A_k(z)r^(-k)|
       <= C exp(Cn) r^(-alpha0) (t0 r)^(-L-1)||F||_p.        (15)

The exact form of the truncated sum is crucial. Expand

    (z dot z)^(-N) sum_(h>=0) binom(-N,h)
       [(-2t z dot b_i+t^2(1+b_i dot b_i))/(z dot z)]^h.

For a coefficient of t^k, h ranges from ceil(k/2) to k and its numerator has z-degree 2h-k. Clearing the common denominator (z dot z)^(N+L) for k<=L adds degree 2(L-h). Consequently for each fixed r the truncated far profile has the form

    F_(L,r)(z) = r^(-alpha0) (z dot z)^(-N-L) Q_(L,r)(z),
    deg Q_(L,r) <= 2L.                                     (16)

This is valid for real N as an analytic power on the stated neighborhood, not an assertion that F itself is rational with integer exponent. Its coefficients need not be bounded.

## 6. Variable-degree spatial inverse estimates

Use a dyadic partition adapted to h(x)=1+|x|, a positive 1-Lipschitz function. Let a>0 be a sufficiently small fixed constant chosen below. Take maximal half-open dyadic cubes Q of side ell_Q satisfying ell_Q<=a inf_Q h. Every point has an eligible small cube and ineligible sufficiently large ancestors, so these cubes partition R^d. At center x_Q, parent failure and Lipschitz continuity give

    ell_Q<=a h(x_Q),   h(x_Q)<(2/a+2sqrt(d)) ell_Q.

The 5Q have bounded overlap: their meeting implies comparable h and hence comparable ell, then volume packing of disjoint cubes gives a uniform count. Normalize nonnegative smooth bumps supported in the interior of 2Q and equal to one on Q to a partition chi_Q; derivatives of order m are O(ell_Q^(-m)), by comparability, bounded overlap, and denominator >=1. Let F_Q=chi_Q F.

Choose a fixed R_* >= max(2,2/t0). There are O(1) cubes with |x_Q|<R_* and O(1) cubes in each far dyadic shell R_*2^k<=|x_Q|<R_*2^(k+1), k>=0, by the side comparability and volume packing. Constants may depend on R_* and a, not n. Choose a so small that each inner normalized polydisk |u_j|<=4 in x=x_Q+ell_Q u lies within the tube of (8), and every far polydisk maps by z=x/|x_Q| into U0. Also make a small enough to ensure all enlarged real cubes lie within the corresponding valid bounds. These choices depend only on fixed parameters.

Inner cubes: by (8), Taylor approximation of F(x_Q+ell_Q u) on |u_j|<=3/2 by a polynomial of total degree O(n) has error at most C e^(-n)||F||_p, also in every fixed derivative order on |u_j|<=1. Indeed Cauchy on the radius-4 polydisk bounds Taylor coefficients by exp(Cn)4^(-|gamma|)||F||_p; sum the discarded geometric tail with its polynomial multiplicity at radius 2, and use Cauchy on smaller polydisks for derivatives.

Far cubes: write r=|x_Q|, k the shell index. Take

    L_Q=j0+ceil(K1 n/(k+1)),                                  (17)

where K1 is a sufficiently large fixed constant. Since log(t0 r)>=c(k+1), (15) with L=L_Q gives error at most C e^(-n) r^(-alpha0-j0)||F||_p on the normalized complex polydisk and, by Cauchy, the same for every fixed normalized derivative order on its smaller interior. Formula (16) gives the approximation on real u as a polynomial of degree <=2L_Q multiplied by W_Q(u)=(z(u) dot z(u))^(-N-L_Q), where z(u)=(x_Q+ell_Q u)/r; absorb the constant r^(-alpha0) into the polynomial. On the fixed radius-4 complex polydisk |W_Q|<=C^(L_Q+1), while on the outer real cube [-3/2,3/2]^d also |W_Q|^(-1)<=C^(L_Q+1), uniformly in r and Q.

We spell out the local inverse estimate for this weighted polynomial. If R=P0 W_Q with deg P0<=2L_Q, Taylor truncate W_Q to degree O(L_Q+1) with error in fixed derivatives <= C_m C^(-3(L_Q+1)) on the smaller cubes. This follows by the same Cauchy geometric-tail argument, taking a sufficiently large degree constant. Then ||P0||_(Lp(outer))<=C^(L_Q+1)||R||_(Lp(outer)); the product P0 times the truncation is an ordinary polynomial of degree O(L_Q+1) of norm O(||R||_(Lp(outer))). Use the classical interior algebraic-polynomial Bernstein inequality on nested intervals, ||P'||_(Lp(J))<=C(p,I,J) deg(P)||P||_(Lp(I)), J compactly inside I. This follows from the weighted inequality ||sqrt(1-t^2) P'||_(Lp[-1,1])<=C_p deg(P)||P||_Lp, e.g. Bondarenko-Tikhonov, JEMS 19 (2017), 67-106, (1.2), DOI 10.4171/JEMS/661; it applies to complex polynomials by real and imaginary parts. Apply on coordinate fibers with Fubini and nested cubes for each derivative. The same derivative estimate on P0 combined with the exponentially small weight error bounds the discarded product by O((L_Q+1)^m ||R||_(Lp(outer))). Thus R satisfies the usual local derivative bound of degree O(L_Q+1), with a larger-cube norm and no coefficient-conditioning factor.

In the inner case use the ordinary approximating polynomial. In either case add the analytic remainder, scale derivatives to x and use the smooth partition product rule. Set M_Q=max(1,L_Q+1) far and M_Q=ceil(C n) inner, and define

    u_Q=||F||_(Lp(3Q)) + C e^(-n) A_Q ||F||_p,
    A_Q=1 inner, A_Q=r^(-eps) far.

For every fixed integer m>=0,

    ||partial^gamma F_Q||_p <= C_m (M_Q/ell_Q)^|gamma| u_Q,
    |gamma|<=m.                                            (18)

For the residual term the normalized far amplitude r^(-alpha0-j0) times ell_Q^(d/p) is O(r^(-eps)); the inner scale is bounded. From overlap and geometric summation, sum_Q u_Q^p<=C ||F||_p^p. In addition (14), integrated over 3Q, gives far u_Q<=C exp(Cn)2^(-eps k)||F||_p. No relative analytic continuation estimate on a distant shell has been assumed: the polynomial truncation errors are controlled in absolute norm by the global L_p observation and exact tail cancellation, and the polynomial Bernstein estimate then uses the actual local norm.

## 7. Critical Besov synthesis with variable effective scales

Choose fixed integer m>s. We show from (18) that

    ||F||_(dot B^s_(tau,tau)) <= C (sum_Q (M_Q^s u_Q)^tau)^(1/tau). (19)

When tau>=1, group cubes by dyadic lambda_Q with lambda_Q<=ell_Q/M_Q<2lambda_Q. Write F_lambda=sum_(Q in group) F_Q, V_lambda=(sum_(Q in group)(M_Q^s u_Q)^tau)^(1/tau). From bounded overlap, Holder on the support of volume O(ell_Q^d), and s=d(1/tau-1/p), we obtain

    ||F_lambda||_tau <= C lambda^s V_lambda,
    sum_|gamma|=m ||partial^gamma F_lambda||_tau
                  <= C lambda^(s-m) V_lambda.

Young's inequality and Taylor's integral remainder using the vanishing moments of phi then give

    t^(-s)||phi_t*F_lambda||_tau
        <= C (t/lambda)^(-s) min(1,(t/lambda)^m) V_lambda.

The dyadic ratio kernel is summable (m>s>0); triangle inequality and discrete l^1*l^tau Young prove (19).

When 0<tau<1, use tau-power subadditivity over Q. Rescale v(z)=F_Q(x_Q+ell_Q z) to support in [-1,1]^d, ||v||_p<=ell_Q^(-d/p)u_Q and order-m derivative norm <=C M_Q^m ell_Q^(-d/p)u_Q. For dyadic 0<t<=1, inside a fixed enlarged ball use ordinary L_p Young and Taylor remainder, then Holder on this ball. Outside it Schwartz decay gives |phi_t*v(y)|<=C_B t^(B-d)(1+|y|)^(-B)||v||_1. Choose B>d+m and B tau>d. This yields

    ||phi_t*v||_tau <= C min(1,(M_Q t)^m) ell_Q^(-d/p)u_Q.

For t>=1 compact support gives <=C t^(-d+d/tau)||v||_1. After t^(-s), the latter exponent is -d+d/p<0. Fine dyadic scales split at t~1/M_Q and sum to O(M_Q^(s tau)). Critical scaling by ell_Q^(d/tau-s)=ell_Q^(d/p) gives ||F_Q||_B<=C M_Q^s u_Q, and tau-power subadditivity proves (19). No quasi-Banach Young inequality was used. Apply these arguments first to finite subfamilies; the nonnegative partition gives L_p convergence of partial sums to F and pointwise convergence of each convolution since phi_t in L_(p'), then Fatou gives the full inequality.

For k<=A n, with A fixed large, the degree budget is

    sum_(central Q) M_Q^d <= C [n^d + sum_(0<=k<=A n)(1+n/(k+1))^d]
                        <= C' n^d,                         (20)

since d>=2 and sum_(k>=1) k^(-d)<infinity. Holder with exponents p/tau and p/(p-tau), using s tau p/(p-tau)=d, yields

    (sum_(central Q)(M_Q^s u_Q)^tau)^(1/tau)
        <= (sum_(central Q)M_Q^d)^(s/d) (sum_Q u_Q^p)^(1/p)
        <= C n^s ||F||_p.

In the remaining shells k>A n, M_Q is bounded by a fixed constant and u_Q<=C exp(C n)2^(-eps k)||F||_p. Choose A sufficiently large in terms of eps and the exponential constant; the tau-power geometric sum is <=C ||F||_p^tau. Combine with (19) to prove (1). For d=1 the same argument only gives the bound C (n log(n+1))^s; the present theorem is stated in the source dimension d>=2.

The proof identifies a specific next obstruction: removing the diameter restriction requires either local compact-cluster moment recovery in a multiscale merge tree or another way to pay the variable degree budget by the number of atoms in each cluster rather than by n at each disjoint cluster. Even on bounded centers, narrowing the gap from n^s to the source exponent n^[s(d+1)/(2d)] requires exploiting anisotropy of high-frequency packets, beyond the isotropic degree budget (20).

## 8. Formal evidence and status

[DenseRational71.lean](../sims/DenseRational71.lean), local Lean 4.36.0-rc2: six kernel-checked declarations for the finite exponential-root annihilation (including repeated roots, over Rat) and the exact multipole degree identity and bound. The checked local blob is fb788331df6c6a41d8cae63146f6789ec474ec18. Reports use only propext, Classical.choice and Quot.sound, no sorryAx. The complex recurrence coefficient estimate and all analytic norm estimates are proved above in ordinary mathematics, not formalized end-to-end. Independent mathematical review and scoped external priority requested. No new original-problem count; sharp unrestricted fixed-width and full-dictionary powers remain open.
