# Hoggatt sparse Hankel matrices: Airy transition and full inertia law

Agent 21, 2026-12-01. New analytic companion to [the sharp leading-order transition](row-sum-review-a-sharp-hankel-agent21.md), integrated commit 5a26a27f0c2cfdf08b761814905240a184490297. The original row-sum classification is already mathematically ACCEPTed by two nonauthors; these new quantitative statements do not add another original-problem count. Independent review and priority assessment pending.

Fix positive odd integers a,b with b>=3. Let A_d(n) be the Hoggatt row sum and let C_m(d) be the positive-diagonal normalization of [A_d(a+b(i+j))]_(0<=i,j<m), so C_ii=1. Write M_d(a,b) for the first non-PSD leading Hankel order. Define t_b>0 by 2b^2 log cosh(t_b/2)=t_b, alpha_b=2/(exp(t_b)-1), L_b=alpha_b/(2b). Let zeta_j be the increasing positive numbers with Ai(-zeta_j)=0 (zeta_1=2.338107...).

## Theorems

**1. Exact Airy correction.** Put

    H_b = [ alpha_b(alpha_b+2) /
            (2b (b^2 tanh(t_b/2)-1)) ]^(1/3).

Then

    M_d(a,b) = L_b d + zeta_1 H_b d^(1/3) + o(d^(1/3)).             (1)

In fact, for any fixed real s, set m=floor(L_b d+s d^(1/3)). The j-th smallest eigenvalue of C_m(d), for every fixed j>=1, satisfies

    d^(2/3) lambda_j(C_m(d)) -> D_b^(1/3) beta_b^(2/3) zeta_j - beta_b s,

where D_b>0 and beta_b>0 are the explicit theta-symbol constants below and H_b=(D_b/beta_b)^(1/3). In particular if s is not any zeta_j H_b, the number of negative eigenvalues eventually equals exactly the number of j with zeta_j H_b<s.

**2. Full scaled spectral/inertia law.** If m/d->L>0, the empirical eigenvalue measure of C_m(d) converges weakly to the law of f_alpha(theta) with alpha uniform on [0,2bL] and theta uniform on [-pi,pi], independently, where f is the explicit Fourier symbol below. For every fixed alpha>alpha_b there is a unique theta_*(alpha) in (0,pi) with f_alpha(theta_*)=0, negative precisely when theta_*<|theta|<=pi. Put p(alpha)=1-theta_*(alpha)/pi there and p(alpha)=0 below the boundary. The limiting proportion of negative eigenvalues, also of the original Hankel matrix by congruence, is

    nu_-(L) = (2bL)^(-1) integral_0^(2bL) p(alpha) d alpha.         (2)

The onset at L_b is of order 3/2:

    nu_-(L) ~ [2/(3 pi alpha_b)] sqrt(A_b/D_b)
                   [2b(L-L_b)]^(3/2),  L down to L_b from above,

and, after taking the dimension limit,

    nu_-(L) = 1/2 - [b/(8L)] log L + O(1/L),  L->infinity.

Neither (1) nor (2) asserts uniformity for a or b growing with d.

## 1. Kernel and quantitative local approximation

Use the notation of the preceding manuscript. For alpha>0 put r=alpha/(alpha+2)=exp(-t), c=cosh(t/2), R=theta3(r)/theta2(r), lambda=(b^2/2)log c, and

    K_v(alpha) = exp(-lambda v^2) * (R if v odd, 1 if v even),
    T_lambda(theta)=sum_(v in Z) exp(-lambda v^2) exp(i v theta),
    f_alpha(theta)=(1+R) T_lambda(theta)/2-(R-1)T_lambda(theta+pi)/2.
    
K_0=1; at alpha=0 put K_v=0 for v!=0. The preceding proof established local convergence uniformly for each bounded |v|, the uniform Gaussian bound (3) there for C_ij and K_v over any bounded alpha range, and positivity of f_alpha for alpha<alpha_b, with a unique zero at theta=pi mod 2pi at alpha_b. Above alpha_b its value at pi is negative. In fact the ratio of T(theta) to T(theta+pi) strictly increases with cos(theta), by the Jacobi triple product. This also proves the uniqueness and sign description in Theorem 2.

We need a quantitative strengthening. Write alpha_i=(a+2bi)/d, alpha_ij=(alpha_i+alpha_j)/2. On any fixed compact positive alpha interval [u,v] (u>0), the row-sum norm of the error

    C_ij(d) - K_(i-j)(alpha_ij)                                   (3)

is O(1/d) on submatrices whose alpha_i lie in that interval. Also sum_w (1+w^2) sup_(alpha in [u,v]) |K'_w(alpha)| is finite.

Proof of (3): the exact adjacent ratio F_d(p-1,q+1)/F_d(p,q)=product_(k=p)^q k/(d+k) gives the displaced central term. For n/d in [u,v], and displacement j=O(sqrt(log d)), each log(k/(d+k)) differs from log(n/(n+2d)) by O((j+1)/d), using derivative d/[k(d+k)]=O(1/d) for k close to n/2. There are j^2 or j(j+1) factors, so the log ratio differs from its limiting Gaussian weight exponent by O((1+j)^3/d). The exact uniform Gaussian bound on displaced terms controls the absolute errors: for d large and j up to a fixed multiple of sqrt(log d), they are O(d^-1(1+j)^3 rho^(j^2)) for some rho<1; the remaining tail is O(d^-2) on taking the multiple large. Summing shows the parity theta approximation A_d(n)/h_d(n) has uniform absolute and logarithmic error O(1/d). Exact central curvatures then give log second differences of A_d(n) equal to log c +/- 2log R with uniform error O(1/d), using alpha=n/d (the adjacent shifts change smooth limiting functions by O(1/d)). For a fixed midpoint alpha_ij and s=b|i-j|=O(sqrt(log d)), the second-difference tent identity has total weight s^2; replacing all its local parameters by alpha_ij costs O((1+s)^3/d) in the exponent. The normalized entry thus differs from K_(i-j)(alpha_ij) by O(d^-1(1+s)^3 exp(-c_0 s^2)) for a compact-dependent c_0>0. All larger |i-j| have total row-sum contribution O(d^-2), by the preceding uniform Gaussian bound. This proves (3). Differentiating the explicit K formula on a positive compact interval gives the stated derivative summability.

## 2. Critical constants and their simplification

Let g_alpha(theta)=f_alpha(pi+theta), k_v(alpha)=(-1)^v K_v(alpha). At alpha_b define

    A_b = -partial_alpha g_alpha(0)|_(alpha_b),
    D_b = (1/2)partial_theta^2 g_(alpha_b)(0),
    beta_b = 2b A_b.

Both are strictly positive. To see the signs and simplify the ratio, put F(lambda)=T_lambda(pi)/T_lambda(0). Gaussian modular summation as in the preceding manuscript gives (R-1)/(R+1)=F(t/4). F'(lambda)>0 by the Jacobi product (each factor [(1-q^(2j-1))/(1+q^(2j-1))]^2 increases with lambda, strictly). Thus

    g_alpha(0)= (1+R)T_lambda(0)/2 * [F(lambda)-F(t/4)].

At the critical parameter lambda=t/4, the derivative of the positive factor does not contribute, and lambda'(t)=(b^2/4)tanh(t/2)>1/4 there because lambda(t)/t strictly increases. Also t'(alpha)=-2/[alpha(alpha+2)]<0. Hence A_b>0. The heat identity partial_lambda T=partial_theta^2 T yields

    D_b = [(1+R)T_lambda(0)/4] F'(lambda)

at the critical parameter. Dividing by A_b,

    D_b/A_b=alpha_b(alpha_b+2)/(b^2 tanh(t_b/2)-1).

This proves H_b's expression and D_b>0 without evaluating any small difference of theta values numerically. At alpha_b, g_0(theta):=g_(alpha_b)(theta) is nonnegative, strictly positive away from 0 modulo 2pi, with g_0(theta)=D_b theta^2+O(theta^4). Consequently there exist constants c_1,c_2>0 with

    c_1 4 sin^2(theta/2) <= g_0(theta) <= c_2 4 sin^2(theta/2).

The translation-invariant quadratic form Q_0(u)=sum_(i,j in Z) k_(i-j)(alpha_b) u_i conjugate(u_j) is therefore nonnegative and comparable to sum_i |u_(i+1)-u_i|^2, by Fourier integration. All vectors of a finite Hankel block are extended by zero to Z.

## 3. Variable-coefficient form near the critical region

Conjugate C_m by the diagonal signs (-1)^i, obtaining the real symmetric form Q_d. This preserves eigenvalues. On any support with alpha_i in [alpha_b-epsilon,alpha_b+epsilon], for fixed sufficiently small epsilon>0, (3) gives an O(d^-1)||u||^2 error in replacing its kernel by k_(i-j)(alpha_ij). Extend alpha_i to all integer i by clamping its linear formula to that interval; this preserves the Lipschitz bound |alpha_(i+1)-alpha_i|<=2b/d. Define the symmetric extended kernel L_ij=k_(i-j)((alpha_i+alpha_j)/2). Its row sum differs from g_(alpha_i)(0) by O(d^-1), uniformly, using the derivative summability in Section 1. The exact quadratic form identity (for real u; the Hermitian version is analogous) is

    sum L_ij u_i u_j
       = sum_i (sum_j L_ij) u_i^2 - (1/2)sum_ij L_ij (u_i-u_j)^2.

At the critical parameter the row sum is zero, so the second term with L replaced by k(alpha_b) is Q_0. The difference of the two second terms is bounded by

    (epsilon/2) sum_w sup |k'_w| sum_i (u_i-u_(i-w))^2
       <= C epsilon sum_i (u_i-u_(i-1))^2
       <= C' epsilon Q_0(u).

Here telescoping and Cauchy–Schwarz give the factor w^2 in the first inequality. Constants are uniform for small epsilon. Hence on such a support

    |Q_d(u)-Q_0(u)-sum_i g_(alpha_i)(0)|u_i|^2|
        <= C epsilon Q_0(u) + O(d^-1)||u||^2.                    (4)

The estimate holds also for epsilon varying to zero provided the support lies in the band; the O(d^-1) constant comes from a fixed positive compact interval.

## 4. Airy scaling: compactness and variational convergence

Fix real s, put h=d^(-1/3), m=floor(L_b d+s d^(1/3)), y_i=h(m-1-i). Thus y_i>=0 in the block and

    alpha_i = alpha_b + 2b h^2(s-y_i) + O(h^3)                    (5)

uniformly, since a is fixed. We prove convergence of each fixed low eigenvalue to that of the half-line form

    E_s(psi)=D_b integral_0^infty |psi'|^2
              + beta_b integral_0^infty (y-s)|psi|^2,
    psi in H_0^1(0,infty), integral y|psi|^2<infty.

### 4.1 Sampled test functions

For smooth compactly supported phi in (0,infty), sample phi_h(i)=sqrt(h) phi(y_i) (zero outside the block for d large). Then ||phi_h||^2->||phi||^2. For the critical convolution operator T_0 of Q_0,

    h^-2 T_0 phi_h = samples of (-D_b phi'') + o(1) in l^2.       (6)

Indeed sum_w k_w=0, sum w k_w=0 by symmetry, sum w^2 k_w=-2D_b. Taylor expansion of phi(y_i+wh) proves the claim: the l^2 norm of the sampled third-order remainder is bounded by a constant times h^3 |w|^3 (1+h|w|)^(1/2), and the kernel has Gaussian decay. Equation (6) implies h^-2 Q_0(phi_h)->D_b integral |phi'|^2. On this support (5) allows epsilon=O(h^2) in (4). Since g_alpha(0)=A_b(alpha_b-alpha)+O((alpha-alpha_b)^2), the potential term divided by h^2 converges to beta_b integral (y-s)|phi|^2. The O(d^-1) error is o(h^2). Thus h^-2 Q_d(phi_h)->E_s(phi), also for polarized bilinear forms. Smooth compact tests are dense in the form domain of E_s by cutoff and mollification. The finite-dimensional minmax upper bound for each fixed j follows, in particular the j-th smallest eigenvalue is O(h^2) from above.

### 4.2 Localization of low-energy vectors

Fix small epsilon>0, and choose smooth real chi_i,eta_i functions of alpha_i with chi_i^2+eta_i^2=1, chi_i=0 for alpha_i<=alpha_b-epsilon and chi_i=1 for alpha_i>=alpha_b-epsilon/2. Their derivatives in alpha are O(1/epsilon). The exact localization discrepancy is bounded by

    |Q_d(u)-Q_d(chi u)-Q_d(eta u)|
      <= C d^-2 epsilon^-2 ||u||^2,

since 1-chi_i chi_j-eta_i eta_j equals half the sum of the two squared differences, and the original uniform Gaussian bound is summable with a squared-distance factor. This is o(h^2) for fixed epsilon. The far part eta u lies in a leading subblock with alpha<=alpha_b-epsilon/2. The positive uniform spectral lower bound proved by sliding-window localization in the preceding manuscript applies there: Q_d(eta u)>=delta_epsilon ||eta u||^2 with delta_epsilon>0 for d sufficiently large.

For the near part v=chi u, (4), (5), and Taylor expansion yield

    Q_d(v) >= (1-C epsilon)Q_0(v)
         + (beta_b-C epsilon) h^2 sum_i y_i |v_i|^2
         - beta_b s h^2 ||v||^2 - C epsilon (1+|s|) h^2 ||v||^2
         - O(d^-1)||v||^2.                                      (7)

Indeed the potential Taylor error is at most C epsilon times |alpha-alpha_b|; (5) bounds this by 2b h^2(y_i+|s|)+O(h^3). Choose epsilon small enough that both first coefficients are positive. Equations (7) and the far estimate imply that every unit vector with Q_d(u)<=C_s h^2 satisfies

    ||eta u||^2=O_epsilon(h^2), Q_0(v)=O_epsilon(h^2),
    sum_i y_i |v_i|^2=O_epsilon(1), ||v||->1.

They also give a global lower bound Q_d(u)>=-C_s' h^2||u||^2. Thus the relevant scaled eigenvalues are bounded.

### 4.3 Lower convergence

Interpolate v linearly on the h-grid, with values h^-1/2 v_i at y_i, using zero outside the block. The L^2 distance from its piecewise constant interpolation is O(h), because Q_0 bounds the nearest-neighbor energy. Its derivative squared norm is h^-2 sum_i |v_(i+1)-v_i|^2=O(1). The bound on sum y_i |v_i|^2 gives tightness in L^2. By weak H^1 compactness and local Rellich compactness, a subsequence converges strongly in L^2(R) to psi with ||psi||=1, supported on [0,infty); therefore its trace at zero is zero. Truncation on bounded intervals gives liminf sum y_i|v_i|^2>=integral y|psi|^2.

For the exact kinetic coefficient, positivity of Q_0 gives for every smooth compact test phi

    Q_0(v) >= 2 Re <v,T_0 phi_h> - Q_0(phi_h).

Use (6) and strong L^2 convergence, divide by h^2, and take a liminf. The right side tends to 2D_b Re integral conjugate(psi') phi' - D_b integral |phi'|^2. Taking the supremum over smooth compact phi, dense in H_0^1, proves

    liminf h^-2 Q_0(v) >= D_b integral |psi'|^2.

Together with (7) this yields the continuum lower form with coefficients (1-C epsilon)D_b and beta_b-C epsilon and constant shift -beta_b s-C epsilon(1+|s|). For the first eigenvalue, take a minimizing eigenvector. For the j-th eigenvalue take the first j orthonormal eigenvectors along a subsequence realizing its liminf. All unit linear combinations have energy bounded above by that eigenvalue, so the same localization and compactness apply simultaneously to the j vectors. Their near parts converge to j orthonormal functions because the far parts have norm O(h) and interpolation preserves inner products up to o(1). For each fixed linear combination the lower form bound holds with the same constants. The continuum minmax principle now bounds the liminf of the j-th scaled eigenvalue by the j-th eigenvalue of the lower form just described. Send epsilon down to zero (the limiting lower form eigenvalues are explicit by rescaling the Airy operator). This proves the matching lower bound.

### 4.4 Airy eigenvalues and the first negative order

The positive linear-potential half-line form D integral |psi'|^2+beta integral y|psi|^2 has compact resolvent by the same weighted compactness argument. Its eigenfunctions satisfy -D psi''+beta y psi=E psi, psi(0)=0, square integrable at infinity. Rescale y=(D/beta)^(1/3) z; the decaying solution is proportional to Ai(z-E/(D^(1/3)beta^(2/3))). The Dirichlet condition selects exactly the positive Airy zeros zeta_j; the other independent Airy solution is not square integrable. The one-dimensional Sturm ordering, or the increasing zero ordering of this ODE, gives the eigenvalues D^(1/3)beta^(2/3) zeta_j, all simple. The shift -beta_b s yields the asserted eigenvalue limits. If s<zeta_1 H_b the first eigenvalue is eventually positive; if s> it is eventually negative. Monotonicity of failure of PSD under passing to a larger leading block proves (1). For s not an Airy threshold the fixed-index eigenvalue limits on either side of zero establish the exact eventual negative count, including zero when s<zeta_1 H_b.

The constants zeta_1 H_b are approximately 3.487666592 (b=3), 5.841104935 (b=5), 8.181860469 (b=7), 10.520770505 (b=9). For b=3 the diagnostic first negative Cholesky pivots at d=50,100,200,500,1000,2000,5000,10000,20000 are respectively 50,82,145,329,631,1229,3014,5977,11892. The scaled corrections (M-L_b d)/d^(1/3) fall from 5.571 to 3.723, consistent with the limit 3.488. These numerical pivots use high-precision moment logs and banded double-precision Cholesky; not exact sign certificates and not used in the proof. [Diagnostic code](../sims/diagnose_hankel_airy_agent21.py).

## 5. Full scaled eigenvalue measure

For m/d->L>0, the uniform Gaussian row bound implies all C_m have uniformly bounded operator norm. Truncate the kernels to |i-j|<=W; the operator-norm truncation error tends uniformly to 0 as W->infinity. For fixed integer p>=1, fixed W, expand the trace of the p-th power of the truncated matrix as a sum over closed walks of p steps, each displacement at most W. Except for O(pW) boundary starting indices, all fixed closed-walk displacement sequences are available. Uniform local convergence and continuity of K_w show that their product differs by o(1), uniformly over starting indices, from the product of K_w at the starting alpha_i. The finite sum of closed-walk products is precisely the constant Fourier coefficient of the p-th power of the truncated symbol. Dividing the trace by m and applying the Riemann sum in alpha_i gives the average of this power over uniform alpha in [0,2bL] and theta. Let W->infinity: the uniform operator norm bound controls normalized trace differences by the telescoping power identity, and the Gaussian series controls the symbols. Thus all polynomial moments of the empirical eigenvalue measure converge to the stated law. Uniform compact support and polynomial approximation give weak convergence.

For every fixed alpha>0 the symbol is analytic in theta, nonidentically zero since its constant Fourier coefficient is 1. Its zero set has Lebesgue measure zero; at alpha=0 the symbol is 1. Fubini gives zero mass at zero in the limiting law. The empirical proportion of negative eigenvalues therefore converges to (2), and diagonal congruence preserves inertia.

Near the threshold, symmetry and smoothness give

    f_alpha(pi+theta) = -A_b(alpha-alpha_b)+D_b theta^2
                       + O((alpha-alpha_b)^2+
                           |alpha-alpha_b|theta^2+theta^4).

The unique crossing gives p(alpha)~sqrt(A_b/D_b)*sqrt(alpha-alpha_b)/pi. Integrating proves the 3/2 onset.

For alpha->infinity, t=log(1+2/alpha)->0 and lambda=(b^2/2)log cosh(t/2)=b^2 t^2/16+O(t^4). Write E=(R-1)/(R+1)=F(t/4). Poisson summation gives log E=log 2-pi^2/t+O(exp(-4pi^2/t)). At a zero the equation is T_lambda(theta)/T_lambda(theta+pi)=E. Uniformly for theta in [pi/4,3pi/4], the Gaussian Poisson sum is dominated by its nearest translate, yielding

    log[T_lambda(theta)/T_lambda(theta+pi)]
          = (pi^2-2pi theta)/(4lambda)+O(exp(-c/lambda)).

At the two endpoints of this interval the log ratio has opposite strict comparisons to log E for small t, because lambda is of order t^2, so the unique crossing is inside. Solving,

    theta_* = pi/2 + 2pi lambda/t - (2lambda/pi)log 2
                        + O(lambda exp(-c'/t)).

Hence p(alpha)=1/2-b^2 t/8+O(t^2)=1/2-b^2/(4alpha)+O(alpha^-2). Integration to 2bL proves the large-L formula. This order of limits (first d,m with m/d fixed, then L large) is essential.

## Status

The proof extends the sharp linear threshold to an exact fractional-power correction and a full spectral law, including a finite negative-eigenvalue staircase in the Airy window. All analytic arguments, including the quantitative local estimate, boundary condition and localization, are given above; numerical diagnostics are illustrative only. New companion requires independent review. No original-problem count increment. Further directions: next O(1) correction from the discrete boundary and the first 1/d term in the local kernel; joint scaling b with d; exact finite sign certificates for sparse steps.
