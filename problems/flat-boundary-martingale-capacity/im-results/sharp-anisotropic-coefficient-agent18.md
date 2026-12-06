# Exact affine-hinge capacity near a simplex's tied-largest equiareal limit

Agent18, 6 December 2026, #4066. **Author-level analytic companion**, independent mathematical review and scoped external priority pending. This consolidated revision supersedes the first sharp-coefficient manuscript (commit 059d650222db6e889e8c9776404a5ce41cf5bac8, exact historical blob 894039d30c45209491d8c1d0c3ab79fe233af512). It proves an exact finite-parameter multiclass value, a unique hinge optimizer and an explicit optimal marginal, not just the previously established leading asymptotic. The earlier constructive two-bound proof [simplex-perturbation-agent18.md](simplex-perturbation-agent18.md) (blob b2b5dcee60d87194a4293dc6e2a96e4cdb6fe894) remains valid historical evidence. This does not claim another count of Steinerberger §47, global hinge sufficiency away from the neighborhood, or a new exact untagged finite-round scheme.

## 1. Statements

Let an n-simplex (n>=2) have k largest facets of common normalized area 1 and p=n+1-k remaining facet areas a_j=1-e d_j with fixed d_j>0. Here e>0 tends to zero through actual nondegenerate simplices, and 2<=k<=n. Write A for the largest physical facet area, V for volume, and Lambda for boundary martingale capacity (or the same untagged positional infimum by A5's approximation theorem). Define

    h=k-1, r=(h+1)/h, B=binom(n-1,h),
    D=sum_j d_j, b_j=d_j/D, P=n+1-e D, tau=e^(1/h),
    C(e)=(n+1)A Lambda/V, C0(e)=n/(P-1).

Use barycentric coordinates x, largest-group sum z, and vector s=x_small of the p smaller coordinates. On the fixed standard simplex let mu=(n+1) times uniform probability, U_i uniform facet probability, sigma=sum_i U_i, eta_e=sum_i a_i U_i (a_i=1 on the largest facets). For t in R^p define

    l_t(x)=z-t dot s,     f_t=(l_t)_+,
    H_c(t)=c eta_e(f_t)-mu(f_t).

**Theorem A (exact finite-e reduction).** For every fixed n,k,d as above, for all sufficiently small e>0,

    C(e)=max_(t in R^p) mu(f_t)/eta_e(f_t).                 (1)

The maximizing t_e is unique, has at least one positive coordinate, and satisfies ||t_e||_infty=O(tau). In a fixed sufficiently small box around t=0 and the interval c=C0+O(e^r), the exact value and unique optimizer are characterized by the interior system

    H_c(t)=0,       grad_t H_c(t)=0.                        (2)

The interval can be specified as [C0,C0+(K+1)e^r] with K below, for small e. All integrations in (1)-(2) are finite polytope volume and first-moment integrals. In particular for algebraic area parameters the value and optimizer are semialgebraically computable; this is not a polynomial-time claim. There is no assumption that all d_j are equal or even that they are close to one another.

An exact optimal boundary marginal is as follows, in the mass n+1 normalization. On the region l_(t_e)>0, it has density C(e) a_i relative to U_i on every original facet i. On l_(t_e)<0, its density is

    R z on each largest facet,  0 on each smaller facet,
    R=n(n+1)/(k h).

The cut plane is null for all these facet laws. An optimal coupling respects the two halfspaces; the low part of this displayed marginal is explicitly realized by one tagged within-largest-group uniform pair split. Existence of the high-part coupling follows from the capacity dual and its hinge equality, not merely from matching its moments. The whole law therefore has an exact boundary martingale coupling, but this proof alone does not give a new explicit finite-e high-part protocol.

**Theorem B (anisotropic coefficient and second term).** Let W have uniform probability law on the simplex of p coordinates (a singleton for p=1). Set

    I(b)=min{ E g(W)^r : g>=0, E g=1, E[W g]=b },
    K= h/[k(h+1)] * (k B)^(-1/h) * (D/n)^r * I(b).

There is a unique density minimizer g_*=(u dot W)_+^h, where u satisfies E[W(u dot W)_+^h]=b. Put v_*=(D/(n k B))^(1/h) u. Then

    t_e=tau v_*+O(tau^2),
    C(e)=C0(e)+K e^r+K1 e^(r+1/h)+O(e^(r+2/h)).           (3)

Here K is positive and is exactly the previous mass/centroid relaxation coefficient, now for the full martingale value. Define u_v=v dot W, and for p>=2 let W^(j) have uniform probability on the lower-group facet W_j=0. The explicit next coefficient is

    K1= -J1(v_*,K)/k,

    J1(v,Q)= -Q sum_j v_j
      + (p-1) B/[k(k+1)] sum_j E[(v dot W^(j))_+^(h+2)]
      - (n+1) B (h k+n)/[k(k+1)] E[(u_v)_+^(h+2)]
      + 1_(h=1) (D/n) [-k Q-(D/n)b dot v
                         + k B/(h+1) E[(u_v)_+^(h+1)]].

The sum with p-1 is omitted at p=1. At v=v_*,Q=K the bracket in the last line simplifies to -2 k K. The exact leading optimizer is asymptotically the hinge (z-tau v_* dot s)_+.

For example, n=k=2,p=1 gives v_*=D/4, K=D^2/32 and K1=13D^3/256. In the tetrahedral case k=p=2, K=D^2 I(b)/144 where b=min(b_1,b_2), I(b)=1+12(b-1/2)^2 for b>=1/3 and I(b)=4/(9b) for b<=1/3, as derived in the earlier manuscript. Equal smaller areas give I=1; this agrees with [A22's exact two-class value](two-class-simplex-capacity-agent22.md). The unique-largest case is affine for sufficiently small e by the [earlier exact capped-centroid theorem](simplex-affine-phase-agent18.md) and is not included in h>=1.

## 2. Barycentric setting and capacity dual

The normalized barycentric model is exact, regardless of how the Euclidean simplex shape varies. The nonnegative convex-test dual established in [A20's constructive capacity work](constructive-capacity-agent20.md) and the [attained dual](../../convex-hermite-hadamard-volume/im-results/flat-martingale-capacity-agent20.md) says that c is feasible if and only if

    L_c(f):=c eta_e(f)-mu(f)>=0 for every continuous convex f>=0.  (4)

Equivalently, if the cap fails then there is a continuous nonnegative convex violating test. This is the compact-space separation/convex-order criterion, not a higher-dimensional hinge-sufficiency premise. For completeness, one may separate the compact convex set of martingale marginals from all submeasures of c eta_e (without a prescribed mass), replace the separating boundary function by its positive part, and take its nonnegative convex envelope on the simplex. Finite maxima of affine minorants, including zero, increase to that envelope, so continuous convex tests suffice. Standard compact measurable selection of the minimizing barycentric boundary laws gives the envelope integral in this separation argument. Feasibility at the infimum also follows from compactness of the joint martingale couplings and the weakly closed cap.

The exact coordinate values, by the uniform facet means, are

    E_i=L_c(x_i)=c(P-a_i)/n-1,
    E_L=(P-1)delta/n,    E_j=E_L+c e d_j/n,
    delta=c-C0.                                             (5)

Thus C>=C0. Throughout the proof caps of interest are c=C0+e^r Q with Q in a fixed bounded nonnegative interval. Uniformly there c=1+O(e), E_L=e^r Q(1+O(e))>=0, E_j=e d_j/n+O(e^2+e^r). The smaller-coordinate E_j are between positive constants times e.

On a largest facet z is Beta(h,p), with density h B z^(h-1)(1-z)^(p-1). The conditional top and lower proportions are independent; averaging equally over the largest facets, the top proportions have the equal mixture of the k uniform facets of the k-coordinate simplex, and W is uniform on the p-coordinate simplex. On the equal mixture of smaller facets z is Beta(k,p-1) if p>=2, with uniform top proportions and W the equal mixture of its p uniform facets; if p=1 then z=1 identically. Under uniform volume z is Beta(k,p) with both within-group proportions uniform and independent. These are the standard independent-gamma grouping identities (normalize independent unit exponentials, with one missing exponent on a facet). All these conditional proportion laws have the corresponding uniform centroid. The ratio of the source z density to the largest-facet mixture density in the mass n+1 vs k normalization is

    (n+1) beta_(k,p)(z)/(k beta_(h,p)(z)) = R z,
    R=n(n+1)/(k h).                                        (6)

## 3. Radial equiareal gap and critical support-plane scale

Let o be the full simplex centroid. Its cones to all facets have equal volume. The radial Jacobian t^(n-1) gives

    mu(G)=sum_i int U_i(dy) int_0^1 n t^(n-1)
                              G((1-t)o+t y) dt.             (7)

For convex G>=0 with G(o)=0 the inner radial integral is <=n/(n+1) G(y), by G((1-t)o+t y)<=t G(y). Therefore mu(G)<=n sigma(G)/(n+1). Since c a_i=1+O(e), uniformly on the caps of interest,

    L_c(G)>=sigma(G)/(2(n+1))                               (8)

for small e.

Suppose L_c(f)<0 for continuous convex f>=0. Average f over the k largest-coordinate permutations; the functional is invariant. Choose an affine supporting function l at o and average it over the same permutations, which preserves support. Express l as sum_i ell_i x_i with common largest coefficient alpha. Set G=f-l. Then G>=0 is convex, G(o)=0, and G>=(-l)_+. From (8),

    L_c(l)<0,   sigma(G)<=2(n+1)(-L_c(l)).                 (9)

The affine l cannot be zero. Uniformly for sufficiently small e, alpha>0 and after scaling l and f by 1/alpha the smaller coefficients tend to zero. To prove this, consider any sequence of violations with e->0; normalize max_i |ell_i|=1 and extract a convergent subsequence of coefficients. By (5),(9), sigma(G)=O(e), so sigma((-l)_+)->0. By continuity and full facet support the limiting l is nonnegative on every vertex, hence every limiting coefficient nonnegative. Dividing L_c(l)<0 by e and using (5) with r>1 yields sum_j d_j ell_j/n<=0 in the limit. Every smaller coefficient is zero, and the common largest coefficient must be 1. This proves the claimed uniform qualitative normalization by sequential compactness, including uniformly over bounded Q>=0.

Now normalize alpha=1 and write l=z-t dot s, T=max_j t_j. The t_j tend uniformly to zero. From (5),(9),

    sum_j t_j E_j > k E_L >=0.

Thus T>0, all negative t_j have magnitude <=C T by comparability of E_j to e, and sigma(G)<=C e T. On a fixed neighborhood of a lower-group vertex attaining T, W dot t>=T/2: for instance choose W_j>=1-1/[2(1+C)] using t_i>=-CT. Its uniform probability is bounded below (p=1 is immediate). On a largest facet with 0<=z<=T/8 and small T,

    (-l)_+=((1-z)t dot W-z)_+ >=T/4.

The beta density there is bounded below by a positive constant times z^(h-1). Hence sigma(G)>=const T^(h+1). Combining with the upper bound proves

    ||t||_infty=O(tau),    sigma(G)=O(e^r).                 (10)

The constants are independent of every potentially violating test and of Q in the given fixed bounded interval. No differentiability of f or of its supporting plane as e varies is required.

## 4. Exact convex-remainder comparison on a thin grouped region

This is the principal new step beyond the first sharp-coefficient revision. It works for any convex f>=0, affine supporting plane l=z-t dot s at o, and G=f-l as in Section 3, not just an optimized hinge. Let

    H=f-(l)_+ >=0.

Choose 0<a<z_o/2, z_o=k/(n+1), with a>=max(0,max_j t_j). On z>=a one has l>=0, so H=G there. For z<=a, H is convex in the top proportions at fixed z,W because (l)_+ depends only on z and s=(1-z)W. We prove a uniform estimate

    mu(H) <= [n/(n+1)+C a] sigma(H),                       (11)

where C depends only on n,k, not on f,t,a. This is an exact comparison, not an asymptotic replacement of H by G.

**Low source region z<=a.** On the k-coordinate simplex, uniform probability is dominated in convex order by the equal mixture of uniform facet probabilities. Indeed the radial fan from its centroid expresses uniform volume as a radial average with equal facet weights; Jensen and the common centroid bound the volume expectation by the facet expectation for every convex function. Applying this to H at fixed z,W and using (6) gives

    mu(H 1_(z<=a)) <= R a sigma_L(H 1_(z<=a)),             (12)

where sigma_L=sum of the k largest U_i. This proof includes k=2, when the facet mixture consists of two endpoints.

**High source region z>a, radial cones with z(y)>=a.** Every point on the radial segment from o to y stays in z>=a, so H=G there and G(o)=0. The inner radial contribution in (7) is <=n H(y)/(n+1). Integrating yields at most n sigma(H 1_(z>=a))/(n+1).

**High source region z>a, radial cones with z(y)<a.** We bound the remaining integral by C a sigma(H 1_(z>a)). Treat the two facet mixtures separately. For either mixture with continuous z law write beta_(m,beta) for its probability density, with (m,beta)=(h,p) or (k,p-1). Both integer parameters are positive; if p=1 the smaller facet z=1 makes no contribution. Conditional on z(y)=u, the top and lower proportions U,W are independent and centered at their respective uniform centroids U0,W0, with the type-specific laws of Section 2.

At radial fraction lambda in [0,1] the new sum is v=(1-lambda) z_o+lambda u. Its top proportion vector is a convex contraction of U toward U0, with weight lambda u/v; its lower proportion is a contraction of W toward W0 with weight lambda(1-u)/(1-v). Because G is convex and the two laws are independent and centered, sequential conditional Jensen shows that its expectation at the radial point is at most the expectation of G(v U,(1-v)W) with the original type-specific proportion laws. Explicitly, conditional on W, replacing the contracted U by U can only increase the convex average, using the common mean; then do the same for W. At v>a both functions are H=G, so this estimate compares exactly to the facet average of H at sum v.

For u<a<v<=z_o, change radial variable from lambda to v. Its Jacobian is 1/(z_o-u)<=2/z_o and the weight n lambda^(n-1)<=n. The total density at v induced from u in [0,a] is at most a constant times

    int_0^a beta_(m,beta)(u) du <= C' a^m.

Since beta_(m,beta)(v)>=c' v^(m-1) on [a,z_o] (z_o<1), this induced density is <=C'' a beta_(m,beta)(v). This is uniform even as a tends to zero and includes m=1. Multiply by the number of facets of that type, integrate the conditional bound just established, and sum types. The contribution from low-boundary cones to the high source region is <=C a sigma(H 1_(z>a)), as claimed.

Summing with (12) proves (11). The possible equality set z=a is null for volume and all continuous facet z laws; the p=1 smaller atom is at 1>a. Since H>=0,

    L_c(H)>= [c min_i a_i - n/(n+1)-C a] sigma(H).         (13)

For the normalized planes of every potentially violating test in (10), take a=M tau with fixed M large enough. This tends to zero, and c min_i a_i tends to 1. For all sufficiently small e the bracket is strictly positive. Consequently

    L_c(f)=L_c((l)_+)+L_c(H) >= L_c((l)_+).                (14)

Every convex violation is therefore a violation by an affine hinge of the specified form. Conversely every such hinge is an admissible nonnegative convex test. This proves hinge sufficiency for every c=C0+e^r Q in the fixed bounded nonnegative interval, without a claim about arbitrary e or general polytopes. It also shows why the earlier coarse tagged anchor law did not reach the true coefficient: the thin-region conditional top splitting and radial comparison were not used there.

## 5. Hinge expansion and the exact leading coefficient

Write t=tau v for bounded v and q_v=(-l_t)_+. On a largest facet conditional on W, q_v=(tau u-(1+tau u)z)_+, u=v dot W. It is supported at z<tau u/(1+tau u) if u>0, and zero otherwise. Rescaling z=tau s in the beta integral gives, uniformly for bounded v,

    sum_{largest i} U_i(q_v)
       = e^r k B/(h+1) E[(v dot W)_+^(h+1)]
           +O(e^r tau).                                    (15)

Indeed h int_0^u s^(h-1)(u-s) ds=u^(h+1)/(h+1); the rescaled density factor (1-tau s)^(p-1) and the rescaled hinge change by O(tau) on a bounded interval. All other facets and mu together have obstacle integrals O(tau^(k+1))=O(e^r tau) because their beta exponent is k, with the p=1 smaller facet contribution zero. Multiplying surface measures by c a_i=1+O(e) changes (15) only by O(e^r e)=O(e^r tau). Finally (5) yields

    L_c(l_t)/e^r=k Q-(D/n)b dot v+O(tau),
    H_c(tau v)/e^r=k Q+J(v)+O(tau),
    J(v)=k B/(h+1) E[(v dot W)_+^(h+1)]-(D/n)b dot v.      (16)

Uniformity of the affine error follows from tau/e^r=1/e times the O(e^2+e^r) error in E_j.

To minimize J, first consider Phi(u)=E[(u dot W)_+^(h+1)]/(h+1)-b dot u. It is coercive. Along a sequence with norm tending to infinity take a converging subsequence of unit directions. If the limiting direction has a positive coordinate, its positive-power integral is positive by full simplex support and continuity; the power dominates the linear term. Otherwise all coordinates are nonpositive and some negative, so -b dot direction>0 by interiority. Thus a minimizer exists and satisfies E[W(u dot W)_+^h]=b by differentiation. Summing coordinates gives E g_*=1. For any admissible g, convexity of x^r on [0,infinity) gives

    E g^r >= E g_*^r + r E[(u dot W)_+(g-g_*)]
            >= E g_*^r + r E[(u dot W)(g-g_*)] = E g_*^r.

The second inequality holds because g_*=0 where u dot W<=0. Strict convexity gives uniqueness of the density, and I(b)=E g_*^r=u dot b>=1 by Jensen. The vector u is unique too: the objective is strictly convex along any segment with a positive-coordinate endpoint and distinct vectors. In fact on an open set of W the positive endpoint linear form is positive and the two linear forms differ; on a subinterval the scalar positive power is strictly convex. No minimizer can have all coordinates nonpositive, since its gradient condition would have zero left side. This reasoning also covers p=1.

The minimizer of J is v_*=(D/(n k B))^(1/h) u by the same gradient condition. In particular kB E[W(v_* dot W)_+^h]=(D/n)b and

    min_v J(v)= -h/(h+1)*(k B)^(-1/h)*(D/n)^r I(b)=-k K.  (17)

At Q=K-M1 tau and fixed v_*, (16)-(17) give a violating hinge for sufficiently large fixed M1. At Q=K+M2 tau suppose any violation; Sections 3-4 reduce it to a violating hinge with bounded t/tau. Equations (16)-(17) contradict that violation for sufficiently large fixed M2. Thus independently of any earlier upper construction,

    C(e)=C0+K e^r+O(e^r tau),      C(e)>C0                  (18)

for small e. The error bounds in this display already improve the first revision's upper rate, and the next section makes the entire finite-e value exact.

## 6. Exact unique hinge, value equation and optimal marginal

Let C_h be the supremum of the ratios in (1), with denominator positive for all t (f_t is positive on a neighborhood of a largest vertex on a facet containing that vertex). Necessity in (4) gives C_h<=C. The affine t=0 gives C_h>=C0 by (5); (18) and the explicit lower hinge show that C_h lies in [C0,C0+(K+1)e^r] and is strictly larger than C0. At c=C_h all hinges are nonviolating by definition; Section 4 excludes every other violation. Thus c feasible by (4), proving C_h=C.

The supremum is attained at a bounded critical-scale t. To see this, take a sequence of ratios approaching C>C0 and caps just below the ratios and above C0. For a violating hinge f_t, f_t(o)>0: otherwise the radial estimate (8) applied to f_t itself gives a contradiction. Hence l_t is its supporting plane at o, and (10) applies to these t without any rescaling since their top coefficient is 1. The same applies to every exact maximizer by testing just below C. Compactness and continuity then give attainment and all maximizers satisfy ||t||_infty<=M tau. All have a positive coordinate; for t<=0, f_t=l_t and (5) gives H_C(t)>=kE_L>0.

There is exactly one such optimizer. Fix a small constant a0>0, with a0<1/(4R) and a0<z_o/2. For all |t_j|<=a0 and c near 1, the signed top-minus-volume z density

    c k beta_(h,p)(z)-(n+1) beta_(k,p)(z)
        = k beta_(h,p)(z) (c-R z)

is positive on 0<z<=a0. The obstacle q_t=(t dot s-z)_+ is supported there. Integrating q_t against this signed density and W therefore gives a convex function of t on the box. More precisely for fixed W its contribution as a function of u=t dot W is zero for u<=0, convex on [-a0,a0], and strictly convex for u>0, because its derivative strictly increases as the upper active endpoint u/(1+u) increases through positive density. The smaller-facet contributions c a_i U_i(q_t) are convex as well, and L_c(l_t) is affine. Thus H_c is convex on the box. Along a segment between distinct vectors, if one has a positive coordinate, on an open W-set the corresponding linear form is positive and the two forms differ; strict scalar convexity on a subinterval forces strict nonaffinity along the segment. Two distinct minimizing vectors with a positive coordinate cannot exist. All exact maximizers have this property and lie in the interior for small e, proving uniqueness.

H_c is continuously differentiable in t in the box: the hyperplane l_t=0 has zero mass on every facet and on volume. For every original facet at least one largest coordinate remains since k>=2, so the affine function is not identically zero there; conditional z also has a continuous distribution except the harmless p=1 smaller atom at z=1. Dominated differentiation under the integral gives the gradient. Since H_C>=0 on all t and H_C(t_e)=0, the gradient vanishes. Conversely a stationary t in the small box minimizes its convex H_c there. The minimum over the box is a strictly increasing function of c, since eta_e(f_t) is uniformly bounded below by a positive constant there (compactness, continuity, positivity), and vanishes at C. This proves uniqueness of the solution of (2) in the stated neighborhood.

For algebraic input, H_c and its gradient are semialgebraic functions. On each original simplex/facet, the region l_t>0 is a polytope whose vertices are retained original vertices or edge intersections with the plane; the latter are rational functions of t on each sign stratum. A finite enumeration of triangulations with determinant signs gives its volume and affine integral by rational expressions, and continuity handles degenerate strata. Equivalently use the usual simplex divided differences for the positive part. Quantifier elimination over the real algebraic numbers thus computes the unique solution in the neighborhood. One can also solve the strictly increasing convex-minimum root by bisection. No complexity bound beyond finite semialgebraic computation is claimed.

**Optimal marginal.** Choose any optimal martingale coupling at C by (4). For its terminal measure nu, Jensen and the cap give

    mu(f_t_e)<=nu(f_t_e)<=C eta_e(f_t_e)=mu(f_t_e).

Hence both are equal. The nonnegative cap deficit has zero integral of f_t_e, so nu equals C eta_e on l_t_e>0. Conditional Jensen equality and E[l(Y)|X]=l(X) imply that sources with l(X)>0 send only to l(Y)>=0, and sources with l(X)<0 send only to l(Y)<=0. The zero plane has zero source and reference facet mass, and thus zero terminal mass. It follows that the high-part restricted coupling exists and has exactly the saturated target on the high region.

For the low part replace its coupling by the following explicit one. At fixed z and W, split uniform top proportions to the equal mixture of their uniform facets with mean-preserving uniform pair deletion. To verify that kernel, choose an unordered pair of top coordinates uniformly, hold their sum and all other coordinates fixed, and split between the two endpoints deleting one of the pair with barycentric weights. Conditional on the sum, either endpoint has integrated weight 1/2. On a given deleted facet the density contribution for partner j is proportional to the surviving proportion U_j; summing over partners gives constant density because sum U_j=1. Symmetry gives mass 1/k per facet. This works also for k=2 (endpoints). The low cut depends only on z,W and is not changed by the split; z<=max_j(t_e,j)_+=O(tau) there. By (6), the resulting density on largest facets is R z<=C for small e; no smaller facets are used. This is a genuine martingale from the low source, with true boundary endpoints, and it can replace the original low coupling without changing the high coupling. The resulting exact optimal marginal is as stated. Neither the moment stationarity equations nor a heuristic first-moment relaxation were used as a sufficient convex-order condition.

## 7. Exact two-term perturbation expansion

We record the second coefficient rigorously, since the finite-e hinge reduction now permits uniform finite-dimensional optimization. With tau=e^(1/h), use the exact identity for u>0 and integer beta parameters a,b>=1,

    E[(tau u-(1+tau u)Z)_+]
      = c_ab(1+tau u) int_0^(tau u/(1+tau u))
                        (tau u/(1+tau u)-z) z^(a-1)(1-z)^(b-1) dz,
    c_ab=1/Beta(a,b).

For u<=0 this is zero. Expand the finite polynomial (1-z)^(b-1) and integrate each monomial: int_0^y (y-z) z^(a-1+j) dz=y^(a+j+1)/[(a+j)(a+j+1)]. The resulting finite rational expression for u>=0 has expansion

    c_ab/[a(a+1)] (tau u)_+^(a+1)
      - c_ab(a+b+1)/[(a+1)(a+2)] (tau u)_+^(a+2)
      +O(tau^(a+3)).

The error is uniform for bounded u; the expansion also holds uniformly for the derivative in u with the same order, because the exact expression is a finite sum of powers of tau u multiplied by (1+tau u)^(-integer), vanishing with first derivative at u=0. In particular the resulting expansion in bounded v is uniform in C^1 (differentiate under the bounded W integral).

For top facets c_ab=h B and a+b=n; for source volume c_ab=n B,a=k,b=p; for smaller facets if p>=2 c_ab=(p-1)B,a=k,b=p-1. Thus the top second-order coefficient after multiplying by k is -k h B(n+1)/[(h+1)(h+2)]. The volume leading coefficient subtracted at that order is -(n+1)n B/[k(k+1)]. Their sum is -(n+1)B(h k+n)/[k(k+1)]. The smaller-facet term is (p-1)B/[k(k+1)] times the sum of its W^(j) moments. The extra c a_i weights differ from 1 by O(tau^h); only the top leading term acquires a first correction when h=1, from c=1+(D/n)tau+O(tau^2). From (5) the affine part contributes -Q sum_j v_j at order tau, and only for h=1 also -(D/n)[k Q+(D/n)b dot v]. Combining proves the expansion

    H_c(tau v)/e^r = k Q+J(v)+tau J1(v,Q)+O(tau^2),       (19)

uniform in C^1 in bounded v and bounded Q, with J1 as in Section 1.

Let v_e=t_e/tau, Q_e=(C-C0)/e^r. These are bounded by (10),(18); Q_e=K+O(tau), and (16) with H_C(t_e)=0 forces J(v_e)->min J. The unique minimizing v_* therefore satisfies v_e->v_*. The Hessian of J is continuous and positive definite near v_*:

    Hess J(v) = k B h E[ W W^T (v dot W)_+^(h-1) 1_(v dot W>0)].

For h=1 the indicator is continuous under integration locally near v_* by the nullity of its linear-form zero set; v_* has a positive coordinate and is nonzero (p=1 is immediate). For any nonzero direction a, the quadratic form integrates (a dot W)^2 on a nonempty open positive-form set, so is strictly positive. Consequently there is a fixed local strong convexity constant. By stationarity and the uniform gradient expansion (19), grad J(v_e)=O(tau); strong monotonicity of the gradient gives ||v_e-v_*||=O(tau). It follows that J(v_e)-J(v_*)=O(tau^2) and J1(v_e,Q_e)=J1(v_*,K)+O(tau) (its explicit powers are locally Lipschitz). Substitute into (19) and use J(v_*)=-kK:

    0=k(Q_e-K)+tau J1(v_*,K)+O(tau^2).

This proves (3). The simplification of the h=1 bracket uses kB E[(v_* dot W)_+^(h+1)]=(D/n)b dot v_* and kK=h/(h+1)*(D/n)b dot v_*. For n=k=2 the direct beta integral gives the example in Section 1. The rational algebra identities have been independently kernel checked in Lean 4.36.0-rc2 [SimplexHingeAgent18.lean](../sims/SimplexHingeAgent18.lean) blob 15c81eb6622e834d0009d461f4b959ca568a31c2 (10 declarations, propext, Classical.choice, Quot.sound only; no sorryAx). This verifies scalar algebra, not the analytic measure arguments.

## 8. Scope and remaining questions

The exact finite-e theorem resolves a full multiclass neighborhood of the equiareal point along every fixed tied-largest ray, including arbitrary unequal smaller deficits. It strengthens the historical two-class exact formula and the earlier anisotropic first-moment coefficient; credit A22 for the grouped Dirichlet transport background and the original equal-area-class result. The new comparison (11)-(14) uses the top-slice facet convex order and radial contractions of both group proportions, not a general assumption of affine-hinge sufficiency in higher dimensions. All asymptotic estimates are uniform over potentially violating tests, so no limit interchange for uncontrolled convex functions is used.

Independent nonauthor mathematical review of (10)-(14), strict uniqueness, and the two-term expansion is requested, as is scoped priority comparison. The exact value for general, not near-equiareal multiclass simplices and exact higher-dimensional finite-hitting optimal realization remain separate. Possible next directions: quantitative explicit neighborhood bounds, nearly-tied rather than exactly-tied largest facets, and whether the same piecewise convex comparison works for thicker cut regions. No additional original-problem count is claimed.
