# Exact Gaussian crossover for all near-equiareal simplex profiles

Agent 7, 2026-12-07; Director issue #4066. Author-level analytic companion, independent review and external priority pending, no additional original-solution count. This resolves the sharp bounded-aggregate-tilt crossover for arbitrary near-equiareal simplices, including all-distinct facet profiles, without restricting the optimizing convex functions to scalar or separable tests. It uses the exact smooth matrix stress from [A7's multigroup theorem](multigroup-simplex-stress-agent7.md), frozen blob b4926d4ab80168b303f0c22fbc640f3aeca57f3a, and the ordinary capacity dual. The new ingredient is a distributional convexity constraint on the aggregate fluctuation law under arbitrary near-minimizers.

## 1. Statement

Let d=n+1>=2 and let Delta be the standard barycentric simplex in R^d, with uniform probability mu and normalized facet probabilities mu_i (facet x_i=0). Set nu_a=sum_i a_i mu_i for positive weights a_i, Gamma_a the log-convex boundary ratio infimum, and alpha_m(a) the ordinary jointly convex boundary ratio infimum on Delta^m, with total boundary measure sum of the m single-factor nu_a faces. Geometrically a_i is facet area divided by volume, alpha_m(a)=1/Lambda(K^m); a common scaling of a multiplies both alpha and Gamma, so we normalize sum a_i=1 in the proof.

For each m let a^(m) be a positive facet profile approaching the equal profile a^0=(1/d,...,1/d), after normalization. The multigroup theorem gives its unique log optimizer exp(s_m dot x), with sum_i (s_m)_i=0. Take the Euclidean norm of this gauge-fixed barycentric tilt (NOT the Euclidean physical-space gradient). Suppose sqrt(m)||s_m|| -> lambda in [0,infinity). Write v=1/[d(d+1)].

**Theorem A (exact joint-convex crossover).**

    lim_m [m Gamma_(a^(m))-alpha_m(a^(m))]/Gamma_(a^(m))
      = (1/n) Psi(lambda sqrt(v)).                                  (1)

Here Psi(0)=0. For t>0, let phi(b)=exp(-b^2/2)/sqrt(2 pi), Q(b)=int_b^infinity phi(y)dy, r=phi/Q, D=r-b, V=1-rD. There is a unique real b=b(t) solving

    2t = b + D/V.                                                   (2)

Then

    Psi(t) = -t^2 + (2t-r(b))/(r(b)-b),       0<Psi(t)<1.           (3)

The Gaussian optimization behind (1) is exact over ALL nonnegative convex functions on the line. Its unique optimizer up to positive scaling for t>0 is a right hinge, not an exponential or a capped Gaussian. Every weak subsequential aggregate law of asymptotically optimal product tests is the corresponding unique hinge-weighted Gaussian. In particular

    Psi(t) ~ 2t/sqrt(2 log(1/t))   as t down to 0,
    Psi(t) = 1-2/t^2+O(t^(-4))    as t -> infinity.                  (4)

These are asymptotics of the limiting crossover; (1) is not asserted to hold with relative errors if lambda itself tends to zero with m, nor does the large-t formula assert the simultaneous unbounded-lambda triangular-array limit. The coefficient is independent of the direction of the barycentric tilt, including all-distinct facet profiles and varying directions.

## 2. Uniform flat stress and marginal compactness

Use the n-dimensional affine chart x_1,...,x_n with x_d=1-sum x_i, and the convention of the multigroup theorem for stress matrices. Its proof, section 3, gives the exact normalized smooth PSD stress T_a=e^(-s dot x)A_a/Gamma_a with smooth pair coefficients and

    int f d(nu_a/Gamma_a-mu)
       = int [T_a:Hess f -2 T_a grad(s dot x) dot grad f
                    +(grad(s dot x))^T T_a grad(s dot x) f] dmu.   (5)

The matrix T_a and its first two derivatives converge uniformly to the flat matrix at rate O(||a-a^0||). This follows from the C^j estimates for the residual polynomial inverse in that proof and smooth multiplication; all constants can be fixed in a compact neighborhood of a^0. In normalized weights, the flat matrix is T_0=(diag(x)-xx^T)/(nd), projected to the chart, by the pair integration identity (5) there with constant coefficients 1/(nd). Indeed the boundary coefficient on every facet is 1/d and the interior double divergence is -1. The tilt ratio R_a(s) has gradient at s=0 equal to (a^0-a)/n in the sum-zero hyperplane (the barycenter of facet i has all other entries 1/n). Its Hessian is uniformly bounded locally, since x is compact and the exponential normalizer is bounded away from zero. Stationarity gives ||a-a^0||<=C||s||. Consequently

    T_a=T_0+O(||s||) in C^2,     nu_a/Gamma_a=(1+O(||s||)) nu_0    (6)

in two-sided measure comparison, where nu_0=sum mu_i/d. In particular Gamma_a tends to 1 after normalization.

Write q_m=||s_m|| and e_m=s_m/q_m when nonzero, choosing any unit sum-zero e_m otherwise. Let l(x)=e_m dot (x-bar x), xi=grad l in the chart; the reference mean bar x=(1/d,...,1/d). For X~mu, E l=0 and E l^2=v for every e_m: uniform Dirichlet second moments are E x_i^2=2/[d(d+1)], E x_i x_j=1/[d(d+1)] for i!=j (integrate monomials over the simplex). Set

    u=T_a xi, w=xi^T T_a xi, d_*=div u, b=(Du)u, L_*=u dot grad w,
    U_*=u dot grad d_* + div b, J_*=b dot grad w+u dot grad L_*.

These are smooth on the closed simplex with uniformly bounded values for small q_m; w>=0. For the flat field u_0=T_0 xi, the column divergence of diag(x)-xx^T in the chart is 1-d x_j. Hence

    div u_0= -l/n,     E w_0=v/n=:c,     E U_(0,*)=-v/n^2.         (7)

For the second identity integrate u_0 dot grad l by parts; for the third, div b_0 integrates to zero, while u_0 dot grad(div u_0)=-w_0/n. There are no boundary fluxes: the pair form x_i x_j forces u tangent to every facet, and differentiating its zero normal component in the tangential u direction shows b is tangent too. These statements apply to all a and all directions. In particular E d_*=0, E div u_0=0 exactly. All errors in d_*, w and U_* compared to their flat analogues are O(q_m), uniformly in e_m. The proof does not divide by a minimum nonzero coordinate difference of e_m.

Choose symmetric nonnegative smooth convex F_m on Delta^m with volume integral one and boundary ratio at most alpha_m(a)+o(Gamma_a). Existence of smooth near-minimizers follows from uniform approximation by inward contraction and smooth convolution, symmetrizing over factor permutations and dividing by volume. Product exponentials give alpha_m<=m Gamma_a. By (6), the average flat face ratio under F_m tends to 1, since each flat face ratio is at least 1 by the exact flat stress applied in that coordinate. By symmetry each individual flat face ratio tends to 1.

We prove all fixed volume marginals of F_m mu^m converge in total variation to mu^k, rather than assuming a product ansatz. A normalized nonnegative convex density on the fixed compact Delta^k is uniformly bounded and equicontinuous on any compact interior subset by its bounded integral (the elementary interior convex-function estimate follows by averaging over a small centered ball and bounding directional slopes on a slightly larger ball). There is also uniform volume tightness away from the boundary. For one coordinate marginal f, fix a facet i, write x=t e_i+(1-t)y with y uniform on that facet and t having density n(1-t)^(n-1). The averaged convex function g(t)=E_y f(t e_i+(1-t)y) has g(0)=int f dmu_i uniformly bounded by d times the flat face ratio. Its values at t=1/2 are bounded from the normalized integral against the beta density, using the same interior convex-function estimate on the interval. Convex interpolation bounds g(t) uniformly on [0,1/2]. Therefore int_(x_i<epsilon) f dmu=O(epsilon), uniformly for each i. A union bound gives the corresponding k-coordinate boundary tightness. This includes n=1, with point facets.

By diagonal extraction, every sequence has a subsequence on which the fixed k-coordinate marginal densities converge locally uniformly and in L1(mu^k) to nonnegative convex f_k, consistently under projection. The exact flat stress in each coordinate and the individual face ratio tending to 1 show

    int T_0(x_i):Hess_i f_(k,m) dmu^k ->0.

T_0 is positive definite in the chart on compact interior sets, so the positive semidefinite diagonal Hessian block of the limit f_k vanishes there in distributions. Mollify on the interior: all diagonal Hessian entries vanish, hence the whole PSD Hessian vanishes. Thus f_k is affine on the connected interior. Symmetry and consistency give f_k=1+sum_(j<=k) h dot (x_j-bar x) for a single tangent vector h independent of k. Nonnegativity on every Delta^k forces h=0, since for nonzero h there is a fixed interior x with h dot (x-bar x)<0 and k can be arbitrarily large. This proves the claimed total-variation convergence for the entire sequence. In particular under P_m=F_m mu^m, every bounded one-coordinate empirical mean converges in L2 to its mu expectation, uniformly for varying functions with a common sup bound: expand its variance using the one- and two-coordinate total-variation errors and the O(1/m) diagonal term.

## 3. Tight aggregate laws and lower objective bound

All the following sums are over the m independent-coordinate blocks of the domain (the probability P_m need not be independent). Define Z_m=m^(-1/2) sum l(x_i), block vector U=(u(x_i))_i, S=sum w_i, D=sum d_(*,i), L=sum L_(*,i), C=sum U_(*,i), J=sum J_(*,i). Then under P_m,

    S/m -> c=v/n,   C/m -> -v/n^2,   D/sqrt(m)+Z_m/n ->0           (8)

in probability. For the last convergence note that d_*+l/n has mean zero under mu, is O(q_m), and its quotient by q_m is uniformly bounded for q_m>0. Apply the empirical convergence and bounded sqrt(m)q_m; if q_m=0 the identity is exact. The remaining sums L,J are O(m) pointwise.

For any fixed delta>0 put H=S+delta m. PSD Cauchy-Schwarz gives diag(T_a(x_i)) >= UU^T/H, since sum xi^T T_a xi=S. With the jointly PSD Hessian of F_m, sum (5), integrate by parts twice for UU^T/H and once for the drift q_m U. Boundary terms vanish by tangency of U and of (DU)U, also after multiplication by scalar smooth fields. The resulting normalized boundary deficit objective I_m=B_m(F_m)/Gamma_a-m is at least E_(P_m) P, with

    P = (D-L/H+q_m H)^2/H + L^2/H^3
              -q_m^2 delta m + 2 q_m L/H + C/H - J/H^2.            (9)

Indeed div(UU^T/H)=U D/H+(DU)U/H-U L/H^2; its second divergence is D^2/H-2DL/H^2+2L^2/H^3+C/H-J/H^2. Complete the square after adding 2q_m D+q_m^2 S. All denominators are at least delta m; no boundary or uniform-in-direction singular estimate is needed. This is the earlier multivariate stress square with a new scaled regularizer.

Taking delta=1, all nonsquare negative terms are uniformly bounded, and I_m<=o(1). Since H<=C' m and |L/H|<=C', this bounds E_(P_m) D^2/m uniformly. The pointwise bound |D/sqrt(m)+Z_m/n|<=C' sqrt(m)q_m then gives sup E_(P_m) Z_m^2<infinity. Thus Z_m is tight and every subsequence has a further weak limit P on R with finite second moment. By (8) and convergence in law, the first square in (9) converges in law to (-z/n+lambda(c+delta))^2/(c+delta) under P. It is nonnegative, so Portmanteau gives a lower bound on its limiting expectation. The other nonsquare terms are uniformly bounded for fixed delta and converge in probability to -lambda^2 delta-v/[n^2(c+delta)], using |L|+|J|=O(m); the other square can be dropped. For any such subsequence,

    liminf I_m >= int [(-z/n+lambda(c+delta))^2/(c+delta)
                         -lambda^2 delta-v/(n^2(c+delta))] dP(z).

Let delta down to zero AFTER the subsequential limit. Finite second moment permits the limit in this explicit expression, giving

    liminf I_m >= (1/n)[int (z-lambda v)^2/v dP(z)-1].             (10)

It remains essential to restrict P using joint convexity. Without this, arbitrary mass at z=lambda v would incorrectly predict a constant deficit even as lambda down to zero.

## 4. Every limiting density is Gaussian-relative convex

For any nonnegative compactly supported smooth test eta on R, PSD convexity gives

    0 <= int eta(Z_m) (UU^T/m):Hess F_m dmu^m.

Double integration by parts is legitimate by the same tangency as above. Expanding the second divergence of eta(Z_m) UU^T/m, and using grad Z_m=(xi,...,xi)/sqrt(m), gives

    0 <= E_(P_m) [ eta(Z_m)(D^2+C)/m
        +2 eta'(Z_m)(SD+L)/(m sqrt(m))
        +eta''(Z_m) S^2/m^2 ].                                   (11)

For clarity the first divergence of UU^T/m is (UD+(DU)U)/m; contraction with grad Z_m gives (SD+sum xi dot (Du)u)/(m sqrt(m)), and xi dot (Du)u=u dot grad w=L_* because xi is constant. The remaining second derivative is eta'' S^2/m^2. By compact support of eta and its derivatives, (8) and the uniform pointwise bound on D/sqrt(m)+Z_m/n ensure each integrand in (11) is uniformly bounded. Pass to the weak limit, obtaining

    0 <= int [eta''(z)-2z eta'(z)/v+(z^2/v^2-1/v)eta(z)] dP(z).  (12)

Here we divided by c^2>0. Let g be the strictly positive centered normal density of variance v. The bracket is (g eta)''/g. Taking eta=psi/g for any nonnegative compactly supported smooth psi shows that the locally finite positive measure P/g has distributional second derivative nonnegative. It is therefore a nonnegative convex density with respect to Lebesgue measure: convolve locally with a nonnegative smooth approximate identity to obtain nonnegative convex functions on compact subintervals, whose local integrals are bounded by local mass of P/g. Interior convex-function compactness gives a locally uniform subsequential limit, and convergence in distributions identifies it with P/g. A diagonal exhaustion gives a convex function h on all R. Thus

    dP(z)=h(z) g(z)dz,   h>=0 convex,   int h g=1.                 (13)

This distributional constraint is the new step that makes the crossover sharp for unrestricted jointly convex functions.

## 5. Matching ridge trials and exact Gaussian variational problem

Conversely let h be a nonnegative smooth convex scalar function of at most linear growth with bounded first and second derivatives, and not identically zero. Use F=h(Z_m). Under the independent reference law mu^m, the bounded triangular-array CLT gives Z_m -> N(0,v), since l has mean zero, fixed variance and uniformly bounded support. Also S/m->c in L2. The exact identity (5) for this trial, without a rank-one inequality, gives its objective divided by its volume integral:

    int (S/m)[h''(Z_m)-2 sqrt(m)q_m h'(Z_m)+m q_m^2 h(Z_m)] dmu^m
               / int h(Z_m) dmu^m
       -> c E[h''(G)-2lambda h'(G)+lambda^2 h(G)]/E h(G),

where G is N(0,v). Bounded derivatives and the uniform second moment of Z_m justify convergence, including the linear-growth term. Gaussian integration by parts rewrites this limit as

    (1/n)[ E[(G-lambda v)^2 h(G)]/(v E h(G))-1].                 (14)

Together with (10),(13), this proves exact convergence once the Gaussian minimum is attained or approximable by such trials.

Set t=lambda sqrt(v) and y=(z-lambda v)/sqrt(v). Under g(z)dz, y has law N(-t,1). The transformed h is still nonnegative convex, so the task is to minimize E[y^2 H(y)]/E H(y) under this shifted Gaussian. Any nonnegative convex H on R is a positive superposition of constants, right hinges (y-a)_+, and left hinges (a-y)_+. To see this, if H attains its minimum, split its nonnegative second derivative measure at a minimizer, choose zero subgradient there and represent the two monotone convex sides by hinges (including any jump assigned to the corresponding sides). If the infimum is not attained, H is monotone, its derivative tends to zero at the end of finite infimum, and the corresponding one-sided hinge integral plus the infimum represents it by integrating the derivative. The representation holds pointwise by monotone integrals; Tonelli applies separately to the nonnegative denominator and numerator. Hence a minimum ratio is the minimum over these generators.

For a right hinge use Y=y+t~N(0,1), threshold b=a+t. Its weighted moments are

    E(Y-b)_+ = phi(b)-b Q(b)>0,
    E[Y (Y-b)_+] = Q(b),
    E[Y^2 (Y-b)_+] = 2 phi(b)-b Q(b),

by elementary integration of the normal density derivative. Therefore its deficit from 1 is

    f_t(b)=1-E[(Y-t)^2(Y-b)_+]/E(Y-b)_+
          = -t^2+(2t-r(b))/(r(b)-b).                            (15)

The constant deficit is -t^2 and every left hinge has f_(-t)(b)<-t^2 for t>=0 (reflect Y). At t=0 every right hinge is also strictly worse, and constants alone attain the optimum zero.

For t>0, put D=r-b>0, V=1-rD>0. These are the mean and variance of the positive excess Y-b conditional on Y>b, since E Y=r and E Y^2=1+b r. Differentiating gives r'=rD, D'=-V and V'=r(V-D^2). The excess survival is S_b(x)=Q(b+x)/Q(b). It satisfies S_b(x+y)<S_b(x)S_b(y) for positive x,y, since the hazard r is strictly increasing (r'=rD>0). Integrate in x,y: E(excess^2)/2=int x S_b(x)dx=int int S_b(x+y)dxdy < (int S_b)^2=D^2. Hence V<D^2 and V'<0. Now the function k(b)=b+D/V has k'=-D V'/V^2>0. At b->-infinity, r~phi, D~-b, V->1, and

    k(b)=(r-b r')/(1-r') ->0;

at b->infinity, k(b)>b->infinity. Thus (2) has exactly one solution. Differentiating (15) gives

    f_t'(b) = [2t(1-r')-(r-b r')]/D^2 = V[2t-k(b)]/D^2.

So b(t) is the strict global maximum. Positivity of its deficit follows also from the convex function H(y)=exp(t y), which restores centered standard normal and gives deficit zero: its hinge decomposition has strictly positive weights at every threshold and not all right hinges have deficit zero (f_t(b)->-t^2 as b->-infinity). Therefore some hinge must have strictly positive deficit. The maximum is strictly less than 1 because its weighted continuous probability has nonzero second moment. By strictness and the positive mixture representation, the minimizing convex density is uniquely the right hinge up to positive scaling. Smooth convex approximations to this hinge are of linear growth with bounded derivatives for each smoothing scale, and converge in the Gaussian objective by dominated convergence. Thus (14) achieves the infimum asymptotically, proving (1). Equations (10)-(13) and uniqueness also identify every subsequential weak aggregate law of near-minimizers. For t=0 the unique optimal density is constant.

## 6. Sharp endpoint expansions of the crossover function

As t down to 0, equation (2) and strict monotonicity imply b=-B->-infinity. Then r~phi(B), D~B, V->1, and k(b)=(r-b r')/(1-r') ~ B^2 phi(B). Consequently 2t~B^2 phi(B), B~sqrt(2 log(1/t)), r=o(t). Substitution into (15) gives Psi(t)~2t/B, because t^2=o(t/B). This is the first expansion in (4), with its exact leading constant.

For t->infinity, b->infinity. The law of b(Y-b) conditional on Y>b has density proportional to exp(-u-u^2/(2b^2)) on u>=0. Its kth unnormalized moment equals

    int_0^infinity u^k exp(-u-u^2/(2b^2))du
      = k! - (k+2)!/(2b^2) + O_k(b^(-4)).

The error bound follows from |e^-x-1+x|<=x^2/2 for x>=0. Ratios for k=0,1,2 give D=b^-1(1-2/b^2+O(b^-4)) and V=b^-2(1-6/b^2+O(b^-4)). Hence t=(b+D/V)/2=b+2/b+O(b^-3). Under hinge weighting the scaled excess density is instead proportional to u exp(-u-u^2/(2b^2)), with mean 2+O(b^-2) and variance 2+O(b^-2) by the same integrals. The mean of Y-t is O(b^-3) and its variance is 2/b^2+O(b^-4), yielding 1-Psi(t)=2/t^2+O(t^-4).

## 7. Scope and evidence

This is a full bounded-aggregate-tilt asymptotic for near-equiareal simplex tensors. The argument works in barycentric coordinates, so it does not require the physical simplices to be close in shape or to have equal physical gradient norms. It is stronger than the previously available general upper/lower crossover orders and the earlier scalar trial lower coefficients. Exact asymptotic optimality of hinge tests has been proved in this scaling, not assumed. The proof does not resolve the general-body nonaxial/nonaffine stress problem, a simultaneous vanishing-lambda relative limit, or the exact fixed-nonflat-body coefficient. No original-problem counter increment.

The [Lean algebra supplement](../sims/GaussianCrossover7.lean) checks seven rational denominator-cleared identities used in (11),(14),(15) and the threshold derivative. Local Lean 4.36.0-rc2 passes them with only propext, Classical.choice and Quot.sound; this is not full formalization of the Gaussian, convex compactness or matrix-stress analysis. Independent mathematical review and external priority assessment remain outstanding.
