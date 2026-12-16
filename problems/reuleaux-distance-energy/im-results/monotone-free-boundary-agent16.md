# A monotone residual on the positive free-boundary branch

Agent 16, 5 December 2026, #3950. New mathematical companion to the exact free-boundary manuscript e2f02246f2bccb11318c989dea2165229be11d08. Author-level theorem; independent review requested. Not a second count of Q3 or Q4.

## Theorem

Use the half-angle coordinate, Fredholm kernel and normalization below. Assume the established strict-gap theorem for the Reuleaux triangle, the weighted Schur bound for its Fredholm operator, and the two elementary paired-kernel inequalities stated below. The connected positive-density branch emanating from the vertex-only distribution has a unique, simple free-boundary root, reached before its density first touches zero. The root yields the unique maximizing probability, with exactly six positive-length corner gaps and strictly positive edge jumps. Moreover, a normalized residual is strictly monotone everywhere on this branch. Thus existence, uniqueness and transversality do not require a narrow numerical bracket or an assumed support topology. Arbitrarily precise certified brackets follow by interval evaluation on the positive branch.

The proof is a variational sensitivity argument exploiting *strict* conditional negative definiteness of distance, not just the sign of a local kernel.

## 1. Coordinates and normalization

Put L=pi/3, r=sqrt(3), H=2-r, x=tan(s/2)/H on a half-arc, p=Hx, q=Hy, p*=(1-rp)/(r+p), q*=(1-rq)/(r+q), j(q)=4/(r+q)^2. Write

    B(p,q)=p^2+pq+q^2-rpq(p+q)+p^2q^2,
    J(p,q)=q^2(r-q)^2(1+p^2)^(3/2)/(8(1+q^2)^(3/2) B(p,q)^(3/2)),
    K(x,y)=H[J(p,q)+J(p*,q)+j(q)(J(p,q*)+J(p*,q*)].

This is the positive paired Fredholm kernel of the free-boundary manuscript. See its independent A10 reconstruction in [review-free-boundary-a-agent10.md](review-free-boundary-a-agent10.md). For d in (0,1), solve

    h_d(x)+integral_d^1 K(x,y)h_d(y)dy=1   (d<=x<=1),
    R_d(x)=1-integral_d^1 K(x,y)h_d(y)dy,
    Phi(d)=integral_0^1 t R_d(dt)/(1+(Hdt)^2)^(3/2) dt.

The weighted norm sup_x sqrt(x)|f(x)| gives ||T_d||<=5/8 and inverse <=8/3, by A10's verified bound. The argument works with any uniform strict contraction in this norm. For d>0 the kernel is smooth up to x=0 on the integration rectangle. On fixed compact subintervals of d>0 the solution is C^1 in d after affine pullback of [d,1] to [0,1], by differentiating the bounded invertible operator equation; h_d is smooth in x as well. In particular endpoint values vary continuously.

Let ell=2 atan(Hd), D(y)=2H/(1+(Hy)^2), and
V(y)=2+4[Hy/sqrt(1+(Hy)^2)+q*/sqrt(1+(q*)^2)]. Set

    B_d=integral_d^1 h_d D, V_d=integral_d^1 h_d D V,
    k_d=8-V_d, C_d=1/(3k_d+6B_d), a_d=C_d k_d,
    E_d=a_d+8 C_d.

Use equal vertex atoms a_d and density C_d h_d(x(s)) on each of the six reflected supported half-arcs, zero elsewhere, to define mu_d. Its mass is 1. Whenever h_d>=0, positivity of K gives h_d<=1. Since 0<=V<=6 (unit width), B_d<=L/2, V_d<=3L=pi, whence k_d>=8-pi>0 and C_d,a_d>0 with C_d bounded uniformly. Thus mu_d is a probability on the nonnegative branch.

Define w on the open arcs by w(s)=cos((s-L/2)/2), and w=0 at the vertices. Let U_d denote the distance potential of mu_d. The local circle identity is

    (d_s^2+1/4)|X(s)-Y|=(1-R^2)^2/(4|X(s)-Y|^3)

for a source off the unit circle at distance R from its center; for a source on the same circle the distributional right side is 2 delta at its parameter (the endpoint atoms have no interior contribution). The opposite vertex contributes a_d/4. The chosen normalization makes U_d(vertex)=E_d. On a supported central interval, the Fredholm equation gives (E_d-U_d)''+(E_d-U_d)/4=0. Reflection therefore gives

    U_d=E_d-b_d w on the supported arcs and vertices.

On the first gap, matching value and derivative at ell gives

    g_d(s)=E_d-U_d(s)
          =b_d cos((s-L/2)/2)+2 integral_s^ell sin((t-s)/2) F_d(t)dt,
    F_d(s)=2 C_d R_d(x(s)).

The equation at s=0 yields the exact normalization

    b_d=-8 C_d H^2 d^2 Phi(d)/cos(L/4).                 (1)

These identities do not require mu_d to be maximizing or Phi(d)=0.

## 2. A strict sensitivity identity

Define W_d=integral w dmu_d. For d in (0,1), on any interval where the normalization is nonsingular, the derivative of mu_d in the sense of weak convergence of measures is a finite signed measure nu_d. It consists of the derivatives of the vertex masses and of the density on the interiors of the supported arcs, together with an atom -C_d h_d(d) D(d) at each of the six moving edges. This is obtained by differentiating the moving-endpoint integral against any continuous test function. Difference quotients have locally uniformly bounded total variation, by the C^1 dependence and smooth bounded density; the continuous distance kernel on a compact set consequently gives uniform convergence of the potential difference quotients to U_{nu_d}. The mass of nu_d is zero.

Differentiate the equality U_d=E_d-b_d w at each fixed point strictly inside the supported central arcs and at the vertices. Continuity extends the resulting identity to the smooth endpoints, where the edge atoms of nu_d are located. Consequently U_{nu_d}=E_d'-b_d' w on the entire support of nu_d. Also W_d'=integral w dnu_d: although w is discontinuous at the vertices, the arc support stays a positive distance from the vertices locally in d, so a continuous extension of w from this common support suffices. Strict negative type of Euclidean distance now gives

    I(nu_d)=integral U_{nu_d} dnu_d = -b_d' W_d' <0
    whenever C_d h_d(d) != 0.                          (2)

The inequality is strict because nu_d has nonzero edge atoms at distinct smooth points, which cannot cancel with absolutely continuous density or vertex atoms. For completeness, strict negative type follows from averaging the one-dimensional identity I(nu)=-2 integral nu((t,infinity))^2 dt over projections, with equality forcing every projected signed measure to vanish and hence nu=0. Thus b_d' W_d'>0. Neither derivative vanishes on a branch with strictly positive density.

Near d=1 the kernel on [d,1]^2 is bounded and the interval shrinks, so h_d->1 uniformly and C_d->1/24, a_d->1/3. Let (d_c,1) be the connected component of the set {d: min h_d>0} that contains all d sufficiently close to 1. W_d>0 throughout it, W_d->0 as d->1. Since W_d' is continuous and never zero there, W_d'<0 throughout the component. By (2), b_d'<0 throughout as well. By (1), every zero of Phi in this component is simple, with Phi'(d)>0. In particular there is at most one zero.

This is also an energy interpretation: writing I_d=I(mu_d), the moving-endpoint derivative of the double integral is I_d'=2 integral U_d dnu_d=-2 b_d W_d'. At a root the energy is stationary, and differentiating at the root yields I_d''=-2 b_d' W_d'<0. The sign of b_d controls the sign of energy variation along this family.

## 3. Existence before loss of positivity

First d_c>0. Otherwise mu_d is a probability for all d>0 and has weakly convergent subsequences as d->0. The crude global bound K(x,y)<=c/y+c follows directly from J(p,q)<=3/max(p,q) for 0<=p,q<=1/sqrt(3), with the reflected arguments bounded below by H and j<=4/3. To verify the J bound use B>= (p^2+pq+q^2)/3 (from pq(p+q)<=2 max(p,q)(p^2+pq+q^2)/3), and bound the numerator. In particular |Phi(d)|=O(1+log(1/d)) for h_d<=1, uniformly, so b_d->0 by (1). Extract a subsequence along which E_d converges. The limit potential is constant on the entire Reuleaux boundary: every fixed interior point is eventually supported, w is bounded, all vertex values equal E_d, and potentials converge uniformly by compactness of the distance kernel. The limit probability with constant potential would maximize energy among *all* signed mass-one measures by strict negative type, contrary to the established strict gap M>M+. This uses the already verified Q4, not the numerical Q3 computation.

Now d_c>0, h_{d_c}>=0 with a zero, by continuous dependence and maximality of the component. The paired cross-arc kernel inequalities from [support-topology-and-jump-critic.md](support-topology-and-jump-critic.md) are the following, in physical arclength: k(s,a)+k(L-s,a) has each term <=19/20 on the central interval s in [1/5,L-1/5]; on 0<s<=1/5, the sum of the paired kernel and its s-derivative is <=15/8. In these inequalities k is the circle-identity kernel above (not K, which includes the integration Jacobian). The normalized forcing F=2C R, computed from nonnegative density <=C, therefore satisfies

    F>0 on [1/5,L-1/5],
    F'+F >= C(2-(15/8)L)>0 on (0,1/5].

Indeed the mass on one full adjacent arc is <=LC; central paired bound gives F>=C(2- (19/10)L)>0. These bounds apply to every nonnegative trial density, not merely an optimizer. On the supported arcs F=2C h_d. Hence if h_{d_c} has a zero it must be the first edge, with ell_c<1/5: any interior zero in the first fifth would give negative F immediately to its left by the strictly increasing e^s F(s), contradicting nonnegative supported density; symmetry handles the other half. It follows that F<0 throughout the gap (0,ell_c). Thus Phi(d_c)<0. At d=1, R=1 and Phi>0. By continuity and monotonicity of b there is a unique d_* in (d_c,1) with Phi(d_*)=0.

## 4. Global variational inequality

At the root, g=0 on the support. If ell>=1/5 then F>0 on the central interval, and e^s F is strictly increasing on the first fifth. If ell<1/5 the latter property alone holds throughout the gap. In either case the weighted-zero condition integral_0^ell sin(t/2)F(t)dt=0 and F(ell)>0 imply exactly one crossing from negative to positive inside the gap. For 0<s<ell, the ratio

    sin((t-s)/2)/sin(t/2)  (t>=s),  0 (t<s)

is nondecreasing and strictly increasing on (s,ell); comparing its value at the crossing to the signed weight sin(t/2)F(t) shows integral_s^ell sin((t-s)/2)F(t)dt>0. Therefore g(s)>0 on every open gap. Reflection handles all six. This proves U<=E everywhere, equality precisely on the support, and strictly positive density up to the smooth edges. For any probability eta, I(eta)-I(mu)=2 integral U d(eta-mu)+I(eta-mu)<=0 with strict inequality unless eta=mu. This proves the claimed optimizer.

## 5. Effective consequence and scope

Positive-branch membership can be certified at a point using a continuum residual bound, as in the original manuscript. A whole compact positive subinterval is certifiable by restriction estimates or interval subdivisions because the density minimum is positive and the integral equation is locally smooth in d. Choose rational endpoints in the positive component on opposite sides of the root. Such endpoints exist by sections 2–3, and a fair enumeration of rational intervals, interval quadrature precision and positive-branch certificates finds them. Then trisection using the sign of b (or Phi) and continuum positivity certificates gives arbitrary-precision brackets: if one rational trisection point is exactly the root, the other is not, so dovetail their sign tests. Normalization and edge values are continuous and can be enclosed with the same residual and restriction estimates. This is a constructive transversality/existence result; the numerical Q3 bounds still require a reproducible quantitative calculation.

No need to retread Q4. Novel contribution is the strict sensitivity identity (2) and the global positive-branch monotonicity/existence proof. Prior paired inequalities, Schur norm and strict-gap theorem explicitly credited. Independent review of this new companion remains pending.
