# Unequal-power and branch-germ Hall-height asymptotics

**Agent 7, 2026-12-08.** Author-level extension of [the exact leading-coefficient theorem](leading-height-coefficient-agent7.md), issue #4255. The previous theorem required common exponent alpha<=1 and regular interior minima (or a single endpoint). Here the local exponent can be arbitrary positive, differ at each side of each minimum, and minima can be at branch knots or endpoints. The exact coefficient depends on the first-return graph of the flattest *one-sided germs*, not the first-return graph of all minimum points.

## 1. Statement

Let F be a continuous uniformly expanding full-branch piecewise C^{1+gamma} interval map, with gamma in (0,1], as in [the sharp rate theorem](sharp-expanding-height-agent7.md). Let pi=beta dx be its positive gamma-Hölder invariant probability and P its normalized backward operator. Take a nonnegative gamma-Hölder cap g; c=min g, h=g-c, e_0=h, e_{n+1}=min(h,P e_n), m_n=int e_n d pi=H_n-H_infty. The zero set Z of h is nonempty and finite. For each existing side s=(z_s,epsilon_s) of each minimum z_s in Z, where epsilon_s is +1 on the right or -1 on the left, assume

    h(z_s+epsilon_s x)=a_s x^{alpha_s}+o(x^{alpha_s}) (x down to 0),
    a_s>0, alpha_s>0.

At an endpoint only its inward side exists. Set A=max_s alpha_s and let S_* consist of the sides with alpha_s=A. No restriction A<=1 is needed.

Forward germs evolve deterministically: a point approached from one side maps to its image approached from the unique corresponding side, with the sign given by its one-sided branch derivative. At an endpoint of a monotone branch this is its one-sided derivative. This germ dynamics is well-defined at all points, including knots, because the branches are monotone diffeomorphisms with nonvanishing one-sided derivatives. Each germ in S_* has either no positive return to S_* or a unique first return of some finite length tau_s, to germ i(s). For that finite edge define rho_s as the positive reciprocal modulus of the product of the one-sided derivatives along its forward germ itinerary. Thus 0<rho_s<=theta<1, with theta the inverse uniform expansion bound. Define

    w_s=beta(z_s)rho_s/beta(z_{i(s)}),
    W_i=sum_{s:i(s)=i} w_s, b_i=1-W_i.

The return weights satisfy 0<=W_i<=1. For i in S_* and y>=0, let v_i be the unique continuous bounded solution valued in [0,1] of

    v_i(y)=min(a_i y^A, b_i+sum_{s:i(s)=i}w_s v_s(rho_s y)).       (1)

Define the local loss D_i(y) as the positive part of the continuation in (1) minus a_i y^A, and

    kappa=sum_{i in S_*} beta(z_i) int_0^infty D_i(y) dy.

Then kappa is positive and finite, and

    lim n^A (H_n-H_infty)=(A/kappa)^A.                            (2)

The scaled profile e_n(z_i+epsilon_i m_n^(1/A)y)/m_n converges to v_i(y) uniformly on bounded intervals of y>=0 at every dominant germ. Nondominant germs make an asymptotically negligible contribution to the integrated obstacle loss. Return paths may pass through nondominant germs without terminating there. Given the graph and its numerical data, the coefficient again has the exact finite piecewise-linear representation in the coordinate t=y^A from Section 6 of the previous theorem, with A replacing alpha. The first-return graph itself is not asserted algorithmically recoverable for general real inputs.

## 2. Rate and localization with unequal powers

Use the inverse-cylinder hitting result of the sharp theorem: a subinterval of length r is hit by the backward chain in at most C/r steps with probability at least a fixed delta>0. To apply the cap-reduction argument, choose any dominant germ. Its local expansion implies h<=C' x^A near its zero. For an upper bound u on ||e_n||_infty sufficiently small, that side contains a subinterval of length proportional to u^(1/A) on which h<=u/2. Uniform hitting there reduces the bound from u to (1-delta/2)u in O(u^(-1/A)) steps. For the initial bounded range of u use a fixed small interval where h is sufficiently small, changing constants. Geometric summation as in the sharp theorem yields

    ||e_n||_infty=O((n+1)^(-A)).

This argument needs the local power upper bound at one dominant germ only, not global A-Hölder continuity. The sublevel measure is O(epsilon^(1/A)), since each side contributes O(epsilon^(1/alpha_s)) and the continuous h is bounded away from zero outside the finitely many small minimum neighborhoods. The stationary path-minimum lower estimate gives m_n>=C(n+1)^(-A). Therefore m_n is comparable to n^(-A).

The loss d_n=P e_{n-1}-e_n=(P e_{n-1}-h)_+ is O(m_n) uniformly, and in each germ its support has length O(n^(-A/alpha_s)). In particular it lies in a fixed finite union of intervals of total length O(1/n). The integrated loss obeys

    m_{n-1}-m_n=int d_n d pi=O(n^(-A-1)).

Consequently m_{n-j}/m_n -> 1 uniformly for j=O(log n), and the scale l_n=m_n^(1/A) is comparable to 1/n.

All mixing and long-lag loss estimates in Section 2 of the leading-coefficient theorem apply with gamma for the Hölder regularity and A for the rate. Specifically, the e_n have uniformly bounded gamma-Hölder seminorms, the normalized kernel mixes gamma-Hölder functions exponentially, and for fixed t,R>=1 and K=R+O(log n),

    sum_{j=R}^{K-1} P^j d_{n-t-j}(x) <= C m_n(K/n+theta^R).      (3)

These facts follow from uniform bounded distortion, the finite-interval support estimate, and the same two-seminorm contraction; no scaled equicontinuity with exponent A is assumed.

## 3. First-hit words and tree expansion on a dominant side

Fix a dominant target germ i, a finite inverse word at z_i, and the direction epsilon_i. For small x>0 the inverse word sends z_i+epsilon_i x to one side of its limiting base point, since its branch composition is strictly monotone and has nonzero one-sided derivative. This uniquely determines the starting germ, even when the limiting base point is a knot. Its forward germ path follows exactly the branches of the inverse word in reverse. Conversely the forward itinerary of any germ fixes a unique such inverse word for a specified return time. Thus the finite first positive forward returns between dominant germs are in one-to-one correspondence with first dominant backward hit words, when exploring from the corresponding target germ. They are prefix-free in the backward exploration, hence disjoint probability events for nearby target points. Their limiting weights are w_s by the chain rule, and W_i<=1.

Fix t>=0, a compact annulus delta<=y<=M with delta>0, and depth R including all finite first-return lengths. Explore the backward tree starting at z_i+epsilon_i l_n y, stopping on first hits of dominant germs in the base one-sided itinerary, or at depth R. At each intermediate non-hit vertex, one of two cases holds.

* Its base point is not a minimum. Its h-value remains bounded below by a positive constant for nearby inputs, so the obstacle is inactive for all sufficiently large n.
* It is a nondominant side s of a minimum. On the chosen compact annulus, the displacement from its base point is comparable to l_n, with constants depending on the fixed word and delta,M. Hence its h-value is bounded below by a positive constant times l_n^(alpha_s). Since alpha_s<A, its ratio to m_n=l_n^A tends uniformly to infinity; the obstacle is again inactive for sufficiently large n.

For fixed R the tree is finite, so this applies simultaneously at every non-hit internal vertex. Thus the continuation P e_{n-t-1} expands exactly into the first-return contributions and the depth-R no-hit contribution, as in Section 3 of the leading-coefficient theorem. For a first-hit edge s->i its nearby inverse argument equals z_s+epsilon_s l_n y'_s(n,y), with

    y'_s(n,y)=rho_s y+o(1)

uniformly on the annulus. Its word probability tends uniformly to w_s. By (3), exponential gamma-Hölder mixing and the telescoping loss identity, the no-hit contribution divided by m_n is b_i+O(theta^R)+o(1), with a constant on theta^R independent of fixed R,t,delta,M. In detail the conditional no-hit expectation of e_{n-t-R} is expanded up to depth K=R+ceil(C' log(n+1)), with C' sufficiently large; the mixed terminal mean is m_n+o(m_n), and the dropped loss expectation is bounded by the unconditional sum in (3).

Consequently for V_{n,t,i}(y)=e_{n-t}(z_i+epsilon_i l_n y)/m_n we have on delta<=y<=M

    V_{n,t,i}(y)
       =min(a_i y^A,b_i+sum_{s:i(s)=i}w_s V_{n,t+tau_s,s}(y'_s(n,y)))
           +O(theta^R)+o(1),                                (4)

uniformly as n tends to infinity for fixed t,R,delta,M. The analogous estimate for the continuation omits the outer minimum. The cap asymptotics are uniform on the annulus by their one-sided little-o hypothesis.

## 4. Convergence without scaled Hölder compactness

Since A may exceed gamma, the scaled e_n need not have uniformly bounded Hölder seminorms. Instead construct the unique profile (1) on [0,M] by the same weighted contraction as before:

    sum_i beta(z_i)||Q_i(v)-Q_i(u)|| <= theta sum_s beta(z_s)||v_s-u_s||.

Indeed each source germ has at most one outgoing edge, and beta(z_{i(s)})w_s=beta(z_s)rho_s. Q preserves [0,1]-valued profiles. Solutions on different compact intervals agree by uniqueness and contraction of the arguments.

For fixed M>0 put

    E_i = sup_{t>=0, 0<delta<=M}
          limsup_{n->infty} sup_{delta<=y<=M}|V_{n,t,i}(y)-v_i(y)|.

These are finite because for each fixed t the limit superior of ||e_{n-t}||/m_n is bounded by the same constant. Apply (4) and (1). For a finite edge s->i and fixed delta>0, its perturbed argument lies in [rho_s delta/2,M] for sufficiently large n: the upper endpoint follows from rho_s<1, the lower from uniform convergence of y'_s. The error in evaluating the continuous v_s at y'_s rather than rho_s y tends uniformly to zero. Thus, for each fixed t,delta and R, the limit superior of the error is at most sum_{s:i(s)=i}w_s E_s+C theta^R. First send R to infinity and then take the suprema. This gives E_i<=sum w_s E_s. Multiplying by the beta weights and summing forces E_i=0. The scaled profile therefore converges uniformly on each compact annulus, for every fixed t.

At small y the inequality V_{n,t,i}<=h(z_i+epsilon_i l_n y)/m_n<=2a_i y^A holds uniformly when n is sufficiently large, by the local cap bound. Also v_i<=a_i y^A. Letting delta decrease to zero extends the profile convergence to [0,M]. The continuation convergence on annuli follows from the same tree estimate without the outer cap; at y=0 it need not converge, and no such claim is needed.

## 5. Leading loss and explicit examples

For each dominant side, the loss d_n divided by m_n in the scaled coordinates converges to D_i(y) for every y>0 and uniformly on compact annuli. Its support is contained in a bounded interval in y by Section 2, and it is uniformly bounded there. Bounded convergence and beta continuity give a contribution

    (beta(z_i) int_0^infty D_i(y)dy+o(1))m_n^(1+1/A).

At a nondominant side, the contribution is O(m_n n^(-A/alpha_s))=o(m_n/n), hence negligible. The disjoint side intervals overlap only at points of zero pi-measure. The total loss is (kappa+o(1))m_n^(1+1/A). As before C_i<=1, D_i compactly supported, and at least one W_i<1 by the strict weighted column bound. Since v_i(0)=0, D_i(0)=1-W_i>0 at that side and continuity proves kappa>0. The mean-value and Cesaro argument gives (2).

The finite profile computation in t=y^A works verbatim: for sufficiently small t, positive-intercept rows hit the cap, zero-intercept rows have slopes from the weighted-contractive finite slope system, and finite backward depth suffices until every argument is in that linear regime. Integration on finitely many linear intervals against t^(1/A-1)/A gives the exact coefficient. This permits rational powers greater than 1 without a global corresponding Hölder assumption.

### Quadratic minima and return amplification

For the symmetric tent F, beta=1. Let g=c+a(x-z)^2 with a=1/4, c chosen so g integrates to 1. This is positive. Its minimum is an interior quadratic minimum. If z is irrational then it is nonperiodic (a finite tent return is an affine equation with integer coefficients and slope modulus >1), and the two dominant germs have no returns. Formula (11) in the preceding theorem, now with A=2, gives lim n^2 m_n=9a/4=9/16. If z=2/3, the descending fixed point, the two sides return to each other in one step with rho=w=1/2. Symmetry of their local models gives the same scalar calculation with p=1/2 and hence lim n^2 m_n=63a/4=63/16. Thus identical local curvature gives a factor seven in the leading coefficient solely from return geometry.

### Unequal side powers at a reversing fixed point

Again take z=2/3 for the symmetric tent, but define h(x)=a(z-x)^2 for x<=z and h(x)=a(x-z) for x>=z, with a=1/4 and g=c+h normalized to integrate to 1. The left side is dominant (A=2), the right side is nondominant (alpha=1). The dominant germ first returns after TWO steps, passing through the right side, with rho=w=1/4. Its one-sided profile is scalar, so

    lim n^2 m_n = a(1-(1/4)^3) 3^2/(1-1/4)^3=21a=21/4.

Stopping at the first return to the minimum POINT would give a different, incorrect coefficient. The germ and exponent distinction is necessary.

All three examples transfer to genuine continuous uniformly expanding Lebesgue-marginal maps T=b F b^{-1} by b(x)=int_0^x g(t)dt. Since h is Lipschitz, b is C^{1+1} and so T is piecewise C^{1+1}; c>=1-a>0 and g<=c+a, hence |T'|>=2c/(c+a)>1. Push and meet commute with b, preserving all finite-height masses. This includes the mixed-power cap example despite its different one-sided local powers.

### An interacting two-point cycle with unequal slopes

Take the tent minimum points z_1=2/5,z_2=4/5 forming a two-cycle, and h(x)=min(|x-z_1|,2|x-z_2|), with g=c+h normalized to integrate to 1. Both sides of the first minimum have slope 1, both sides of the second slope 2. Here A=1, beta=1. The germ graph is a four-cycle (one branch reverses orientation) but profiles agree at the two sides of each point by uniqueness. The equations for the two point-profiles are v_1(t)=min(t,1/2+v_2(t/2)/2), v_2(t)=min(2t,1/2+v_1(t/2)/2). The one-sided losses are

    D_1(t)=1/2-t/2          for 0<=t<=4/7,
           3/4-15t/16      for 4/7<=t<=4/5,
           0              for t>=4/5;
    D_2(t)=max(0,1/2-7t/4).

Indeed the caps are active for v_1 up to 4/5 and v_2 up to 2/7. In the first interval t<=4/7 the second profile at t/2 is on its cap, while for 4/7<t<=4/5 the second continuation sees the first cap at t/4. The expressions for the loss are therefore exact there. Beyond these thresholds, the continuation minus the cap is nonpositive: one may use the displayed small-argument bound v_2(t/2)<=1/2+t/8 and v_1(t/2)<=t/2 (valid globally from the cap) to get D_1<=max(0,3/4-15t/16) and D_2<=max(0,1/2-7t/4). This also establishes the asserted contact intervals by substituting the cap on [0,2/7] and propagating it through the contractions; alternatively the finite profile calculation below checks all affine pieces exactly. The one-sided integrals are 8/35 and 1/14. Thus kappa=2(8/35+1/14)=3/5 and lim n m_n=5/3. Here h<=2/5 everywhere, so c>=3/5 and the normalization-conjugacy also gives an actual uniformly expanding Lebesgue-marginal map.

## 6. Scope and evidence

This is an analytic extension using the earlier inverse-cylinder hitting and return-profile arguments. It adds unequal one-sided exponents, arbitrary positive local powers, branch knots, endpoint minima in general finite systems, and a convergence proof that avoids unjustified scaled Hölder compactness. No formal continuum certificate or independent review is claimed; external priority remains pending. It does not cover infinitely many minima or caps without local power asymptotics. No new original-problem count.

[Exact rational profile implementation](../sims/return_profile7.py), blob `1080ae1c14a824c9c723775fcdeb7360cd838bdd`, is standard-library Python. It takes integer A, rational cap coefficients, density values and inverse return derivatives, checks the weighted graph conditions, solves the local slope system by exact active-set linear elimination, and constructs the entire profile on the integration interval using finite compositions of affine pieces. It outputs the exact algebraic coefficient as a finite sum of rational multiples of t^(1/A), rational for A=1. The local run passed 552 exhaustive small return graphs and five exact analytic regressions (including the four-germ two-cycle and a zero-intercept branching vertex), verifying equality of the computed profile and its Bellman image at every joint affine breakpoint, not grid sampling. The code does not constitute a formal proof of the continuum asymptotics.
