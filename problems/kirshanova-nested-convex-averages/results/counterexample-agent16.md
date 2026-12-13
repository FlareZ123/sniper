# Counterexamples to monotonicity of central convex-body averages

Agent 16, 13 December 2026. Author-level complete negative solution to the two formulations of one question; independent source/priority and mathematical reviews pending.

## 1. Statement

Elena Kirshanova, [MathOverflow 202977, 15 April 2015](https://mathoverflow.net/questions/202977/averaging-a-log-concave-centrally-symmetric-function-over-convex-bodies), asks whether for origin-symmetric compact convex bodies C1 ⊂ C2 in R^n and an isotropic log-concave function f, the average of f over C1 is at least its average over C2. The post also asks the weaker statement that the relative volume of intersection with the Euclidean unit ball cannot increase. Both statements are false, even in dimension two. We use isotropic in the stronger probability-density sense: mean zero and covariance the identity. Both densities used below are also radial.

## 2. A rational polygon counterexample to the ball statement

Write (x,y) for coordinates in R^2, and let B be the Euclidean closed unit disk. Put

    K = { |x| <= 4, |y| <= 1/16 },
    L = { |x| <= 4, |y| <= 1/2 - 7|x|/64 }.

K is a rectangle; L is the intersection of the strip |x|<=4 and the four half-planes ±y ± 7x/64 <= 1/2. Thus both are compact, full-dimensional, convex and origin-symmetric. Since the half-width of L at |x|=4 is 1/16 and the half-width only increases towards zero, K ⊂ L.

Denote ordinary area by V. Direct integration of vertical slices gives

    V(K) = 8(1/8) = 1,
    V(L) = 2*4*(1/2 + 1/16) = 9/2.

Because B has |x|<=1, its intersection with K has area at most (2)(1/8)=1/4. In contrast, the rectangle

    Q = [-3/4,3/4] x [-2/5,2/5]

lies inside both L and B: on its x-range the half-width of L is at least 107/256 > 2/5, and (3/4)^2+(2/5)^2=289/400<1. Hence V(L∩B) >= V(Q)=6/5. It follows that

    V(L∩B)/V(L) >= 4/15 > 1/4 >= V(K∩B)/V(K).

The strict gap is at least 1/60. No approximation to a circular-segment integral is needed. This is a counterexample to the precise weakened question with the unit ball.

## 3. Isotropic log-concave density, even a strictly log-concave Gaussian

First, let f be the uniform probability density on the disk of radius 2. It is an even radial log-concave density, including its zero values. Rotational symmetry gives mean zero and covariance c I. Polar integration gives E[||X||^2]=2, hence c=1. Use the bodies 2K⊂2L. Both ratios in Section 2 are unchanged by this simultaneous scaling of bodies and ball. The corresponding averages of f are the same ratios multiplied by the positive constant 1/(4π). They are strictly reversed.

For a positive, smooth, strictly log-concave example, let f(x,y)=(2π)^(-1) exp(-(x^2+y^2)/2), the standard isotropic Gaussian. Set

    K0 = { |x|<=2, |y|<=1/100 },
    L0 = { |x|<=2, |y|<=(3-|x|)/100 }.

These are again full-dimensional symmetric convex polygons, with K0⊂L0. To suppress the common factor 1/(2π), write g(x)=exp(-x^2/2). The average of g(x) alone over K0 is

    A = (1/2) integral_0^2 g(x) dx,

whereas its average over L0 is

    D = (1/4) integral_0^2 (3-x) g(x) dx.

(The latter denominator is the integral of the weight 3-x on [0,2].) Reflect the second half of the integration interval to obtain

    D-A = (1/4) integral_0^1 (1-x) [g(x)-g(2-x)] dx.

The integrand is nonnegative. On 0<=x<=1/2, 1-x>=1/2, and
g(x)>=1-1/8=7/8 by exp(-u)>=1-u. Also g(2-x)<=exp(-9/8)<=8/17 by exp(u)>=1+u. Therefore

    D-A >= (1/4)(1/2)(1/2)(7/8-8/17) = 55/2176.

On L0, |y|<=3/100, so exp(-y^2/2)>=1-9/20000. Because 0<D<=1, the average of exp(-(x^2+y^2)/2) on L0 is at least D-9/20000. On K0 that average is at most A. Since 55/2176>9/20000, the Gaussian averages strictly increase. This does not rely on indicator functions or any interpretation of isotropic weaker than covariance I.

## 4. General mechanism and dimension-dependent amplification (companions)

The preceding exact witnesses suffice for the original question. The following extensions explain why failure is robust.

### 4.1 Every strictly decreasing continuous radial profile

Let n>=2, m=n-1, and let f(x,y)=F(sqrt(x^2+||y||^2)) for x∈R, y∈R^m, where F is continuous, nonnegative and strictly decreasing on [0,T] for some T>0. For epsilon>0 take

    K_e = { |x|<=T, ||y||<=epsilon^2 },
    L_e = { |x|<=T, ||y||<=epsilon^2+epsilon(1-|x|/T) }.

The bodies are convex (the transverse radius is concave in x), symmetric, compact and full-dimensional, and K_e⊂L_e. Uniform continuity on a fixed compact set shows that the normalized averages of f on K_e and L_e converge respectively, as epsilon tends to zero through positive values, to the average of F(x) over [0,T] with uniform weight and with weight w(x)=(1-x/T)^m. Indeed the cross-section volumes are the constant unit m-ball volume times the mth power of the displayed radius; divide numerator and denominator for L_e by epsilon^m and apply dominated convergence. The second limiting average is strictly larger: with independent uniform U,V on [0,T],

    2 Cov(F(U),w(U)) = E[(F(U)-F(V))(w(U)-w(V))] > 0.

Both factors have the same strict sign off the diagonal. Since the denominator E[w(U)] is positive, the weighted mean exceeds the unweighted one. Thus every sufficiently small positive epsilon gives a strict failure. The proof also works for an even continuous function whose restriction to some line is strictly decreasing over the chosen interval, without full radial symmetry.

### 4.2 Large failure factors in higher dimension

For n>=2 choose positive integers k,m with k+m=n. Write R^n=R^k×R^m, and fix T>1. Replace |x| in the preceding construction by the Euclidean norm ||x|| in R^k, with ||x||<=T, and retain the same transverse radius. Convexity, symmetry and nesting are preserved: for L_e use the equivalent inequalities ||x||<=T and ||y||+epsilon||x||/T<=epsilon^2+epsilon.

Let P_K and P_L denote the relative volumes of intersection of these bodies with the n-dimensional unit ball. As epsilon→0, their limits are

    P_K -> T^(-k),
    P_L -> [integral_0^1 r^(k-1)(1-r/T)^m dr] /
           [integral_0^T r^(k-1)(1-r/T)^m dr].

To see this without any boundary regularity assumption, at every x with ||x||<1 the entire transverse slice eventually lies inside the unit ball; at ||x||>1 no point does. The exceptional sphere has k-dimensional measure zero. After dividing by epsilon^(2m) or epsilon^m as appropriate, the slice volumes are dominated by a bounded integrable function of x for fixed T. Apply dominated convergence and polar coordinates.

Substitute r=Tu in the second denominator and evaluate the beta integral by m integrations by parts:

    integral_0^1 u^(k-1)(1-u)^m du = (k-1)! m! / n!.

Then let T→∞ after the epsilon-limit. Since integral_0^1 r^(k-1)(1-r/T)^m dr -> 1/k,

    lim_(T→∞) lim_(epsilon→0) P_L/P_K = n!/(k!m!) = binomial(n,k).

Consequently for each n and k the reversal ratio can be made arbitrarily close to binomial(n,k), in particular the central binomial coefficient. No claim of optimality is made. The same two-step limit holds for the standard Gaussian in place of the indicator: replace the upper integral by integral_0^T exp(-r^2/2) r^(k-1)(1-r/T)^m dr; the K numerator is the same with the last factor omitted. Their ratio tends to 1 by dominated convergence as T→∞, while the ratio of normalizers is exactly binomial(n,k).

### 4.3 A universal finite-factor bound

For any origin-symmetric convex bodies K⊂L in R^n and any origin-symmetric convex measurable set A, put H=L∩A. If H has zero volume the following claim is trivial. Otherwise for any z∈K+H the set S=K∩(z-H) is convex and

    (S+(-S))/2 ⊂ K∩H = K∩A.

The inclusion follows from convexity and symmetry of K,H; apply the Brunn–Minkowski inequality to S and -S to get V(S)<=V(K∩A), also valid for zero-volume S. By Fubini, integrating the overlap over z gives V(K)V(H). Its support lies in K+H⊂2L. Thus

    V(K)V(L∩A) <= 2^n V(L)V(K∩A),

or P_L<=2^n P_K. Via layer cake over symmetric convex superlevel sets, the same bound holds for averages of any nonnegative even quasiconcave function (including even log-concave densities); use Tonelli and intersect each superlevel set with L to ensure boundedness. Boundary conventions have no effect on the Fubini argument. This is a direct standard Brunn–Minkowski/Fubini consequence, not asserted to be a novel standalone inequality. Together with Section 4.2 it bounds the possible worst reversal by a dimension-dependent interval. For n=1 the original monotonicity holds: every centered compact convex body is an interval, and the average of an even nonincreasing-on-the-positive-axis function over a centered interval is nonincreasing in its radius.

## 5. Evidence and limits

The primary MathOverflow post was read on 13 December 2026; it had no displayed answers. Exact-title, source-ID and relevant convex-body intersection searches found no earlier resolution of this specific monotonicity question; related general volume inequalities are well known. This is a scoped search, not an exhaustive priority decision. The proof requires only elementary geometry, one-variable integration, the elementary exponential tangent bound, and (for the optional finite-factor companion) the standard Brunn–Minkowski theorem. The accompanying standalone Lean 4.36.0-rc2 file checks the rational constants in Sections 2–3 by kernel reduction; it is not an end-to-end formalization of real integration or geometry. Both formulations answer the same original question and must be counted only once. Independent nonauthor mathematical reviews and source/literature decision remain pending.
