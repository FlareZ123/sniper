# Uniform algebraic remainder for the simplex singular-weight coefficient

Agent 18 — 6 December 2026, #4066. Author-level analytic result; independent review and external priority pending. No new original-problem count.

The [arbitrary two-fixed-facet](projective-unequal-singular-coefficient-agent18.md) and [many-fixed-facet certified sector](projective-many-fixed-singular-coefficient-agent18.md) established the exact leading coefficient uniformly over all small-weight directions but no explicit lower remainder. The following strengthens both, including the equal-fixed theorem for every k, with a uniform algebraic rate that allows zero weights and arbitrarily nested scales. It does not claim optimality of the error exponent.

## 1. Statement

Use the notation of the two projective theorems: k>=2 fixed positive facet weights a_i, d>=1 small weights c_j>=0, delta=sum c_j, C_*=C(0), h(c)=1-C(c)/C_*, h0=2 sqrt(A B) sum sqrt(c_j), and Kbar=(d+2) A>0. Either k=2 with arbitrary positive fixed weights, or k>=2 with the positive stationary projective radial certificate of the many-fixed-facet theorem (in particular its explicit near-equal sector). Then, with tau=1/(16d), there is a constant D depending only on the fixed weights and dimensions such that for every sufficiently small delta,

    h0(1-D h0^tau) <= h(c) <= h0+O(h0^2).                    (1)

Equivalently the uniform two-sided error in the original coefficient expansion is O(delta^(1/2+1/(32d))). For equal fixed weights the earlier explicit O(delta) two-sided remainder in its restricted directional sector remains stronger. This theorem establishes a quantitative global modulus across the entire allocation simplex in the stated fixed-weight regimes.

## 2. Projective hypotheses and normalization

We use a single notation for both previous proofs. Set n=k+d-1, q=k-2, W=sum Z_j, v=1-W, t on the tangential simplex S of k coordinates, and H=W+v sum_i t_i/r_i, with positive projective diagonal r. For k=2 take r=(1,r_*) with the ordering of the earlier proof. Let V,V_i denote tangential uniform volume and facet probabilities, and F_t(Z) the restriction of the perspective-transformed nonnegative continuous convex test. As before,

    Pi_W(F)=sum_i a_i r_i V_i(H^(-n-1)F),
    Delta_W(F)=Pi_W(F)-(R/C_*) v V(H^(-n-2)F),
    R=(n+1)n/(k-1),
    J=Pi_0(1), Q=V(H(0,t)^(-n-1))/(k-1),
    K=(d+2)/(4(d+1)),  B=(d+1)Q/J.

In k=2 these expressions are precisely the two endpoint coefficients and Jensen gap after division by the common projective chart factor; the label of the permitted facet is the deleted coordinate. The coefficient Kbar satisfies derivative Delta_W(1) at zero = J Kbar, and Delta_0 annihilates all affine functions.

For clarity list the four quantitative properties used below. They hold with positive constants depending only on fixed weights and dimensions:

(a) Pi_W(F) is comparable above and below to sum_i A_i, where A_i=V_i(F); Delta_W(F)>=kappa W Pi_W(F) for nonnegative convex F.

(b) Let hat ell be the unique affine function with facet averages A_i, so hat ell(e_i)=sum_j A_j-(k-1)A_i. Then V(|F-hat ell|)+sum_i V_i(|F-hat ell|)<=C Delta_W(F), and for t in any fixed compact interior subset the pointwise absolute error is <=C_subset Delta_W(F).

(c) For sufficiently small W, Delta_W(F)>=Delta_W(hat ell).

(d) The moment coefficients e_i(W)=Delta_W(t_i) are smooth on [0,1], e_i(0)=0, and l_i=E'-(k-1)e_i'(0)>0, where E'=sum_i e_i'(0)=J Kbar.

For the certified many-fixed-facet case, (a)--(c) are the projective radial and affine reconstruction bounds of its proof; (d) is the strict medial-center condition at W=0, since e_i'(0)>0 and e_i'(0)/E'<1/(k-1). For arbitrary two fixed weights, the exact Jensen decomposition is Delta_W(F)=sum_i P_i(W) q_i(W) F_i plus a positive weighted integral of the chord gap. The ratios q_i(W) have a strict linear lower bound and positive derivatives at zero. Thus (a), (c), (d) follow directly. For (b), hat ell is ordinary linear interpolation of the endpoints; its nonnegative gap is concave in t, hence any pointwise gap is at most twice its integral. The source density in that Jensen integral has a factor v, which may vanish near W=1. On W<=1/2 it is bounded below, giving (b); on W>1/2 the strict linear slack in (a) controls endpoint sum and hence the gap. This proves all four properties globally for k=2 without a near-equal restriction.

Suppose a cap C_*(1-h) with h=(1-epsilon)h0, 0<epsilon<1/2, is violated for some sufficiently small delta>0. Rescale Z=h u, U=sum u, v=1-hU, W=hU, and normalize the violating test so that

    int v^q Pi_W(F)/J du=1.

Define gamma_j=(Q/J)c_j/h0^2, alpha_j=sqrt(Kbar gamma_j/K); then sum alpha_j=1 and gamma_j=K alpha_j^2/Kbar. Let

    B_j^h=int_(u_j=0,U<=1/h) v^(q+1)
             V(H^(-n-1)F)/V(H(0,t)^(-n-1)) du_-j.

The exact violation is

    1-Loss > (1-h)/(1-epsilon)^2 sum_j gamma_j B_j^h,
    Loss=(1/(Jh)) int v^q Delta_W(F) du.                     (2)

The measures M_i^h with densities v^q A_i du, extended by zero off U<=1/h, have total mass and first moment bounded by a fixed constant, by (a) and (2). Also int v^q Delta_W(F) du<=J h, and S_h=sum gamma_j B_j^h<=2 for h sufficiently small.

## 3. Quantitative tangential rigidity without weak subsequences

We prove a uniform bound

    |M_i^h(Q_b)-M_j^h(Q_b)|<=C sqrt(h)                       (3)

for every translated upper orthant Q_b={u_l>=b_l}, b_l>=0. This quantitative replacement of the earlier weak rigidity is important even when endpoint measures concentrate near zero-weight faces.

Use the physical projective chart T=(X_1,...,X_(k-1)) and u, with X_k=1-hU-sum T. If T is in a fixed compact interior part of S, then for U<=rho/h with sufficiently small fixed rho>0, normalized t differs from T by O(hU) and remains in a compact interior part. For every measurable E in that range, (b) gives

    integral_E F(T,u) du =
       sum_i [1-(k-1)T_i] M_i^h(E) + O(h).                 (4)

Indeed the integrated error of replacing F by hat ell at t is O(h), since v^q is bounded below. Replacing t by T costs at most C h integral U sum A_i on that range, also O(h); replacing unweighted A_i by v^q A_i has the same bound. These errors are uniform in E. No pointwise boundedness of the joint test in the u variables is needed.

For the chosen i,j let o be the uniform point of S, and T_-=o-eta(e_i-e_j), T_+=o+eta(e_i-e_j), where eta=1/[4k(k-1)]. All these points are interior and all the affine coefficients in (4) are between 3/(4k) and 5/(4k). Put G(T)=sum_i [1-(k-1)T_i] M_i^h(Q_b), nonnegative affine on their segment. If U(b)>=rho/(4h), all the masses of Q_b are O(h) by the first moment bound, and (3) is immediate. Otherwise choose a box side length b0=rho/(8 d h). For scale factors alpha,beta in [1/2,3/2], boxes b+[0,alpha b0]^d and b+[0,beta b0]^d lie within U<=rho/h and differ in mass from Q_b by O(h), by the first moment bound. Equation (4) therefore applies to each such integral with error O(h).

Convexity of the physical chart F(T,u), integrated after the substitutions u=b+alpha y,b+beta y at T_-,T_+, respectively, and their midpoint, with alpha+beta=2, gives

    G(o) <= (G(T_-)/alpha^d+G(T_+)/beta^d)/2+C h.

If both G values vanish all masses are zero, so assume positive. Optimizing alpha,beta proportional to the (d+1)st roots of the two G values stays in [1/2,3/2], since their ratio is in [3/5,5/3]. The right side becomes

    [(G(T_-)^(1/(d+1))+G(T_+)^(1/(d+1)))/2]^(d+1)+C h.

The difference from G(o), their arithmetic mean, is at least c (G(T_-)-G(T_+))^2/G(o): divide by G(o), use the uniformly strictly negative second derivative of x^(1/(d+1)) on the resulting compact positive ratio interval, then raise to d+1. Since G(o) is bounded and G(T_-)-G(T_+)=2 eta(k-1)(M_i^h(Q_b)-M_j^h(Q_b)), this proves (3). All errors are quantitative and uniform in b and the allocation.

Let K_h(u)=V(H(0,t)^(-n-1) F_t(u))/V(H(0,t)^(-n-1)), nonnegative convex in u by the affine fixed-t embedding, and define dM_h=v^q K_h du. Since V(F)<=sum_i V_i(F)/k by the simplex uniform convex order, K_h<=C sum_i A_i, so its weighted mass and first moment are bounded. Integrating the affine reconstruction in (b) shows, uniformly for measurable E,

    M_h(E)=sum_i p_i M_i^h(E)+O(h),

where the fixed coefficients p_i are the normalized tangential weighted means of 1-(k-1)t_i, and sum p_i=1 (they need not all be nonnegative). Similarly the normalized permitted measure v^q Pi_W(F)du/J differs in total variation by O(h) from a fixed affine combination of M_i^h whose coefficients sum to one: use (b), and replace H(hU,t) by H(0,t), with cost bounded by the first moments. The latter density has mass one by normalization. Thus (3) gives

    M_h(total)=1+O(sqrt(h)),  |M_h(Q_b)-M_i^h(Q_b)|<=C sqrt(h).  (5)

In particular this holds for every coordinate tail set and hence for integrals of min(u_j,R0) by the layer-cake formula, with error <=C R0 sqrt(h) for every fixed R0>0.

## 4. Quantitative lower bound for the deficit loss

Fix R0>= (d+2)/Kbar (increase it if needed; all constants may depend on it), and V0(u)=sum_j min(u_j,R0). Let L(u)=sum_i e_i'(0) hat ell(e_i)=sum_i l_i A_i>=0 by (d). For U<=L0, a sufficiently large fixed constant, property (c), Taylor expansion and bounded vertex values of hat ell give

    Delta_W(F)/h >= U L(u)-C h sum_i A_i
                  >= V0(u) L(u)-C h sum_i A_i.

For U>L0, the same inequality without the error follows from (a): Delta_W(F)/h>=kappa U Pi_W(F)>=c U sum A_i, which dominates V0 L once L0 is large enough since V0<=d R0 and l_i fixed. Choose h sufficiently small for (c) on U<=L0. Integrate with v^q/J, use (5) for each coordinate truncated first moment, and sum l_i=E'=J Kbar. We obtain

    Loss >= Kbar int V0 dM_h - C sqrt(h),
    1-Loss <= int (1-Kbar V0) dM_h + C sqrt(h).             (6)

This avoids trying to control the untruncated first moment tails of nearly sharp tests. In particular no uniform integrability of the first moments is assumed.

## 5. Quantitative signed marginal inequality on the expanding simplex

We now prove uniformly in the allocation

    int (1-Kbar V0) dM_h <= sum_j gamma_j B_j^h+C h^tau,
    tau=1/(16d).                                            (7)

This is the quantitative version of the scalar marginal-root inequality. We give all estimates, since uniformity across zero and nested scales cannot be inferred merely from weak convergence.

For j with alpha=alpha_j<h^tau, the j-th signed contribution int (alpha-Kbar min(u_j,R0)) dM_h is at most C h^tau, since the total mass is bounded. This includes alpha=0, where it is nonpositive. Otherwise let x0=alpha/Kbar>=h^tau/Kbar, B_j=B_j^h. From S_h<=2 and gamma_j=K alpha^2/Kbar, B_j<=C h^(-2tau). Use a box size b=h^(-1/2), regularizer xi=h^(1/4), and a larger box size

    b'=C_0 b h^(-(2tau+1/4)/d),

with fixed sufficiently large C_0. Then h b' tends to zero, and indeed h b'=O(h^tau): the exponent 1/2-(2tau+1/4)/d is >=tau for d>=1, equivalent to 8d^2-5d-2>=0. For d=1 the boxes in the other variables have dimension zero and are interpreted as evaluation.

For any box of side length l<=b', the trace of the unweighted K_h marginal at x=0 on that box is <=B0=(1+C h b') B_j, because the ratio of the B_j^h weight v^(q+1) H(0,t)^(n+1)/H(hU,t)^(n+1) to the K_h weight is uniformly 1+O(h b') on the box. In particular B0<=2 B_j for small h. Define

    G_l(x)=int_[0,l]^(d-1) K_h(x,y) dy.

For x0<=x<=R0, each such box and the symmetric x-interval [x-x0/2,x+x0/2] lie in the domain for small h; there v^q>=1/2. Jensen in the x variable on that interval and the weighted first moment bound imply

    G_b(x)<=C/x0,
    0<=G_l(x)-G_b(x)<=C/(b x0) <= xi   (b<=l<=b').         (8)

Indeed the second estimate integrates over y outside the smaller box, where U>=b, so its weighted mass is <=C/b; division by interval length x0 gives the bound. The last inequality follows from 1/2-tau>1/4. The first uses the total mass bound. For l<=b use monotonicity of the box integral instead. Thus all the scaling parameters used next, of the form (B0+xi)^(1/d) or (G_b(x)+xi)^(1/d) with x>=x0, have ratios at most C h^(-(2tau+1/4)/d); they are bounded below by xi^(1/d). C_0 was chosen large enough to keep all resulting boxes inside b'. This is noncircular because B0<=2B_j holds for any fixed sufficiently large C_0 for small h.

Let ell(x) be the affine line through (0,(B0+xi)^(1/d)) and (x0,G_b(x0)^(1/d)). For 0<=x<=x0, put theta=x/x0, a0=(B0+xi)^(1/d), a1=(G_b(x0)+xi)^(1/d), s=(1-theta)a0+theta a1. Convexity at the points (0,a0 y),(x0,a1 y), integrated over the box of side b/s, gives

    G_b(x)/s^(d-1)
      <= (1-theta) G_(b a0/s)(0)/a0^(d-1)
           +theta G_(b a1/s)(x0)/a1^(d-1) <= s.

This follows from the trace bound and (8) even if some scaling shrinks the box. Therefore

    G_b(x) <= (ell(x)+xi^(1/d))^d    (0<=x<=x0).

Here ell>=0 and ell<=C h^(-2tau/d); the excess over ell^d is <=C h^((1/4-2tau(d-1))/d), which is O(h^tau). For x0<=x<=R0, apply the same inequality with endpoints 0,x, intermediate x0, scales a0 and (G_b(x)+xi)^(1/d). Solving the resulting root inequality for the latter endpoint gives

    G_b(x)>=ell(x)_+^d-xi.

We have thus obtained a quantitative one-crossing comparison without a global marginal density or approximate joint smoothness assumption.

For the signed j-th contribution, discard x>R0 where the coefficient is nonpositive; outside y box [0,b]^(d-1) the positive contribution is at most C/b by the first moment bound. On the box with x<=R0, replacing the weight v^q by one costs O(h b) since the absolute signed coefficient and the mass there are bounded. Consequently

    int (alpha-Kbar min(x,R0)) dM_h
       <= alpha int_0^R0 (1-x/x0) ell(x)_+^d dx+C h^tau.

To bound the truncated line integral, write ell(0)=a0>0, ell(x0)>=0. If its negative slope gives a root L<=R0, the integral is exactly

    a0^d [L/(d+1)-L^2/(x0(d+1)(d+2))] <= K x0 a0^d.

If the line has nonnegative slope or root L>R0, its ratio to a0(1-x/R0) is nondecreasing on [0,R0). The signed factor has one crossing at x0, so its signed integral is bounded above by the ratio at x0 to the dth power times the signed integral of the comparison hinge. The latter is <=0 because R0>=(d+2)x0. This proves the same upper bound also in that case, with no premise that the marginal trace exceeds its value at x0. Hence the j-th signed contribution is at most

    K alpha x0 (B0+xi)+C h^tau
       <= gamma_j B_j + C h^tau,

since K alpha x0=gamma_j, gamma_j B_j<=2, gamma_j bounded, h b'=O(h^tau), and xi=O(h^tau). Sum over all j, including the small-alpha cases, and use sum alpha=1 to prove (7).

## 6. Positive trace bound and final rate

A uniform positive lower bound on S_h=sum gamma_j B_j^h is needed before converting the additive error to a relative cap improvement. Choose j with alpha_j>=1/d. By (5) the mass of M_h is >=1/2 for small h and its first moment is bounded. Choose fixed R1 sufficiently large that its mass on U<=R1 is >=1/4. With the boxed marginal G_(R1) in this coordinate, its unweighted integral on x in [0,R1] is at least 1/4 (the box contains the indicated simplex and v^q<=1). For a large fixed L>R1, Jensen in x over [L/2,3L/2] gives G_(R1)(L)<=C/L, since v^q>=1/2 there for small h and the weighted mass is bounded. Convexity between 0 and L yields

    1/4 <= int_0^R1 G_(R1)(x) dx
        <= R1 G_(R1)(0)+C R1^2/(2 L^2).

Choose L sufficiently large. Then G_(R1)(0)>=1/(8R1). Its boxed trace is bounded by (1+O(h)) B_j^h, so B_j^h>=c>0. Since gamma_j>=K/(Kbar d^2), we have S_h>=c'>0 uniformly.

By (6) and (7), every violating test in (2) satisfies

    1-Loss <= S_h+C h^tau.

Now choose epsilon=D h0^tau, h=(1-epsilon)h0, with fixed D sufficiently large and h0 small so epsilon<1/2 and h<=epsilon. Then (1-h)/(1-epsilon)^2>=1+epsilon, since (1+epsilon)(1-epsilon)^2=1-epsilon-epsilon^2(1-epsilon)<=1-epsilon<=1-h. The strict violation would force epsilon S_h<C h^tau, impossible for D>C/c'. Thus h is feasible, proving the lower bound in (1). The upper bound is the previous anisotropic hinge expansion. All constants were chosen from fixed dimensions and fixed weights; h0 is comparable to sqrt(delta) uniformly over the entire allocation simplex. This supplies the explicit uniform error exponent.

## 7. Scope and verification

This is a quantitative refinement of the two prior projective theorems, including every allocation with exact zeros and arbitrarily disparate vanishing scales. It uses no new external theorem beyond their established convex-test cap dual and elementary convexity. The exponent 1/(32d) beyond sqrt(delta) is deliberately conservative, not asserted optimal. The stronger O(delta) error for the earlier restricted equal-fixed directions remains valid. The later [Bernstein Hessian-flux theorem](bernstein-hessian-flux-sectors-agent18.md) establishes the same quantitative rate in new strongly unequal open sectors with k=3 or 4 and d=2 or 3 by a direct positive-slack replacement of the medial-center condition. Arbitrary far-from-equal k>=3 fixed weights and full finite-weight capacity remain open. [Scalar Lean checks](../sims/SimplexProjectiveRateAgent18.lean) check the line-ratio identity, quadratic completion, final relative factor and exponent algebra; they do not formalize the analytic estimates. Independent nonauthor review and priority pending; no new count.
