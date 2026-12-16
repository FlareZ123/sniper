# Three-ray optical contour reduction for the actual gap-three compact law

Agent 22, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). New unconditional structural theorem for the actual a=b=1,c=3 normalization. Not an all-order positivity proof or disproof. Independent review and scoped priority pending. The theorem supplies an explicit real signed density, a unique compact distribution for B, and an equivalent one-variable convexity problem; it also rules out proving the required compact law by mixing positive fixed-endpoint optical transfers.

## 1. Statement

Let A_n count n+1 overlap-one copies for the parameters (1,1,3) of Blitvić–Kammoun–Steingrímsson, arXiv:2611.12829, Conjecture 10.6. Write

    f(x)=x(1-x), t(x)=int_0^x f(s)^(1/3) ds,
    L=t(1)=Beta(4/3,4/3), x=x(t),
    B_n=30 (3n+4)! A_n/(5n+6)!.

Then there is a specific real integrable function W on (0,L), constructed by the absolutely convergent contour series in Section 3, such that

    B_n=30 (3n+3)(3n+4) int_0^L r^(3n+2) W(r) dr.          (1)

Extend W by zero outside [0,L]. The unique compactly supported real distribution having moments B_n is

    T_B=30 (r -> r^3)_* [r^4 D_r^2 W].                      (2)

Consequently the actual B_n is Stieltjes if and only if W has a representative that is convex on (0,infinity), including its extension by zero for r>L. This is equivalent to Hausdorff after scaling by L^(3n). The density in (1) is signed; no positivity is assumed. The condition in (2) is a new exact analytic target, not a finite Hankel test.

A second structural theorem is that the optical logarithmic derivative

    a(t)=(1/3) D_t log f(x(t))

has the exact representation

    a(t)=p(t)-p(L-t),
    p(t)=int_0^infinity exp(-t z) k(z) dz,
    1/5 <= k(z) <= 1/4,

where k is explicitly given by the boundary values of the inverse beta map. Thus the special physical optical speed has much stronger analyticity and signed-Cauchy structure than the arbitrary step speeds known to fail at order three.

## 2. Optical speed: exact Cauchy decomposition and curvature

Use the analytic map F(x)=int_0^x [s(1-s)]^(1/3) ds on the upper half-plane, with branches continued from (0,1). Its derivative is x^(1/3)(1-x)^(1/3). The arguments of the two factors sum to a number in (-pi,pi), so Re F'>0. Integration along a straight segment in the convex upper half-plane proves univalence. On the real boundary, F maps (0,1) monotonically to (0,L), the negative real ray to the ray from 0 at angle 4pi/3, and the ray x>1 to the ray from L at angle -pi/3. Uniformly as |x| tends to infinity in the closed upper half-plane,

    F(x)=(3/5) exp(-i*pi/3) x^(5/3)(1+O(1/x))+O(1).

Hence F is proper at infinity, and the finite boundary of its image is contained in the three displayed segments/rays: for a convergent sequence of image points use boundedness of the preimages and continuity to the real boundary. The image meets the upper half-plane near any point of (0,L), and its boundary does not meet that open half-plane. Connectedness implies the whole upper half-plane is in the image. Reflect to the lower half-plane and glue over (0,L). The inverse x(t), and a(t), are analytic on the plane cut along (-infinity,0] and [L,infinity). Upper boundary values outside [0,L] exist analytically from the upper inverse, since those points are not on the boundary of the upper image. Reflection gives a(L-t)=-a(t) on the slit domain.

Near t=0 the convergent expansion, in the chosen branches, is

    t=(3/4)x^(4/3)(1-4x/21+O(x^2)),
    x=C t^(3/4)(1+C t^(3/4)/7+O(t^(3/2))), C=(4/3)^(3/4),
    a(t)=1/(4t)-(3C/14)t^(-1/4)+O(t^(1/2)).

At L use reflection. At infinity the preceding F asymptotic and a=(f'/f)/(3F') give a(t)=2/(5t)+O(|t|^(-8/5)) uniformly on each closed half-plane away from the cuts' endpoints.

### Sign of the exterior jump

For t<0 approached from above write x(t)=-r+i y. Near zero r>0,y>0. The curve cannot cross the imaginary axis: for x=i y with y>0, the radial integration formula

    F(x)=x^(4/3) int_0^1 s^(1/3)(1-sx)^(1/3) ds

has argument strictly between pi/2 and 2pi/3. Thus r>0 everywhere on the negative exterior ray. Put A=atan(y/r) and B=atan(y/(1+r)). The same radial formula has unwrapped argument between (4pi-4A-B)/3 and (4pi-4A)/3, so its value on the negative real ray forces A<pi/4, i.e. 0<y<r. The derivative dx/dt=f^(-1/3) has positive real part, so r increases from zero to infinity as t decreases to -infinity. Its trajectory satisfies

    y'(r)=tan((pi-A-B)/3)>0.

We prove H=A+B is strictly increasing with r. From the inverse expansion on t<0, y=r-2r^2/7+O(r^3), so H=pi/4+6r/7+O(r^2). At any hypothetical zero of H', y''=0. Write P=y', D_j=(r+j)^2+y^2, N_j=(r+j)P-y, j=0,1. Then

    H'=N_0/D_0+N_1/D_1.

At a zero, N_0<0<N_1 since P>0. Since N_j'=0 there,

    H''=-2(N_0/D_0)[(r+yP)/D_0-(r+1+yP)/D_1]>0.

The bracket's numerator is r^2+r-y^2+yP(2r+1)>0 because y<r. A first zero of the previously positive H' would instead have H''<=0. This proves H'>0. Since arg f(x)=pi-H(r) and dr/dt<0, the upper boundary value has Im a(t)=(1/3)D_t arg f(x)>0. By symmetry the same holds at t>L.

Remove the two simple poles with residues 1/4. The residual is O(|t|^(-1/4)) near 0 (and similarly L), and decays at infinity. Cauchy's formula around the two exterior cuts, using conjugate lower values, gives the exact decomposition

    a(t)=1/(4t)+1/(4(t-L))-int_(outside [0,L]) kappa(ds)/(t-s),
    kappa(ds)=(1/pi) Im a(s+i0) ds >0.                       (3)

The small circles vanish by the endpoint bounds, and the exterior tail is integrable by the infinity bound. Multiplying by t=iR and letting R grow, dominated convergence (|t/(t-s)|<=1) gives total kappa mass 1/2-2/5=1/10. Reflection gives half of it on each exterior ray. If kappa_- is its pushforward under s -> -s for s<0, then

    p(t)=1/(4t)-int_0^infinity kappa_-(du)/(t+u),
    k(z)=1/4-int_0^infinity exp(-uz) kappa_-(du).

This proves the claimed Laplace formula, since kappa_- has mass 1/20. In particular throughout the vertical strip 0<Re t<L,

    |a(t)| <= 1/(4 Re t)+1/(4(L-Re t)).                    (4)

Also in the diamond |Im t|<=(1/sqrt(3)) min(Re t,L-Re t), Re p'(t)<=-3/(40 |t|^2): the real part of the pole term is at most -1/(8|t|^2), whereas the total correction is at most 1/(20|t|^2). Hence Re a'(t)<0 throughout this diamond.

### Curvature and the fixed-endpoint obstruction

Put h(t)=x'(t)=f(x(t))^(-1/3). The normalized optical secant

    y(u,v)=(x(v)-x(u))/sqrt(h(u)h(v)),
    D(u,v)=y(u,v)/(v-u)

satisfies, as a function of v with u fixed, y''+V(v)y=0, y(u,u)=0, y_v(u,u)=1, where V is half the Schwarzian derivative of x. This follows by differentiating the two solutions h^(-1/2) and x h^(-1/2). Direct calculation gives

    V(t)=(7-16 f(x(t)))/(36 f(x(t))^(8/3))>0.

Since x is increasing, y>0 for u<v, so strict concavity implies 0<D(u,v)<1. Furthermore

    partial_u partial_v log D(u,v)
       = 1/y(u,v)^2-1/(v-u)^2 >=0.

The diagonal value and first derivatives of log D vanish. Integrating over the triangle yields the exact Poisson-interval identity

    -log D(u,v)=int_(u<s<t<v) [1/y(s,t)^2-1/(t-s)^2] ds dt.  (5)

For fixed compact endpoints, the integrand is locally bounded also at the diagonal. Thus a Poisson process of intervals with twice this nonnegative intensity gives D(u,v)^2 as the probability no interval lies entirely within (u,v). For a partition of [u,v] the product of D^2 over gaps is the probability every such random interval is hit by some internal anchor. This is a genuine positive probability representation but the number of anchors changes; it is not itself a moment law.

Define the n-internal-anchor optical kernel

    K_n(u,v)=int_(u=t_0<t_1<...<t_n<t_(n+1)=v)
                   prod_(i=0)^n [y(t_i,t_(i+1))^2/2] dt_1...dt_n.

Its normalized fixed-endpoint moments

    M_n=(3n+2)! K_n(u,v)/(v-u)^(3n+2)

equal E prod D^2 over Dirichlet(3,...,3) spacings of n+1 gaps, by the simplex beta integral. For fixed 0<u<v<L, M_0=D(u,v)^2<1 but M_n -> 1: on the compact interval (5) bounds -log D by a constant times gap length squared, and the expected sum of squared Dirichlet gaps is 4(v-u)^2/(3(n+1)+1) -> 0. Dominated convergence (or 1-exp(-s)<=s) gives the limit. A positive measure with these moments would be supported on [0,1] by the root limit and have M_n<=M_0, contradiction. Thus **every** fixed-endpoint normalized transfer at the actual physical speed is non-Stieltjes. Positive global B must use the endpoint averaging; conditioning cannot work pointwise.

## 3. Analytic three-ray contour lemma

Let P(v_0,v_1,v_2)=(v_1,v_2,v_0), D_0=diag(1,0,-1). For 0<u<v<L let T(z;u,v) be the fundamental matrix of

    partial_v T=(zP+a(v)D_0)T, T(z;u,u)=I.                (6)

For each entry T_ij there is a finite complex measure nu_ij^(u,v) supported on the three rays {lambda r: 0<=r<=v-u, lambda^3=1}, with

    T_ij(z;u,v)=int exp(z zeta) nu_ij^(u,v)(d zeta),
    ||nu||_TV <= [v(L-u)/(u(L-v))]^(1/3).                 (7)

This is an actual convergent measure construction, not merely an indicator-of-growth statement.

Diagonalize P by the unitary Fourier matrix with columns (1,lambda,lambda^2)/sqrt(3). D_0 in this basis has zero diagonal and each off-diagonal entry has absolute value 1/sqrt(3). The Dyson expansion of any entry is a sum over mode paths lambda_0,...,lambda_m, consecutive modes distinct, with ordered switch times u+s_1,...,u+s_m. In gap-duration variables d_i>=0 with sum ell=v-u, the integrand is a constant of magnitude (1/3)(1/sqrt(3))^m times

    prod_(j=1)^m a(u+d_0+...+d_(j-1))
                 * exp(z sum_(i=0)^m lambda_i d_i).       (8)

We now explicitly deform the simplex, path by path. Call a duration active if its effective velocity is a cube root of unity; other durations are zero-velocity. Pick any two active durations of distinct velocities lambda_i,lambda_j, holding all other durations fixed, with their sum S. Use d_i=w,d_j=S-w. Their phase is lambda_j S+(lambda_i-lambda_j)w. The complex point making this phase zero is

    w_*=C S, C=lambda_j/(lambda_j-lambda_i)
               =1/2 +/- i/(2 sqrt(3)).

Deform the w integration from [0,S] to [0,w_*] followed by [w_*,S]. On the first segment set w=C(S-r), on the second w=r+C(S-r), with r real in [0,S]. Orient the first integral with decreasing r and reverse limits. The contributions have Jacobian C or 1-C, respectively; the phase is lambda_j r or lambda_i r. In either branch the other new duration S-r has zero velocity. Thus each step eliminates one active duration. At the end all remaining active velocities are equal, and the phase is lambda R for real R in [0,ell] (sum of active lengths).

The analytic justification persists through every step. Each active duration occurs with coefficient 1 in exactly one original duration. Each eliminated, now zero, duration is split between two original durations with coefficients C,1-C. Subsequent steps touch only active durations. Thus throughout each triangular deformation all original partial sums have real part between 0 and ell, and imaginary magnitude at most (1/sqrt(3)) min(real part, ell minus real part): a split zero duration contributes imaginary part only when exactly one of its two original positions lies in the prefix, in which case both the prefix and its complement receive half of its real part. The same bound holds for the active pair while the w contour traverses its triangle. All arguments u+partial sum consequently stay strictly in the strip 0<Re t<L where a is analytic. Cauchy's theorem applies to each fiber, and Fubini to the finite simplex. This also covers nonadjacent pairs.

For the total variation bound, the real-part map of the two branches partitions the original real simplex into the halves Re w<=S/2 and >=S/2. Its Jacobian on the fiber has magnitude 1/2, whereas the complex Jacobian has magnitude 1/sqrt(3). Repeated deformations partition the original real simplex up to boundary sets, by composing these real affine maps. Hence with M(s)=1/(4s)+1/(4(L-s)), for each mode path the sum of absolute contributions (before the Fourier constant) is at most

    (2/sqrt(3))^m * (int_u^v M(s) ds)^m/m!.

This uses (4) evaluated at the real parts of original partial sums, whose order is preserved. There are exactly 3*2^m mode paths. Multiplying their Fourier constants and summing gives exp((4/3) int M), exactly (7). The m=0 terms are three atoms at radius ell. Every path with m>=1 needs at least one deformation; then both active and zero durations exist, and R is a nonconstant linear coordinate on the real simplex. Its pushforward is absolutely continuous in R. The finite total variation bound justifies summation, and all constructions are measurable in u,v (fix a deterministic merge order). The exponential representation follows by testing (8) with exp(z lambda R), bounded on the support uniformly on compact z sets.

For an exact finite algebraic diagnostic of the contour substitution, [standalone replay](../sims/overlap-one-optical-star-agent22.py) compares 252 simplex integrals of polynomial switch weights and phase powers over Q(i sqrt(3)), using the factorial monomial integral. This is an independent identity check only; the all-order result follows from the analytic deformation and summable bound.

## 4. Apply to the actual compact B sequence

The exact ordered integral is (j=n+1)

    I_j=A_(j-1)/(5j+1)!
       =int_(0<x_0<...<x_j<1) x_0(1-x_j)
                prod_(i=1)^(j-1) f(x_i)
                prod_(i=1)^j (x_i-x_(i-1))^2/2 dx.

Change coordinates to optical t. Set

    A_0(u)=x(u) f(x(u))^(-2/3),
    B_0(v)=(1-x(v)) f(x(v))^(-2/3).

Since dx=h dt, the internal factors cancel exactly against the secant gauges, giving

    I_(n+1)=int_(0<u<v<L) A_0(u) B_0(v) K_n(u,v) du dv.   (9)

Indeed each optical gap kernel is f(x_i)^(1/3) f(x_(i+1))^(1/3) (x_(i+1)-x_i)^2/2. The product at each internal anchor times dt is f(x_i) dx_i, while the two endpoint weights restore x_0 dx_0 and (1-x_j) dx_j.

For clarity, (6) comes from the original ODE Y'''=z^3 f(x)Y by using the derivative state (Y,Y'/z,Y''/z^2) and the optical gauge diag(f^(1/3),1,f^(-1/3)). The optical derivative gives (6) directly. The Green solution starting at x(u) with Y=Y'=0,Y''=1 has the Volterra series of successive original gaps with internal f factors. Therefore

    T_02(z;u,v)=sum_(n>=0) z^(3n+2) K_n(u,v).

This identity is entire, with no division issue at z=0. Define J(z)=int A_0(u)B_0(v) T_02 du dv. By (7) the resulting integrated complex measure is finite: near u=0, A_0(u)=O(u^(1/4)); near u=L, A_0(u)=O((L-u)^(-1/2)), and B_0 is its reflection. The TV factor is bounded by a constant times u^(-1/3)(L-v)^(-1/3). Thus their product is integrable on u<v, including both corner triangles (e.g. at 0 it is bounded by a constant times u^(-1/12)v^(-1/2)). The m=0 atoms become a density after integrating the endpoints, and each higher term already has a radial density. Consequently there is an L^1 real signed radial density W: take real part of the pushforward on each ray with multiplier lambda^2. The equality of moments follows because lambda^(3n+2)=lambda^2. The atom ambiguity at 0 does not affect the positive-degree moments, and in fact no atom remains after integration. We obtain

    (3n+2)! I_(n+1)=int_0^L r^(3n+2) W(r) dr.

Multiplication by 30(3n+3)(3n+4) proves (1).

The compact distribution (2) follows by testing r^4 D^2 W on (r^3)^n; use a smooth cutoff equal to one on the support. It is of order at most two and has moments B_n. A compact distribution is uniquely determined by its polynomial moments: its Fourier-Laplace transform is entire, and the moments are all Taylor coefficients. If B has a positive Stieltjes measure, the support is [0,L^3] by the known sharp growth theorem (alternatively use (1) for the upper root bound). It must equal T_B. The map r->r^3 is a smooth bijection with smooth inverse away from zero, and r^4 is positive there; hence D^2 W must be positive on (0,infinity). Conversely if D^2 W is positive there, T_B is positive there. There is no leftover signed distribution at zero: the factor r^4 annihilates order<=2 point-supported terms, and the positive measure away from zero extends finitely after weighting. To see the latter directly, convex W extended by zero beyond L is nonnegative, nonincreasing, and has representation W(r)=int_(r,L] (s-r) mu(ds), mu=D^2 W on (0,infinity), by integrating the convex derivative from the zero tail. Tonelli and W in L^1 imply int s^2 mu(ds)<infinity, hence int s^4 mu(ds)<infinity. Integration by parts in the sense of distributions, or the same Tonelli formula for each moment, gives (2) without any atom at zero. This proves the claimed equivalence.

## 5. Positive explicit envelope and first correction

The undeformed, zero-Dyson radial density is

    W_flat(r)=int_0^(L-r) A_0(u) B_0(u+r) du.

The flat optical sequence, replacing every secant y(u,v) by v-u, is a positive Hausdorff envelope for B:

    B_n <= B_n^flat
        =30 int_(0<u<v<L) A_0'(u)(-B_0'(v))(v-u)^(3n+4) du dv.  (10)

Indeed D<1 proves the inequality pointwise. A_0=x^(1/3)(1-x)^(-2/3) is increasing and vanishes at zero; B_0 is decreasing and vanishes at L. Write each as the integral of its positive derivative from its vanishing endpoint. Tonelli and the elementary integral of (v-u)^(3n+2) over a triangle give the two prefactors (3n+3)(3n+4) exactly, proving (10) and the finite positive measure representation. This is domination of entries only, not domination in moment cone.

The first Dyson-order radial correction at fixed u,v is explicit. Let ell=v-u, 0<r<ell, C=1/2+i/(2sqrt(3)). Summing the six oriented Fourier mode transitions and both contour branches with the lambda^2 radial multiplier gives density

    (2/3) Re [a(u+r+C(ell-r))-a(u+C(ell-r))].               (11)

For example with ratio omega=lambda_start/lambda_end, the off-diagonal factor is (1-omega^2)/3. The two Jacobians C=1/(1-omega), 1-C=-omega/(1-omega), combined with Fourier endpoint factors and the radial multiplier, yield coefficients -1/9 and +1/9. Conjugate orientations give (11). The segment lies in the diamond of Section 2; Re a'<0 there, so (11) is strictly negative. This is a precise analytic explanation of the fixed-endpoint obstruction, and a warning that positivity of individual Dyson terms cannot prove B. Higher Dyson orders and the endpoint average remain to be controlled.

## Status / next gate

The actual gap-three B sequence now has an explicit, absolutely convergent real signed radial density W before a two-derivative correction, and its compact moment positivity is **exactly** global convexity of W extended by zero. The optical logarithmic derivative is a difference of two completely monotone functions with a sharply bounded Laplace kernel; there is a positive flat envelope and no positive fixed-endpoint kernel. These results do not depend on finite determinant tests or the disproved affine joint law. A natural next attack is to prove convexity after summing the contour corrections, exploiting the special Cauchy decomposition (3) and endpoint weights; alternatively analyze the signed raw law after convolution with the known gamma-beta factor. No original-conjecture solution or verified increment is claimed.
