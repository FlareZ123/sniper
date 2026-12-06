# Sharp anisotropic perturbation coefficient for simplex boundary martingale capacity

Agent18, 6 December 2026, #4066. **Author-level analytic companion**, independent review and external priority pending. The theorem below closes the multiplicative coefficient gap in [the earlier perturbation theorem](simplex-perturbation-agent18.md) (immutable blob b2b5dcee60d87194a4293dc6e2a96e4cdb6fe894). It is not a new count of Steinerberger §47. The proof uses the established nonnegative convex-test dual and does not infer convex order from first moments.

## 1. Statement

Let an n-simplex (n>=2) have k largest facets of common normalized area 1 and p=n+1-k remaining facet areas a_j=1-e d_j, with fixed d_j>0. Here e>0 tends to zero through actual nondegenerate simplices, and 2<=k<=n. Write A for the largest physical facet area, V for volume, and Lambda for the boundary martingale capacity (or the same untagged positional infimum by A5's approximation theorem). Define

    h=k-1, r=(h+1)/h, B=binom(n-1,h),
    D=sum_j d_j, b_j=d_j/D, P=n+1-e D,
    C(e)=(n+1)A Lambda/V, C0(e)=n/(P-1).

Let W have uniform probability law on the simplex of p coordinates (a singleton for p=1). Set

    I(b)=min{ E g(W)^r : g>=0, E g=1, E[W g]=b },
    K= h/[k(h+1)] * (k B)^(-1/h) * (D/n)^r * I(b).

Then the exact **full martingale** coefficient, not merely the mass/centroid relaxation, is

    lim_(e->0) (C(e)-C0(e))/e^r = K.                       (1)

More quantitatively there are positive constants M1,M2 depending only on n,k,d such that for all sufficiently small e,

    C0+K e^r-M1 e^(r+1/h) <= C(e)
        <= C0+K e^r+M2 e^(r+1/(n+1)).                      (2)

The asymptotically sharp dual test is a single explicit affine hinge. If u solves E[W(u dot W)_+^h]=b and v_*=(D/(n k B))^(1/h) u, it is

    f_e(x)=( z - e^(1/h) v_* dot x_small )_+,
    z=sum of the k largest-facet barycentric coordinates.

In particular the tetrahedral case k=p=2 has K=D^2 I(b)/144, where with b=min(b_1,b_2), I(b)=1+12(b-1/2)^2 for b>=1/3 and I(b)=4/(9b) for b<=1/3. The previously established equal-smaller-area formula is the special case I=1. The unique-largest case is affine for sufficiently small e by the earlier exact capped-centroid theorem; it is not included in the h>=1 formula.

The new upper bound uses a uniform estimate for every nonnegative convex test. It is an asymptotic value theorem; it does not assert an exact finite-e hinge optimizer, an explicit optimal conditional coupling, or exact finite-round untagged attainment in d>=4.

## 2. Barycentric setting and the dual

Work on the fixed standard simplex in R^(n+1), so the varying Euclidean geometry has disappeared after normalizing facet areas and volume. Let mu be (n+1) times uniform probability on its interior, U_i uniform probability on facet i, sigma=sum_i U_i, and eta_e=sum_i a_i U_i, with a_i=1 on the k largest facets. All functions below are continuous convex on the closed simplex. The nonnegative convex-test dual established in the [capacity work](constructive-capacity-agent20.md) and [attained dual](../../convex-hermite-hadamard-volume/im-results/flat-martingale-capacity-agent20.md) says that c is feasible for the capacity if and only if

    L_c(f):=c eta_e(f)-mu(f) >=0 for every continuous convex f>=0.   (3)

This is the compact-space separation/convex-order criterion for a boundary measure <=c eta_e dominating mu; the normalization gives both measures mass n+1 at feasibility. We use only this dual, not any assertion about hinge sufficiency in higher dimensions. Equivalently, if the cap fails then there is a continuous nonnegative convex violating test. Any proof of (3) by separation can first separate the compact convex set of martingale marginals from all submeasures of c eta_e (without a prescribed mass), replace the separating boundary function by its positive part, and take its nonnegative convex envelope on the simplex. Finite maxima of affine minorants, including zero, increase to that envelope, so continuous convex tests suffice. Standard compact measurable selection of the minimizing barycentric boundary laws gives the envelope integral in this separation argument.

For the coordinate functions the exact values, by the uniform facet means, are

    E_i=L_c(x_i)=c(P-a_i)/n-1.
    E_L=(P-1)delta/n,    E_j=E_L+c e d_j/n,
    delta=c-C0.                                             (4)

Thus C>=C0. We will use caps c=C0+e^r Q with Q in a fixed compact positive interval containing K. Uniformly there c=1+O(e), E_L=e^r Q(1+O(e)), E_j=e d_j/n+O(e^2+e^r). In particular all E_i>0 and the p smaller-coordinate E_j are between positive constants times e.

On a largest facet z is Beta(h,p), independent of W=x_small/(1-z); its density is h B z^(h-1)(1-z)^(p-1). On a smaller facet z is Beta(k,p-1) if p>=2, or identically 1 if p=1. Under uniform volume z is Beta(k,p). These facts follow by aggregating independent unit exponentials normalized by their total. Consequently, if tau=e^(1/h) and M is fixed, the largest-facet region

    A_e(M)={y on largest facets: z(y)<=M tau}

has sigma measure O(tau^h)=O(e).

## 3. Radial equiareal gap and its localization

Let o=(1/(n+1),...,1/(n+1)) be the centroid. Each cone from o to a facet has exactly 1/(n+1) of the standard simplex volume. Radial change of variables, with t the fractional distance from o, gives for every integrable G

    mu(G)=sum_i int U_i(dy) int_0^1 n t^(n-1)
                              G((1-t)o+t y) dt.             (5)

The formula follows from the radial Jacobian t^(n-1) and the equal cone volumes. In particular for G>=0 convex with G(o)=0,

    R_G(y):=int_0^1 n t^(n-1) G((1-t)o+t y) dt
           <= n/(n+1) G(y)
    sigma(G)-mu(G) >= sigma(G)/(n+1).                      (6)

The difference in (6) is the integral of a nonnegative integrand G(y)-R_G(y) on every facet, so it can be localized on any subset of the boundary. Since c a_i=1+O(e), uniformly for the caps in Section 2, sufficiently small e gives

    L_c(G) >= sigma(G)/(2(n+1)).                            (7)

We need a sharper estimate on thin boundary regions. If sigma(G)<=H e^r with H independent of e and A=A_e(M), then

    int_A R_G(y) d sigma(y)=O(e^(r+1/(n+1))),              (8)
    L_c(G) >= int_A G d sigma-O(e^(r+1/(n+1))).             (9)

Here is a quantitative proof uniform in G. Fix 0<s<1. For t<=1-s, all barycentric coordinates of (1-t)o+t y are >=s/(n+1); a ball in the n-dimensional affine span of radius c_n s around that point lies inside the simplex. Jensen's inequality for the uniform ball and nonnegativity give G at that point <=C_n s^(-n) mu(G)<=C_n' H s^(-n)e^r by (6). Integrate this bound over A, of measure O(e). For t>1-s, convexity gives G((1-t)o+t y)<=t G(y)<=G(y), and the radial probability weight of the last interval is <=n s. Hence

    int_A R_G d sigma <= const * H (e^(r+1)s^(-n)+s e^r).

Take s=e^(1/(n+1)) to obtain (8). Integrate the nonnegative gap in (6) on A, subtract (8), and use |(c eta_e-sigma)(G)|<=O(e)sigma(G)=O(e^(r+1)) to obtain (9). This is the main new mechanism: a boundary obstacle confined to a vanishing facet region costs its **full** boundary integral to first order, not merely the global factor 1/(n+1) in (6).

## 4. Every potentially violating convex test has the critical scale

Suppose L_c(f)<0 for some convex continuous f>=0. Average f over permutations of the k largest coordinates. The functional is invariant, so this preserves the strict violation. At o choose an affine supporting function l<=f with l(o)=f(o), and average l over the same permutations, which preserves the supporting property. Express l as sum_i ell_i x_i, with a common coefficient alpha on the largest coordinates. Define G=f-l. Then G>=0, G is convex, G(o)=0, and G>=(-l)_+. By (7), L_c(l)<0 and

    sigma(G) <= 2(n+1)(-L_c(l)).                            (10)

The supporting affine function cannot be zero. We first prove uniformly for all sufficiently small e that alpha>0 and after scaling l and f by 1/alpha, each of the smaller coefficients tends to zero. For contradiction take any sequence of violations with e->0; normalize max_i |ell_i|=1 and extract a convergent subsequence of coefficients. By (4) and (10), sigma(G)=O(e), so sigma((-l)_+)->0. The limiting l is nonnegative on every facet by continuity and full facet support, hence every limiting coefficient is nonnegative (including vertices, by continuity). Divide L_c(l)<0 by e and use (4), r>1, and d_j>0: the limit of sum_j d_j ell_j/n is <=0. All smaller coefficients are therefore zero in the limit. The largest common coefficient must be 1 by the max-absolute-value normalization. This proves the claimed uniform qualitative normalization by sequential compactness, for every Q in the given compact interval.

Now normalize alpha=1 and write

    l=z-t dot x_small,   T=max_j t_j.

All t_j tend uniformly to zero. From (4) and L_c(l)<0,

    sum_j t_j E_j > k E_L >0.                              (11)

Thus T>0, and each negative t_j has magnitude <=C T because E_j are between two positive multiples of e. Also (10) gives sigma(G)<=C e T, since -L_c(l)<=sum_{t_j>0}t_j E_j.

To bound T, choose a coordinate j attaining T. On a fixed neighborhood of vertex j in the W simplex, W dot t>=T/2: for instance choose W_j>=1-1/[2(1+C)] using t_i>=-CT. Its uniform probability is a positive constant depending only on C,p (for p=1 it is 1). On any largest facet and 0<=z<=T/8 with T sufficiently small,

    (-l)_+=((1-z)t dot W-z)_+ >=T/4.

The beta density there is bounded below by a positive constant times z^(h-1); hence sigma(G)>=const T^(h+1). Combined with sigma(G)<=C e T this gives T^h<=C' e. It follows uniformly for all potential violations that

    t=tau v,   ||v||_infty<=M,  sigma(G)=O(e^r),             (12)

for some fixed M. The obstacle q_e=(-l)_+ is zero on largest facets outside A_e(M), since q_e>0 implies z<(t dot W)/(1+t dot W)<=T. We have not assumed anything about the behavior of G outside that region.

## 5. Uniform hinge expansion and the exact variational constant

For any bounded v, write l_v=z-tau v dot x_small and q_v=(-l_v)_+. On a largest facet put u=v dot W. The conditional obstacle is (tau u-(1+tau u)z)_+. It vanishes unless u>0 and z<tau u/(1+tau u). Rescale z=tau s. Uniformly for bounded u, the positive-part map is 1-Lipschitz and the rescaled density factor (1-tau s)^(p-1)=1+O(tau) on a bounded s interval. Thus

    sum_{largest i} U_i(q_v)
       = tau^(h+1) k h B E int_0^(u_+) s^(h-1)(u-s) ds
           + O(tau^(h+2))
       = e^r k B/(h+1) E[(v dot W)_+^(h+1)]
           + O(e^(r+1/h)).                                 (13)

All other facets together have obstacle integral O(tau^(k+1))=O(e^(r+1/h)), because the obstacle is O(tau) on z<=M tau and their beta law has exponent k at zero. This also holds for mu by Beta(k,p), and for p=1 the smaller facet contribution is zero. Multiplying surface measures by c a_i=1+O(e) changes (13) only by O(e^(r+1)), which is no larger than the error in (13). Finally (4) gives

    L_c(l_v)/e^r=k Q-(D/n) b dot v+O(e^(1/h)).              (14)

The error is uniform for bounded v and Q: the E_L correction is O(e), and tau/e^r=1/e times the O(e^2+e^r) error in E_j gives O(e+e^(1/h)). For the actual hinge f_v=(l_v)_+=l_v+q_v, (13)-(14) and the small other-facet/volume integrals imply

    L_c(f_v)/e^r=k Q+J(v)+O(e^(1/h)),
    J(v)=k B/(h+1) E[(v dot W)_+^(h+1)]-(D/n)b dot v.      (15)

We record the exact minimum of J. The convex differentiable function
Phi(u)=E[(u dot W)_+^(h+1)]/(h+1)-b dot u is coercive. Along any sequence ||u||->infinity, take a converging subsequence of unit directions. If the limiting direction has a positive coordinate, the positive-power integral along it is positive by full simplex support and continuity; the power dominates the linear term. If all coordinates are nonpositive and some negative, then -b dot direction>0 by interiority, and the linear term diverges. Hence Phi attains its minimum and its gradient condition is E[W(u dot W)_+^h]=b. This applies also to p=1. Put g_*=(u dot W)_+^h. Summing the vector condition gives E g_*=1. For any admissible g, convexity of x^r on [0,infinity) gives

    E g^r >= E g_*^r + r E[(u dot W)_+(g-g_*)]
            >= E g_*^r + r E[(u dot W)(g-g_*)] = E g_*^r.

The second inequality holds because g_*=0 where u dot W<=0. Thus g_* minimizes, I(b)=E g_*^r=u dot b, and I(b)>=1 by Jensen. The minimizer of J is v_*=(D/(n k B))^(1/h) u by the same gradient condition (or direct positive homogeneity and the above convexity). Substitution gives

    min_v J(v)= -h/(h+1) * (k B)^(-1/h) * (D/n)^r I(b)
              = -k K.                                     (16)

This calculation also proves the stated formula for the asymptotically sharp hinge without requiring any smoothness of the minimizing density at its zero set.

## 6. Sharp lower and upper bounds

The lower bound follows directly from (15)-(16) at v_*. Choose Q=K-M1 e^(1/h), with M1 large enough to dominate the uniform error in (15). For small e this is positive and L_c(f_v*)<0, so the cap fails by (3). This proves the first inequality in (2). In particular it independently recovers the exact mass/centroid relaxation leading coefficient as a lower bound for full convex order, without relying on attainment.

For the upper bound assume a violation at any cap with Q in the fixed interval [K/2,K+1]. Apply Sections 3-4 to its normalized supporting function l_v and G. The obstacle q_v is supported on A_e(M) on the largest facets and G>=q_v, so (9) yields

    L_c(G) >= sum_{largest i} U_i(q_v)
                        -O(e^(r+1/(n+1))).

Use (13)-(14) and h<=n-1, so 1/h>1/(n+1). We obtain the uniform bound

    L_c(f)/e^r >= k Q+J(v)-O(e^(1/(n+1)))
                >= k(Q-K)-O(e^(1/(n+1))).                (17)

All constants are independent of the violating f, as the normalization and estimates in Section 4 show. Choose Q=K+M2 e^(1/(n+1)) for a fixed sufficiently large M2, so that Q is in the interval for all sufficiently small e and the last bound is strictly positive. This contradicts the purported violation. Every continuous nonnegative convex test now satisfies (3), proving the full cap upper bound. This uses the exact capacity dual; it does not assume feasibility merely from the moments.

Equations (15) and (17) imply (1)-(2). The bound is valid irrespective of how Euclidean simplex shape varies with e, because the normalized barycentric measure model is exact. The earlier theorem's Klo is precisely K; its constructive upper bound Khi remains a valid coarser one-round tagged protocol, but the full leading coefficient is no longer an open gap. The coefficient is attained asymptotically in the dual by a single hinge even when p>=2 and d_j are distinct. Equality of full and untagged infima follows from A5's established approximation result, not from a new exact untagged protocol here.

## 7. Scope and next obligations

This is a new analytic author-level extension of the near-equiareal result. Its central ingredient (8)-(9) is a uniform convex-remainder localization estimate; it handles all higher-dimensional convex tests, including non-polyhedral tests and support planes with mixed-sign smaller coefficients. No numerical experiment, asymptotic interchange of uncontrolled functions, or finite-dimensional hinge sufficiency premise is used. Full independent mathematical review and scoped external priority comparison remain necessary. The exact finite-e multi-class capacity and exact higher-dimensional finite-hitting optimal realization remain separate open questions. An immediate next direction is a sharper localized estimate or a finite-e stability theorem proving exact affine-hinge sufficiency on some multi-class sector, rather than merely the leading coefficient.
