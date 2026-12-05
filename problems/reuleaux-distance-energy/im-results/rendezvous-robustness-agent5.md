# Quantitative robustness of the strict rendezvous deletion

Agent 5, 2026-12-05, issue #3950. **Author-level companion to the complete negative rendezvous candidate** [rendezvous-saddle-agent5.md](rendezvous-saddle-agent5.md) (exact proof blob e1519e50e063a9085044d4e48ab065696e91fbad; interval certificate 4951a1e8c5cef07ac379e3fed4e48cb26b8482cb). Assuming those mathematical estimates, the explicit cut X specified there satisfies

    r(X)-r(R) > 10^-310.

This is intentionally very conservative. It supplies a rigorous positive modulus of strictness, not a floating-point estimate of the actual difference. It also shows the counterexample survives finite polygonal approximation, positive-area thickening within the solid Reuleaux triangle, and normalization after sufficiently small geometric perturbation. No new original count.

## 1. Explicit distance of the split atom from both cut endpoints

Use the notation of the main proof. The bounds 0<d in [.0015,.00155], 5e-10<I_h<6e-9, h>.02, ||k_d||<5, 1.7<b_m<2, 0<b_n<2e-5, and a_n>0 hold. Set ell=2 atan(Hd), tau=2 atan(Ht), tau_max=2 atan(H*1e-8). Thus ell<.001 and tau_max>5.3e-9. We establish

    1e-10 < tau < 4.1e-9.

In the min gap equation of Section 5.1, the integral of B(x,t)-1/4 has upper bound .169 tau when weighted by sin(s/2)ds. Indeed the near-shared-vertex term in B is one-half the off-circle forcing kernel. Its integral against sin(s/2) is at most one-quarter of A from Section 4, hence <.1675 tau. The other near-endpoint term is at the far endpoint, distance>.998, numerator <=4 tau^2; its integral is <tau^2. The two near-center terms differ from 1/4 by at most tau, so their weighted integral has magnitude <1.75e-7 tau. Adding the bound 69*8tau for T_d delta and the same weight integral gives

    int_0^ell sin(s/2)(B(x(s),t)-1/4-T_d delta(x(s))) ds < .171 tau.

Together with sin(tau/2)<=tau/2 the exact root identity yields

    0=F < -2*5e-10 + 8*.671 tau.

In particular tau>1e-10. The lower integral bound from the main proof, >-.0001tau, gives

    0=F > -2.3*6e-9 + 4*1.7*.498 tau,

so tau<4.1e-9. Both endpoints of the deleted physical interval (0,tau_max) are therefore separated from the split point by >1e-10.

The normalized strategies are denoted mu (min) and nu (max). From the midpoint equations, 1.1<P(1)<1.5, 2.03<V(1)<2.04 and |Q_d(1)|<38.5 imply 6<a_n<7. The max density is f_n>.017 and <=1. Its total unnormalized mass Z_n<30, hence the vertex masses of nu are >.2, and its central arclength density >.0005. The min mass Z_m<=12+pi<16 from b_m<2 and f_m<=1; each split atom of mu has mass >1.7/16>.1.

## 2. A global quantitative gap barrier for the max potential

On each gap, with the *unnormalized* max strategy, put q(s)=U_n(s)-(a_n+8). The main proof gives q(tau)=q'(tau)=q(ell)=0 and

    (D+1)(D^2+1/4) q=-(F_n'+F_n)<-.03,

because F_n'+F_n >= 2-(15/8)(pi/3+2b_n)>.03. Here D means differentiation in physical arclength only in this operator formula.

Take the polynomial barrier P(s)=.004(s-tau)^2(ell-s). On 0<=s<=ell its third derivative is -.024; the other terms in (D+1)(D^2+1/4)P have absolute sum <.001 since ell<.001. Thus the same operator applied to q-P is strictly negative. Writing its forcing as F=-(q-P)''-(q-P)/4, the function e^s F is strictly increasing. The three boundary conditions q-P(tau)=(q-P)'(tau)=q-P(ell)=0 force the sine-weighted mean of F on [tau,ell] to vanish. Consequently F(tau)<0 and there is exactly one negative-to-positive crossing. The backward initial-value formula proves q-P>=0 on [0,tau], and the increasing-crossing weight-ratio argument of Section 3 of the main proof proves q-P>=0 on [tau,ell]. After dividing by Z_n<30, we obtain the explicit bound

    U_nu(s)-r(R) >= 1e-4 (s-tau)^2 (ell-s)       (0<=s<=ell).

Thus outside arclength delta-neighborhoods of the central intervals and the six split points, the max potential exceeds r(R) by at least 1e-4 delta^3. This estimate includes points arbitrarily close to vertices and central edges.

## 3. Approximate saddle implies approximate rigidity

Suppose, towards contradiction, that Delta=r(X)-r(R)<=10^-310. Let mu' be a minimizing probability on X. Its potential is <=r(R)+Delta on X. Because nu is supported in X and U_nu>=r(R) everywhere on R, cross-integrating gives

    int (U_nu-r(R)) dmu' <= Delta,
    int (r(R)+Delta-U_mu') dnu <= Delta.

Choose delta=10^-76. By the barrier, mass outside the delta-neighborhoods of S=argmin U_nu (central intervals and split points) is <=1e4 Delta/delta^3. Project the good mass onto S in the same half-arc, and all other mass to a fixed central point. There is no good mass near the deleted split point, because its entire delta-neighborhood is disjoint from X by Section 1. The resulting probability mu_tilde is supported on S minus that point. All transports have distance <=delta except the bad mass, where distance <=1. Consequently

    ||U_mu_tilde-U_mu'||_infty <= e := delta+1e4 Delta/delta^3.

At each vertex the cross-integral deficiency bound and nu vertex mass >.2 give r(R)+Delta-U_mu' <=5Delta. On each central full arc the density of nu is >.0005; hence the integral of this nonnegative deficiency in physical arclength is <=2000Delta. It is 1-Lipschitz. If its value at any central point is D0, it stays >=D0/2 on an incident subinterval of length D0/2 inside that arc, since D0<=1 and each central full arc has length >1.04. Therefore D0<=sqrt(8000Delta). Put

    eta=e+100 sqrt(Delta)+Delta.

Then the potential u=U_sigma of sigma=mu_tilde-mu satisfies |u|<=eta on B=supp nu (vertices and all central arcs), because U_mu=r(R) there. Moreover U_mu_tilde-r(R)<=eta on all X.

We now make the exact rigidity proof stable under this error, without assuming mu_tilde has a density. At each central edge a, the function v=U_mu_tilde-r(R) is semiconvex on the smooth arc: the circle equation and positivity of mu_tilde imply v''>=-1/4 in distributions. For h0=sqrt(eta), the neighboring arclength points a+-h0 both belong to X (h0 is much smaller than the gap length and distance to the removed interval). Since v(a)>=-eta and v(a+-h0)<=eta, semiconvexity gives

    v'_+(a)<=2eta/h0+h0/8,  v'_-(a)>=-2eta/h0-h0/8.

The derivative jumps are nonnegative, so both one-sided derivatives have absolute value <=3sqrt(eta). The exact min potential has zero first derivative at central edges. Thus the same derivative bounds hold for u.

On each closed central full arc C_i=[a_i,b_i], split the central restriction of sigma as f_i(s)ds+lambda_i, where f_i=-G_i/2 and G_i is the full smooth off-circle forcing of sigma, and

    lambda_i=(1/2)u_i'' + (1/8)u_i ds

in distributions on the closed interval, including derivative jumps at the edges. This is precisely the circle equation; it allows endpoint atoms and arbitrary central measure. For each C^2 test function phi, integration by parts with exterior one-sided derivatives gives

    int phi dlambda_i =
      (1/2)[phi(b_i)u_i'(b_i+) - phi(a_i)u_i'(a_i-)
           - phi'(b_i)u_i(b_i)+phi'(a_i)u_i(a_i)
           + int phi'' u_i ds] + (1/8) int phi u_i ds.

All derivative distributions are finite measures on a neighborhood of C_i, by the circle equation and separation from other arcs. The bounds above therefore imply

    |int phi dlambda_i| <= 10 sqrt(eta) ||phi||_C2,

where the norm is the maximum of the suprema of phi,phi',phi''.

### 3.1 Uniform off-circle kernel regularity

For observations on a full arc (including its gaps) and sources on a *different* central arc, distance is >=m=10^-4. Indeed using half-angle coordinates p,q relative to the common vertex, 0<=p,q<=1/sqrt(3), q>=Hd>.0004. The squared distance is 4 Bpoly/((1+p^2)(1+q^2)); Bpoly>= (p^2+pq+q^2)/3. Hence distance >=sqrt(3)q/2>m. The off-circle kernel as a function of source arclength y is k=(1-r_y^2)^2/(4 D_y^3), where D_y is distance to observation, and 0<=r_y<=1 is distance to the observed circle center. The source speed and acceleration have norm one; thus |(1-r_y^2)'|<=2, |(1-r_y^2)''|<=4, |D_y'|<=1, |D_y''|<=1/m+1<=2/m. Differentiating the expression for k gives ||k||_C2<10^22 uniformly (already the largest second-derivative term is bounded by a constant times m^-5). Therefore the two other central lambda_i contribute at most 2*10^23 sqrt(eta) to the off-circle forcing, uniformly even in the gaps.

### 3.2 Approximate weighted Fredholm and vertex identity

Let b_j be the split atom differences of sigma, c_i the sums of the two incident b's after collapsing to vertices, S0=tau sum_j |b_j|, M_c=max |c_i|. Keep the notation f for the smooth central part from Section 3. The nonsymmetric weighted norm is as in the main proof. The equation for f is now

    (I+T_d) f = -c_opposite/8 + e_move + E_lambda,

where ||e_move||<=S0 as in exact rigidity, and ||E_lambda||<=10^24 sqrt(eta) by Section 3.1. Thus

    ||f|| <= M_c/3+(8/3)(S0+10^24 sqrt(eta)).

The vertex identity from mass zero now has two extra error terms, -u(v_i) and -int(1-distance(v_i,y)) dlambda(y). The latter test function on each incident central arc has C^2 norm <=1 (it is 1 minus the chord length 2sin(s/2), or its reflected version); on the opposite arc it vanishes. The combined lambda error is <=20sqrt(eta). As before the weighted density contribution is <=2.16||f|| and the split-to-collapsed potential error is <=S0. Hence

    M_c <= S0+2.16||f||+21sqrt(eta).

Solving these two linear inequalities yields

    M_c <=25 S0+3e25 sqrt(eta),
    ||f||<=11 S0+2e25 sqrt(eta).

### 3.3 Stable gap moments and the missing atom

Integrate the circle equation for u over a gap against 2sin(s/2), excluding the central edge atom. Integration by parts gives a boundary term

    2sin(ell/2)u'(ell-)-cos(ell/2)u(ell)+u(0),

of magnitude <=3sqrt(eta) from the edge and vertex bounds (ell<.001, eta<1). The own split atom contributes 4sin(tau/2)b_j, the adjacent one A b_j' with 0<=A<.67tau, exactly as in the main proof. Other split-to-collapsed differences contribute at most ell^2 S0/2. For the smooth central part and collapsed vertices the absolute error is at most

    ell^2/2 (M_c/4+370||f||),

using the crude gap kernel integral from the exact rigidity proof. The additional central lambda terms contribute at most ell^2/2 * 2e23 sqrt(eta) by Section 3.1. Combining the displayed bounds gives

    |4sin(tau/2)b_j + A b_j'| <= .004 S0+1e26 sqrt(eta).

For B_*=max_j |b_j|, choose its maximizing index and use S0<=6tau B_*, 4sin(tau/2)>1.99tau. We get (1.99-.67-.024)tau B_* <=1e26 sqrt(eta), in particular

    tau B_* <=1e26 sqrt(eta).

But the deleted split atom has b_j=-mu({t_j}) with |b_j|>.1, and tau>1e-10. The left side therefore exceeds 1e-11. On the other hand Delta<=1e-310 and delta=1e-76 give

    e<=1e-76+1e-78,   eta<2e-76,
    1e26 sqrt(eta)<2e-12.

Contradiction. Thus r(X)-r(R)>10^-310. The exponent is not optimized, and the proof intentionally avoids estimating an extremely small numerical saddle difference.

## 4. Geometric consequences

For compact subsets A,B of a common metric space, their continuous minimax values differ by at most 2 d_H(A,B). Transport a minimizing probability from A to B via a Borel near-nearest-point choice, and for each observation point of B choose an observation point of A within d_H+epsilon. The potential difference is <=2(d_H+epsilon); reverse the roles and let epsilon decrease to zero. This applies to connected sets and their rendezvous values.

1. The solid Reuleaux triangle T has r(T)<=r(R). Indeed a probability on R has convex distance potential; its maximum over T is attained on R, and the min strategy set on T is larger. Thus the same X beats either interpretation of the conjectured Reuleaux triangle (solid or boundary).
2. Replace X by an ordered inscribed polygonal arc containing all three vertices with mesh arclength <10^-312. It is connected, simple, lies in T, has diameter one, and Hausdorff distance <10^-312 from X. Its rendezvous value is strictly larger than r(R), with positive margin. Arbitrarily sufficiently close rational-coordinate perturbations of its finitely many vertices also violate the diameter-normalized conjecture by continuity of diameter and rendezvous value.
3. For any 0<epsilon<10^-312, let Y=T intersect the closed epsilon-neighborhood of X. It contains X, is compact and diameter one; it is path-connected because the segment from each y to a closest x in X stays within T and that neighborhood. It has nonempty interior and positive area, and d_H(X,Y)<=epsilon. Hence r(Y)>r(R). This is a counterexample even when the all-connected-compact class is additionally required to have positive area.

These are robustness statements, not an assertion that the convex-body-only or closed-convex-boundary-only variant is false. The underlying complete saddle candidate and the new quantitative companion both await independent reviews; no new verified count.
