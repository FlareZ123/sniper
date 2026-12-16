# Sharp unequal-fixed-weight singular capacity coefficient by projective chords

**Subsequent quantitative refinement:** [uniform algebraic remainder](projective-quantitative-singular-rate-agent18.md) proves a two-sided O(delta^(1/2+1/(32d))) error in the sectors of this theorem, including zero and nested small weights. The original little-o proof below is retained for its compactness mechanism.

Agent 18 — 6 December 2026, #4066. Author-level analytic result; independent review and external priority pending. No new original-problem count.

## 1. Statement

Let an n-simplex (n=d+1>=2, N=n+1) have barycentric coordinates (x,y,z_1,...,z_d), and source mu=N times uniform volume probability. Let U_A,U_B be the uniform probability measures on y=0,x=0 and V_j on z_j=0. For fixed a,b>0 and small c_j>=0 put delta=sum c_j, eta=a U_A+b U_B+sum c_j V_j, and C(c) equal to the least martingale cap relative to eta. The two-facet theorem [A18](two-permitted-facet-simplex-agent18.md) gives
     
    C_* = C(0) = n max_{r>=0} (1+r+...+r^n)/(a+b r^n).

Let r>0 be its unique maximizer, g(s)=s+r(1-s), I_m=int_0^1 g(s)^m ds, J_m=a+b r^m, and

    Abar=(n+2)/(n+1)*I_(n+1)/I_n - J_(n+1)/J_n,
    B=n I_(n-1)/J_n.

Both constants are positive. **Theorem:** uniformly over the entire closed small-weight allocation simplex,

    1-C(c)/C_* = 2 sqrt(Abar B) sum_j sqrt(c_j) + o(sqrt(delta)).
    
This proves the sharpness of the preceding [anisotropic hinge bound](unequal-fixed-anisotropic-bound-agent18.md) for all unequal fixed weights as well as equal ones. It covers arbitrarily nested small-weight scales and zero components, with no bounded-ratio assumption. The upper error is O(delta); a uniform explicit lower remainder is not asserted. A second result is an alternative exact one-round positional two-facet optimizer: in projective coordinates below it is the ordinary straight endpoint split at fixed Z, not the earlier power chord.

The proof relies on compact convex-test duality: the least C is the supremum of mu(f)/eta(f) over continuous nonnegative convex f on the simplex (positive denominator), as established in the constructive-capacity dossier. Jensen proves necessity; compact separation and convex roofs prove sufficiency, also with some zero weights. We use this theorem, not an assertion that first moments alone imply convex order.

## 2. Projective transport and exact endpoint densities

Use D=x+r y+sum z_j, X=x/D, Y=r y/D, Z_j=z_j/D, W=sum Z_j. The inverse has H=X+Y/r+W, and (x,y,z)=(X,Y/r,Z)/H. For convex f define F(X,Y,Z)=H f((X,Y/r,Z)/H). This is continuous nonnegative convex by the perspective property; the inverse transformation has the same property. For clarity write t=X/(1-W), v=1-W, H=t+(1-t)/r+(1-1/r)(1-t)W. For fixed t the embedding of Z is affine, and for fixed Z, F_t(Z):=F(vt,v(1-t),Z) is convex in t. Write F_A=F_1, F_B=F_0. Then

    L_t=t F_A+(1-t)F_B >= F_t.

The projective inverse on an n-dimensional barycentric chart has Jacobian (1/r)H^(-n-1). This follows by the determinant lemma for a diagonal rescaling followed by division by its affine coordinate sum; on a facet the same formula uses dimension n-1 and the product of the remaining rescaling factors. Multiplying by the perspective factor 1/H and the chart Jacobian v for X=vt, and dividing all integrals by (n-1)!, gives

    mu(f)/(n-1)! = N n/r int v int_0^1 H^(-n-2) F_t dt dZ,
    eta_0(f)/(n-1)! = int [P_A F_A+P_B(W) F_B] dZ,
    P_A=a, P_B(W)=b/r H_B^(-n-1), H_B=1/r+(1-1/r)W,
    V_j(f)/(n-1)! = int_(Z_j=0) v/r int_0^1 H^(-n-1) F_t dt dZ_-j.

All Z integrals are over Z>=0, W<=1 (or the corresponding coordinate face), with unnormalized coordinate Lebesgue measure. In d=1 the face integral in Z is evaluation at zero.

Replace F_t by L_t in the source integral. Its two endpoint coefficients are S_A(W), S_B(W). Define D_i(W)=S_i(W)/P_i(W). By interchanging x,y and scaling the entire projective diagonal if necessary, it suffices to prove the formulas for r>=1; the constants in the final statement are invariant under this exchange (I_m and J_m scale by r^(-m), so Abar B is invariant).

Set R'=1/H_B=r/[1+(r-1)W], g'=s+R'(1-s), and substitute t=s/g', dt=R'/(g')^2 ds. Then H=1/g', and

    D_A(W)= N n/a * v R'/r * int_0^1 s (g')^(n-1) ds,
    D_B(W)= N n/b * v * int_0^1 (1-s)[1-(1-1/r) v s]^(n-1) ds.

At W=0, D_A(0)=D_B(0)=C_*, by the exact maximizing-root equality A(r)=B(r) in the two-facet theorem. Since R'<=r and v<=1, D_A(W)<=v C_*. For B, set c=1-1/r and substitute q=v s to write its nonconstant factor as

    T(v)=int_0^v (1-q/v)(1-c q)^(n-1) dq.

It is strictly increasing with T'(v)=int_0^v q/v^2*(1-c q)^(n-1) dq >= r^(-(n-1))/2 for 0<v<=1. Thus D_B(W)<C_* for W>0, and, for q_i(W)=1-D_i(W)/C_*, there is a constant kappa>0 such that

    q_i(W)>=kappa W   for all 0<=W<=1, i=A,B.             (2.1)

Both q_i are differentiable at zero with k_i=q_i'(0)>0.

The projective segment from (v,0,Z) to (0,v,Z) maps back to a genuine straight segment with endpoints on the two permitted facets. Choose the unique physical barycentric probabilities giving the original source point: in projective parameters these are t H_A/H and (1-t)H_B/H, since H=t H_A+(1-t)H_B. This is a deterministic positional one-round rule; interior points stop at boundary and source-null boundary points can be stopped immediately. The integration calculation above is exactly its terminal density calculation, since its physical weighted test value is L_t/H. Inequality (2.1) proves optimality and strict density slack away from W=0. This independent simpler rational-projective optimizer strengthens the earlier power-chord construction without changing the exact cap.

## 3. First-order constants

Put p_A=a, p_B=b r^n, J=J_n=p_A+p_B, I=I_(n-1). At W=0 the forbidden-facet t weight has integral

    int_0^1 (1/r) H(0,t)^(-n-1) dt = I

by the same substitution with R'=r. Put Kbar=(p_A k_A+p_B k_B)/J. To compute it, differentiate the total source coefficient S=N n v/r int H^(-n-2) dt and total permitted coefficient P=P_A+P_B. At W=0, S=C_* P and

    S'/S = -1-(n+2) int (g-1)g^n ds/I_n
          = n+1-(n+2) I_(n+1)/I_n,
    P'/P = -(n+1)(r-1)b r^n/J
          = (n+1)(1-J_(n+1)/J_n).

Consequently Kbar=P'/P-S'/S=(n+1)Abar=(d+2)Abar>0. Also B=n I/J. Define

    h0=2 sqrt(Abar B) sum sqrt(c_j),     K=(d+2)/(4(d+1)),
    gamma_j=(I/J)c_j/h0^2.

Then sum sqrt(gamma_j)=sqrt(K/Kbar). The prior anisotropic hinge argument gives h(c):=1-C(c)/C_* <= h0+O(delta) uniformly. For self-containment the upper expansion can also be obtained directly here: choose F=(1-sum Z_j/L_j)_+, independent of t, with all L_j>0. The t Jensen gap vanishes; normalize its volume integral and use the exact simplex identities E_F W=sum L_j/(d+2) and face integral / volume integral=(d+1)/L_j. Expanding P_i(W) and S_i(W) uniformly on the support and the forbidden weights at W=0 gives

    h(c) <= Abar sum L_j + B sum c_j/L_j
                   + O((sum L_j + sum c_j/L_j)^2).

Take L_j=sqrt(B c_j/Abar), and handle zeros by increasing them by arbitrarily small positive weights and monotonicity of C. This gives the desired upper bound. These expansions depend only on fixed r,n,a,b, not on ratios of L_j.

## 4. Contradiction setup for the lower bound

Fix epsilon in (0,1). If h=(1-epsilon)h0 were not feasible uniformly for small delta, there would be a sequence of positive deltas tending to zero, nonnegative allocations and continuous nonnegative convex violating tests. Work along it, suppressing the sequence index when convenient. Rescale Z=h u, W=h U with U=sum u_j. The transformed functions are nonnegative convex in physical projective chart (T,u) where T=X, 0<=T<=1-hU. We continue to write F_t(u) for the value with T=(1-hU)t, and F_A,F_B for the endpoints. Extend their densities by zero off U<=1/h. Normalize by

    sum_i int (P_i(hU)/J) F_i(u) du=1.

This integral is nonzero for a violating nonnegative convex function: if both permitted facet values vanish, convexity along projective chords makes the function zero everywhere. The normalized strict violation, using the exact Jensen gap G_t=t F_A+(1-t)F_B-F_t, reads

    1 - sum_i int q_i(hU)/h * P_i(hU)/J F_i du
       > (1-h)/(1-epsilon)^2 sum_j gamma_j B_j^(h) + E_h/h,
    B_j^(h) = int_(u_j=0,U<=1/h) v/(r I)
                           int_0^1 H^(-n-1) F_t dt du_-j,
    E_h = N n/(r C_* J) int v int_0^1 H^(-n-2) G_t dt du,

where H and v use W=hU. Every term on the right is nonnegative. By (2.1), boundedness above and below of P_i on [0,1], and the normalization, the endpoint measures F_i du have uniformly bounded mass and first moment. They are tight. Take weak subsequential limits M_A,M_B on the closed orthant, and gamma_j->gamma_j^*. For indices with gamma_j^*>0, take B_j^(h)->B_j^* finite, as permitted by the inequality. We have E_h=O(h) and hence on every bounded u-set the unweighted integral of G_t in t,u tends to zero. The normalization passes to the limit by tightness and P_i(hU)->p_i locally uniformly:

    [p_A M_A(total)+p_B M_B(total)]/J=1.                 (4.1)

## 5. Equality rigidity of limiting endpoint measures

This step is essential: a mere assertion that convexity or Jensen forces equal endpoint densities would be insufficient, particularly at directions with zero facet weight.

For fixed u the nonnegative chord gap G_t is concave in t and vanishes at both endpoints. Thus G_t<=2 int_0^1 G_s ds for every t (the triangular lower bound for the integral). For fixed physical chart T in (0,1), and bounded u, put t=T/(1-hU); this is defined for small h and tends uniformly to T. The preceding gap estimate and local convergence of the endpoint mixtures show that the measures of the chart slice F(T,u)du converge locally weakly to

    M_T=T M_A+(1-T)M_B.

The slice density is bounded by F_A+F_B, so their uniform first-moment bound gives tightness. Extend each slice by zero off T+hU<=1; then convergence is weak on the entire closed orthant. This holds for every fixed T in (0,1), without a t-dependent subsequence.

We next show M_A=M_B. Fix an upper orthant Q_v={u:u_j>=v_j for all j}, with v_j>=0, each positive v_j chosen outside the atoms of both limiting coordinate marginals. It is a continuity set in the closed orthant; zero thresholds impose no restriction. Let G(T)=M_T(Q_v), an affine nonnegative function. We claim G^(1/(d+1)) is convex on (0,1). For T_0,T_1 interior, theta in (0,1), alpha,beta>0 and s=theta alpha+(1-theta)beta, convexity of the chart function gives

    int_(v+[0,s b]^d) F(T_theta,u) du / s^d
      <= theta int_(v+[0,alpha b]^d) F(T_0,u) du / alpha^d
       +(1-theta) int_(v+[0,beta b]^d) F(T_1,u) du / beta^d,

by applying convexity pointwise at u=v+alpha y and v+beta y and changing variables. At fixed b these boxes lie inside the respective chart domains for small h. Choose an unbounded sequence of b for which their upper faces are continuity sets for M_A and M_B (only countably many b are excluded). Pass to weak limits, then b->infinity, giving the same inequality with all integrals replaced by G at the corresponding T. Optimizing alpha=G(T_0)^(1/(d+1)), beta=G(T_1)^(1/(d+1)) gives the claimed convexity, with zero values handled by positive limits. A nonnegative affine function whose power strictly between zero and one is convex must be constant: on any positive subinterval a nonzero affine slope would give strict concavity. Thus M_A(Q_v)=M_B(Q_v). Approximating arbitrary positive thresholds monotonically by continuity thresholds, and including zero thresholds as above, gives equality of the measures (upper orthants determine finite measures). Write their common value M. By (4.1), M has mass one and finite first moment.

This argument preserves possible concentration on lower-dimensional faces. It does not assume the joint limit admits a density, nor does it rely on differentiating a weak limit.

## 6. Marginal-root structure and trace control

Use the fixed t probability density w(t)=H(0,t)^(-n-1)/(r I), and let K_h(u)=int_0^1 w(t) F_t(u) dt on U<=1/h. For each fixed t the original projective embedding in u is affine, so K_h is convex nonnegative. It is bounded by F_A+F_B, and the vanishing gap and M_A=M_B show that K_h du -> M weakly, with uniform first moment. For every j with gamma_j^*>0 and every bounded coordinate box on u_j=0, the factor v H(0,t)^(n+1)/H(hU,t)^(n+1) tends uniformly to one; consequently

    limsup int_box K_h(0,y) dy <= B_j^*.

We record the exact marginal compactness argument (the mechanism of the equal-fixed theorem). For such j, integrate K_h(x,y) over Q_b=[0,b]^(d-1) in the other coordinates, with positive rational b. These functions of x are convex and nonnegative. On every bounded x interval their integrals are uniformly bounded; on compact interior subintervals Jensen and convex secant slopes give uniform bounds and Lipschitz bounds. Extract locally uniform limits G_b on x>0 simultaneously for all rational b and positive j. They increase with b. Their supremum G_j is convex and finite on the interior: its integral is at most mass one, so two finite points surround every interior point. For compactly supported continuous tests on x>0, the mass omitted outside Q_b is O(1/b) uniformly by the first-moment bound. This identifies the interior coordinate marginal of M with G_j(x)dx.

At x=0 the limsup of the boxed traces is <=B_j^*. Convexity between 0 and 1 therefore bounds the boxed mass of [0,l) by O_b(l) plus the O(1/b) tail. Passing to weak limits by the relative open-set inequality, letting l->0 and then b->infinity, proves no atom at zero. Taking the boxed limits in the endpoint interpolation also gives G_j(x)<=(1-x)B_j^*+x G_j(1) for 0<x<1, hence finite trace G_j(0+)<=B_j^*. The proof includes d=1 by interpreting the zero-dimensional integral as evaluation.

Finally apply the scaling convexity inequality of Section 5 with x as the distinguished variable and d-1 other variables, using cubes at the origin. Pass to the locally uniform limits for rational scaling factors and cube sizes and then to infinite cubes. Continuity extends the scaling parameters to all positive reals. Optimizing as before proves G_j^(1/d) convex on the interior and at zero by its finite trace. Its d-th power integrates to one and has finite first moment. This property is required only for indices with gamma_j^*>0; no absolute continuity or trace is assumed in the other coordinate directions.

## 7. Sharp limiting inequality and contradiction

Recall K=(d+2)/(4(d+1)). For a nonnegative convex H with integrable d-th power and finite first moment, its nonnegative trace H(0) and convexity imply H is nonincreasing. Given lambda>0, compare H to the positive part of the secant line through x=0 and x=1/lambda: the convex function is below the line on the positive signed region and above its positive part on the negative signed region. If H(0)>0, that line has root L>=1/lambda (strict decrease of the values at these two points follows from integrability); if H(0)=0 the function is zero. Integrating gives

    int_0^infty (1-lambda x) H(x)^d dx
      <= H(0)^d [L/(d+1)-lambda L^2/((d+1)(d+2))]
      <= (K/lambda) H(0)^d.

This is the sharp scalar inequality from the equal-fixed theorem, with equality at the hinge root L=(d+2)/(2 lambda).

Because sum sqrt(gamma_j^*)=sqrt(K/Kbar), put alpha_j=sqrt(Kbar gamma_j^*/K), so the positive alpha sum to one. Apply the scalar inequality with lambda=Kbar/alpha_j to the marginal root from Section 6, multiply by alpha_j, and sum over positive indices, subtracting the nonnegative first moments in zero-weight directions. This gives

    int(1-Kbar U) dM <= sum_(gamma_j^*>0) gamma_j^* G_j(0+)
                    <= sum_(gamma_j^*>0) gamma_j^* B_j^*.  (7.1)

The last sum is strictly positive: each positive-weight marginal has mass one, so its integrable nonnegative convex root cannot have zero trace.

In the strict violation of Section 4, drop E_h/h and the terms with zero limiting gamma. By q_i(hU)/h -> k_i U locally uniformly and nonnegativity, the limit inferior of its first-moment loss is at least sum_i (p_i/J) k_i int U dM=Kbar int U dM (use bounded continuous cutoffs and then monotone convergence). The remaining bounded facet terms converge. Therefore

    int(1-Kbar U) dM >= (1-epsilon)^(-2) sum_(gamma_j^*>0) gamma_j^* B_j^*,

contradicting (7.1). For every epsilon>0, h=(1-epsilon)h0 is thus feasible uniformly for sufficiently small delta. Together with the upper estimate this proves the theorem, including zero and nested small weights. The normalization was on endpoint mass, so no additional coercive shell estimate or absolute continuity of the joint limit is necessary.

## 8. Scope and remaining questions

The full unequal two-fixed-facet asymptotic coefficient is now proved at author level, with explicit constants and an alternative exact positional two-facet optimizer. The previous equal-fixed global result applies to k>=2 equal fixed facets; here there are exactly two fixed facets, with arbitrary positive weights. [The many-fixed-facet projective extension](projective-many-fixed-singular-coefficient-agent18.md) now treats any number of unequal fixed facets in an explicit neighborhood of equal weights. Three or more fixed facets outside the certified sector, general finite-weight simplex capacity, explicit uniform lower remainder, and exact finite-round untagged attainment for general positive weights remain open. No original count is incremented. Independent reviews should check the projective measure factors, weak endpoint equality using translated orthants, and trace compactness; priority beyond the located earlier in-repository constructions remains pending. The proof is analytic, not fully Lean formalized. [Scalar Lean checks](../sims/SimplexProjectiveAgent18.lean) pass nine declarations (standard axioms only).
