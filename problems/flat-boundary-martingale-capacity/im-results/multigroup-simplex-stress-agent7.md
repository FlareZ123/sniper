# Sharp tensor deficit on open multigroup simplex neighborhoods by positive Hessian stresses

Agent 7, 2026-12-07; #4066. Author-level analytic companion, not independently reviewed or counted. Extends the earlier [sharp scalar rate](sharp-scalar-tensor-rate-agent7.md) beyond all two-class profiles to full-dimensional open neighborhoods of each such positive profile. The earlier [multigroup affine tilt](multigroup-affine-tilt-agent7.md) established exact log-convex value locally but not the sharp finite-power rate. The new mechanism is a smooth matrix stress, a degenerate polynomial right inverse, and a block rank-one Hessian comparison. All statements below are for fixed positive weights; no uniformity across degenerating profiles is claimed.

## 1. The theorem

Let d=n+1>=2 and let Delta={x_i>=0, sum x_i=1} be the n-simplex. Let mu be uniform probability on Delta and mu_i uniform probability on facet x_i=0. For a=(a_1,...,a_d)>0 let nu_a=sum a_i mu_i. This includes every geometric simplex by taking a_i=facet area/volume and transforming affinely to barycentric coordinates.

Set

    Gamma_a = inf {int h dnu_a / int h dmu : h>0, log h convex},
    alpha_m(a) = inf {B_m(F)/V_m(F) : F>=0 continuous jointly convex, V_m(F)>0},
    V_m(F)=int F dmu^m,
    B_m(F)=sum_i int F d(mu^(i-1) x nu_a x mu^(m-i)).

For Gamma use finite positive interior mass and finite convex radial boundary trace, as in the dossier. For geometric weights alpha_m=alpha(K^m)=1/Lambda(K^m) by the existing ordinary capacity dual. No geometric premise is needed for the weighted inequality itself.

**Theorem.** For every positive a^0 having at most two distinct entries, there is an open neighborhood U of a^0 in R^d_{>0} with the following properties for each a in U:

1. There is a unique log-convex minimizing h up to multiplication by a positive constant, namely h(x)=exp(s(a) dot x), with sum s_i(a)=0. The stationary tilt s(a) and the minimum Gamma_a are real analytic in a locally. There is a smooth symmetric matrix A on the closed simplex, represented by smooth (not necessarily positive) coefficients b_ij,

       A(x)=sum_(i<j) x_i x_j b_ij(x) (e_i-e_j)(e_i-e_j)^T,

   satisfying the exact identity

       int g e^(s dot x) d(nu_a-Gamma_a mu) = int A:Hess g dmu       (1)

   for every smooth g. Moreover c S_0 <= A <= C S_0 in PSD order for positive constants depending on a, where S_0=diag(x)-xx^T is the standard simplex covariance matrix. Thus this is a genuinely positive matrix stress, even though its pair coefficients need not separately be positive.
2. There is a finite C_a such that for every m>=1,

       0 <= m Gamma_a-alpha_m(a) <= C_a.                            (2)

   If a is constant, equality alpha_m=m Gamma_a holds. If a is nonconstant, the matching strict order holds:

       Gamma_a-alpha_m(a)/m = Theta_a(1/m).                          (3)

   In particular this covers all-distinct facet-area profiles in a neighborhood of each admissible two-class geometric simplex. The previous scalar projection no longer exists in general.

With M=e^(s dot x)mu/Z, N=e^(s dot x)nu_a/(Gamma_a Z), phi=s dot x and Z=int e^phi dmu, the lower coefficient for a nonconstant profile is

       liminf_m [m Gamma_a-alpha_m(a)]
            >= Gamma_a [Var_N(phi)-Var_M(phi)]/[2 Var_M(phi)] > 0.    (4)

For geometric simplices the existing A5 tensor marginal theorem also gives the explicit upper coefficient in §6. The proof of (1)-(4) is independent of that marginal theorem.

We work in the affine chart x_1,...,x_n with x_d=1-sum_(i<=n)x_i whenever gradients/divergences are taken. A full d-by-d tangent matrix is projected to this chart; contractions with affine derivatives are invariant under this convention. D_ij=(e_i-e_j) dot grad is the intrinsic pair-direction derivative. The measure mu is constant times Lebesgue measure in the chart.

## 2. Positive smooth stress at every two-class base

The following identity follows by integrating twice on each pair-coordinate line (fix all other coordinates and set y=x_i, x_j=b-y):

    int x_i x_j b_ij D_ij^2 g dmu
       = int g D_ij^2(x_i x_j b_ij) dmu
          + n int_(facet i) g x_j b_ij dmu_i
          + n int_(facet j) g x_i b_ij dmu_j.                        (5)

Indeed mu has density n! in the chart, while the two facet coordinate measures have density (n-1)!; the endpoint derivative of y(b-y)b_ij is b b_ij or -b b_ij, respectively. All other terms are ordinary one-dimensional integration by parts. The same calculation works in dimension one, with facet point masses. The factor n is important.

Partition the d coordinates into two nonempty classes of sizes p,q, with common weights A_0,B_0 respectively; equal profiles are included. Put t=sum_(first class)x_i and use the exact Dirichlet disintegration

    x=(t U,(1-t)V),     t~Beta(p,q),

where U,V are independent uniform proportions on their respective simplices and independent of t. This follows by the barycentric Jacobian t^(p-1)(1-t)^(q-1). The axial volume density rho(t) is Beta(p,q), and the axial boundary measure is

    nu_t = p A_0 Beta(p-1,q) + q B_0 Beta(p,q-1),

with a zero shape interpreted as an endpoint atom. On (0,1) its density relative to rho is

    r(t)=p(p-1) A_0/(n t)+q(q-1) B_0/[n(1-t)].                     (6)

The ratio R(s)=int exp(st)dnu_t/int exp(st)rho(t)dt tends to infinity at both s ends. For a nonsingleton endpoint class the appropriate 1/t or 1/(1-t) term diverges while the tilted volume concentrates at that endpoint; for a singleton there is a positive endpoint atom and the volume has no endpoint atom, so the ratio of the atom to tilted volume diverges. Thus R has a finite stationary minimum s_0. Write Gamma_0=R(s_0) and D=e^(s_0 t)(nu_t-Gamma_0 rho dt). It has zero mass and first moment. The negative-density set is one interval (possibly touching an endpoint), by convexity of (6); D is nonnegative outside, with strictly positive density near each nonsingleton endpoint or an atom at each singleton endpoint. The case p=q=1 has strictly negative interior density and two positive atoms. Hence

    Q(t)=int (y-t)_+ dD(y) >0 for 0<t<1.

For t before the negative interval use Q(t)=int (t-y)_+dD(y), by cancellation of the two moments, and for t after it use the original right-call formula. Both are positive away from endpoints by the positive end masses. On the negative interval Q is strictly concave, with nonnegative endpoint values, proving strict positivity there too. The scalar hinge decomposition gives int G dD=int Q G'' dt for every C^2 G.

Put w_0=Q/(e^(s_0t)rho(t)). This extends analytically through both endpoints, with

    w_0(t)=A_0 t/n+O(t^2) at 0,
    w_0(t)=B_0(1-t)/n+O((1-t)^2) at 1.                             (7)

For p>=2, Q(0)=Q'(0+)=0, Q'' has leading coefficient p(p-1)A_0/n times the leading coefficient of e^(s_0t)rho/t; integrating twice gives (7). For p=1 the atom A_0 gives Q'(0+)=A_0 and rho(0)=q=n; the same result follows. At 1 use q and the right atom. Analytic extension follows because rho is polynomial with endpoint integer powers, the interior D density is exponential times polynomial, and Q has exactly the required zero order. Consequently w_0/[t(1-t)] is continuous strictly positive on [0,1].

For a class of size p>=2, identity (5) with constant pair coefficient 1/[p(p-1)] in that smaller simplex gives

    int f d(equal mixture of its normalized facets - uniform proportions)
       = int sum_(i<j in class) U_i U_j D_ij^2 f/[p(p-1)] dU.

In the full simplex the first-class boundary mixture at t has unnormalized density relative to rho given by p(p-1)A_0/(n t). Under x=(tU,(1-t)V), the second derivative in U contributes t^2. The analogous statement holds in the second class; for a singleton its endpoint atom has exactly the projected fibre law and no within-class difference. Applying the scalar hinge formula to G(t)=E g(tU,(1-t)V), and these conditional identities to the facet mixtures, gives (1) at a^0, with

    A_base=e^(s_0t) [w_0(t) e e^T
          + A_0/(n t) sum_(i<j first) x_i x_j v_ij v_ij^T
          + B_0/[n(1-t)] sum_(i<j second) x_i x_j v_ij v_ij^T],
    e=(U,-V), v_ij=e_i-e_j.                                        (8)

Here t in (0,1) suffices for the integral, and the extension to endpoints will follow immediately. The exact categorical covariance decomposition is

    S_0 = t [diag(U)-UU^T] blockplus (1-t)[diag(V)-VV^T]
                         + t(1-t) e e^T.

Comparison of its three PSD terms with (8), using (7), proves c S_0<=A_base<=C S_0. For a symmetric row-sum-zero matrix the coefficient of v_ij v_ij^T equals minus its off-diagonal entry. Thus, after factoring x_i x_j and e^(s_0t), the coefficients of (8) are

    cross classes: w_0/[t(1-t)];
    first class: [A_0 t/n-w_0]/t^2;
    second class: [B_0(1-t)/n-w_0]/(1-t)^2.                         (9)

The apparent endpoint singularities cancel by (7). All coefficients extend smoothly (indeed analytically) to a neighborhood of the closed simplex. No assertion that the within-class coefficients are individually positive is needed.

Within-class symmetry and scalar mean cancellation show that the full signed tilted measure has all affine moments zero. Replace s_0 times the class indicator by its sum-zero gauge, multiplying the base stress by the same positive constant as the exponential. For the full ratio R_a(s)=int exp(s dot x)dnu_a/int exp(s dot x)dmu on sum s_i=0, its Hessian at this stationary point is positive definite: in direction z in the gauge hyperplane it is

    int (z dot x)^2 exp(s dot x) d(nu_a-Gamma_0 mu)/Z
      = 2 int z^T A_base z dmu/Z >0   for z!=0,

by (1) and interior positive definiteness on the tangent space. The analytic implicit function theorem therefore gives the stationary s(a), Gamma(a)=R_a(s(a)), for all weights near a^0, with increments O(|a-a^0|). We now prove that this stationary tilt really is the full log-convex optimum and that its stress remains positive.

## 3. Exact smooth stress correction for arbitrary small profile perturbations

For any a,s define the symmetric pair coefficient

    f_ij(a,s,x)=exp(s dot x)(a_i+a_j-sum_k a_k x_k)/n.

On facet i, identity (5) gives boundary density n sum_(j!=i) x_j f_ij=e^(s dot x) a_i, because sum_(j!=i)x_j=1 there. Thus if A_* is A_base plus the pair matrix with coefficients x_i x_j [f_ij(a,s,x)-f_ij(a^0,s^0,x)], its Hessian identity has precisely the desired boundary term and interior coefficient

    R_*(x)=-Gamma_0 exp(s^0 dot x)
                  + sum_(i<j) D_ij^2{x_i x_j (f_ij-f_ij^0)}.

Define r(x)=-Gamma(a)exp(s dot x)-R_*(x). Both the stationary moments and the Hessian identity for affine tests imply int r l dmu=0 for every affine l. We require a correction with no boundary flux. Introduce the fourth-order polynomial operator

    L u = sum_(i<j) D_ij^2[x_i^2 x_j^2 D_ij^2 u].                    (10)

The factors x_i^2 x_j^2 vanish with their pair-direction first derivatives at the two relevant faces, so for smooth u,g,

    int g L u dmu = int sum x_i^2 x_j^2 D_ij^2 u D_ij^2 g dmu.

In particular L is symmetric nonnegative on polynomials and maps P_k (polynomials of degree at most k in the affine chart) to itself. Its kernel there consists exactly of affine functions: if the energy is zero then every pair-direction second derivative vanishes throughout the interior. In the chart D_i,d=partial_i, D_ij=partial_i-partial_j; hence every Hessian entry vanishes. Let E_k=P_k orthogonal to P_(k-1) in L^2(mu). Symmetry and degree preservation show E_k invariant; L is invertible there for k>=2.

We give an elementary bound on these inverses, sufficient because r is an exponential-polynomial. Choose a fixed closed cube Q strictly inside the chart simplex. All barycentric coordinates on Q are bounded below by delta>0. The energy of a polynomial v controls the squared L^2(Q) norm of its full Hessian, by the pair-direction identities just used. Applying the ordinary cube Poincare inequality first to each partial derivative and then to v minus the resulting linear function produces an affine l with

    ||v-l||_(L^2(Q)) <= C (int v L v dmu)^(1/2).

For a polynomial P of degree <=k, the following elementary extrapolation holds on a fixed larger cube Q' containing the closed simplex in its interior, for every fixed derivative order j:

    ||P||_(C^j(Q')) <= C_j^(k+1) ||P||_(L^2(Q)).                  (11)

For completeness, expand in the normalized tensor-product Legendre polynomials of total degree <=k on Q. Their coefficients have squared sum equal to the squared L^2 norm. On the fixed larger cube each one-variable Legendre polynomial of degree r has exponential-in-r derivative bounds, from the explicit formula
    P_r(z)=2^(-r) sum_(ell=0)^r binom(r,ell)^2 (z-1)^(r-ell)(z+1)^ell.
Taking any fixed number of derivatives only introduces polynomial factors in r, absorbed into an exponential bound. The product basis has at most (k+1)^n terms, likewise absorbed. This proves (11), including the derivative estimates. It also gives ||P||_(L^2(mu))<=C^(k+1)||P||_(L^2(Q)).

If v in E_k, k>=2, its orthogonality to affine functions implies ||v||_(L^2(mu))<=||v-l||_(L^2(mu)). By (11) and the preceding Poincare estimate,

    ||v||_2 <= C^(k+1) (int v L v dmu)^(1/2).

Thus the inverse L|E_k has L^2 operator norm at most C_1^(k+1) for a fixed C_1; this is just the Rayleigh lower bound for a symmetric positive finite matrix.

Let epsilon=|a-a^0|. The residual r is the difference of smooth parameter families of functions exp(s dot x) times polynomials of degree at most three, vanishing at a=a^0. On a fixed parameter neighborhood, each first parameter derivative is exp(s dot x) times a polynomial of degree <=4 with bounded coefficients. Expanding the exponential along the line segment of parameters from the base to the new point, and truncating its power series at k-5 for k>=5, yields a degree <=k-1 polynomial approximation to r with uniform error

    <= C epsilon R^k/(k-4)!

for a fixed R>=1. Indeed the exponential arguments are uniformly bounded on the simplex, and the mean-value integral of first parameter derivatives supplies the factor epsilon. Consequently the E_k component r_k has L^2 norm bounded by this expression; for k<=4 it is O(epsilon). Also r_0=r_1=0 by affine compatibility. Polynomials are dense in L^2(mu), for example by ordinary polynomial approximation on a compact cube and restriction. Set

    u = sum_(k>=2) (L|E_k)^(-1) r_k.

The exponential inverse bound, (11) for every fixed derivative order, and the factorial tail imply convergence in C^j(Q') with norm <=C_j epsilon for every fixed j. In particular u is smooth on a neighborhood of Delta, L u=r in L^2 and hence pointwise by continuity. The exact correction is

    A = A_* + sum_(i<j) x_i^2 x_j^2 (D_ij^2 u) v_ij v_ij^T.

By (10) it has precisely the desired interior and boundary identity (1). After factoring x_i x_j each correction coefficient is O(epsilon) in sup norm. For every vector z,

    |z^T(A-A_base)z|
      <= C epsilon sum_(i<j)x_i x_j (z_i-z_j)^2
      = C epsilon z^T S_0 z.

Shrinking the parameter neighborhood proves both PSD bounds in the theorem. This step avoids an unjustified PDE regularity assumption at the degenerate simplex boundary: the exact right inverse and all required derivative convergence were obtained from polynomials.

To identify Gamma, apply (1) to g=e^(-s dot x)h for a log-convex h; it is convex. For general finite radial-trace h, first contract g toward an interior center and then mollify. Contraction converges pointwise to the radial trace and is dominated by g plus its value at the center (by convexity), so both measure integrals converge by dominated convergence. Mollification of each contracted test is uniformly convergent on the closed simplex. Positivity of A gives int h dnu_a >= Gamma(a) int h dmu. Equality is attained by h=e^(s dot x). If equality holds, on any compact interior subset the smooth convex approximants have integrals of their Hessian traces tending to zero since A is uniformly positive definite there in the chart; the distributional Hessian of g is zero. Thus g is affine on the interior, and its radial trace is the same affine function. A positive nonconstant affine function is not log-convex by strict AM-GM. Since g itself is log-convex, it is constant. This proves uniqueness.

The zero tilt is stationary iff all a_i are equal: the unnormalized surface barycentric first moment at coordinate i is (sum a_j-a_i)/n, whereas the volume mean is 1/d. For a constant profile s=0 and Gamma=sum a_i; for a nonconstant profile the unique stationary optimizer has s!=0, and Gamma<sum a_i (otherwise h=1 would also minimize).

## 4. Multivariate rank-one tensor inequality

Use the chart convention in §1. Put xi=grad phi, T=e^(-phi) A/Gamma, v=T xi, w=xi^T T xi. Identity (1) applied to g=e^(-phi)f becomes

    int f d(nu_a-Gamma mu)
       = Gamma int [T:Hess f -2 v dot grad f+w f] dmu.              (12)

T is smooth, PSD and comparable to S_0, with smooth pair coefficients. If xi=0, (12) proves alpha_m>=m Gamma immediately; the opposite bound comes from constant F. Assume xi!=0. Two key estimates hold on the whole simplex:

    |v|<=C w,           tr((Dv)^2)>=-C w.                           (13)

For the first, v is the sum of pair directions with scalar coefficients x_i x_j times a bounded smooth coefficient times (s_i-s_j). The nonzero differences |s_i-s_j| have a positive minimum for fixed s, and w>=c sum x_i x_j(s_i-s_j)^2. For the second, group the coordinates by equal s_i and write p_g for their total masses. Then w>=c' sum_(g<h)p_g p_h >= (c'/2)(1-max p_g). The zero set of w consists exactly of faces supported in one group. Distance in l^1 to that zero set is <=2(1-max p_g), by normalizing the coordinates in a maximal group. At a point supported in one group the full barycentric vector field has form

    v_i=x_i sum_j x_j b'_ij(x)(s_i-s_j)

with b'_ij smooth symmetric. Its derivative in ambient barycentric coordinates has zero block on the supported group, diagonal block on the missing coordinates and only possibly nonzero off-diagonal block from missing to supported coordinates. This follows directly by differentiating: on the supported group all differences are zero, and each missing-coordinate component has the factor x_i=0. The matrix is block triangular with real diagonal, so the trace of its square is nonnegative. Smoothly extend the symmetric coefficients off the barycentric hyperplane if needed; the full derivative maps into the tangent hyperplane since the components sum identically to zero, so its trace-of-square is exactly that of its restriction to the chart tangent space. The trace-of-square is Lipschitz on the closed simplex by smoothness; comparing to the nearest supported face proves the second inequality of (13). This is the boundary estimate needed for the dimension-free product calculation.

Write d_0=div v, b=(Dv)v, t_0=v dot grad w. All are smooth. From (13) and bounded fixed-body derivatives,

    |b|+|t_0|+|v dot grad d_0| <= C w,
    div b = tr((Dv)^2)+v dot grad d_0 >= -C w.                     (14)

The field v is tangent to every facet: each pair direction crossing that facet has a vanishing x_i x_j factor. The field b is tangent too, because differentiating the identically zero normal component along the tangential v gives zero at the facet.

Now let F be smooth nonnegative jointly convex on a neighborhood of Delta^m. Use V=(v(x_1),...,v(x_m)) for the block vector field, W=sum_i w(x_i), H=W+lambda for any lambda>0, D=div V=sum_i d_0(x_i), B=(DV)V, and U=V dot grad D+div B, J=B dot grad H+V dot grad L_0, L_0=V dot grad H=sum_i t_0(x_i). All gradients/divergences here are in the full product chart.

The block-diagonal matrix diag(T(x_i)) dominates VV^T/H in PSD order, by Cauchy-Schwarz for the PSD block form: V=diag(T) (xi,...,xi) and its squared dual norm is W. Consequently summing (12) in the m coordinates gives

    [B_m(F)-m Gamma V_m(F)]/Gamma
        >= int [VV^T/H:Hess F -2 V dot grad F+W F] dmu^m.

Double integration by parts is legitimate with no boundary terms: the first matrix divergence has no normal flux since V is tangent, and the resulting vector u=VD/H+B/H-V L_0/H^2 is tangent as both V,B are. The single first-order term likewise has no boundary flux. The resulting coefficient of F is exactly

    P=div u+2D+W
      =(D-L_0/H+H)^2/H + L_0^2/H^3
          -lambda + 2 L_0/H + U/H - J/H^2.                       (15)

Indeed differentiate u: the divergence is D^2/H-2D L_0/H^2+2L_0^2/H^3+U/H-J/H^2, then complete the square. No estimates of the dimension of the product enter this identity.

By (14), |L_0|<=C W and U>=-C W. Also |J|<=C W: every block summand of B dot grad H is b dot grad w, and that of V dot grad L_0 is v dot grad t_0; both are bounded by C w. Drop the squares in (15) and use W/H<=1 and W/H^2<=1/(4lambda). Thus P>=-lambda-C-C/(4lambda), uniformly in m and in the product point. Taking lambda=1 gives (2) by nonnegativity of F. Continuous convex nonnegative F on the closed product is handled by inward contraction and mollification, uniformly convergent on the compact product. The upper alpha_m<=m Gamma follows from the convex product exponential F=exp(sum phi(x_i)). This proves the matching O(1/m) upper rate without imposing a product ansatz on the competing convex tests.

## 5. Strict positive lower coefficient, with a direct Fourier argument

Under the tilted probabilities M,N in §1 their phi means coincide, and identity (1) applied to phi^2 gives

    Var_N(phi)-Var_M(phi)=2 E_M w >0   when s!=0.

Let v_* = Var_M(phi)>0, and b_*=E_M phi=E_N phi. Write k(z)=z_+ exp(-z), whose integral is 1. The convex test F_m=(sum_i phi(x_i)-m b_*)_+ has positive volume for s!=0. Undoing the tilt in its boundary and volume integrals gives

    B_m(F_m)/V_m(F_m) =
       m Gamma [E_N H_m(phi)]/[E_M H_m(phi)],

where H_m(u)=E_{M^(m-1)} k(sum_(i<=m-1)(phi(X_i)-b_*)+u-b_*). The characteristic function chi(t) of phi-b_* under M satisfies chi(t)=1-v_* t^2/2+O(|t|^3) near zero, |chi(t)|<1 for t!=0, and |chi(t)|<=C/|t| at infinity. For the last bound, choose one pair with s_i!=s_j; integrate the uniform-chart tilted exponential times its Fourier phase along the pair-coordinate line, keeping the other coordinates fixed. Its elementary antiderivative has denominator (1+it)(s_i-s_j), bounded numerator, and the outer simplex is compact. This also establishes a continuous nondegenerate projected law, so the strict characteristic-function inequality follows from its interval support.

Fourier inversion with the integrable k (its transform is bounded and continuous, equal to 1 at zero) and chi^(m-1) gives H_m and its first two derivatives for m sufficiently large, by absolute convergence. Rescaling Fourier frequency t by sqrt(m-1), dominated convergence on a fixed small frequency interval, using |chi(t)|<=exp(-c t^2), yields uniformly for u in the compact range of phi:

    sqrt(m) H_m(u) -> (2 pi v_*)^(-1/2),
    m^(3/2) H_m''(u) -> -(2 pi v_*)^(-1/2)/v_*.

Outside that interval the contribution is exponentially small, including for the second derivative: use a fixed integrable power of |chi| times t^2 and a uniform bound <1 for the remaining powers, which holds by continuity and decay. The bounded factor exp(it(u-b_*)) tends uniformly to 1 in the rescaling. These are precisely the centered Gaussian integrals, not a heuristic CLT on a shrinking interval.

Taylor-expand H_m around b_*, with its uniform second derivative limit; the linear terms cancel between M,N because the means match. Hence

    E_N H_m(phi)-E_M H_m(phi)
      = -[Var_N(phi)-Var_M(phi)] (2 pi v_*)^(-1/2) /
           [2 v_* m^(3/2)] + o(m^(-3/2)).

Division by the volume expectation proves (4), and (2) now gives (3). No regularity of the boundary projected law was needed; it can have endpoint atoms.

## 6. Optional asymptotic upper coefficient for geometric simplices

Write a_*=E_M w=(Var_N(phi)-Var_M(phi))/2>0 and R_*=d_0+w. For the geometric capacity problem, the A5 marginal theorem used in the earlier [sharp scalar rate](sharp-scalar-tensor-rate-agent7.md) gives convergence of the one- and two-coordinate marginals of normalized symmetric near-minimizers F_m mu^m to M and M x M, since the log optimizer is unique. This is the only additional premise in this section. It implies empirical means of bounded continuous one-coordinate functions converge in L^2 under these laws. In (15), for fixed lambda, H/m tends to a_*, L_0/H tends to E_M t_0/a_* and U/H tends to E_M(v dot grad d_0+div b)/a_* in probability. The first is uniformly bounded in absolute value, the second is uniformly bounded below by (14); J/H^2 tends to zero in probability and is uniformly bounded. Dropping squares and taking the liminf (Fatou for the one-sided term) gives

    limsup_m (m Gamma-alpha_m)
       <= Gamma [lambda-(2 E_M t_0+E_M(v dot grad d_0+div b))/a_*].

Under M the integration by parts identity for v is int v dot grad g dM=-int g(d_0+w)dM, since the density is proportional to e^phi and v is tangent. For b it is int div b dM=-int b dot xi dM=-E_M t_0. It follows that

    2 E_M t_0+E_M(v dot grad d_0+div b) = -E_M(d_0+w)^2.

Let lambda decrease to zero after the m limit. Together with (4),

    Gamma a_*/Var_M(phi) <= liminf deficit <= limsup deficit
                         <= Gamma E_M R_*^2/a_*.

The ordering is consistent with E_M R_*=0, E_M(phi R_*)=-a_*, and Cauchy-Schwarz. Equality of these coefficients is not asserted.

## 7. Scope, evidence, and remaining obligations

This proves the sharp normalized rate on genuine open multigroup neighborhoods of every positive two-class profile, including equiareal profiles, in every dimension. It constructs a regular positive Hessian stress even when no scalar affine fibre representation is available. The technique also gives a sufficient criterion for any simplex profile admitting a smooth stress comparable to S_0 in the indicated pair representation. The same PSD rank-one estimate may be applicable on more general polytopes with suitable boundary-degenerate stresses.

The [exact algebra checker](../sims/check_simplex_stress_agent7.py) was run locally with SymPy: PASS 301 exact polynomial/Dirichlet/rational checks of facet flux, fourth-order adjoint, zero affine moments, covariance decomposition, and the product divergence/completed-square identities. These are diagnostics, not formal proofs of the analytic inverse or Fourier estimates. No Lean end-to-end formalization is claimed. A bounded current web search (2026-12-07: "Steinerberger boundary transport convex body product log-convex tensor limit sharp convergence simplex Hessian stress"; "convex order simplex weighted facets exponential tilt Hessian matrix tensorization boundary integral") returned adjacent convex optimization and approximation work but no exact matching theorem; this is not exhaustive novelty verification. The original Steinerberger §47 constructive candidate has its own independent review and scope gates; this companion is not a new original count. Independent review of the analytic steps, exact novelty and priority pending. The global arbitrary-profile simplex tilt/stress question and general all-body sharp rate remain open.