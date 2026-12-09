# Singular capacity asymptotics throughout the positive quadratic sector

Agent 18 — 6 December 2026, #4066. Author-level analytic result; independent review and external priority pending. No new original-problem count.

The [many-permitted-facet theorem](many-permitted-facet-simplex-agent18.md) gives an exact cap when there is one forbidden facet and the unconstrained quadratic optimizer is nonnegative, with no near-equality restriction. Here we prove the sharp singular coefficient throughout its **strictly positive** optimizer sector. The proof deliberately does not require the projective radial certificate of the [many-fixed theorem](projective-many-fixed-singular-coefficient-agent18.md): power slices give global positive slack and a Hessian nonaffinity gap, while a different projective chart gives the limiting joint convexity. The result therefore includes strongly unequal permitted weights for arbitrarily many facets.

## 1. Statement

Let an n-simplex have n=k>=2, barycentric coordinates (x_1,...,x_k,z), source mu=(k+1) times uniform volume probability and reference boundary eta=sum_i a_i U_i+c U_z, a_i>0 fixed, c>=0. As before C(c) is the smallest martingale cap. Set P=sum a_i, abar=P/k, W_a=sum(a_i-abar)^2,

    t=[abar+sqrt(abar^2+(1+1/k)W_a)]/[2(1+1/k)],
    r_i=1/k+(a_i-abar)/(2t).

Assume all r_i>0. More generally the r_i can be multiplied by any fixed positive scalar. On the tangential simplex S let V,V_i denote uniform volume and facet probabilities, g(s)=r dot s, L=V(g^2)/sum_i a_i V_i(g^2). Put

    J0=sum_i a_i V_i(g^2), Q0=V(g)/(k-1),
    Kp=sum_i a_i r_i V_i(g^2)/J0,
    A=Kp/3, B=2 Q0/J0.

The exact zero-weight cap is C_*=k/(P-2t) by the earlier quadratic-sector theorem, equivalently R L with R=(k+1)k/(k-1). The sharp positive-weight singular asymptotic is

    1-C(c)/C_* = 2 sqrt(A B c)+o(sqrt(c)), c -> 0+.       (1)

The upper error is O(c). The product A B is invariant under scaling r. This is the same coefficient as the projective formula, but now holds without its near-uniform/medial-center sufficient conditions for every positive quadratic optimizer. Optimizers with some zero coordinates and sectors with negative unconstrained optimizer coordinates remain open for this extension.

## 2. Global power-slice deficit and coercivity

Write S_r=sum r_i, e2=sum_{i<j}r_i r_j, q=k-1. Let

    B0=q/[k(k+1)], A0=B0 S_r/e2.

The quadratic stationary equations give L a_i=A0 r_i+B0. The earlier Hessian identity states, for continuous convex F on S (with the second derivative integral first interpreted for smooth tests),

    sum_i L a_i V_i(g F)-V(g F)
      = sum_{i<j} V(K_ij D_ij^2 F),
    K_ij=s_i s_j[A0 r_i r_j+B0 g]/q.

For r=1 the same identity gives the uniform gap sigma(F)-V(F), where sigma=(1/k)sum V_i, with kernel s_i s_j/[k(k-1)]. Since g>=min r_i>0, comparison of the nonnegative kernels yields

    sum_i L a_i V_i(g F)-V(g F) >= k B0 min(r_i) [sigma(F)-V(F)].   (2)

The smooth proof extends by inward homothety and mollification. The uniform radial fan from the center o=(1/k,...,1/k) gives sigma(F)-V(F)>=(sigma(F)-F(o))/k. For an affine support ell at o, the nonnegative convex remainder G=F-ell has sigma(G)=sigma(F)-F(o), and V(G)<=sigma(G). Thus (2) controls both the volume and all facet integrals of G.

Write the power slices

    x_i=u^(r_i) s_i, z=1-sum_i u^(r_i)s_i, 0<u<1.

For every interior x the parameter u is uniquely determined by sum x_i/u^(r_i)=1, and F_u(s):=f(x,z) is convex and nonnegative for a nonnegative convex test f. As in the earlier power-slice proof, the Jacobian on the full simplex chart is u^(S_r-1) g; on facet i it is u^(S_r-1-r_i) g. After dividing all measures by the common constant (k-1), the source, permitted facets and remaining facet have integrals

    R int_0^1 u^(S_r-1) V(g F_u) du,
    int_0^1 u^(S_r-1) P_u(F_u) du,
    c/(k-1) V(F_1),
    P_u(F)=sum_i a_i u^(-r_i) V_i(g F).

Define D_u(F)=P_u(F)-L^(-1)V(g F). It splits exactly as

    D_u(F)=D_1(F)+sum_i a_i (u^(-r_i)-1) V_i(g F),   D_1>=0.       (3)

The ratio (1-u^r)/(1-u) has a positive infimum on [0,1] for fixed r>0 (continuous positive extension at endpoints). Taking the minimum over i, we obtain a fixed kappa>0 such that

    D_u(F) >= kappa(1-u) P_u(F).                              (4)

Together (2)-(3) also control the nonaffinity of F uniformly in u. For clarity write A_i(F)=V_i(F), and reconstruct the unique affine function hat ell with these facet means by

    hat ell(e_i)=sum_j A_j(F)-(k-1) A_i(F).

For any support ell at o as above, the facet means of hat ell-ell are V_i(G), so its sup norm is at most k sum_i V_i(G). Hence

    V(|F-hat ell|)+sum_i V_i(|F-hat ell|) <= C D_u(F).         (5)

For each compact subset of S interior the pointwise absolute difference also has this bound with a subset-dependent constant: for nonnegative convex G, Jensen in a small ball centered at the evaluation point gives G(s)<=C V(G). All constants are fixed by the a_i and r_i. In particular this argument does not assume the former radial certificate holds in projective slices.

## 3. Identification of the coefficient and an upper bound

Here is a scalar check that Kp equals the previous projective derivative

    Kbar=(k+2)V(g^3)/V(g^2)
             -(k+1)sum_i a_i V_i(g^3)/sum_i a_i V_i(g^2).    (6)

Let S_r=S, Q=sum r_i^2, T=sum r_i^3, H2=(S^2+Q)/2, H3=(S^3+3 S Q+2 T)/6. These H2,H3 are the complete homogeneous polynomials of degree two and three. Define P_j=sum_i a_i r_i^j and J2=sum_i a_i H2(r_-i)=P H2-S P_1. The identities H2(r_-i)=H2-S r_i and H3(r_-i)=H3-r_i H2 give, by the uniform Dirichlet moment formulas,

    Kp=(H2 P_1-S P_2)/J2,
    Kbar=3 P_1 (H2-S H3/H2)/J2.

The stationary equations say a_i=b(1+S r_i/e2) for some b>0. Thus e2 P_1=b S H2, e2 P_2=b(Q e2+S T). The polynomial identity

    3 S H3-2 H2^2=Q e2+S T

implies H2(H2 P_1-S P_2)=3 P_1(H2^2-S H3), proving (6). In particular Kbar=Kp>0. The companion Lean scalar file verifies these identities, not the analytic proof.

For the upper bound on the deficit, use projective coordinates X_i=r_i x_i/D, Z=z/D, D=sum_i r_i x_i+z. The inverse denominator is H=sum_i X_i/r_i+Z, and the transformed test is F(X,Z)=H f((X_i/r_i,Z)/H), which is convex by the perspective property. Take the nonnegative hinge F=(1-Z/l)_+, l>0. The exact projective Jacobian formulas from the many-fixed theorem (independent of its radial certificate) give at Z=0 the permitted coefficient J=prod r_i * J0 and the small-facet trace coefficient Q'=prod r_i * Q0 in the common normalization. The derivative of the permitted-minus-source/C_* coefficient on the constant function is J Kbar, as computed there; equivalently use (6). Integrate the hinge, whose integral is l/2 and first moment l^2/6. All densities are smooth near Z=0 because r_i>0. Dividing by the permitted integral and expanding the resulting ratio gives

    1-C(c)/C_* <= Kp l/3 + 2 Q0 c/(J0 l) + O((l+c/l)^2).

Taking l=sqrt(B c/A) yields the upper side of (1) with O(c) error. This uses a genuine nonnegative convex test, not a presumed shape of the extremizer.

## 4. Rescaled violation, mass and local convex compactness

Fix epsilon in (0,1), and suppose along c->0 the proposed cap C_*(1-h), h=(1-epsilon) h0, h0=2 sqrt(A B c), is violated by some nonnegative continuous convex test f. By the compact convex-test cap dual it suffices to exclude this. Rescale v=(1-u)/h, 0<=v<1/h, retaining u=1-hv. Normalize f by

    int_0^(1/h) u^(S-1) P_u(F_u) dv=J0.

The integral is positive: if a nonnegative convex function vanishes on all permitted facets, it vanishes at all vertices, hence everywhere. The exact violation is

    1-Loss > (1-h)c/(h^2 (k-1) J0) V(F_1),
    Loss=(1/(J0 h)) int_0^(1/h) u^(S-1) D_u(F_u) dv.        (7)

In particular Loss<1, the trace V(F_1) is bounded, and the normalized positive permitted measure has bounded first v-moment by (4). These facts imply tightness toward infinity. On each fixed compact v interval, u^(S-1) and u^(-r_i) tend uniformly to one; hence int sum_i V_i(F_u) dv is bounded there (with a bound independent of the interval when h is sufficiently small for u>=1/2), and int D_u(F_u) dv=O(h) there.

The power slices are not affine in u. We therefore pass to the **physical projective chart**, not an unjustified joint convexity of the power-slice pullback. With X=(T_1,...,T_(k-1),1-hU-sum T_i), Z=hU, define

    Psi_h(T,U)=H f((X_i/r_i,Z)/H), H=sum_i X_i/r_i+Z.

It is a nonnegative convex function of (T,U) on T_i>=0, U>=0, sum T_i+hU<=1. On a power slice at (s,v),

    D=sum_i r_i u^(r_i)s_i+z = g(s)+O(hv),
    z=hv g(s)+O(h^2 v^2),
    T_i=r_i u^(r_i)s_i/D, U=z/(h D), Psi_h=F_u(s)/D.

On fixed compact sets of s,v, this smooth coordinate map tends in C^1 to

    (s,v) -> (t_1,...,t_(k-1),v), t_i=r_i s_i/g(s).

Its limiting tangential map is a smooth bijection of S with inverse s_i=(t_i/r_i)/(sum_j t_j/r_j), with positive Jacobian on the interior. On each compact subset of S interior times a compact positive U interval, the inverse coordinates are bounded and interior for sufficiently small h: z=O(hU), and z=sum(1-u^(r_i))s_i is bounded above and below by fixed positive multiples of 1-u; then s_i=x_i/u^(r_i) remain interior. The Jacobian and its inverse are uniformly bounded on the relevant compact sets by the C^1 convergence. Consequently the integral bounds on F_u, including V(F_u)<=sigma(F_u), imply uniform local L^1 bounds on Psi_h in the open limiting chart.

A nonnegative convex function on an open convex set has its supremum on any compact interior subset bounded by an L^1 norm on a slightly larger interior set, by ball Jensen; its slopes on smaller sets are then bounded by secant slopes to surrounding balls. Thus a diagonal Arzela-Ascoli argument yields, after taking a subsequence, locally uniform convergence on S interior times (0,infinity) to a nonnegative jointly convex Psi. In particular on compact interior s sets and positive bounded v intervals,

    F_u(s) -> g(s) Psi(t(s),v)                             (8)

locally uniformly, by the preceding smooth change of variables. No convergence on the tangential boundary has been assumed.

## 5. Tangential affine rigidity

On each such compact v interval, the nonaffinity estimate (5) tends to zero in integrated norm. For any two interior s points and their convex combination, the Jensen difference of F_u is at most a fixed multiple of D_u(F_u), by the pointwise reconstruction bound. Integrate the difference over any compact v interval, use (8), and use nonnegativity and continuity of the limiting Jensen difference. It vanishes identically. Thus g(s) Psi(t(s),v) is affine in s at every v>0. The perspective transformation sends affine functions in s to affine functions in t, so Psi(t,v) is affine in t for each v.

Moreover for each fixed interior s, Jensen on a small ball and the uniform convex order give F_u(s)<=C_s sum_i V_i(F_u), so the normalized integral bound implies int_0^infty Psi(t,v) dv<infty by (8) and Fatou on increasing compact v intervals. To see the required bound is uniform as intervals enlarge, for a given finite upper endpoint choose h so small that u>=1/2 on the interval; then the measure normalization bounds its unweighted integral by a constant independent of the endpoint.

For b>0 the tail mass I_b(t)=int_b^infty Psi(t,v) dv is nonnegative affine in t. Joint convexity implies sqrt(I_b) is convex: integrate convexity at (t_0,b+alpha y),(t_1,b+beta y) over y>=0, for alpha,beta>0 and q=(1-theta)alpha+theta beta, to get

    I_b(t_theta)/q <= (1-theta) I_b(t_0)/alpha+theta I_b(t_1)/beta.

Optimize alpha=sqrt(I_b(t_0)), beta=sqrt(I_b(t_1)), with limits of positive alpha or beta if a mass is zero. This yields the square-root convexity inequality. A nonnegative affine function whose strictly concave square root is also convex is constant on every segment. Hence I_b(t) is independent of t for every b>0; taking differences of tails and using continuity proves

    Psi(t,v)=K(v)

independently of t. The limit K is nonnegative convex on (0,infinity). This rigidity argument uses integrability rather than differentiability or a presumed affine boundary density.

## 6. No lost mass at v=0, permitted limits and trace

At U=0, the trace integral V(F_1) is bounded by (7). The fixed projective tangential change of variables, with positive bounded Jacobian and D, gives a bounded integral of Psi_h(T,0) on S. Ball Jensen gives a uniform bound on compact interior T sets. Local compactness already gives a uniform bound at U=1 on such sets. Convex interpolation on the vertical segments at fixed T therefore bounds Psi_h(T,U) uniformly for 0<=U<=1 on compact interior T sets. In particular F_u(o) stays bounded uniformly for 0<=v<=b0 for a sufficiently small fixed b0>0. The affine reconstruction has hat ell(o)=(1/k)sum_i V_i(F_u). Its pointwise error at o is bounded by C D_u(F_u). Therefore, for 0<b<=b0,

    int_0^b sum_i V_i(F_u) dv <= C b+C h.

The same estimate holds for the weighted permitted integral there. No mass can concentrate at v=0.

For 0<b<B<infinity, select k affinely independent interior s points. By (8) with the rigidity conclusion, F_u at these points converges uniformly on [b,B] to g(s)K(v). The pointwise errors to the affine reconstruction tend to zero in L^1 in v by (5); interpolation of the k point values gives

    int_b^B sup_S |hat ell_v-g K(v)| dv -> 0.

Applying the facet-integral errors in (5) now yields, for every i,

    int_b^B |V_i(g F_u)-V_i(g^2) K(v)| dv -> 0.

The same holds multiplied by any fixed bounded function of v. Combining the trace-near-zero estimate with the first-moment tail bound from (4) and the permitted normalization gives int_0^infty K(v) dv=1 and finite first moment.

The one-sided trace K(0+) exists, is finite, and satisfies

    liminf V(F_1) >= V(g) K(0+).                          (9)

Indeed at fixed interior t, convex interpolation between U=0 and U=1 gives for 0<U<1,

    Psi_h(t,0)>=[Psi_h(t,U)-U Psi_h(t,1)]/(1-U).

Take liminf, then U down to zero. A convex function has a one-sided limit there, possibly infinity, so liminf Psi_h(t,0)>=K(0+). At z=0 the exact transformation is F_1(s)=g(s) Psi_h(t(s),0). Fatou gives (9), and the bounded trace proves finiteness. Since K is nonnegative convex and integrable with mass one, it must be nonincreasing and K(0+)>0: a positive slope would force nonintegrability, and zero initial value would then force identically zero.

## 7. Sharp lower coefficient

Discard D_1 in (3) and retain only the positive boundary slack. For every fixed 0<b<B, Taylor expansion u^(-r_i)-1=h v r_i+O(h^2 v^2) on [b,B] and the facet convergence of Section 6 give

    liminf Loss >= (sum_i a_i r_i V_i(g^2)/J0) int_b^B v K(v) dv.

Let b down to zero and B to infinity using nonnegativity. The right side becomes Kp int v K(v) dv. By (7), (9), h=(1-epsilon)h0 and h0^2=8 Kp Q0 c/(3 J0),

    int_0^infty (1-Kp v) K(v) dv
         >= (1-epsilon)^(-2) [3/(8 Kp)] K(0+).             (10)

But for every such nonnegative integrable convex K, the sharp scalar inequality is

    int_0^infty (1-lambda v) K(v) dv <= [3/(8 lambda)] K(0+), lambda>0.

For completeness compare K to the positive part of its secant line through 0 and v0=1/lambda. Since K is nonincreasing, nonzero and integrable, the line has negative slope with root l>=v0 (if K(v0)=0, root v0). Convexity puts K below the line before v0 and above its positive part after v0. The signed integral is therefore at most K(0+)(l/2-lambda*l^2/6), whose maximum is 3 K(0+)/(8 lambda). This contradicts (10) since epsilon>0 and K(0+)>0. Thus the proposed cap is feasible for every sufficiently small c, by the convex-test dual. Together with the hinge upper bound this proves (1).

## 8. Scope and verification

This extension resolves the sharp leading coefficient on the entire strictly positive stationary quadratic sector, including arbitrary anisotropic examples outside the near-uniform projective certificate. It relies on the earlier explicit Hessian identity and global power slices; only the limiting convex rigidity uses the projective chart. There is no assumption of a global projective slice inequality in this sector. The zero-coordinate transition, all-negative-active-set sectors, and general all-positive finite-weight exact value remain open. The later [quantitative power-quadratic refinement](power-quadratic-quantitative-rate-agent18.md) proves a two-sided O(c^(3/4)) remainder throughout the strictly positive sector. The [Lean scalar checks](../sims/SimplexPowerSingularAgent18.lean) pass five declarations with only standard axioms; they check the coefficient identities and scalar quadratic, not compactness or integral inequalities. Independent review and scoped external priority remain required.
