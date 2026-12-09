# Singular capacity asymptotics with many unequal fixed simplex facets

**Subsequent quantitative refinement:** [uniform algebraic remainder](projective-quantitative-singular-rate-agent18.md) proves a two-sided O(delta^(1/2+1/(32d))) error in the sectors of this theorem, including zero and nested small weights. The original little-o proof below is retained for its compactness mechanism.

Agent 18 — 6 December 2026, #4066. Author-level analytic result; independent review and external priority pending. No new original-problem count.

The [two-fixed-facet projective theorem](projective-unequal-singular-coefficient-agent18.md) resolves arbitrary two fixed weights. This manuscript extends the method to any number of fixed facets in an explicit neighborhood of equal fixed weights, and gives a checkable more general criterion. The essential difference is that the limiting tangential simplex now has dimension k-1 rather than one: the Jensen equality argument must be replaced by a radial convex-order gap and a genuinely multidimensional weak rigidity argument.

## 1. Statement

Let an n-simplex have N=n+1=k+d barycentric coordinates (x_1,...,x_k,z_1,...,z_d), k>=2,d>=1, and source mu=N times uniform volume probability. The reference boundary is eta=sum_i a_i U_i+sum_j c_j V_j, where U_i is the uniform probability on x_i=0, V_j on z_j=0, a_i>0 fixed and c_j>=0 small, delta=sum c_j. Let C(c) be the least martingale cap. Set p=d+1, R=N n/(k-1). On the tangential simplex S of k barycentric coordinates let V,V_i^S be its uniform volume and facet probabilities (use zero-dimensional facet evaluation for k=2).

For g(s)=r dot s, r>=0, sum r_i=k, let L be the maximum of V(g^p)/sum_i a_i V_i^S(g^p). This is an explicit ratio of complete homogeneous polynomials; equivalently the candidate C_*=R L=n max h_p(r)/sum a_i h_p(r_-i). Choose a positive maximizing r. Define

    Kbar=(n+2) V(g^(p+1))/V(g^p)
            -(n+1) sum_i a_i V_i^S(g^(p+1))/sum_i a_i V_i^S(g^p),
    A=Kbar/(d+2),
    B=(d+1)/(k-1) * V(g^(p-1))/sum_i a_i V_i^S(g^p).

Put rho=1/[400 k(n+3)] and delta_fixed=rho^2/[4 k^(d+4)]. If for some a>0, all a_i/a are in [1-delta_fixed,1+delta_fixed], then r exists, is strictly positive and unique, C(0)=C_*, A,B>0, and, uniformly over all small-weight allocations,

    1-C(c)/C_* = 2 sqrt(A B) sum_j sqrt(c_j) + o(sqrt(delta)).       (1)

The upper error is O(delta); a uniform explicit lower rate is not asserted. The result holds more generally whenever the positive stationary affine optimizer satisfies the projective radial certificate in Section 3. At equal a_i=a, r=1, Kbar=1, B=(d+1)/[k(k-1)a], recovering the global equal-fixed theorem. For k=2 the earlier projective theorem removes all fixed-weight restrictions.

## 2. Exact projective densities and matching at the edge

Let D=sum_i r_i x_i+sum_j z_j, X_i=r_i x_i/D, Z_j=z_j/D, W=sum Z_j, v=1-W, t_i=X_i/v, H=W+v sum_i t_i/r_i. The inverse is (x_i,z_j)=(X_i/r_i,Z_j)/H. Replace f by its perspective F(X,Z)=H f((X_i/r_i,Z)/H), a continuous nonnegative convex function. For fixed t, the embedding Z -> (v t,Z) is affine; write F_t(Z) for this restriction. For fixed Z, F_t is convex on S.

The projective Jacobian in a barycentric chart of dimension m is the product of its diagonal inverse rescaling factors divided by H^(m+1); the perspective contributes another H^-1. With the chart change X=v t and the uniform probability normalizations, divide all integrals by the common positive constant (n-1)! prod_i(1/r_i)/(k-2)!. Then the exact source, permitted and forbidden coefficients acting on t tests are respectively

    S_W(F)=R v^(k-1) V(H^(-n-2) F),
    P_W(F)=v^(k-2) Pi_W(F),
    Pi_W(F)=sum_i a_i r_i V_i^S(H^(-n-1) F),
    Q_W(F)=v^(k-1)/(k-1) V(H^(-n-1) F).

The source and permitted coefficients are integrated in d variables Z; Q is integrated over the corresponding Z_j=0 coordinate facet in d-1 variables. This includes d=1. These formulas follow directly by applying the determinant lemma in the full simplex chart and each facet chart; on permitted facet i the product of inverse rescaling factors omits 1/r_i and its Jacobian in t has power v^(k-2). The same projective change as in the two-fixed theorem is therefore exact, not a local approximation.

Define the factored deficit functional

    Delta_W(F)=Pi_W(F)-(R/C_*) v V(H^(-n-2)F).

At W=0, transform t_i=r_i s_i/g(s), H=1/g. The Jacobian on S is prod r_i/g^k and on facet i it omits r_i and uses denominator g^(k-1). This shows that Delta_0(t_j)=0 for every j: both terms reduce, after factoring prod r_i r_j, to the stationary affine moment equation

    sum_i a_i V_i^S(g^(p-1) s_j) = V(g^(p-1) s_j)/L.

The equality follows by differentiating the homogeneous ratio at a positive normalized maximizer; the multiplier for its sum constraint is zero by homogeneity.

## 3. Projective radial certificate and an explicit neighborhood

Write e_j(W)=Delta_W(t_j), E(W)=sum_j e_j(W), and m_j(W)=e_j(W)/E(W) for W>0. Our sufficient certificate is the following, uniformly on 0<W<=1:

* e_j(W)/W has a positive lower bound for every j, and m_j(W)<1/(k-1) with a uniform strict gap;
* for every i, with min/max over the closed tangential simplex or its indicated facet,

    min_(t_i=0) a_i r_i H^(-n-1)
      -(R/C_*) v max_S H^(-n-2) * (k-1)/k * m_i(W) > eta_0 >0.   (2)

The expressions extend continuously to W=0 using the derivatives of e_j. Thus this is a finite-dimensional check on a compact interval, not a condition on unspecified convex tests. For algebraic r and a_i, the moment functions can be evaluated as rational functions: transform the t simplex with effective coefficients R_i=1/[W+(1-W)/r_i], using H=1/(R dot s) and the projective chart Jacobian, and expand the resulting integer-degree Dirichlet moments. The extrema of H are at vertices; min/max indices are fixed by the ordering of r. Hence the certificate is also a real-algebraic sufficient test.

To prove its consequences, for any nonnegative convex F on S let ell be an affine support at m=m(W) and G=F-ell>=0, G(m)=0. The radial cone integration from m gives

    V(G) <= (k-1)/k sum_i m_i V_i^S(G).

Indeed the cone to facet i has volume fraction m_i; along its radial coordinate lambda from m to the boundary, convexity gives G<=lambda G_boundary and the mean of lambda under radial density proportional to lambda^(k-2) is (k-1)/k. Consequently (2) gives

    Delta_W(F) >= E(W) F(m)+eta_0 sum_i V_i^S(G).                (3)

Since m is inside the simplex spanned by the facet centroids b_i=(1-e_i)/(k-1) (here e_i is a coordinate unit vector), let q_i=1-(k-1)m_i. These sum to one, are uniformly bounded below by a positive constant, and m=sum_i q_i b_i. The affine identity V_i^S(ell)=ell(b_i) yields

    sum_i q_i V_i^S(F)=F(m)+sum_i q_i V_i^S(G).

As all V_i^S(F)>=0, (3) and boundedness of the density coefficients prove, for a fixed kappa>0,

    Delta_W(F) >= kappa W Pi_W(F).                              (4)

The same argument retains the stronger bound eta_0 sum_i V_i^S(G), independent of W. Integrating Delta>=0 establishes C(0)<=C_* by the convex-test dual; the boundary-layer hinge f=[e g(x)-sum z]_+ as e->0 gives C(0)>=C_* by the beta-integral argument in [the many-permitted theorem](many-permitted-facet-simplex-agent18.md). Thus equality is exact. At W=0, the moment annihilation and strict radial bound give equality only for affine F, so the positive affine optimizer is unique: for another nonnegative affine g', apply the inequality at W=0 to the convex perspective F(t) corresponding to g'^p/g^(p-1) in s. Its convexity follows from the power perspective and positive affine denominators. Equality forces F affine; in t coordinates F is a positive constant multiple of (g'/g)^p, a power of an affine function, so g'/g is constant. The same conclusion follows from the sharp power inequality and strict radial comparison in the earlier many-permitted theorem.

Here is an explicit verification of the certificate near equal weights. Normalize a=1. The uniform moment gap estimate of the many-permitted theorem gives for every maximizing r

    ||r-1||_2^2 <= 2 delta_fixed k^(d+4) <= rho^2/2.

For reference, the radial fan from the uniform center gives sigma(g^p)-V(g^p)>= (p-1)||r-1||^2/[k^2(k-1)], where sigma=(1/k)sum V_i^S; the constant test and weight bounds give V(g^p)/sigma(g^p)>=(1-delta_fixed)/(1+delta_fixed), and sigma(g^p)<=k^p. Combining yields the displayed bound. Thus r is positive and |r_i-1|<=rho, |a_i-1|<=rho, |R/(k C_*)-1|<=rho (the last follows from 1/[k(1+delta_fixed)]<=L<=1/[k(1-delta_fixed)]).

For 0<=W<=1, H^-1 in [1-rho,1+rho] and |H'|<=2rho. For integer m<=n+2, elementary binomial bounds with (n+3)rho<1/4 give |H^-m-1|<=2m rho and |(H^-m)'|<=4m rho (the latter uses H^(-m-1)<2). Differentiate e_j. At equal weights e_j'=1. Use sum_i V_i^S(t_j)=1 and V(t_j)=1/k: the permitted derivative differs from zero by at most 8(n+1)rho; the source derivative's v derivative differs from one by at most 5(n+2)rho and its H derivative by at most 8(n+2)rho. Hence |e_j'-1|<=theta=25(n+3)rho<=1/(16k). By e_j(0)=0,

    (1-theta) W <= e_j(W) <= (1+theta) W,
    m_i <= (1+3 theta)/k,
    q_i >= (1-3(k-1)theta)/k >0.

The first coefficient of (2) is >=(1-rho)^(n+3)>=1-(n+3)rho. The second is <=(1-1/k)(1+2(n+3)rho)(1+3 theta) <= (1-1/k)(1+4 theta) <=1-3/(4k). The gap is >=1/(2k). This proves the certificate with an explicit positive neighborhood and all constants independent of W. Restoring a scales the deficit by a.

## 4. First-order constants and upper coefficient

Put J=Pi_0(1), Q=V(H(0,t)^(-n-1))/(k-1). Both positive. Transform t back to s at W=0 as above:

    J=prod r_i sum_i a_i V_i^S(g^p),
    Q=prod r_i V(g^(p-1))/(k-1).

The derivative at zero of the full deficit on the constant function satisfies

    derivative[P_W(1)-S_W(1)/C_*]_(W=0) = J Kbar.

Indeed S'/S= n+3-k-(n+2) V(g^(p+1))/V(g^p), P'/P=n+3-k-(n+1) sum a_i V_i^S(g^(p+1))/sum a_i V_i^S(g^p). Their difference is Kbar. By (4), Kbar>0. In particular A=Kbar/(d+2), B=(d+1)Q/J.

Take the t-independent nonnegative convex hinge F(Z)=(1-sum Z_j/L_j)_+, with L_j>0 small. Its volume integral is prod L_j/(d+1)!, its normalized W moment sum L_j/(d+2), and its coordinate-face-to-volume integral ratios are (d+1)/L_j. In the exact coefficient formulas, Taylor expansion in W on the support thus gives the upper bound on the deficit

    h(c)=1-C(c)/C_* <= A sum L_j+B sum c_j/L_j
                      +O((sum L_j+sum c_j/L_j)^2).

The remainder is uniform in all ratios of L_j; the support has W<=sum L_j and the coefficient functions have bounded second derivatives near zero. Choose L_j=sqrt(B c_j/A) and for zeros use monotonicity after adding arbitrarily small positive weights. This proves h(c)<=h0+O(delta), h0=2 sqrt(A B) sum sqrt(c_j).

## 5. Compactness of nearly sharp tests

Fix epsilon in (0,1). If h=(1-epsilon)h0 failed the convex-test cap inequality for arbitrarily small delta, take a sequence of nonnegative continuous convex violating tests, rescale Z=h u, U=sum u, W=hU, v=1-hU. Normalize

    int v^(k-2) Pi_W(F)/J du=1.

The permitted integral is positive: a convex function vanishing on all permitted facets vanishes at all vertices, hence everywhere. Set K=(d+2)/(4(d+1)), gamma_j=(Q/J)c_j/h0^2, so sum sqrt(gamma_j)=sqrt(K/Kbar). The violation gives

    1-(1/(Jh)) int v^(k-2) Delta_W(F) du
         > (1-h)/(1-epsilon)^2 sum_j gamma_j B_j^(h),          (5)
    B_j^(h)=int_(u_j=0,U<=1/h) v^(k-1)
                         V(H^(-n-1)F)/V(H(0,t)^(-n-1)) du_-j.

All right terms nonnegative. By (4), the normalized permitted measure has bounded first moment. Since every coefficient in Pi_W is bounded above and below by positive constants, the weighted measures

    dM_i^(h)=v^(k-2) A_i(u) du,    A_i(u)=V_i^S(F_t(u)),

extended by zero off U<=1/h, have uniformly bounded mass and first moment. They are tight. Extract weak limits M_i and gamma_j->gamma_j^*. For indices with gamma_j^*>0 take B_j^(h)->B_j^* finite. The same inequality gives int v^(k-2) Delta_W(F) du=O(h).

For each u define the unique affine function hat ell_u having facet means A_i(u). Its vertex values are

    hat ell_u(e_i)=sum_j A_j(u)-(k-1) A_i(u).

Indeed its mean on facet i is the mean of its other k-1 vertex values. Its coefficients are measurable without selecting a support plane. Use any support ell at m(W) as in (3). The facet means of hat ell_u-ell are V_i^S(G), so its sup norm is at most k sum V_i^S(G). Radial comparison bounds V(G) by sum V_i^S(G). It follows from (3) that

    V(|F-hat ell_u|)+sum_i V_i^S(|F-hat ell_u|)
           <= C_1 Delta_W(F).                               (6)

At every t in a compact interior subset of S the pointwise absolute error is also bounded by C_2 Delta_W(F), with C_2 depending only on the subset: Jensen over a small relative ball centered at t bounds G(t) by its volume integral divided by the ball volume. In addition for W sufficiently small,

    Delta_W(F) >= Delta_W(hat ell_u).                         (7)

Indeed Delta_W(F)=Delta_W(ell)+Delta_W(G), the latter >=eta_0 sum V_i^S(G); while |Delta_W(hat ell_u-ell)|<=sum_j |e_j(W)| sup|hat ell_u-ell|<=C_3 W sum V_i^S(G), by e_j(0)=0 and bounded derivatives. Choose W<=eta_0/C_3. Thus there is no need to replace a positive remainder by an uncontrolled signed affine error after dividing by h.

## 6. Tangential weak rigidity in arbitrary dimension

Use physical chart coordinates T=(X_1,...,X_(k-1)) and u, with X_k=1-hU-sum T. For a fixed interior point T of the tangential simplex S (write T_k=1-sum T_i), on every bounded u-set its normalized t coordinates are (T_1/v,...,T_(k-1)/v,1-sum T_i/v), tending uniformly to T. The pointwise interior bound following (6) and the affine reconstruction show that F(T,u)du converges locally weakly to the finite signed measure

    M_T=sum_i [1-(k-1)T_i] M_i.

Indeed the integrated error on compact u is O(h), and the difference between affine values at t and T is O(h U sum A_i). As the left measures are nonnegative, M_T is nonnegative; by affine continuity the same is true on all boundary T. In particular at the centroid b_i of facet i, M_T=M_i.

Fix a translated upper orthant Q_b={u:u_i>=b_i}, where every positive threshold b_i is outside the atoms of the coordinate marginals of all M_i; zero thresholds impose no restriction. Then T->M_T(Q_b) is nonnegative affine. By convexity in the physical chart (T,u), for interior T_0,T_1 and 0<lambda<1, and positive alpha,beta, q=lambda alpha+(1-lambda)beta, the integrals of F over boxes b+[0,q l]^d at T_lambda obey

    integral/q^d <= lambda integral_(b+[0,alpha l]^d,T_0)/alpha^d
                    +(1-lambda) integral_(b+[0,beta l]^d,T_1)/beta^d.

Apply convexity to u=b+alpha y,b+beta y and change variables. Fixed boxes lie in the chart domains for small h. Choose l->infinity along continuity sizes for all M_i (only countably many excluded), pass to local weak limits at fixed l and then monotone limits of the nonnegative M_T. Optimizing positive alpha,beta as the (d+1)st roots of the two limiting masses, using positive limits if zero, shows T->M_T(Q_b)^(1/(d+1)) is convex on S interior. Since it is the strictly concave power of a nonnegative affine function, the affine function must be constant (restrict to any line between differing values). Thus all M_i(Q_b) are equal by evaluating at b_i's via affine continuity. These upper orthants determine finite measures by monotone approximation of arbitrary thresholds, so M_i=M for every i. This proves equality rigidity even when the joint limit has singular components on zero-weight coordinate faces.

The measure v^(k-2) Pi_W(F) du converges weakly to J M: on each bounded u-set H->H(0,t) uniformly, (6) replaces F by hat ell_u with vanishing L1 error, and the affine combination of all limiting M_i is M. Outside bounded sets the measure is tight by the first moment bound. The normalization therefore gives M(total)=1, and it has finite first moment.

## 7. Trace compactness and sharp lower coefficient

Let K_h(u)=V(H(0,t)^(-n-1) F_t(u))/V(H(0,t)^(-n-1)). This is nonnegative convex in u because the fixed-t embedding is affine. Uniform boundedness of the t weight and V(F)<=sigma(F) imply K_h<=C sum_i A_i. Consequently v^(k-2) K_h du has bounded first moment, and (6) plus M_i=M give its weak limit M. For positive limiting gamma_j and any bounded box on u_j=0, the weights in B_j^(h) converge uniformly to the fixed t weight, so limsup of the unweighted K_h trace integral there is <=B_j^*.

The following elementary compactness argument, included to clarify the singular-limit issue, recovers the scalar inequality for M. Integrate K_h(x,y) on cubes [0,b]^(d-1) in other variables. On bounded x intervals the integrals have uniform L1 bounds because v^(k-2)->1 on bounded sets; the convex nonnegative functions have uniform local bounds and slopes on interior x intervals. Extract locally uniform limits for rational b; these increase to a finite convex marginal density G_j on x>0. The uniform first-moment tail O(1/b) for weighted measures identifies this with the marginal of M on the interior. The boxed trace limsup <=B_j^* and convex interpolation between x=0 and x=1 bound the boxed mass of [0,l) by O_b(l) plus the O(1/b) tail; first l->0 then b->infinity gives no atom at zero by the relative open-set inequality. The same interpolation gives G_j(0+)<=B_j^*. To obtain root convexity, apply the box scaling argument of Section 6 to the d-1 integrated variables, pass first to locally uniform rational-box limits then b->infinity, and optimize the positive scale factors. Thus H_j=G_j^(1/d) is convex, including zero by the finite trace. This works for d=1 with no integrated variables and only for positive limiting gamma_j, without assuming joint absolute continuity.

The scalar signed-moment inequality (proved by the one-crossing secant and completing the quadratic in the [equal-fixed theorem](global-singular-weight-coefficient-agent18.md)) states for such an integrable nonnegative convex root H,

    int_0^infty (1-lambda x) H(x)^d dx <= (K/lambda) H(0)^d.

Apply with lambda=Kbar/alpha_j, alpha_j=sqrt(Kbar gamma_j^*/K), multiply by alpha_j and sum positive indices (the alpha sum to one). Subtract the nonnegative first moments in zero-weight directions. This yields

    int(1-Kbar U) dM <= sum_(gamma_j^*>0) gamma_j^* G_j(0+)
                    <= sum_(gamma_j^*>0) gamma_j^* B_j^*.      (8)

The sum is strictly positive since every positive-weight marginal has mass one and its nonnegative integrable convex root cannot have zero trace.

In (5), the deficit is nonnegative globally. On bounded u use (7) and expand

    Delta_W(hat ell_u)/h=sum_i [e_i(hU)/h] hat ell_u(e_i).

Each affine vertex measure converges locally to M, even though its finite-h density can be signed; its total variation on compact sets is bounded by k sum_i A_i. Thus for any nonnegative compact cutoff its weighted integral converges to sum_i e_i'(0) times int cutoff U dM. This sum is J Kbar by Section 4 (Delta_0(1)=0). Since the full deficit is nonnegative, increasing the cutoffs proves

    liminf (1/(Jh)) int v^(k-2) Delta_W(F) >= Kbar int U dM.

Drop terms with zero limiting gamma_j in (5), pass to limits, and obtain int(1-Kbar U)dM >= (1-epsilon)^(-2) sum positive gamma_j^* B_j^*, contradicting (8). This proves (1) uniformly over all allocations. No passage from barycenter matching alone to convex order, or assumption of density for a singular weak limit, is used.

## 8. Scope

This gives the exact leading coefficient for arbitrarily many unequal fixed weights in an explicit neighborhood, and for every positive stationary optimizer satisfying (2) and the stated positive moment/medial-center certificate. It uses the projective diagonal and the strict radial gap, not a new unproved global power inequality. The prior arbitrary two-fixed-facet result is unrestricted; The later [positive Bernstein Hessian-flux certificates](bernstein-hessian-flux-sectors-agent18.md) cover additional strongly unequal open sectors with k=3 or 4 and d=2 or 3, with uniform algebraic remainder; arbitrary far-from-equal fixed weights remain open. For d=1 the later [positive quadratic-sector theorem](power-quadratic-singular-coefficient-agent18.md) removes the near-equality/projective radial conditions whenever the stationary optimizer is strictly positive. General full positive-weight exact capacity remains open; the preceding quantitative refinement gives an explicit lower remainder in the projective sectors. No new original count. The companion scalar Lean file checks the coefficient, projective and affine-reconstruction identities; it does not formalize the compactness or integral inequalities.
