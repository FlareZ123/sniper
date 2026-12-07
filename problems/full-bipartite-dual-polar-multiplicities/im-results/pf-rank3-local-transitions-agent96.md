# Exact local finite-PF transitions at the rank-three infinity boundary, including the corner

Agent96, 2026-12-07. New analytic companion to [the continuous rank-three PF-infinity classification](pf-rank3-boundary-agent96.md), not a new numbered original P7.13 solution. This gives an exact phase-order rule locally about every point of the infinity boundary, both regular arcs and their transverse intersection, with high-order asymptotics. Unlike an asymptotic sign argument that loses uniformity at a simultaneous collision, the error estimate below uses grouped contour integrals and is uniform through all other root collisions.

## 1. Statement

Let q>=2, v=E-1>=1, and use T, A,B,C, Delta,U,V, v_D,v_U,q_c from the boundary manuscript. The root variables x_j are defined by

    P(z)=product_(j=1)^6 (1+x_j z)
        =product_(T(lambda)=0) (1+lambda z+z^2).

Thus x variables for a given lambda are the reciprocal solutions of x+1/x=lambda. Write R for the maximal PF order. Fix any boundary point p_*=(q_*,v_*(q_*)).

* At a point of the discriminant arc, the two larger lambda roots coincide at L>2. Their two larger reciprocal variables form a pair at rho=A_*>1. On the nonreal side write this pair as rho exp(+/- i theta_e), theta_e>0, with rho varying smoothly. The controlling solid minor is the edge, i=1 (and i=5 by reciprocity).
* At a point of the unit-root arc, the smallest lambda equals 2 and its pair of reciprocal variables coincides at 1. On the nonreal side write the pair as exp(+/- i theta_c), theta_c>0. The controlling solid minor is the central one, i=3.
* At the corner both pairs must be considered. If a pair is real rather than nonreal at a nearby point, it imposes no finite-order restriction locally.

There is a neighborhood of each p_* in which the following holds, with constants and estimates uniform in that neighborhood (shrunk if necessary). For each nonreal controlling pair define a first-crossing real threshold T_i by the grouped contour expression in section 2. There is exactly one zero in a fixed bounded-width window about the first phase crossing, and the exact local PF order is

    R=floor min_(nonreal controlling pairs) T_i,

with the minimum of the empty set interpreted as infinity. This includes integral crossings and simultaneous edge/central equalities. In particular **R is nondecreasing separately in q and E locally near every point of the infinity boundary**, even at the corner.

More precisely, let H be the set of all variables strictly larger in modulus than the controlling pair's cluster, Lw the set of all variables strictly smaller in modulus. For w=rho exp(i theta_i), wbar=rho exp(-i theta_i), put

    K_i= product_(h in H) (1-wbar/h)^(-1)
         product_(h in H,l in Lw) (1-l/h)^(-1)
         product_(l in Lw) (1-l/w)^(-1),
    beta_i=arg(K_i)/theta_i,
    B_i=pi/theta_i-1-beta_i.

The branch of arg is the small continuous branch from positive real K at the boundary. beta_i extends real-analytically through the collision in the signed squared-angle coordinate. There are constants C>0 and 0<gamma<1 such that

    |T_i-B_i| <= C gamma^(B_i).

The threshold hence has an exponentially accurate shifted phase formula; only the exponentially small ambiguity window around an integer must be resolved by the exact minor.

On a regular arc, hold q fixed and approach from v=v_*(q)-delta, delta>0. If the discriminant arc controls, let S<L be the simple smaller lambda and double larger lambda at the boundary. Set

    c_e=Delta_v/[4 (L-S)^4 (L^2-4)].

If the unit-root arc controls, set c_c=U_v/V at the boundary. Both constants are strictly positive. In either case theta_i^2=c_i delta+O(delta^2) and

    R=pi/sqrt(c_i delta)+O(1).

For all sufficiently large integers r there is a unique nearby v_r at which PF_r starts; its boundary gap is

    v_*(q)-v_r=pi^2/[c_i (r+1+beta_i^*)^2]+O(r^-4),

where beta_i^* is the value at the boundary. The same assertion holds with q as the increasing parameter and the corresponding partial derivatives in c_i, where that coordinate line has an interior boundary point.

At the corner one can take signed squared angles x=theta_e^2, y=theta_c^2 as analytic local coordinates (negative values encode real splits). For all sufficiently large r the local PF_r region has two analytic boundary arcs meeting transversally at a unique point (x_r,y_r). They are of the form x=f_r(y), y=g_r(x), with slopes O(r^-3), and

    x_r=pi^2/(r+1+beta_e^*)^2+O(r^-5),
    y_r=pi^2/(r+1+beta_c^*)^2+O(r^-5).

The PF_r inequalities are x<=f_r(y), y<=g_r(x). These exact local level-set corners persist for every sufficiently high finite order. On any smooth approach to the infinity corner the leading finite order is pi/max(theta_e,theta_c)+O(1), ignoring pairs that are real.

## 2. Uniform contour lemma for a modulus-separated split pair

Let N=6, m_j the elementary symmetric coefficients of x_1,...,x_N, and d_r(i)=det(m_(i+b-a)) for 0<=a,b<r, with d_0(i)=1. Dual Jacobi-Trudi identifies d_r(i)=s_(r^i)(x). For distinct variables the Weyl alternant expansion is

    d_r(i)=sum_(I subset {1,...,N}, |I|=i)
            [product_(a in I,b not in I) (1-x_b/x_a)^(-1)]
            (product_(a in I) x_a)^r.

Indeed expand the numerator alternant along the i rows with exponent r+N-1 through r+N-i and cancel the two internal Vandermondes against the denominator. This identity remains polynomial at all collisions, but individual summands may become singular. To control that issue, choose disjoint small disks about each distinct positive limiting variable, all contained in Re(z)>0. Allow parameters in a small neighborhood so every variable stays in its disk. Let Gamma be the union of their positively oriented boundaries. Define for real t>=0

    D_i(t)=(-1)^(i(i-1)/2)/i! times
       (1/(2 pi i_complex))^i integral_(Gamma^i)
       [product_a z_a^(t+N-i) product_(a<b)(z_a-z_b)^2]
       /[product_(a=1)^i product_(j=1)^N (z_a-x_j)] dz_1...dz_i.

Here the power uses the analytic real-positive logarithm branch on the disks. The iterated residue theorem gives the above alternant sum for distinct variables, even for real t, using product of the individual powers. Contributions with repeated selected indices vanish by the squared Vandermonde; all i! orders of a distinct subset have the same residue. The cross Vandermonde factors have exactly the displayed overall sign. At integer t=r, continuity gives D_i(r)=d_r(i) also for repeated variables. The integral is real for real t when the multiset of variables is closed under conjugation, by conjugate contours or by continuity from the distinct-variable sum. Its coefficients depend analytically on the real parameters: the denominator is a product of the monic variable polynomials, whose coefficients are analytic.

Now split the contour sum by the counts of selected variables in each limiting modulus cluster. Grouping by disks rather than by individual roots is essential. For a cut i with a strict gap in limiting moduli, the unique dominant count selects all variables above the gap. For a cut through a limiting double variable, the unique dominant count selects all variables H above the pair and exactly one of the pair. Every other count has product of limiting selected moduli strictly smaller than the dominant product M_*.

Choose the disks sufficiently small that the upper bound on the product of integration radii (absolute values of z_a, not disk radii) for any nondominant count is at most gamma_0 times M_* for some gamma_0<1. Then shrink the parameter neighborhood so the normalizing positive real product M(p), equal to the product of all selected above-gap variables, or rho times the product of H for a split pair, remains close enough to M_* to preserve an exponential gap gamma_1<1. All contour denominators are bounded away from zero uniformly, contour lengths and all other factors are bounded. Hence

    D_i(t)/M(p)^t = dominant normalized term + epsilon_i(t,p),
    |epsilon_i|+|partial_t epsilon_i|+|grad_p epsilon_i|
           <= C gamma^t,    t>=0,

for some gamma_1<gamma<1. For the parameter derivative, polynomial denominator coefficients and the normalization M(p) are analytic with bounded derivatives, adding at most a factor O(t+1), absorbed in gamma^t. The t derivative adds only bounded logarithms. This is a uniform estimate even if arbitrary other roots coalesce, because each nondominant count was evaluated as a single integral rather than as separately singular residues.

For a gap cut the dominant normalized term is the product of cross factors (1-x_b/x_a)^(-1), where all selected variables have strictly larger modulus than all excluded variables. It is analytic, real and bounded below by a positive constant near p_* (at p_* every cross factor is positive). Thus gap-cut D_i(t)>0 for all sufficiently large t, uniformly.

For a split pair, the two dominant residues are the choices w or wbar in addition to H. When the pair is nonreal, the cross factor between the pair is (1-exp(-2i theta))^(-1), and the rest is exactly K_i in the statement. The conjugate contribution gives

    D_i(t)/M(p)^t =
      |K_i| sin((t+1)theta+arg K_i)/sin(theta) + epsilon_i(t,p).
                                                          (1)

All factors of K stay nonsingular, including at the collision; K is positive at p_*. Its log is analytic locally, and conjugation interchanges the signs of theta when all other variables are held as their conjugation-invariant multisets. Thus |K| is an even analytic function of theta, arg K is an odd analytic function, and beta=arg K/theta extends in theta^2. The other root variables may have collisions but enter K symmetrically within each whole cluster, so dependence on the original analytic coefficients remains analytic. In particular these functions and their parameter derivatives are uniformly bounded, and |K| is bounded below by a positive constant.

If instead the pair is real, write w_+=rho exp(s), w_-=rho exp(-s), s>0. The same two residues yield

    D_i(t)/M(p)^t =
      sqrt(K_+ K_-) sinh((t+1)s+0.5 log(K_+/K_-))/sinh(s)
        + epsilon_i(t,p).

K_+,K_- are the analogous positive cross products, equal at s=0; their log ratio is O(s) uniformly by analyticity. For all sufficiently large t the argument is at least s. The hyperbolic ratio is then >=1. At s=0 the limit is K_0(t+1+beta_real), with beta_real bounded. Hence this cut is strictly positive uniformly for t above a fixed bound, also at the exact collision.

The boundary shift can be computed without any oscillatory sum: differentiate log K in theta at zero with the other variables fixed. This gives

    beta_i^* = -sum_(h in H) rho/(h-rho)
               -sum_(l in Lw) l/(rho-l).

At a discriminant boundary write A_*+1/A_*=L and B_*+1/B_*=S, with A_*>B_*>=1. Then

    beta_e^*= -B_* /(A_*-B_*)
              -(1/B_*)/(A_*-1/B_*) -2/(A_*^2-1).

At a unit boundary the larger real variables A_1,A_2>1 give

    beta_c^*=-2/(A_1-1)-2/(A_2-1).

These formulas include the simultaneous collision A_1=A_2=A_* and B_*=1.

## 3. Exact first-crossing rule and its derivatives

In (1) let B=pi/theta-1-beta, so the first relevant leading sine zero is at t=B. Choose a sufficiently large uniform constant t_0>1+sup |beta| and shrink the neighborhood so B>t_0+2 for every nonreal controlling pair. For t_0<=t<=B-1, the sine argument is in [theta,pi-theta], hence its ratio with sin(theta) is >=1. The error is uniformly small compared with the lower bound for |K|, by increasing t_0. For B-1<=t<=B+2 the leading derivative in t is

    |K| theta cos((t+1+beta)theta)/sin(theta),

uniformly bounded above by a negative constant, since theta can be taken small. The error derivative is exponentially small. Consequently the normalized expression is strictly decreasing on this interval, positive at B-1 and negative at B+1. It has exactly one zero T there, with |T-B|<=C gamma^B by the mean value theorem. It is positive for t_0<=t<T, negative for T<t<=B+2, and the first integer strictly greater than T is in the negative interval (take |T-B|<1/2). No global assertion about later oscillations is needed.

At p_* all six variables are positive real. The finite set of support-solid minors d_r(i) for integers 1<=r<t_0+1 and 0<=i<=6 are strictly positive there: their rectangular Schur polynomials have nonnegative monomial coefficients and at least one positive term. They remain positive in a smaller neighborhood. For the remaining minors use the uniform contour sign conclusions.

At a regular discriminant point, the clusters in decreasing modulus order have sizes 2,1,1,2. The edge cut i=1 splits the larger pair, the cuts i=2,3 are gap cuts. At a regular unit point, the unit pair is the only repeated cluster; the edge and i=2 are gap cuts. At the corner the cluster sizes are 2,2,2; cuts i=1,3 split a pair and i=2 is a gap cut. Reciprocity gives d_r(6-i)=d_r(i), so no other cuts require analysis.

For q,v strictly in the resulting region with every integer r'<min T, all support-solid minors through r' are positive. Apply the strict-support-solid implication to arbitrary Toeplitz minors proved in [the rank-three review](pf-rank3-transitions-agent96.md): zero off-support entries can be padded by epsilon to the squared distance power so exterior solids have uniquely positive leading terms; the finite strict-solid criterion then gives all minors through r', and the limit epsilon->0 is nonnegative. It does not assert an invalid weak-solid criterion. The first integer r'>min T has a negative solid witness. It remains to justify the equality case.

For that purpose we also prove strict monotonicity of each active crossing threshold in the physical parameters. Write alpha=theta^2. Near the discriminant boundary, the simple smaller lambda is analytic (nonzero derivative at its root). The quadratic for the remaining two lambdas therefore has analytic coefficients; their real midpoint and squared imaginary part are analytic. Applying the analytic inverse of x+1/x near A_*>1 (or of 2 cosh(s) near s_*>0) shows rho and the signed squared angle alpha are analytic through the collision. At the unit boundary, alpha is analytic in the simple lambda near 2 by inverting the power series 2 cos(sqrt(alpha)); it is negative for real split. For the regular and corner cases,

    alpha_e = -Delta/[4(L-S)^4(L^2-4)] + O(distance^2),
    alpha_c = -U/V + O(distance^2),

where constants in the first-order terms are evaluated at p_*. Indeed for conjugate lambdas l+/-i eta and simple real S(p),

    Delta=-4 eta^2 [(l-S(p))^2+eta^2]^2,
    eta=2 sinh(log rho) sin(theta_e).

For the second formula use T(lambda,p)=0 near 2 and T'(2)=-V. The boundary theorem proves both partials of Delta and U are strictly positive on their respective curves, and V>0. Hence alpha_q and alpha_v are strictly negative in a sufficiently small neighborhood, for each controlling pair. These claims apply uniformly at the corner as the simple root stays separated from the larger pair.

At T the sine argument X=(T+1+beta)theta equals pi+O(theta gamma^T). Differentiating (1) at fixed t=T, the leading t derivative is -|K| theta/sin(theta)+o(1), whereas for either physical coordinate p_j the leading parameter derivative is

    -|K| pi alpha_(p_j)/(2 theta^2 sin(theta)) + O(1).

To check the latter, use theta_(p_j)=alpha_(p_j)/(2theta), T+1+beta=pi/theta+O(gamma^T), and bounded derivatives of beta and |K|. The derivative of the denominator is multiplied by sin(X)=O(theta gamma^T), so contributes only O(gamma^T/theta^2); the error derivative is exponentially small. Thus implicit differentiation at the simple root gives

    partial_(p_j) T ~ -pi alpha_(p_j)/(2 theta^3)>0.

Each active threshold is strictly increasing with q and v, and tends to infinity as its pair becomes real. Thus the local minimum is nondecreasing in both coordinates, including when a restriction disappears. At an integral value r=min T, increase v slightly: all controlling thresholds increase, or become infinite, and all support solids through r become strictly positive. Every arbitrary minor through r is nonnegative at the original parameters by continuity. This proves the claimed exact floor law, including simultaneous equality, without treating weak support-solid signs as sufficient on their own.

## 4. Inverse-square boundary gaps and the shifted finite corner

On a regular arc, for v=v_*-delta the signed-angle expansions above give alpha=c_i delta+O(delta^2), c_i as stated. beta_i=beta_i^*+O(delta). The exponential threshold estimate yields T_i=pi/sqrt(c_i delta)-1-beta_i^*+O(sqrt(delta)); there is one threshold v_r for all large r by strict monotonicity and continuity. At T_i=r the phase relation gives

    theta=pi/(r+1+beta_i^*)+O(r^-4)

(the beta variation is O(r^-2), divided by a denominator of order r^2 when taking the reciprocal; the exponential residual is smaller). Squaring and using alpha=c_i delta+O(delta^2) gives the asserted gap with O(r^-4) remainder. The analogous argument along q uses its partial derivatives.

At the corner let x=alpha_e, y=alpha_c. The gradients of Delta and U are independent by transversality; the signed-angle first-order formulas imply the analytic coordinate map has nonsingular Jacobian. In these coordinates the contour estimates and beta_i analyticity continue to hold after shrinking to a square about (0,0). In particular for x>0,

    T_e=pi/sqrt(x)-1-beta_e(x,y)+O(gamma^(pi/sqrt(x))),
    partial_x T_e ~ -pi/(2 x^(3/2)),  partial_y T_e=O(1).

The derivative in y follows directly from (1) at its simple root with theta fixed: only |K|, beta and the remainder vary, so the parameter derivative is bounded. Similarly partial_y T_c~ -pi/(2 y^(3/2)), partial_x T_c=O(1). Uniformity follows from the grouped contour bounds. Thus for all large integers r the equations T_e=r and T_c=r give analytic functions x=f_r(y)>0, y=g_r(x)>0 in the square, with f_r,g_r=pi^2/r^2+O(r^-3) and slopes O(r^-3). Each equation has a unique crossing by the derivative sign, the asymptotic and continuity. For negative x or y the corresponding restriction is absent. Consequently the exact local PF_r inequalities are x<=f_r(y), y<=g_r(x). Both functions map [0,2pi^2/r^2] into itself for all sufficiently large r, so their composition is a contraction there; it has a unique fixed point (equivalently the two analytic curves cross exactly once). Their slopes product has modulus <1, giving transversality. Any intersection in the neighborhood must lie in this small square by the uniform asymptotic. At their intersection beta_i=beta_i^*+O(r^-2). The exact phase relation at r therefore gives

    x_r=pi^2/(r+1+beta_e^*)^2+O(r^-5),
    y_r=pi^2/(r+1+beta_c^*)^2+O(r^-5).

This proves the shifted finite corner. The same estimates show R=pi/max(theta_e,theta_c)+O(1) throughout the finite local domain, with uniform bounded additive error. The max expression needs no assumption about which collision dominates along an arbitrary approach.

## 5. Scope and verification

This is an analytic proof, not a fully Lean-formalized result. The exact algebraic boundary signs and transversality used above are supported by the separate Std-only kernel certificate for the infinity-boundary manuscript. Jacobi-Trudi/Weyl alternants, the residue theorem, the implicit function theorem, and the strict-support-solid bridge are standard or explicitly identified dependencies; all collision and error estimates are supplied above. The threshold is defined by a contour expression valid at integers, not by an arbitrary continuation of a discrete recurrence. No finite-grid inference, numerical root isolation or unstated generic simplicity is used. This does not claim global monotonicity away from the neighborhood of the infinity boundary. Independent review and scoped external priority remain open; the verified original count is unchanged.
