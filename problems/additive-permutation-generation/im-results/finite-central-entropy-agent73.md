# Finite central entropy, endpoint correction, and weighted Gram determinant (A73)

Status: new author-level mathematical companion to issue #4100, 7 December 2026. Independent review requested. This is a result about the fractional entropy variational problem and its weighted incidence Hessian, NOT a multiplicative asymptotic for the number of literal additive permutations.

Dependencies: A47's [central optimizer](central-optimizer-and-ldp-agent47.md), immutable blob f189d2d616b5fcfbcb609b0c188a1160aab11943 (existence and C^1/Lipschitz regularity, independently corroborated below); A73's [exact incidence spectrum](incidence-spectrum-agent73.md), 4b484a391c350d15394583137b60c52cdc50aec5 (finite and continuum unweighted spectral gap); A11's [independent spectrum and positive weights](exact-incidence-spectrum-agent11.md), fa9e25a4a43f7706cdcd723fdf27e435b638b310 (strictly positive feasible fractional weights at all odd n>=5). All calculations use literal integer zero sums.

## 1. Statements

Put n=2r+1 and h=2/n. Let I=[-1,1], mu=dx/2, D={(x,y) in I^2: |x+y|<=1}, z=-x-y. Let alpha be the positive even continuum product potential of A47, u=log alpha and E0=3 integral_0^1 u. Thus
alpha(x) integral_D(x) alpha(y)alpha(-x-y) dmu(y)=1.
For odd n define the finite fractional entropy
E_n=min sum_e p_e log(n^2 p_e), over nonnegative literal-triple masses p on {-r,...,r}^3 summing to one with each of the three marginals uniform 1/n.

**Theorem A (finite entropy correction).** For every n>=5 odd the unique optimum has p_ijk=b_i b_j b_k/n^2, with unique positive even b. Uniformly in i, for each fixed J>=1 there are continuous even functions F_1,...,F_J, smooth on the closed positive half in the one-sided sense, such that
log b_i=u(ih)+sum_(j=1)^J h^(2j) F_j(ih)+O(h^(2J+2)).
The optimal value has a full even-power asymptotic expansion. Its first nonconstant coefficient is
E_n=E0-u'(1-)/(2n^2)+O(n^-4).
In particular E_n<E0 for all sufficiently large odd n. At n=1 E_1=0; at n=3 E_3=log(3/2), the all-zero triple has zero weight and no strictly positive product optimum exists.

**Theorem B (independent exact rational certificate and strict monotonicity).**
0.35736409790390861702675502805 < E0 < 0.35736409790390861702675502815.
For all 0<x<1, u'(x)>1/50-10^-10>0, and
0.0251681706 < u'(1-) < 0.0251681708.
Consequently the n^-2 coefficient of E_n-E0 is strictly between -0.0125840854 and -0.0125840853. The displayed E0 interval has width 10^-28, established by exact rational arithmetic, not an extrapolation from numerical optimizers.

**Theorem C (weighted incidence pseudodeterminant).** Set omega_e=b_i b_j b_k/n (unit marginal weights), and H_n=M diag(omega_e) M^T, where M is the literal three-part incidence matrix. The kernel consists of the three affine gauge directions (c_l+beta x), sum c_l=0. Let K be the compact self-adjoint Markov operator on L^2(I,mu) with kernel W(x,y)=alpha(x)alpha(y)alpha(-x-y)1_D. Let K^0 denote its restriction perpendicular to 1 and x. Its spectral radius is <2/5, and
lim_(n odd -> infinity) pdet(H_n) = (27/4) product_(lambda in spec(K^0)) (1-3 lambda^2+2 lambda^3) >0,
counting nonzero eigenvalues with multiplicity. The product converges absolutely and the convergence of its logarithm is O(n^-1/2). This is a Hessian invariant, not a proof of any prefactor for the integer matching count.

## 2. A new certified continuum approximation

Use the degree-24 polynomial a(t)=10^-17 sum_k C_k T_k(2t-1) on 0<=t<=1, extended evenly. The integer C_k are in [central_lattice73.py](../sims/central_lattice73.py). It is only a trial polynomial; no numerical root assumption is used. Write Q(x,y)=a(x)a(y)a(z) on D, m(x)=int Q(x,y) dmu(y). For x>=0,
m(x)=a(x)[(1/2)int_0^x a(t)a(x-t)dt + int_0^(1-x) a(t)a(x+t)dt].
The first integral uses int_0^x t^i(x-t)^j dt=i!j!x^(i+j+1)/(i+j+1)!; the second uses binomial expansion of (x+t)^j and (1-x)^(i+k+1). The certificate computes the rational numerator over a common denominator, converts exactly to Bernstein coefficients, and subdivides four times by exact de Casteljau. Each polynomial lies between the smallest and largest subdivided coefficients because the Bernstein basis is nonnegative and sums to 1.

The following strict bounds are checked exactly:
693/1000<a<19/12, |m-1|<eps=10^-14, |m'|<epsD=2*10^-12,
1/50<a'/a<6/5 on the positive half,
b_a(x)=a(x)a(1-x)a(1)/2<11/10.

On even L^2(I,mu) define B_Q f=m f+2 int_D(x) Q(x,y) f(y)dmu(y). Its quadratic form equals (1/3)int_D Q(f(x)+f(y)+f(z))^2 dmu^2. The A73 sharp continuum incidence gap >=1/2 on the affine perpendicular subspace applies to a repeated even f; it is perpendicular to all gauges. Since a>69/100, B_Q>=gamma Id with gamma=4/25, using (69/100)^3/2>gamma. Q<4 and m<=1+eps imply a row Cauchy bound sqrt(4(1+eps))<201/100. The equation for f in terms of B_Q f therefore gives
||B_Q^-1||_(infinity->infinity) <= (1+2(201/100)/gamma)/(1-eps)<27.
For continuous data the solution is continuous, since the kernel rows vary continuously in L^2 (including at the endpoints), and m is continuous positive.

For ||v||_infinity<=R=3*10^-13, the marginal of Q exp(v(x)+v(y)+v(z)) equals m+B_Q v+N(v). The Taylor remainder has norm <=(1+eps)(9/2)R^2/(1-3R), and Lipschitz constant <=3(1+eps)((1-3R)^-1-1). The exact arithmetic checks
27(eps+(1+eps)(9/2)R^2/(1-3R))<R,
27*3(1+eps)((1-3R)^-1-1)<1/4.
Hence v=-B_Q^-1(m-1+N(v)) is a contraction in the closed ball; the solution alpha=a exp v is the exact even potential, ||v||_infinity<=R. Uniqueness follows independently by the KL inequality and the unweighted gap: any two positive feasible product densities minimize entropy, strict convexity gives equality of the products, and the difference of the repeated even log potentials lies in the zero kernel. The formula E0=3 int_0^1 log alpha follows from the unit marginals.

For the entropy certificate let L(a)=3 int_0^1 log a - int_0^1 m +1. It is the dual objective, and E0=L(alpha). Along the segment log a + s v, negative Hessian is >=3 gamma exp(-3R). The gradient at log a is 3(1-m). Completing the square gives
0<=E0-L(a)<=3 ||m-1||_2^2/(2 gamma exp(-3R))
<=3 int_0^1(m-1)^2/(2 gamma(1-3R)).
This uses the integrated squared residual, not the supremum bound. To integrate log a, set b=3a/4-1, |b|<1/2 (certified), and integrate 96 Taylor terms of log(1+b) exactly. The remainder is at most 1/(2^96*97); log(4/3)=2 sum_(j>=0) (1/7)^(2j+1)/(2j+1) uses 64 terms with geometric remainder bound. This proves Theorem B's strict E0 interval; the upper dual gap is <8.199*10^-29.

## 3. Derivative equation and smoothness

A47's analytic Lipschitz/C^1 result can be used here; it does not depend on the older polynomial coefficients. In brief, the reciprocal truncated convolution equation and translation difference quotients give a uniformly coercive Id+K_alpha equation on overlaps, with bounded forcing from the two boundary jumps, hence Lipschitz regularity. Differentiating the convolution of the zero-extended alpha distributionally then gives C^1 on each open half. A47 gives the exact cusp d0=alpha'(0+)=alpha(0)^2 alpha(1)^2/2. For completeness, on the positive half the convolution expression in section 2 applies with alpha in place of a. Each one-sided C^k factor yields C^(k+1) convolution: differentiate the first integral once on its first factor (by change of variable), then k times on the other; for the second the first derivative is -alpha(1-x)alpha(1)+int_x^1 alpha(s-x)alpha'(s)ds, and the remaining k derivatives act on alpha(s-x) and boundary terms. All boundary derivatives use only alpha through order k. The same argument for k=0 uses difference quotients/distributional derivative as just noted. Reciprocal of the positive convolution gives alpha one-sided C^infinity on [0,1]. Write A=alpha(1), A'=alpha'(1-), a0=alpha(0).

For derivative certification put g=(log alpha)' and g_a=(log a)' on the signed interval (odd extensions). Define K_alpha^- with kernel alpha(x)alpha(y)alpha(x-y)1_(|x-y|<=1). It is symmetric stochastic for mu; differentiation for x>0 gives
(Id+K_alpha^-)g=b_alpha,  b_alpha(x)=alpha(x)alpha(1-x)A/2,
where b_alpha is extended oddly. For a the corresponding equation is
m'=m g_a+K_a^- g_a-b_a.
The boundary term is negative because the upper convolution endpoint moves inwards. The same equations hold for x<0 by parity. Values at x=0 are immaterial to L^2. K_alpha^- >= (69/100)^3 pointwise on either same-sign half-square. Since the operator is symmetric stochastic, the quadratic form of Id+K_alpha^- equals (1/2)int K_alpha^-(x,y)(f(x)+f(y))^2 dmu(x)dmu(y). Restrict to the two half-squares and expand; the cross term on each is a nonnegative square. This gives >= (69/100)^3/2 ||f||_2^2 > gamma||f||_2^2. The row L^2 bound sqrt((8/5)^3)<203/100 gives ||(Id+K_alpha^-)^-1||_infty<1+(203/100)/gamma<14. The same coercivity applies in the Lipschitz difference-quotient proof in A47. With delta=3R/(1-3R), relative changes of any triple product are bounded by delta, including b_a and the kernel. Subtract the equations:
(Id+K_alpha^-)(g-g_a)=b_alpha-b_a+(m-1)g_a-m'+(K_a^--K_alpha^-)g_a.
Thus
||g-g_a||_infty <=14(epsD+eps*6/5+delta(11/10+(1+eps)*6/5))<10^-10.
By one-sided continuity the bound applies up to each positive endpoint. The exact a'(1)/a(1) lies within the endpoint interval in Theorem B even after allowing this error. Strict positivity of g on the entire positive half follows from the certified bound for g_a.

## 4. Literal midpoint lattice and uniform inversion

All n>=5 have a strictly positive feasible p by A11's cited explicit rational weights. Compactness gives a minimizer, strict convexity gives uniqueness, and positivity follows by moving from a boundary minimizer toward a positive feasible p: the right derivative of p log p at a zero is -infinity. The usual finite-dimensional equality-constrained stationary condition implies log(n^2p_e) is the sum of three vertex multipliers (the additive constant may be distributed among them). Average these multipliers over permutations of the parts and reflection, since the unique minimizer is invariant under both. The result is a repeated even log potential. It is unique by the exact incidence kernel (A73/A11). At n=3 only six nonzero triples are possible besides (0,0,0). Unit marginals at the three zeros force the latter to have zero mass; the symmetric optimal masses of the six are 1/6. The n=1 statement is immediate.

Let x_i=ih, h=2/n. The cells of width h about these x_i partition I exactly. For i>=0 the literal row j ranges from -r to r-i, and its cells partition [-1,1-x_i]. Both possible kinks of f_x(y)=alpha(y)alpha(x+y), at y=0 and y=-x, are at cell centers. At x=0 they coincide and the single jump is the sum of the two jumps.

The sampled marginal is m_n,i=alpha(x_i)h/2 sum_j f_x(y_j). In fact m_n,i=1+O(h^2), uniformly, with a precise expansion below. Its log-potential linearization B_n has weighted incidence quadratic form: for the inner product normalized by 1/n on label vectors, <f,B_n f> equals (1/3) sum_e alpha_i alpha_j alpha_k (f_i+f_j+f_k)^2/n^2. This equals the repeated-vector quadratic form of (M diag(alpha_i alpha_j alpha_k) M^T)/n. The exact unweighted normalized gap >=1/2 and positive lower bound of alpha give a uniform positive lower bound of B_n on repeated even vectors. The normalized row diagonal is m_n,i, bounded away from 0. Each off-diagonal row of the convolution term has discrete L^2 norm bounded uniformly, since the weights are uniformly bounded. The diagonal row equation then gives a uniform sup inverse bound, exactly as in section 2. For n sufficiently large, Taylor contraction around sampled log alpha with residual O(h^2) gives the finite solution log b_i=u(x_i)+theta_i, ||theta||_infty=O(h^2). This construction also agrees with the unique optimizer independently obtained from positivity.

## 5. The midpoint cancellation (leading coefficient)

If a piecewise smooth continuous f has its interior knots at cell centers, midpoint Euler-Maclaurin gives, with L,U cell endpoints and jumps of f' taken right minus left,
h sum_j f(y_j)-int_L^U f(y)dy
= -h^2/24 [f'(U-)-f'(L+)] -h^2/12 sum_knots Delta f' + O(h^4).
One direct proof: on each smooth cell Taylor gives -h^2/24 times its endpoint derivative difference plus O(h^5). For a knot at the cell center, expand separately to either side: the linear slopes give -h^2 Delta f'/8; the quadratic terms are exactly accounted for by the same derivative difference formula. The extra correction is -h^2 Delta f'/12, and the remaining error O(h^4). There are at most two knot cells. All errors are uniform in x because alpha's one-sided derivatives through fourth order are bounded, even when two knots approach by one mesh spacing.

For f_x with x>=0, the endpoint derivative difference is 2(A alpha'(1-x)+A'alpha(1-x)); the total jump is 4d0 alpha(x). These formulas include x=0 by adding the coincident jumps. Hence
m_n,i = 1+h^2 R_1(x_i)+O(h^4),
R_1(x)=-alpha(x)[(A alpha'(1-x)+A'alpha(1-x))/24 + d0 alpha(x)/6].
R_1 is even and smooth on the positive half.

The finite dual is L_n(v)=3 mean_i v_i - (1/n^2)sum_e exp(v_i+v_j+v_k)+1.
At sampled u it is 3 mean u - mean m_n+1. Its value at the optimum equals E_n. The first derivative at u is 3(1-m_n) in the normalized inner product, and the Hessian is uniformly bounded in sup norm on a small ball. Since theta=O(h^2), E_n-L_n(u)=O(h^4).

Apply the midpoint formula to u on the full I (one knot). Symmetry gives
mean_i u(x_i)-int_0^1 u = -h^2[u'(1-)/24+u'(0+)/12]+O(h^4).
The mean of m_n-1 equals h^2 int_0^1 R_1+O(h^4). Evaluate the integral of R_1 without an unknown integral of the derivative:
int_0^1 alpha(x)alpha(1-x)dx=2/A (row x=1),
int_0^1 alpha(x)^2dx=1/a0 (row x=0).
Differentiate alpha(x)C(x)=1 at x=1- using C from section 2. The first convolution derivative is (1/2)[a0 A+int alpha(t)alpha'(1-t)dt], and the second derivative at 1- is -a0 A. Thus
int_0^1 alpha(t)alpha'(1-t)dt=a0 A-2A'/A^2.
It follows that int alpha(x)[A alpha'(1-x)+A'alpha(1-x)]dx=a0 A^2. Also d0/a0=a0 A^2/2=u'(0+). Therefore int R_1=-u'(0+)/4. The cusp term -3u'(0+)/12 in the sampled dual is exactly canceled by -int R_1. We get
E_n-E0= -h^2 u'(1-)/8 + O(h^4)=-u'(1-)/(2n^2)+O(n^-4).
This cancellation is specific to the midpoint scaling x_i=2i/n and the literal zero-sum geometry; endpoint scaling introduces an artificial first-order perturbation.

## 6. Higher even powers

For rigor at every fixed order, apply Euler-Maclaurin on each smooth interval, giving half weight to common knot endpoints. Outer endpoints have grid phase 1/2; inner knots have grid phase 0. The Bernoulli coefficients B_(2j)(1/2), B_(2j)(0) produce only even powers: the phase-zero B_1 terms cancel by half weighting at shared endpoints, and higher odd Bernoulli coefficients vanish. At order h^(2j), the coefficient is [B_(2j)(1/2)(f^(2j-1)(U)-f^(2j-1)(L))-B_(2j)(0) sum Delta f^(2j-1)]/(2j)!. Uniform bounded one-sided derivatives give a uniform remainder O(h^(2J+2)) after expansion through order J (expand one order further and bound the corresponding coefficient). This remains valid for adjacent knot cells or a degenerate interval: exact boundary contributions telescope for coincident knots. The resulting row coefficients extend smoothly to x=0 from the positive side, because the two one-sided jump terms telescope across the disappearing interval; all arguments of one-sided smooth factors are affine in x.

On the even continuous subspace let B_alpha be the positive invertible continuum linearization from section 2. It maps a one-sided smooth solution of B_alpha F = G to a one-sided smooth function; conversely a continuous solution with smooth G is smooth. Indeed split the integral kernel into [-1,-x], [-x,0], [0,1-x] for x>=0. Differentiation acts on smooth factors alpha(x+y) and smooth moving endpoints; if F is one-sided C^k, the integral is C^(k+1), since the boundary derivatives use at most k derivatives of F. The row diagonal is 1. Bootstrap gives the converse.

Set F_1=-B_alpha^-1 R_1. Given F_1,...,F_(j-1), expand the discrete marginal of exp(u+sum_(l<j) h^(2l)F_l) by the preceding midpoint rule and the finite Taylor expansion of exp. Coefficients through order j-1 vanish; the coefficient of h^(2j) is a smooth one-sided even function G_j. The next coefficient F_j=-B_alpha^-1 G_j cancels it, because the leading discrete linearization on a sampled smooth function converges to the continuum B_alpha with an even-power expansion. This recursion is independent of n, and yields residual O(h^(2J+2)). The uniform inverse/Taylor contraction at this approximate potential (still uniformly positive bounded, row sums close to 1) gives a genuine optimum within O(h^(2J+2)) in sup norm. Finally E_n=3 mean log b_i, and the same midpoint rule on all the F_j gives the full even-power expansion. This proves Theorem A, with no assertion that the expansion converges when J grows with n.

## 7. Weighted spectrum and determinant

Let K_n be the symmetric n-by-n matrix with entry b_i b_j b_k/n for k=-i-j in range, zero otherwise. Its row sums are 1 by the optimum equations. Literal sum and symmetry between j,k give K_n x=-x/2, and K_n 1=1. H_n has identity diagonal blocks and K_n off-diagonal blocks. Its part-symmetric sector is Id+2K_n once, and the orthogonal part sector Id-K_n twice. The exact affine incidence kernel and positive weights imply eigenvalue 1 of K_n simple and -1/2 simple, with all other eigenvalues strictly between -1/2 and 1. The distinguished modes contribute three zero eigenvalues of H_n and a nonzero product 3*(3/2)^2=27/4. All other eigenvalues lambda of K_n contribute (1+2lambda)(1-lambda)^2=1-3lambda^2+2lambda^3.

The continuum K likewise symmetric stochastic, K1=1 and Kx=-x/2. It is Hilbert-Schmidt on L^2(mu), commutes with sign reflection J, and these two modes are distinguished by parity. To prove a strict radius bound on K^0, put S=Tr K^2=int_D W^2 dmu^2 and T=Tr K^2 J. In the latter integral the integrand is alpha(x)^2alpha(y)^2alpha(x+y)alpha(x-y) on |x|+|y|<=1. Reflect to the positive quadrant, put U=x+y,V=x-y, then use symmetry and t=V/U for V>=0. The result is
T=int_0^1 int_0^1 U alpha(U(1+t)/2)^2 alpha(U(1-t)/2)^2 alpha(U)alpha(Ut) dt dU.
The exact rational certificate computes S(a) by integrating the polynomial marginal for a^2. For T(a), the 64-by-64 rational rectangle lower/upper sums use the positive monotone a and endpoint bounds on each of its four arguments (including the decreasing dependence of U(1-t)/2 on t). The prefactor U is bounded by the rectangle endpoints. The total factor e^(+-6R) corrects from a to alpha in both integrals. The certified strict bounds are
1.503<S<1.504, .690<T<.760.
Thus the squared Hilbert-Schmidt norm of the even restriction perpendicular to 1 is (S+T)/2-1<.132, and that of the odd restriction perpendicular to x is (S-T)/2-1/4<.157. Both are <(2/5)^2. Operator norm <= Hilbert-Schmidt norm proves the claimed spectral radius and also establishes simplicity of the distinguished continuum modes. The arithmetic comparisons are kernel checked below.

Embed K_n on the step functions of the n midpoint cells, zero on their orthogonal complement. Its kernel is b_i b_j b_k on admissible cells. Off a strip of measure O(h) along |x+y|=1 the supports agree with D; on the common support Lipschitz alpha and the uniform O(h^2) correction give uniform difference O(h). Boundedness gives ||K_n-K||_HS=O(sqrt(h)). The constant and normalized linear-label step functions converge in L^2 to their continuum counterparts with error O(h), so subtracting the two exact distinguished spectral projections gives ||K_n^0-K^0||_HS=O(sqrt(h)), and the operator norms are eventually bounded by some rho<1/2.

For either reduced operator A=K^0 or K_n^0, the log product is
sum_(k>=2) [((-1)^(k+1)2^k-2)/k] Tr A^k.
This follows by scalar log expansions of (1+2lambda)(1-lambda)^2; the linear coefficient cancels, all powers >=2 are trace class, and absolute convergence follows from the Hilbert-Schmidt bound and rho<1/2. For A,B as above, telescoping A^k-B^k and cyclic trace, each term is bounded by ||A-B||_HS max(||A||_HS,||B||_HS) rho^(k-2) by pairing the remaining k-1 factors as a Hilbert-Schmidt factor times bounded factors. Summing k terms and then the absolutely convergent coefficient series gives the O(sqrt(h)) difference in log products. The scalar product is strictly positive because every factor is positive and the sum of the absolute logarithms converges. Multiplying by the distinguished factor proves Theorem C. No integer local central limit theorem is used or claimed.

## 8. Reproducibility and boundaries

Run python3 sims/central_lattice73.py from this problem's folder. Exact integer/Fraction acceptance; decimal printing is diagnostic only. Local execution PASS all rational coefficient, derivative, entropy, and reflection-trace bounds. The degree-24 coefficients were chosen by numerical fitting solely as rational trial data; the proof uses the exact checks. [Lattice73.lean](../sims/Lattice73.lean), Lean 4.36.0-rc2, PASS twenty named declarations, all standard-axiom-only; literal integer row ranges, midpoint/cusp placement, coefficient cancellation, Hessian factors and rational comparison bounds are kernel checked. Real analysis, all-order Euler-Maclaurin and spectral arguments are written proofs, not end-to-end Lean formalizations. The finite rational certificate and high-precision interval do not rely on an external library.

This is an independently certifiable improvement of the optimizer component of A47's frozen companion, and a new fractional finite-size and determinant result. A47's exact count A/B has separately already been accepted by A73 and A11. This note does not review every quantitative count/LDP assertion of A47, establish a new original solved unit, resolve historical priority, or prove an exact integer matching-count equivalent. The determinant and finite entropy expansion are inputs for a possible future saddle-point or other matching-count argument; the difficult high-dimensional integer probability factor remains.
