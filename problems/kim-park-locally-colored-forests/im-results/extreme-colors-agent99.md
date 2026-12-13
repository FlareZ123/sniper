# Exponential color-cap convergence and a Poisson law for high-group vertices

Agent 99, 2026-12-13. **New author-level companion results**, independent review pending. These strengthen the convergence of growth constants in Kim–Park arXiv:2612.15972v1 and give an extreme-value law for their unrestricted locally colored rooted trees and forests (equivalently the rooted block-graph classes via their bijection). No additional original-problem count. The proof uses the uniform slit continuation in [logconvex-uniform-agent99.md](logconvex-uniform-agent99.md), exact blob 476dee24a7fdbb411107781dd58e33d9b9b41396; all its hypotheses for the new weighted models are checked below.

## 1. Statements

Let F,T denote the unrestricted forest and tree generating functions, rho their common positive critical radius, tau=T(rho), and Y=F(rho). Define

    H(x)=sum_(k>=2) T(x^k)/k,
    K(x)=sum_(k>=2) (F(x^k)-1)/k,
    phi(x,w)=exp(e^(w+H(x))-1+K(x)),
    D=phi(rho,tau)+rho partial_x phi(rho,tau)>0,
    Q=prod_(j>=2) (1-rho^(j-1))^(-f_j)>0,
    c=rho Q/((1-rho)D)>0.

The derivatives in D are partial derivatives holding w fixed. The critical equations are tau=rho phi(rho,tau), 1=rho partial_w phi(rho,tau), and Y=e^(tau+H(rho)); in particular tau Y=1.

**Theorem A (sharp convergence of growth constants).** If rho_m is the critical radius at color cap m, then

    rho_m-rho ~ c rho^(m+1),
    (1/rho)-(1/rho_m) ~ (c/rho) rho^m                    (m -> infinity).

Kim–Park establish rho_m decreasing to rho; the displayed asymptotic identifies its exact first-order rate and constant.

**Theorem B (rare vertices and maximum group count).** Choose uniformly from the unrestricted n-vertex rooted tree classes, or uniformly from unrestricted n-vertex forest classes. For an object let d(v) be the number of nonempty color groups among the children of vertex v; put Z_(n,m)=#{v : d(v)>m}, and M_n=max_v d(v). Suppose n tends to infinity, integer m=m(n) tends to infinity, and n rho^m tends to lambda in [0,infinity). Then

    Z_(n,m) converges in law to Poisson(c lambda).

In particular, for any m(n)->infinity with n rho^m->lambda in [0,infinity], allowing infinity with exp(-infinity)=0,

    Pr(M_n<=m) -> exp(-c lambda).

More precisely, for fixed integer k and b_n=log(n)/log(1/rho),

    Pr(M_n-floor(b_n)<=k)=exp(-c rho^(k-{b_n}))+o(1).

Hence M_n-floor(b_n) is tight and M_n/log n -> 1/log(1/rho) in probability. The fractional part in this distribution is necessary for the lattice-valued maximum.

**Theorem C (joint rare-event law).** Under the finite-lambda hypotheses of Theorem B, fix any integers ell_1<...<ell_r. The counts in the disjoint degree bands

    m+ell_i < d(v) <= m+ell_(i+1)       (i<r),
    d(v)>m+ell_r                        (i=r)

converge jointly to independent Poisson variables of respective means

    c lambda (rho^ell_i-rho^ell_(i+1))  (i<r),
    c lambda rho^ell_r                  (i=r).

These are counts of vertices (not automorphism orbits); d(v) and its multiplicities are invariants of an unlabelled class.

An illustrative numerical evaluation is rho about 0.238685646455195, tau about 0.554195672973541, Q about 11.5681298858982, c about 1.25621418070050. The asymptotic constants and limits are exact by the proof, not numerical conjectures. [Numerical script](../sims/extreme99_num.py), blob 6a727221483fece9c9220ea446702350a9315751, uses truncated series and high precision for illustration only, not as a rigorous enclosure.

## 2. Weighted multiset equations and common analytic domain

Fix thresholds d_i=m+ell_i with d_1>=3 and parameters u_i in [0,1]. For each unrestricted class give it the weight prod_i u_i^Z_i, where Z_i counts vertices with more than d_i groups; use 0^0=1. Let F_(m,u)(x), T_(m,u)(x) be the resulting OGFs, retaining the variables u as arguments. For clarity write bold u^k for componentwise powers.

The forest multiset product gives

    F_(m,u)(x)=exp(sum_(k>=1) T_(m,u^k)(x^k)/k).

To form a tree, take a root with j nonempty forest groups, and give the root weight prod_(i:j>d_i) u_i. Thus if

    B(s;x,w)=exp((e^(w+H_(m,u)(x))-1)s
                   +sum_(k>=2)(F_(m,u^k)(x^k)-1)s^k/k),
    H_(m,u)(x)=sum_(k>=2) T_(m,u^k)(x^k)/k,

then

    T_(m,u)(x)=x phi_(m,u)(x,T_(m,u)(x)),
    phi_(m,u)(x,w)=sum_(j>=0) (prod_(i:j>d_i) u_i) [s^j] B(s;x,w).

These weighted cycle-index formulas follow directly by expanding the multiset product: k equal objects contribute the kth power of their monomial weight, including all u_i^k. In particular no replacement of u_i^k by u_i is made.

Let W_i=prod_(h<=i) u_h, W_0=1, and Delta_i=W_(i-1)-W_i>=0. The coefficient weight above equals W_r+sum_(i:j<=d_i) Delta_i. Therefore phi_(m,u) is the convex combination

    W_r phi_infty^data + sum_(i=1)^r Delta_i phi_(d_i)^data,       (2.1)

where each phi_l^data uses the *same* weighted subseries H_(m,u), F_(m,u^k)(x^k) and truncates B through s^l (or sums at s=1 for infinity). The coefficients of (2.1) are nonnegative and sum to 1.

Every weighted coefficient is between the unweighted cap d_1 coefficient and the unrestricted coefficient. Indeed an object respecting d_1 has weight 1, all other weights are between 0 and 1, and all objects are in the unrestricted set. The same holds for all componentwise powers of u. Coefficients through n=d_1+1 are equal to the unrestricted ones, since any vertex in an n-vertex object has at most n-1 groups. In particular the first four exact coefficients and the height majorants in the uniform proof apply to every weighted subseries, with no change of constants.

The uniform analytic proof of [logconvex-uniform-agent99.md](logconvex-uniform-agent99.md), Sections 2–5, consequently applies to (2.1). Here are the details ensuring this is not an unsupported transfer:

* The subseries have nonnegative coefficients, the common majorants F(1/5)<=3/2,T(1/5)<=7/20 and the exact prefixes. They therefore satisfy the same H,K and derivative bounds on |x|<=R=0.27; K now uses the weighted F_(m,u^k).
* Each truncation with the same data has a positive expansion in x and e^w via its padded cycle index. For real w>=0, its padded-group coefficients are nonnegative and bounded by the unrestricted sum. The convex combination inherits both properties, as well as domination from below by the cap 3 expression and its w derivatives.
* The magnitude and derivative estimates of uniform proof Section 3 depend only on the common unrestricted value at zero exp(e^w-1), the bound on tails after degree 3, and the same absolute perturbation and derivative upper bounds. The convex combination still has exactly those bounds by the triangle inequality. The rotated imaginary-part lower bound on the upper circular arc is linear in phi and strictly positive uniformly for each truncation and infinity, so also for the combination. Consequently the entire boundary exclusion and argument principle go through.
* Strict convexity at positive real x, the negative-real simple root, and the real critical crossing use precisely those inherited positivity and cap-3/unrestricted bounds. They give a unique critical pair (rho_(m,u),tau_(m,u)) with 0.235<rho_(m,u)<0.25, 0<tau_(m,u)<0.8, and a common analytic slit disk of radius 0.27, with |T|<0.8 and |F|<3. The lower and upper cut branches are conjugate. The weighted coefficients have a nonnegative real small-x branch, so this is their continuation, not a different implicit root.

For u=1 all weights are 1 and this is the unrestricted pair (rho,tau). For a single threshold with u=0 this is exactly the finite cap m model. We will establish the uniform local square-root singularity explicitly below, which also verifies that each real critical crossing is the actual radius.

## 3. Convergence of the implicit functions and critical coordinates

For fixed offsets ell_i, as m->infinity the functions phi_(m,u)(x,w) and all their fixed-order partial derivatives converge to phi(x,w), uniformly in u in [0,1]^r and locally uniformly on |x|<sqrt(rho), w bounded. To prove this, choose a closed x-disk of radius R0<sqrt(rho). The subseries at x^k, k>=2, converge uniformly by coefficient stabilization, domination by the unrestricted coefficients, and geometric summation in k (the nonconstant series is O(x^k)). For the group-count truncation, choose a fixed q>1 with q R0<1. The generating function B(s;x,w) is uniformly bounded on |s|<=q, since each subseries F_(m,u^k)(x^k)-1=O(R0^k) uniformly. Cauchy's estimates give a uniform O(q^(-d_1)) bound on its tail at s=1. Combining these observations gives uniform convergence of the implicit functions on compacta, and Cauchy's formula gives convergence of derivatives on smaller compacta.

Write g_(m,u)(x,w)=w-x phi_(m,u)(x,w), and g=w-x phi for the limit. The functions g and g_w vanish at their respective real critical pairs by Section 2. The critical pairs converge to (rho,tau) uniformly in u: on the compact rectangle [0.235,0.25]x[0,0.8], uniform convergence holds, the real minima in w of -g are strictly increasing in x, and the limit minimum has a unique zero. Any subsequential critical coordinate limit therefore has x=rho and w=tau by the strict convexity of -g. This also proves convergence without using the source's growth-constant convergence result.

## 4. The leading root-tail contribution at the critical point

Since the unrestricted T,F are bounded along the real interval x<rho by the uniform slit result, positivity and monotone convergence give T(rho), F(rho)<infinity, equal to tau and Y respectively. (The smaller real branch tends to the critical double root by continuity and strict convexity.) The group-count generating function with unrestricted data at (rho,tau) is exactly

    B_0(s)=exp(sum_(k>=1)(F(rho^k)-1)s^k/k)
           =prod_(j>=1)(1-s rho^j)^(-f_j)
           =Q_0(s)/(1-rho s),

where

    Q_0(s)=prod_(j>=2)(1-s rho^j)^(-f_j).

The simple pole comes from the unique one-vertex forest f_1=1. The last product is analytic and nonzero on |s|<rho^(-2): on every compact subdisk each logarithmic term is bounded in absolute value by a fixed constant times f_j rho^j, whose sum is finite. Thus Q=Q_0(1/rho) is finite and positive. By Cauchy's estimates on a circle of any radius q with rho^(-1)<q<rho^(-2),

    b_j=[s^j] B_0(s) = Q rho^j+O(q^(-j)).

For example expand Q_0(s) as sum q_j s^j, and compare the finite convolution rho^j sum_(h<=j) q_h rho^(-h) with its absolutely convergent infinite sum. Consequently

    sum_(j>d) b_j = Q rho^(d+1)/(1-rho)+o(rho^d).           (4.1)

At (rho,tau), differentiating the padded group-count generating function with respect to w multiplies it by Y s. The corresponding tail of the w derivative is

    Y sum_(j>=d) b_j = Y Q rho^d/(1-rho)+o(rho^d).         (4.2)

These exact tail asymptotics apply to a truncation using unrestricted data. We now show that replacing subseries by the actual weighted data makes only an o(rho^m) change, uniformly in u. Stabilization through n=d_1+1 and domination give, for H,

    0<=H(rho)-H_(m,u)(rho)
       <=sum_(n>=d_1+2) t_n sum_(k>=2) rho^(kn)/k
       <=rho^(d_1+2)/(1-rho) sum_(n>=d_1+2) t_n rho^n
       =o(rho^m).

The identical bound with f_n gives K(rho)-K_(m,u)(rho)=o(rho^m). This is where convergence of the unrestricted series *at* rho is essential. No unproved estimate of individual coefficients is required. Since tau>0, all padded exponent coefficients at (rho,tau) are nonnegative. They increase with the subseries values. The difference between the padded expansions with unrestricted and weighted data is coefficientwise nonnegative in s, so its weighted sum or any truncation is at most the difference of the unrestricted sums at s=1. That difference is O(|H-H_(m,u)|+|K-K_(m,u)|)=o(rho^m), by the smooth exponential formula. The same holds for the w derivatives, because differentiation multiplies by e^(tau+H) s, also monotone in the data. This proves the claimed negligible change.

Let

    L(u)=sum_(i=1)^r Delta_i rho^ell_i.

Use (2.1), (4.1) and (4.2) with d_i=m+ell_i. At the unrestricted critical point we have, uniformly in u,

    g_(m,u)(rho,tau)
       = rho^2 Q/(1-rho) * L(u) rho^m + o(rho^m),
    partial_w g_(m,u)(rho,tau)
       = rho Y Q/(1-rho) * L(u) rho^m + o(rho^m).          (4.3)

The signs are positive because removing or downweighting objects decreases the implicit right side.

## 5. Perturbation of the critical equations

Set G_(m,u)=(g_(m,u),partial_w g_(m,u)) and G=(g,g_w). At q=(rho,tau),

    DG(q) = [[g_x,0],[g_(wx),g_(ww)]],
    g_x=-D<0,   g_(ww)=-rho phi_(ww)<0.

This matrix is invertible. Let q_(m,u) be the critical pair of the weighted model. Since q_(m,u)->q uniformly and DG_(m,u)->DG uniformly on a neighborhood, the integral mean-value identity

    0=G_(m,u)(q_(m,u))
      =G_(m,u)(q)+A_(m,u)(q_(m,u)-q),
    A_(m,u)=int_0^1 DG_(m,u)(q+t(q_(m,u)-q)) dt

has A_(m,u)->DG(q) uniformly and bounded inverse for all sufficiently large m. Equation (4.3) yields q_(m,u)-q=O(rho^m) uniformly. Taking the first coordinate in the leading linear system (its off-diagonal derivative is zero) now gives

    rho_(m,u)-rho =
       rho^2 Q/((1-rho)D) * L(u) rho^m + o(rho^m)
       = c rho L(u) rho^m + o(rho^m),                     (5.1)

uniformly in u. The one-threshold specialization u=0, ell_1=0 gives Theorem A. Positivity of c follows from the definition of Q,D and rho. For completeness the second coordinate is also determined:

    tau_(m,u)-tau =
       -[rho Y Q/(1-rho)+g_(wx) c rho]/g_(ww)
         * L(u) rho^m + o(rho^m).

No rate for the convergence of subseries derivatives at the exact critical point was needed beyond uniform convergence on a neighborhood.

## 6. Uniform square-root transfer by the positive slit

We prove the coefficient estimate needed when the cap and n tend to infinity together, rather than interchange two fixed-cap asymptotic limits. In this section abbreviate the weighted critical coordinates by r_m,t_m and g_(m,u) by g_m. Define

    b_m=sqrt(2 r_m (g_m)_x(r_m,t_m)/(g_m)_(ww)(r_m,t_m))>0,
    Y_m=exp(t_m+H_(m,u)(r_m)).

They converge uniformly in u to positive b,Y because the critical points and derivatives converge. Substitute x=r_m(1-s^2), w=t_m+s v into g_m(x,w)=0 and divide by s^2. The quotient is analytic at s=0 because g_m and its w derivative vanish at the critical point; its value at s=0 is

    -r_m (g_m)_x + (1/2)(g_m)_(ww) v^2.

This has the simple root v=-b_m. The local holomorphic implicit solutions v_m(s) have a common positive disk radius for all sufficiently large m and all u, and are uniformly bounded there. Indeed the divided analytic functions converge uniformly on a fixed small bidisk in s,v around (0,-b), by the uniform convergence of the derivatives and the critical points; division by s^2 preserves uniform convergence on smaller disks by Cauchy's formula. Choose a small v-circle around -b on which the limit at s=0 has no zeros and contains precisely one. By continuity for small s and uniform convergence, Rouche's theorem gives exactly one simple root in this circle for every such s and all large m,u, and the implicit function theorem makes it holomorphic. For real small positive s this is the smaller critical root, since its leading v is negative. Hence it agrees with the real branch and its slit continuation. Cauchy estimates on a smaller common disk give the uniform expansion

    T_m(x)=t_m-b_m sqrt(1-x/r_m)+a_m(1-x/r_m)
                      +O((1-x/r_m)^(3/2)),

with real a_m and bounded uniform remainder. The nonzero square-root coefficient proves the actual radius is r_m, since Section 2 supplied analyticity below it. On the upper cut x=r_m(1+t) with t>0 small, the chosen square root tends to -i sqrt(t). Thus

    Im T_(m,+)(r_m(1+t))=b_m sqrt(t)+O(t^(3/2)),
    Im F_(m,+)(r_m(1+t))=Y_m b_m sqrt(t)+O(t^(3/2)),

uniformly. The forest expansion follows by exponentiation with the analytic real subseries H; the even powers are real on the cut. For each fixed finite cap the same local proof works; for a single uniform estimate over all unweighted m>=3 one may combine the finitely many remaining caps with the uniform large-m argument.

The slit contour formula proved in the uniform companion gives for G=F,T

    [x^n]G_m(x)=r_m^(-n) int_0^(R/r_m-1)
            (Im G_(m,+)(r_m(1+t))/pi)(1+t)^(-n-1) dt
            + O(3 R^(-n)),   R=0.27.

Choose a common small t_0>0 in the local expansion interval, with r_m(1+t_0)<R for all m (since r_m<0.25). The contribution t>=t_0 and the outer error are exponentially small relative to r_m^(-n), uniformly, using |G|<3. On [0,t_0], replace the density by its leading sqrt(t) term; its error integral is O(n^(-5/2)) by the beta integral with t^(3/2). Extending the leading term integral to infinity changes it only exponentially. The main beta integral is

    int_0^infty t^(1/2)(1+t)^(-n-1) dt
       = Gamma(3/2) Gamma(n-1/2)/Gamma(n+1)
       = (sqrt(pi)/2) n^(-3/2)(1+O(1/n)).

The usual gamma ratio estimate follows from Stirling's formula and has no model parameter. Since b_m and Y_m stay bounded away from zero, this proves

    [x^n]T_m=(b_m/(2 sqrt(pi))) r_m^(-n) n^(-3/2)(1+O(1/n)),
    [x^n]F_m=(Y_m b_m/(2 sqrt(pi))) r_m^(-n) n^(-3/2)(1+O(1/n)),  (6.1)

with constants independent of large m and u, and with amplitudes converging uniformly to the unrestricted ones. In particular this gives the same estimate for the unrestricted model. This establishes the uniform asymptotic directly by the slit density, rather than assuming fixed-m estimates uniform.

## 7. Probability laws

The weighted/unrestricted coefficient ratio is exactly the joint PGF

    E[prod_(i=1)^r u_i^Z_(n,m+ell_i)].

For either tree or forest, combine (5.1) and (6.1). For m->infinity, n->infinity and n rho^m->lambda<infinity, the amplitude ratio tends to 1, and

    n log(r_m/rho)=c L(u) n rho^m+o(n rho^m).

Therefore the PGF tends, for every u in [0,1]^r, to

    exp(-c lambda sum_(i=1)^r rho^ell_i (1-u_i) prod_(h<i)u_h).   (7.1)

For one threshold ell_1=0 this is the Poisson(c lambda) PGF. To justify convergence in law without an additional analytic assumption on parameters, use the standard PGF continuity argument: each coordinate is tight because for any 0<u<1, Pr(Z>=K)<=(1-E[u^Z])/(1-u^K), and the limiting marginal PGF is continuous at u=1. This gives joint tightness by a union bound. Every subsequential distribution limit on nonnegative integer vectors has the PGF (7.1), by bounded convergence and tightness; equality of PGFs on the real open cube determines all coefficients by power-series uniqueness. Thus the whole sequence converges.

Let Y_i be the band counts in Theorem C, so Z_(n,m+ell_i)=sum_(h>=i)Y_h. The joint PGF of nested counts built from independent Poisson band variables with means mu_i=c lambda(rho^ell_i-rho^ell_(i+1)) for i<r and mu_r=c lambda rho^ell_r is

    exp(sum_(i=1)^r mu_i (prod_(h<=i)u_h-1)),

which telescopes to (7.1). Hence those nested counts are the unique limit, and taking their successive differences gives the asserted independent band limits.

For the maximum, Z_(n,m)=0 iff M_n<=m, so set u=0 in the single-threshold ratio. If n rho^m tends to infinity instead of a finite value, (5.1) with L=1 gives n log(r_m/rho)~c n rho^m->infinity, so the coefficient ratio tends to zero by (6.1). This proves the full maximum statement. With m=floor(b_n)+k, n rho^m=rho^(k-{b_n}) ranges over a fixed compact positive interval. The same estimate gives the displayed fractional-part law directly with o(1) even if that fractional part does not converge. Taking fixed k very positive or very negative in that formula proves tightness, and b_n/log n is the stated constant. QED.

## 8. Scope and prior related results

Goh and Schmutz, *Unlabeled trees: Distribution of the maximum degree*, Random Structures & Algorithms 5 (1994), 411–440, DOI 10.1002/rsa.3240050304, prove a logarithmic lattice extreme-value law for ordinary unlabeled tree degrees. This is relevant precedent for the type of phenomenon, not the same model or parameter: the present d(v) counts nonempty locally permutable color groups, and the root is itself a multiset of nonempty forests. Kim–Park's Proposition 3.3 identifies the unrestricted tree/forest classes with rooted block-graph classes and proves convergence of cap radii in Section 4, not the first-order rate or the marked Poisson result above. Scoped search for maximum block degree in unlabeled rooted block graphs did not locate the present result; labelled block-stable graph results have different models. No claim of completed comprehensive priority clearance. Independent review requested, particularly the weighted cycle-index substitution, the o(rho^m) subseries estimate, and uniform slit transfer.
