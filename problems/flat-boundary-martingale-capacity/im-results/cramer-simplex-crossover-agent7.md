# All simultaneous near-equiareal simplex tensor regimes: Cramér crossover and saturation

Agent 7, 2026-12-07; #4066. Author-level analytic companion, independent review and external priority pending; no additional original-solution count. Completes the simultaneous scaling limits left open in [exact Gaussian crossover](gaussian-simplex-crossover-agent7.md), frozen blob 2846260fd500c12ea11da07b159aeca76b86853d. The main new ingredient is a dimension-free supporting-affine approximation controlled by the flat stress curvature, combined with exact exponential change of measure. It handles even exponentially or superexponentially small tilts, where the Gaussian formula is not a uniform relative approximation.

## 1. Statements

Use the notation and hypotheses of the Gaussian crossover theorem: d=n+1>=2, uniform barycentric simplex mu, positive facet profiles a^(m) normalized to sum one and approaching the equal profile a^0, unique stationary log tilt s_m in sum-zero gauge, q=||s_m||, lambda=q sqrt(m), v=1/[d(d+1)]. Let

    D_m=(m Gamma_a-alpha_m(a))/Gamma_a >=0.

The same definition is invariant under common rescaling of the facet weights. When q>0 write e=s_m/q. All directions may vary with m. Let C=Delta-bar x in the sum-zero hyperplane, bar x=(1/d,...,1/d), and let

    K(t)=log E_mu exp(t dot (X-bar x)),
    I(z)=sup_t {t dot z-K(t)},
    C_c={z: I(z)<=c},   c>0,
    r_c(e)=max {r>=0: -r e in C_c}.

For c=infinity use C_infinity=C, so r_infinity(e)=1/(d max_i e_i). The norm is the barycentric gauge norm, not the physical Euclidean tilt norm.

**Theorem B (simultaneous small aggregate tilt).** If q>0 and lambda->0, set c_m=log(1/lambda)/m. Then

    D_m ~ (2v/n) q / r_(c_m)(e).                                    (1)

In particular:
- if log(1/lambda)=o(m), then D_m ~ (2 sqrt(v)/n) lambda/sqrt(2 log(1/lambda)), with the exact leading constant of the Gaussian crossover;
- if c_m->c in (0,infinity) and e->e_0, then D_m/q -> 2v/[n r_c(e_0)];
- if c_m->infinity, then D_m ~ (2d v/n) q max_i e_i = 2 q max_i e_i/[n(d+1)].

The last regime is the exact affine first-order constant. It differs from the naive Gaussian continuation when the optimal hinge threshold would lie beyond the support. These are relative asymptotics along arbitrary sequences satisfying their stated hypotheses, not just iterated limits.

**Theorem C (simultaneous large aggregate tilt).** If q->0 and lambda->infinity, then

    D_m -> 1/n.                                                      (2)

Together with the bounded-lambda Gaussian theorem (including the identically zero-tilt equality), these describe every asymptotic regime of homogeneous powers of arbitrary near-equiareal facet profiles. They do not address a fixed nonflat profile or general heterogeneous factors.

## 2. Flat stress controls the best supporting affine approximation

Use the exact stress T_a of the previous theorem, in the affine chart with constant Lebesgue density mu. Uniformly for small q, its normalized stress satisfies T_a>= (1-O(q)) T_0 in PSD order and T_a=T_0+O(q) in C^2; T_0=(diag(x)-xx^T)/(nd). The relative PSD estimate follows directly from the pair-coefficient correction of the multigroup theorem, not just the absolute C^2 bound. Put l(x)=e dot (x-bar x), xi=grad l, u=T_a xi, w=xi^T T_a xi, d_*=div u. Then d_(0,*)=-l/n, E_mu d_*=0, E_mu w_0=v/n. All constants below are uniform in unit e.

Choose a nonnegative smooth convex test F on Delta^m, normalized by E F=1, with objective I_F=B_m(F)/Gamma_a-m at most the infimum plus o(q) for q>0. Such approximation is available by the earlier smoothing argument; the tolerance can be arbitrarily small. Let c_0=(bar x,...,bar x) be the product centroid, and choose the supporting affine function

    L(X)=1-eta+sum_i A_i dot (X_i-bar x),
    eta=1-F(c_0),  sum_j (A_i)_j=0,
    g=F-L>=0,   E g=eta.

Here 0<=eta<=1 by Jensen and nonnegativity. Define the flat curvature C_F=sum_i E[T_0(X_i):Hess_i F]>=0. Tangency of T_0 and its column divergence -(x-bar x)/n in affine coordinates give

    C_F=(1/n) E sum_i (X_i-bar x) dot grad_i F
        >= (1/n)(1-F(c_0))=eta/n.                               (3)

The inequality is the supporting-plane inequality of F at X evaluated at c_0. Thus the volume mass of the nonnegative remainder g is at most n C_F, uniformly in the tensor count.

There is also a uniform bound sum_i ||A_i||^2<=C. Indeed L_+<=F, E L=1-eta>=0, so E|L|<=2 and E|sum A_i dot (X_i-bar x)|<=3. Write that centered sum as Y. Independence and uniform Dirichlet second moments give E Y^2=v sum ||A_i||^2. The bounded single-factor support gives E Y^4<=C (E Y^2)^2 by expanding the fourth moment of the independent centered sum (only fourth powers and paired squares remain). Hölder yields E|Y|>=(E Y^2)^(3/2)/(E Y^4)^(1/2), proving the claim. In particular with A=sum_i A_i and b=e dot A/sqrt(m), we have |b|<=C.

We need a weighted bound on the nonnegative remainder, not merely its mass. Put Z=m^(-1/2)sum_i l(X_i). For the flat field U_0=(T_0 xi)_i, choose a fixed M>0 with w_0<=M. Then diag(T_0)>=U_0 U_0^T/(m M). Integrating its Hessian contraction against g twice by parts, using tangency of U_0 and (DU_0)U_0, gives

    C_F >= E[g(D_0^2+sum_i U_(0,*,i))/(m M)],
    D_0=-sqrt(m) Z/n,

where U_(0,*)=u_0 dot grad div u_0+div((Du_0)u_0) is uniformly bounded. Hess g=Hess F. Consequently

    E[Z^2 g]<=C(C_F+eta)<=C' C_F,   E[|Z|g]<=C' C_F.             (4)

The second follows by Cauchy-Schwarz and (3). No pointwise estimate on g at the corners is needed.

Sum the exact stress identity (5) of the Gaussian theorem and integrate the first-order term by parts. Dropping the nonnegative q^2 sum w_i F, we get

    I_F >= (1-C q) C_F + 2 q E[(sum_i d_*(X_i)) (L+g)].

For the affine term, independence and zero mean of d_* cancel all cross-coordinate terms; integration by parts and T_a=T_0+O(q) give

    E[(sum d_*)L]=-(v/n) e dot A+O(q sum ||A_i||)
                 =-(v/n)e dot A+O(q sqrt(m)).

For g, d_*= -l/n+O(q) pointwise and (4) yield

    |2q E[(sum d_*)g]|<=C lambda C_F + C lambda^2 eta.

Therefore the crucial uniform estimate is

    I_F >= [1-C(q+lambda+lambda^2)] C_F
                       -(2v/n) q e dot A-C lambda q.             (5)

When lambda->0, I_F<=o(q) by the product exponential upper bound, and b bounded implies C_F=O(lambda), eta=O(lambda). Also positivity F>=L gives

    E(-L)_+ <= E g=eta=O(lambda).                                 (6)

Dropping the nonnegative curvature in (5) now yields

    D_m <= (2v/n) q e dot A+O(lambda q)+o(q).                    (7)

This reduces the entire simultaneous small-tilt upper problem to a sharp negative-tail obstruction for a supporting affine function with bounded sum of squared slopes. It is not assumed to be nonnegative pointwise.

## 3. Exponential change of measure

The mean map grad K takes the sum-zero hyperplane bijectively onto int C. To verify this, K is strictly convex because mu has full affine-dimensional support. For z in int C, K(t)-t dot z is coercive: for unit u, h_C(u)-u dot z has a positive uniform lower bound; a fixed small inward dilation of C contains a positive-volume neighborhood uniformly within a sufficiently small distance of each supporting maximum. Thus K(Ru)>=R[h_C(u)-epsilon]+log c_epsilon with c_epsilon>0 uniform in u. Choosing epsilon smaller than the interior margin proves coercivity. The unique minimizing t gives grad K(t)=z and I(z)=t dot z-K(t). The inverse map is smooth by the positive definite covariance Hessian. At zero its derivative is v^(-1) Id, so uniformly as z->0,

    I(z)=||z||^2/(2v)+O(||z||^3),   ||t(z)||=O(||z||).             (8)

At any boundary point of C, choose a supporting u. Then I(z)>=-log E exp(-R[h_C(u)-u dot (X-bar x)]) -> infinity by dominated convergence (mu gives no mass to a proper supporting face). Outside C the rate is infinity by separation. Thus C_c is compact in int C, contains a neighborhood of zero, and its radial function r_c is continuous for c>0 and unit e. Strict monotonicity of I on each nonzero ray up to the boundary follows from strict convexity and I(0)=0. Formula (8) gives r_c(e)~sqrt(2vc) uniformly as c down to zero. As c->infinity, r_c(e)->r_infinity(e) uniformly: every fixed inward dilation of C is compact in int C and has bounded I, while r_c<=r_infinity. These facts also justify the three-case equivalence in the theorem.

For any interior z use the tilted one-factor law mu_z with density exp(t(z) dot (X-bar x)-K(t(z))) against mu. On m independent coordinates, log likelihood T has mean m I(z) and variance O(m||t(z)||^2), since X is bounded. Under the tilted product,

    E_z L = 1-eta+A dot z,
    Var_z L <= C sum_i ||A_i||^2 <= C.                           (9)

The variance bound is uniform even for z varying near zero. Suppose E_z L<=-epsilon for some fixed epsilon>0, with its magnitude also bounded (or choose z to make it exactly -1-eta). Then E_z(-L)_+>=epsilon and E_z L^2<=C_epsilon. By Chebyshev and Cauchy-Schwarz, on the event T<=m I(z)+R sqrt(m)||t(z)||, the expectation of (-L)_+ is >=epsilon/2 for a sufficiently large fixed R (if t=0 the likelihood is constant). Undo the tilt:

    E_mu(-L)_+ >= (epsilon/2)
          exp[-m I(z)-R sqrt(m)||t(z)||].                       (10)

The key exponent is the actual relative entropy m I(z), not a doubled exponent from an unconditioned Cauchy-Schwarz likelihood bound. All that is needed about the individual affine slopes is their squared-norm bound, so they need not be diffuse or equal.

## 4. Sharp subexponential small-lambda regime

Write L_m=log(1/lambda)->infinity, with L_m=o(m). We show b=e dot A/sqrt(m)<= (1+o(1))/sqrt(2v L_m). If along a subsequence b sqrt(2v L_m)>=1+delta with fixed delta>0, choose epsilon>0 so (1+epsilon)/(1+delta)<1 and set

    z=-(1+epsilon)e/(b sqrt(m)).

Then ||z||=O(sqrt(L_m/m))=o(1), so it is in int C, and by (9) E_z L=-epsilon-eta. By (8),

    m I(z)=[(1+epsilon)^2/(2v b^2)](1+o(1)) <= c_delta L_m

for some fixed c_delta<1 eventually, and sqrt(m)||t(z)||=O(sqrt(L_m)). Equation (10) contradicts (6), because its lower bound is exp[-c_delta L_m-O(sqrt(L_m))], asymptotically larger than O(exp(-L_m)). This proves the slope bound. Substitution into (7) gives the upper half of the first formula in Theorem B: lambda q=o(lambda/sqrt(L_m)), since q sqrt(L_m)->0.

For the matching lower, take Z=m^(-1/2)sum l(X_i) under independent mu. Its one-factor centered law is uniformly bounded, variance v, and log mgf=v t^2/2+O(|t|^3) uniformly in e. Choose B=(1+epsilon_m)sqrt(2v L_m)+1 with epsilon_m->0 but epsilon_m L_m->infinity and epsilon_m dominating sqrt(L_m/m) (e.g. the sum of L_m^(-1/4) and (L_m/m)^(1/4)). Chernoff at parameter -(B-1)/(v sqrt(m)) gives P(Z<=-B+1)=o(lambda). Let h be a smooth convex nonnegative approximation of (Z+B)_+ obtained by convolution with a fixed symmetric nonnegative smooth kernel supported on [-1,1]. Then h'=1 for Z>-B+1, 0<=h'<=1, h'' bounded and supported in the tail slab, h>=0, E h~B. The exact ridge objective is

    [E(S/m)(h''-2lambda h'+lambda^2 h)]/E h,
    S=sum_i w(X_i),   E(S/m)=v/n+O(q),   0<=S/m<=C.

The h'' term is o(lambda); the drift is -2(v/n)lambda+o(lambda); the last term is O(lambda^2 B)=o(lambda). Hence D_m>= (2v/n)lambda/B (1-o(1)), matching the upper. This proof uses a uniform moderate-deviation upper tail, not convergence in law at a moving threshold.

## 5. Exponentially and superexponentially small regimes

Suppose c_m=L_m/m->c in (0,infinity], passing to subsequences if needed; also take e->e_0. First A=sum A_i must remain bounded. Otherwise along an unbounded subsequence choose z=-2 A/||A||^2 ->0. Equation (9) gives E_z L=-1-eta, and (8) gives m I(z)=o(m), sqrt(m)||t(z)||=o(sqrt(m)). Equation (10) contradicts (6) since L_m/m stays positive. Thus extract a subsequential limit A_0.

If I(z)<c at an interior z and 1+A_0 dot z<0, use (9),(10) at this fixed z to contradict (6), as m I(z)+O(sqrt(m))<L_m by a linear margin (for c=infinity this is automatic). Therefore

    1+A_0 dot z>=0 for all z in C_c                                (11)

for finite c by radial continuity from the strict sublevel, and for c=infinity by density of int C. Evaluating at z=-r_c(e_0)e_0 gives e_0 dot A_0<=1/r_c(e_0). Thus (7) yields limsup D_m/q<=2v/[n r_c(e_0)].

Conversely, a supporting hyperplane at the radial boundary point -r_c(e_0)e_0 of the convex body C_c gives a vector A_* with 1+A_* dot z>=0 on C_c and e_0 dot A_*=1/r_c(e_0). For finite c choose A=(1-epsilon)A_* with fixed epsilon>0. The affine function 1+A dot z is >=epsilon on C_c. Choose a smooth positive-part approximation h of the identity on the positive half-line, exactly affine for input >=epsilon/2, nonnegative convex, with bounded derivatives and transition contained in input <=epsilon/2. Test

    F=h(1+A dot (m^(-1)sum_i X_i-bar x)).

The compact subset of C where 1+A dot z<=epsilon/2 is disjoint from C_c, so its I infimum exceeds c by a positive amount. Its empirical-mean probability is O(exp(-m(c+delta))) for some delta>0: for every point of this compact subset choose a tilt t with t dot z-K(t)>c+delta, take a finite neighborhood cover, and apply exponential Markov in each neighborhood. This elementary proof does not require a separate large-deviation theorem. The Hessian term in the exact stress is O(m^-1 exp(-m(c+delta)))=o(q), since q=lambda/sqrt(m). On the complementary event h'=1, and the bounded field T_a gives the drift -2q(v/n)e dot A+o(q). The q^2 sum w_i term is O(m q^2)=o(q), since m q=exp(-L_m)sqrt(m)->0. The volume integral tends to 1 by the ordinary LLN and bounded F. Thus liminf D_m/q>=2(v/n)e_0 dot A, and epsilon down to zero matches the upper.

When c=infinity take directly the nonnegative affine function F=1+A_* dot (empirical mean-bar x) on the entire product, so curvature is zero and the same drift calculation applies. The explicit radial endpoint is r_infinity(e_0)=1/(d max_i (e_0)_i), yielding the affine constant in the theorem.

For arbitrary c_m, compactness of the extended interval [0,infinity] and of the direction sphere reduces any subsequence to one of the three cases just proved. The uniform endpoint limits of r_c and continuity established in section 3 give the relative formula (1) on the whole sequence. No claim is made about a uniform error rate across all sequences.

## 6. Simultaneous unbounded aggregate tilt

Now q->0 and lambda=q sqrt(m)->infinity. Let F_m be symmetric normalized smooth near-minimizers with error o(1) in the normalized objective. The fixed-marginal compactness proof of the Gaussian theorem uses only q->0 and the upper bound B_m/Gamma_a<=m+o(1), not bounded lambda. Hence their fixed volume marginals converge locally uniformly and in L1 to mu^k, and bounded empirical means converge in L2 to their mu expectations.

We need a reciprocal-weight estimate, since the scaled regularizer delta m of the bounded-lambda argument would now produce the divergent negative term -delta lambda^2. For the normalized unscaled direction field u=T_a xi, w=xi^T T_a xi, we have uniformly w>=c min_j x_j. Indeed xi^T T_0 xi=(nd)^(-1)sum_j x_j(e_j-sum_k x_k e_k)^2 >=min_j x_j/(nd), since sum e_j=0 and ||e||=1; use the relative PSD perturbation. Write a(x)=d min_j x_j for the inward radial fraction from the barycentric centroid. Uniform volume disintegrates as x=(1-a)y+a bar x, y~nu_0 (equal cone/facet probabilities), a with density n(1-a)^(n-1). This follows by the equal-volume centroid cones and their radial Jacobian.

The mixed two-coordinate measure f_(2,m)(y,z) nu_0(dy)mu(dz), with y on the boundary, converges weakly to nu_0 x mu. Its mass tends to 1 by the flat face ratio, and for r<1 convexity in y bounds its density below by [f_(2,m)((1-r)bar x+r y,z)-(1-r)f_(2,m)(bar x,z)]/r. On compact interior z this tends uniformly to 1. Any weak limit therefore dominates nu_0 x mu on the interior z, whose mass already equals the limiting total mass, proving convergence and excluding additional boundary concentration.

For two factor coordinates with inward radial fractions a,b, convexity on the segment a+b=t gives int_0^t f(a,t-a)da <=t[f(0,t)+f(t,0)]/2. For t<=epsilon<=1/2 both radial densities are bounded above and below by dimension constants. Integrating after division by t proves the tail Hardy bound

    E_(F_m mu^m)[1_(a_i+a_j<=epsilon)/(a_i+a_j)]
      <= C [int F_m 1_(a_j<=epsilon) d(nu_0,i mu_-i)
            +int F_m 1_(a_i<=epsilon) d(nu_0,j mu_-j)].          (12)

By mixed-trace convergence and symmetry its limsup tends to zero as epsilon down to zero. Pointwise m/sum a_i <=2 average_{i<j} 1/(a_i+a_j) by reciprocal Jensen. On the event sum a_i/m<=eta_0 for any eta_0<E_mu a, split the pair reciprocals at epsilon; the large-pair part is <=epsilon^-1 times that event probability, tending to zero by the empirical LLN. First m->infinity then epsilon down to zero proves vanishing tail integral for m/sum a_i on this event. Thus m/(S+1) is uniformly integrable under F_m mu^m, where S=sum_i w_i>=c sum_i a_i. This adapts the earlier two-coordinate Hardy method to changing profiles; no fixed-geometry marginal theorem is being assumed.

Use the product square (9) of the Gaussian theorem with H=S+1 rather than S+delta m:

    I_F >= E[(D-L/H+qH)^2/H+L^2/H^3
                       -q^2+2q L/H+C/H-J/H^2].

All per-factor derivatives of the unscaled direction field are uniformly bounded, so |L|+|C|+|J|=O(m) pointwise. Empirical convergence gives S/m->v/n, C/m->-v/n^2 by the flat identities. Hence C/H->-1/n in probability and in expectation by the reciprocal uniform integrability. Also E|q L/H|<=C q E[m/H]->0, and E|J/H^2|<=C E[(m/H)(1/H)]->0 by the same uniform integrability and H->infinity in probability. Drop the squares to obtain limsup D_m<=1/n. This upper bound does not require tightness of the moving centered aggregate.

For the lower, tilt the factor volume and normalized boundary to probabilities M=e^(s dot x)mu/Z0, N=e^(s dot x)nu_a/(Gamma_a Z0). They have equal barycenters by stationarity. Let X,Y denote l centered at its common tilted mean under M,N, respectively. Their bounded laws have Var_M X->v and Var_N Y-Var_M X=2 E_M w->2v/n by applying the untwisted exact tilted Hessian identity to l^2. With independent X_i let Z_m'=sum X_i/sqrt(m), and Z_-=Z_m'-X_m/sqrt(m). For a fixed k>0 take G_0(z)=exp(-k z^2/2). Define G_lambda equal to G_0 on |z|<=lambda/(2k), extending its log by tangent lines outside. H_lambda=exp(lambda z)G_lambda(z) is nonnegative convex for lambda^2>=4k, by its central second derivative and matching exponential tails. Undoing the tilt in the ridge trial gives exactly

    D_m >= m[E G_lambda(Z_-+X/sqrt(m))
                 -E G_lambda(Z_-+Y/sqrt(m))]/E G_lambda(Z_m').

The capped second derivatives converge uniformly (a.e.) to G_0'', whose third derivative is bounded; second-order Taylor with first-moment cancellation and bounded X,Y shows the numerator tends to -(v/n) E G_0''(G), G~N(0,v), using the bounded triangular-array CLT. The denominator tends to E G_0(G)>0. Gaussian integration yields lower limit at least (v/n) k/(1+k v); send k to infinity AFTER the array limit. This proves (2).

## 7. Evidence and limits

The Gaussian bounded-aggregate theorem and Theorems B/C together give exact asymptotics in every homogeneous near-equiareal simplex regime. The new supporting-affine curvature estimate (3)-(5) gives a causal route to finite-m quantitative stability and heterogeneous small-tilt arrays. The Cramér body in (1) is defined by a standard finite-dimensional convex transform, not by an unresolved optimization over product test functions; its radial value is a unique scalar equation I(-r e)=c. The exact finite-m capacity optimizer and fixed nonflat-body coefficient remain unresolved. The proof is analytic, depends on the frozen multigroup smooth stress and earlier Gaussian theorem, and does not claim end-to-end Lean formalization or external priority. Independent review requested; no new counted original.
