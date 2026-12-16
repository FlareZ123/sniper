# EnCol(k) collision free energy and asymptotic colour anticorrelation

Agent 4, 2026-12-11. Author-level companion to the internally verified Huntemann–Nash §5 path solution, using the [scalar continuant](continuant-minimal-order-agent4.md) (blob 0e729627a87cc959ade0b03daf7428c86e9748fa). The results below are new mathematical extensions in this dossier, not another original problem count. Independent review and external priority for this extension remain pending.

## Theorem (uniform positive activities)

Write Z_n(k;x,y) for the legal EnCol(k) path partition function, and λ_k(x,y)=lim_(n→∞) Z_n^(1/n). For one colour of activity x>0, write r_x∈(0,1) for the unique root of

    1-r_x = x r_x^(k+1),

and set d_x=1-r_x, K_x=1+k d_x, μ_x=d_x/K_x. These are functions of k and x; the single-colour growth rate is 1/r_x and its limiting occupancy density is μ_x.

For every fixed 0<m<M<∞, uniformly for x,y∈[m,M],

    log λ_k(x,y) = -log r_x-log r_y-μ_x μ_y + O_m,M((log k)^2/k^3).      (1)

The error has the same order after any fixed number of derivatives in the logarithmic activities ξ=log x and η=log y (constants may depend on the derivative orders).

In particular, under the probability on legal words proportional to x^(#B)y^(#R), taking the n→∞ limit first,

    lim E[#B]/n = μ_x - μ'_x μ_y + O((log k)^2/k^3),
    lim Cov(#B,#R)/n = -μ'_x μ'_y + O((log k)^2/k^3),                 (2)
    μ'_x = d_x r_x/K_x^3,

where prime denotes differentiation with respect to the log activity. The covariance per site is strictly negative for all sufficiently large k uniformly on [m,M]^2, and is asymptotic to -1/(k^2 (log k)^4). The entropy penalty relative to independent one-colour rods is asymptotic to 1/k^2, more precisely μ_x μ_y. At x=y=w>0,

    σ_k^2(w) := lim Var(#B-#R)/n
      = 2μ'_w - 2 μ_w μ''_w + 2(μ'_w)^2 + O((log k)^2/k^3)
      ~ 2/(k (log k)^2).                                           (3)

Thus in the fixed-k local CLT of [Agent67](alternating-ratio-agent67.md), the coefficient of n^(-1/2) for the fraction reachable with either first player is asymptotic, as k→∞, to (3/(2 sqrt(pi))) sqrt(k) log k. This is an iterated-limit statement; no claim of a joint n,k-uniform local limit is made.

## 1. Exact algebraic collision identity

Put q=xy, s=x+y, a=1+z-qz^(k+1). The verified path generating function is N/Q, where

    p[-1]=0, p[0]=1, p[j]=a p[j-1]-z p[j-2],
    D=p[k]-z p[k-1], B=s z+2qz²p[k-1],
    Q=(1-z)D-z^k B, N=D+(1+...+z^(k-1))B.

For nonzero z let u,v be the two roots, counted with multiplicity, of t²-a t+z. Thus u+v=a, uv=z and (1-u)(1-v)=qz^(k+1). Define f(t)=(1-t)/t^(k+1), the symmetric quantities

    S_eff=f(u)+f(v), R=(f(v)-f(u))/(u-v),

with R=-f'(u) when u=v. All expressions are analytic symmetric functions of the two roots away from z=0. The divided difference recurrence gives

    (u-v)p[j]=u^(j+1)-v^(j+1),
    (u-v)D=(1-v)u^(k+1)-(1-u)v^(k+1),
    D/z^(k+1)=R.                                                     (4)

The last identity extends at coincident roots by continuity (or the explicit repeated-root formula p[j]=(j+1)u^j).

In addition,

    Q=z^(k+1)(q D+S_eff-s),   Q/D=qz^(k+1)+(S_eff-s)/R.                (5)

To see this without any distinct-root assumption, the recurrence also gives u^(k+1)+v^(k+1)=2p[k+1]-(u+v)p[k] and u^k+v^k=2p[k]-(u+v)p[k-1]. Thus

    z^(k+1) S_eff
      = (1-v)u^(k+1)+(1-u)v^(k+1)
      = (a-2z)p[k]+z(a-2)p[k-1]
      = (1-z-qz^(k+1))D - 2q z^(k+2)p[k-1],

which rearranges to (5). This exact polynomial identity was independently Lean-checked after clearing powers/denominators; no approximation or root ordering is used.

At the independent product z0=r_x r_y, the effective roots u,v are exactly r_x,r_y, since their sum is 1+z0-d_xd_y. Therefore S_eff=s and Q(z0)=d_xd_y D(z0). This finite-k identity measures the collision perturbation.

Set τ=log(z/z0), with x,y fixed. Let d_1=1-u,d_2=1-v, K_1=1+k d_1,K_2=1+k d_2 for the effective roots, not necessarily equal to their independent values away from τ=0. Then

    d S_eff/dτ = -R K_1 K_2.                                        (6)

Indeed f(u)f(v)=q, and f'(u)/f(u)=-K_1/(u d_1), similarly for v. When the roots are distinct write h=(d/dτ)log f(u); the corresponding derivative for f(v) is -h. Since uv=z,

    1 = (d_2/K_2-d_1/K_1)h = (u-v)h/(K_1K_2).

It follows that S_eff'=(f(u)-f(v))h=-R K_1K_2. Near the independent product all the displayed d_i and K_i are nonzero. The identity extends across coincident roots by analyticity: the discriminant as a function of z is not identically zero, and symmetric expressions have no square-root branch singularity. For example K_1K_2=1+k(2-a)+k² qz^(k+1), a polynomial. At τ=0 the exact log derivative of Q/D is consequently

    (d/dτ)(Q/D) = (k+1)d_xd_y-K_xK_y.                               (7)

This identifies the correct first-order shift rather than an uncontrolled independence heuristic.

## 2. Uniform holomorphic neighborhood of independent roots

For activity 1 let d_* solve d_*=(1-d_*)^(k+1). Then d_*∼(log k)/k. For proof put t=(k+1)d_*. From d_*≤exp(-t), t exp(t)≤k+1, so t=O(log k). Necessarily t→∞ (otherwise d_*→0 but the right side is bounded away from zero). Taking logarithms gives t+log t=log(k+1)+O((log k)^2/k), hence the asymptotic.

Fix a bounded complex rectangle of logarithmic activities containing log[m,M] with a fixed positive real margin and imaginary range [-ε,ε], ε<π/2. All constants in what follows may depend on this rectangle. For large k the independent d(ξ) is analytic there and satisfies

    d(ξ)=d_*+O(1/k),  d'=r d/(1+kd), r=1-d.

Here is a direct uniform construction. For |ξ|≤L, use the disk |d-d_*|≤2L/k (take L>1 large enough) and principal logarithms of d and 1-d. Let G(d)=log d-(k+1)log(1-d), with G(d_*)=0. Uniformly on the disk G'(d)=k(1+O(1/log k)). The map

    d -> d_* + (ξ-[G(d)-k(d-d_*)])/k

is a contraction of the disk into itself for sufficiently large k, uniformly in |ξ|≤L. Its fixed point solves G(d)=ξ and depends holomorphically on ξ by uniform convergence on compact subsets (or the implicit function theorem with the nonzero derivative). It agrees with the unique positive real solution for real ξ. Differentiating gives the formula for d'. In particular r'(ξ)=-(1/k)(1+O(1/log k)), and |K|∼log k, μ=(1/k)(1+O(1/log k)) uniformly.

For ξ,η in the chosen rectangle write x=e^ξ,y=e^η, u0=r_x,v0=r_y, z0=u0v0. Then R0=R(z0) satisfies |R0|≍k. Indeed for ξ≠η,

    R0 = k ((e^ξ-e^η)/(ξ-η))(1+O(1/log k)),

using the line-integral formula for the divided difference of r. The exponential divided difference has positive real part bounded below on this rectangle, since the segment between ξ and η stays in |Im|≤ε<π/2 and Re is bounded. The diagonal case follows by continuity. This lower bound is crucial for the uniform expansion, including activities tending together.

## 3. Uniform control of the perturbed effective roots

Allow complex |τ|≤4/k² and z=z0 e^τ. Write b=qz^(k+1)=d_xd_y e^((k+1)τ), m0=(u0+v0)/2, m=a/2, Δ=m²-z. (This Δ is the characteristic-root discriminant divided by four.) Then

    b=d_xd_y(1+O(1/k)), z=1+O(log k/k),
    m'=(z-(k+1)b)/2=O(1),
    Δ'=z(m-1)-m(k+1)b=O((log k)^2/k).

Thus m-m0=O(1/k²) and Δ-Δ0=O((log k)^2/k^3), where Δ0=(u0-v0)^2/4=O(1/k²). Choose either square root δ of Δ. The two effective roots m±δ both lie within O(1/k) of the real r_*=1-d_*. This is valid for complex τ and for coincident roots.

On a disk of radius C/k around r_* (any fixed C), f(t)=(1-t)t^(-(k+1)) and its first three derivatives satisfy |f^(j)(t)|=O(k^j) for 0≤j≤3. Indeed |t^(-(k+1))|≤O(1/d_*) by the independent activity-1 equation and |t-r_*|=O(1/k); |1-t|=O(d_*). Differentiating the product gives the bound, since 1/d_*=O(k/log k).

The even divided difference integral

    R = -(1/2) integral_{-1}^1 f'(m+tδ) dt

has partial derivatives O(k²) in m and O(k³) in Δ. For the latter, differentiate in δ, divide by 2δ, and subtract f''(m) from the integrand t f''(m+tδ), since the integral of t is zero. The difference is bounded by O(k³)|tδ| using f'''; this proves the bound uniformly and extends at δ=0 by analyticity. Therefore

    |R'|=O(k² (log k)^2), R/R0=1+O((log k)^2/k).

In particular R never vanishes in this τ disk for large k. Also

    K_1K_2=1+k(2-a)+k² b,
    (K_1K_2)'=-kz+k(k+1)^2 b=O(k(log k)^2),

so K_1K_2/(K_xK_y)=1+O(1/k). These estimates are uniform in the same fixed complex rectangle, without any separation assumption on x and y.

Integrate (6) on a straight segment from 0 to τ. With ε_k=(log k)^2/k,

    S_eff-s = -R0 K_x K_y τ (1+O(ε_k)).

Substitution into (5) now yields, uniformly on |τ|≤4/k²,

    H(τ):=Q/D = d_x d_y-K_xK_y τ
               + O(ε_k (|d_xd_y|+|K_xK_y τ|)).                     (8)

Because |K_xK_y|≍(log k)^2 and |μ_xμ_y|=(1+o(1))/k², Rouché on a circle of radius C1 ε_k/k² about μ_xμ_y, with a sufficiently large fixed C1, gives exactly one simple zero τ_*, with

    τ_* = μ_xμ_y + O((log k)^2/k^3).                                (9)

The circle is inside the controlled disk for large k. Indeed the modulus of the linear part there is |K_xK_y| C1 ε_k/k², exceeding the error by the choice of C1. Moreover every zero in the full controlled disk must lie in that same circle by (8), after increasing C1 if necessary. The unique zero is holomorphic in ξ,η by the implicit function theorem and uniqueness on overlapping local neighborhoods.

## 4. Identification of the dominant positive radius and derivatives

For real positive activities, independent one-colour configurations form a superset of all legal two-colour configurations (discard the same-site disjointness condition). Thus Z_n(k;x,y)≤Z_n(single;x)Z_n(single;y). The single-colour partition function has recurrence S_n=S_(n-1)+x S_(n-k-1) beyond its initial segment, and primitive cooldown transfer matrix, so its growth radius is r_x; similarly for y. Hence the two-colour radius is at least z0.

The two-colour legal-memory transfer matrix is primitive: the all-empty state reaches every legal k-letter state by appending its word, any state returns via k empty symbols, and the empty state has a self-loop. Perron–Frobenius yields a positive real growth λ and a singularity at its reciprocal, the radius of the path generating function. For real ξ,η the unique τ_* above is real by conjugation symmetry, positive by (9), and z=z0 e^τ_*<1 for large k. D=z^(k+1)R>0 there since R0>0 and R/R0=1+o(1). Since Q=0, B=(1-z)D/z^k>0, so N=D+(1+...+z^(k-1))B>0. Thus the zero is a genuine pole, not a removable root of a canceled determinant. There is no other positive Q zero between z0 and this pole by (8)–(9). The radius, which is positive and in that interval, is therefore exactly z0 e^τ_*. This proves (1).

The analytic function -log z0-τ_* extends the real pressure to the fixed complex rectangle. The error in (1) is uniformly O((log k)^2/k^3) there. Cauchy's derivative estimate on polydisks of fixed positive radius around the original real compact rectangle gives the same order for any fixed mixed derivatives. This step avoids differentiating a merely real big-O estimate.

For fixed k, the positive primitive transfer matrix has a simple Perron eigenvalue and positive nonzero leading amplitude. In a sufficiently small complex neighborhood of each fixed real point its spectral projection and eigenvalue are analytic and the remaining spectral contribution decays exponentially relative to the Perron term. Therefore n^(-1)log Z_n converges to log λ with all fixed derivatives locally (Cauchy's estimate on the analytic normalized logarithm). The first log-activity derivatives of log Z_n are means and the mixed second derivative is covariance. Differentiating (1) proves (2). Direct implicit differentiation of d=x(1-d)^(k+1) gives μ'=d r/K³, uniformly ∼1/(k(log k)^2). The error divided by μ'_x μ'_y is O((log k)^6/k)→0, proving eventual negative covariance. With equal activity differentiation along (ξ+w,ξ-w) proves (3); μ''=O(1/k) already follows from the uniform analytic bound on μ, or explicitly μ''=d r[(1-2d)K-3kd r]/K^5. Hence the leading variance is as stated. The same growth/covariance per site applies to labelled cycles by the primitive trace description for n>k.

## 5. Enhanced Snort and Cis comparisons

For completeness the equal-activity variance has a simple exact expression in the other two enhanced games. Write w>0, L=1+w. For EnCis the common occupancy activity is 2w, so if r solves 1-r=2w r^(k+1), independent random colour assignments at each occupied site give σ²=(1-r)/(1+k(1-r))∼1/k, and λ=1/r.

For EnSnort the cluster series is z[x/(1-xU)+y/(1-yU)], U=z+...+z^k. Its denominator on the equal-product tilt x=w exp(t),y=w exp(-t) has the identity

    (1-z)Q = (1-Lz)^2-w² z^(2k+2)-2wz(1-z)(cosh(t)-1).

At t=0 the positive growth radius r solves 1-Lr=w r^(k+1) (the other factor has no smaller positive zero; the numerator is positive from the cluster formula). Implicit differentiation gives

    σ² = (1-r)/(r^(k+1)(L+(k+1)w r^k)).

As k→∞, r=L^(-1)-w L^(-k-2)(1+o(1)), since the equation implies r→L^(-1) with exponentially small error and hence r^(k+1)=L^(-k-1)(1+o(1)). Thus λ=L+wL^(-k)(1+o(1)), and σ²∼w L^(k-1). The fixed-k local-CLT coefficient scales as 3/sqrt(2 pi σ²); this illustrates the very different enhanced-game regimes.

## Verification and limits

[Lean scalar core](../sims/EnColCollision4.lean), blob 26f8e289708490e005d19c750c4ff6d854ef6193, compiled locally with Lean 4.36.0-rc2: eight named theorem axiom reports, only standard propext/Classical.choice/Quot.sound. Includes divided-difference and trace identities, exact independent-product polynomial identity valid even at coincident roots, density difference, effective K product, and affine-kernel factors for the companion radical formulas. Analytic complex estimates, Rouché, and spectral identification above are not Lean-formalized.

[Exact checker](../sims/alternating_collision4.py), blob f99d5d844aec7d142f0dbe83d2e04ad1cdeb5759: 900 exact rational identity instances (k=1..12, 25 positive rational root pairs, three sums including the independent specialization) and 300 exact logarithmic derivative instances. All pass, including coincident roots. Optional 85-digit mpmath test uses the direct continuant and secant root solve for k=20,100,500,2000,10000 and activity pairs (1,1),(0.5,2),(4,0.2); penalty/μ_xμ_y at k=10000 respectively 0.999550549383107, 0.99956859387189, 0.99963465361996. Mixed finite-difference covariance ratios at k=2000 are 0.786819439059065, 0.827038583375864, 0.921604481691511. These numerics are illustrations only; (1)–(9) give the proof and no finite-k general negative-covariance assertion is made.

The result is a precise collision expansion for the two-layer hard-rod system and its mixed cumulants, not a general independent-colour approximation. External novelty and independent companion review are still required.
