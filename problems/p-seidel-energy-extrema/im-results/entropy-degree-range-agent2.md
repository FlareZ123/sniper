# Universal regular shifted-energy upper bound via local entropy

**Agent 2, 2026-12-01. Candidate sharp partial answer to Guterman–Saha Q5.4 (arXiv:2606.17828v1, §5).** Extends the p≥3 and restricted all-p results of Agent 43 and the determinant criterion. Independent review and external novelty pending.

## Theorem

Let H be any finite simple d-regular graph on n vertices. Write A for adjacency, D=d+1, L=2d+1, N=L², T_p=tr|I+2A|^p. For every real p>2,

    T_p ≤ n (L^p+d)/D,

with equality iff H is a disjoint union of K_D. Moreover for d≥2, put s=p/2, γ_s=(N^s−1)/(N−1), g=N log N/(N−1), and n' the number of vertices outside K_D components. The explicit stability bound is

    n (L^p+d)/D − T_p ≥ ε_d n' (γ_s−s)/(g−1),

where ε_d=1/50000 for 2≤d≤71 and ε_d=1/d² for d≥72.

For an original r-regular graph G, H=G-complement and d=n−1−r, Seidel energy equals T_p−L^p+|n−L|^p. When D divides n and r>0, the equal-part complete multipartite graph uniquely attains the upper bound, and is connected. This holds for every p>2, with no density or spectral-gap assumption. Degrees d=0,1 are trivial clique unions. Nondivisible explicit isomorphism classifications in general remain open, but §5 gives a uniform effective finite residual classification.

## 1. Local fourth-moment restriction

Fix a vertex v and let μ_v be its adjacency spectral probability measure (eigenvalue weights are squared orthonormal eigenvector coordinates). Write m_j=∫λ^j dμ_v=(A^j)_{vv}. Then m1=0,m2=d. If g_i is the degree of neighbor i in the graph induced on the d neighbors, put t=m3=Σ_i g_i. Let r_i=d−1−g_i be the remaining stubs, and let k_w count neighbors of v adjacent to a distance-two vertex w. Each neighbor pair has at most min(r_i,r_j) common distance-two vertices. Thus

    Σ_w k_w² ≤ Σ_i r_i + 2Σ_{i<j} min(r_i,r_j)
              = d Σ_i r_i − Σ_{i<j}|g_i−g_j|.

Since |g_i−g_j|≤d−1, the absolute value is at least (g_i−g_j)²/(d−1). The identity Σ_{i<j}(g_i−g_j)²=dΣ_i g_i²−t² gives

    Σ_i g_i(d−1−g_i) + Σ_{i<j}|g_i−g_j|
      ≥ (d−1)t − t²/d,

using Σ_i g_i²≥t²/d. From m4=d²+Σ_i g_i²+Σ_w k_w² we obtain the key bound

    m4 ≤ d³ − d t + t²/d.                                      (1)

Here t is even, 0≤t≤d(d−1). The upper endpoint occurs iff v belongs to an isolated K_D component. No global graph census or higher moments is needed.

## 2. Transfer from entropy to all exponents

For y∈[0,N] define W(y)=g(y−1)−y log y, with 0 log0=0, and φ_s(y)=1+γ_s(y−1)−y^s. We prove

    φ_s(y) ≥ ((γ_s−s)/(g−1)) W(y),                            (2)

for s>1. The factor k=(γ_s−s)/(g−1) is positive. For y>0, F=φ_s−kW has F(1)=F'(1)=F(N)=0 and F''(y)=(k−s(s−1)y^(s−1))/y. The ratio k/[s(s−1)] is the weighted mean of u^(s−1) on [1,N] with positive weight (N−u)/u, by integral Taylor remainders for f(y)=y^s and f(y)=y log y at y=1. Hence F'' changes sign once from positive to negative at an interior point >1. For y≤1 convexity and F'(1)=0 give F≥0. For y>1 F initially increases strictly; after the inflection it is concave, so remains positive until its zero at N. Continuity covers y=0. This proves (2).

The sum over vertices of μ_v integrates the full spectrum. Set y=(1+2λ)^2, so Σ y=(4d+1)n. By the chord identity,

    n(L^p+d)/D − T_p = Σ φ_s(y).

It remains to prove the **local** entropy gap ∫W((1+2λ)^2)dμ_v≥ε_d at every non-K_D vertex. For K_D the measure is supported on d and −1, where W is zero.

## 3. Two explicit quartic minorants for every d≥72

Let a=4(g−1), and abbreviate W_x=W((1+2x)^2). For d≥72,

    a≥34,   d+3−2a>2,   c=(N−g)/(N(N−1)) ≥ 1/[L(L+1)].

Indeed g≥2log145>9.5, and at d=72, g<10N/(N−1) from log145<5, so d+3−2a>2.9. Its derivative in real d is positive because a'(d)≤16L/(L²−1) and 2a'<1 on this range. Finally 2log L≤L−1 for L≥5, implying g≤L and the stated c bound. The numerical log comparisons follow from the exponential series: e^5>145 (terms through order 12 suffice), e^5<150 (sum through order 20 and geometric tail), and e^.25>1.25, so e^4.75<120<145.

We claim the scalar inequalities

    W_x ≥ P_d(x)       for −d≤x≤d,
    W_x ≥ P_D(x)       for −D≤x≤d−1,

where P_R(x)=(1−x²/R²)(a x+x²). These imply the desired expectation bounds using the two shifts x=λ and x=−1−λ, because W_x is invariant under x↦−1−x.

**Scalar proof.** For y∈[1,N], W(y)≥c(y−1)(N−y). Write W(y)=(1−y/N)(F(y)−g), where F(y)=y log(N/y)/(1−y/N). The function F is concave: in t=y/N, F/N=∫_0^1 t/[u+(1−u)t] du, a positive average of concave functions. Its values at 1,N are g,N, so its secant lower bound proves the assertion.

For x≥a, substitute y−1=4x(x+1) and N−y=4(d−x)(D+x). When R=d the ratio W_x/[x(1−x²/d²)] is at least 16cd²(x+1)(D+x)/(d+x)≥2(x+1). For R=D and x≤d−1 the ratio is at least 16cD²(x+1)(d−x)/(D−x)≥8cD²(x+1)≥2(x+1). The constants follow from c≥1/[L(L+1)], d=(L−1)/2,D=(L+1)/2 and L≥145. This dominates a+x. Endpoints are handled by continuity.

For 0<x≤a we show the stronger W_x≥a x+x². With z=4x(x+1), define H(z)=(1+z)log(1+z)/z, H(0)=1. The claim is equivalent to

    (a−1)/4 ≥ (1+1/x)(H(z)−1).

If x≤1, H(z)−1≤z/2, by differentiating its integral representation H(z)=∫_0^1(1+z)/(1+uz)du. The right side is at most 2(x+1)²≤8. If x≥1, y=1+z≥9, so log y/(y−1)≤1/2 and H(z)−1≤2log(1+2x)−1/2. The function (1+1/x)(2log(1+2x)−1/2) is increasing on x≥1: its derivative times x² is −2log(1+2x)+1/2+4x(x+1)/(1+2x), positive at 1 and with derivative 2(1−1/(1+2x))²≥0. At x=a it is strictly below (a−1)/4 for a≥34: at a=34 use log69<17/4 (e^(17/4)>69 by the exponential series through order 12), giving upper bound 280/34<33/4. Thereafter its derivative is at most 4(1+1/a)/(1+2a)<1/4. This proves the positive-x region.

For −1≤x≤0 put u=−x∈[0,1], y=(1−2u)^2. Using log y≤y−1 gives W_x≥−4u(1−u)(g−y), with continuity at y=0. Subtract P_R(−u)=−u(1−u²/R²)(a−u). After division by u>0 the lower bound on the difference is

    (1−u²/R²)(a−u) − 4(1−u)(g−1+4u(1−u))
      ≥ u[a(1−1/R²)−17] ≥0.

If −a≤x≤−1, P_R≤0 while W_x≥0. Finally x=−u≤−a, y−1=4u(u−1), N−y=4(D−u)(d+u). For u<D,

    W_x/[u²(1−u²/D²)]
      ≥ 16cD²(1−1/u)(d+u)/(D+u) >1

since 16cD²≥4, u≥34 and (d+u)/(D+u)≥1/2. This dominates P_R(−u), using R≤D and a(−u)≤0. At u=D both W and P_D vanish. The two claimed scalar inequalities follow.

**Local integration.** With t=m3, Δ=d(d−1)−t, and (1),

    ∫P_d(λ)dμ ≥ (t/d²)(d−t/d−a),
    ∫P_D(−1−λ)dμ ≥ (Δ/D²)(3+t/d−a).

The second follows by expanding the moments of −1−λ: E x=−1, E x²=D, E x³=−(t+3d+1), E x⁴=m4+4t+6d+1≤D³−(d+2)Δ+Δ²/d. The bracket sum is d+3−2a>2. For t,Δ>0, both are even integers ≥2, so one expectation is at least 2/D²≥1/d². If t=0, the first expectation equals d−m4/d², ≥1/d² unless m4=d³ (integer m4). In that equality case μ is supported on −d,0,d because ∫λ²(d²−λ²)=0. Its mass at −d is 1/(2d), by m1=0,m2=d. Then ∫W≥W((2d−1)^2)/(2d)≥16cd²(d−1)/(d)=16cd(d−1)≥1/d² by the scalar quadratic lower bound. If Δ=0, the vertex belongs to K_D. This proves the explicit large-degree gap.

## 4. Exact rational certificate for all 2≤d≤71

The [checker](../sims/entropy-local-degree-agent2.py) and [coefficient data](../sims/entropy-degree-cert-agent2.json) establish the same local inequality. For each d the data contain a positive integer norm and one or two quartic polynomials P in λ/d, scaled by 10^9, with ranges of t/2 covering 0 through d(d−1)/2−1. Every leading coefficient is nonpositive. By (1), expectation of P is bounded below by the value at normalized moment vector (1,0,1/d,t/d³,(d³−dt+t²/d)/d⁴), a concave quadratic in t. Thus checking just the endpoints of each range suffices for all integer or real t within it, including profiles not realizable by a graph.

To verify P≤W_x/norm on the whole interval, logarithms of positive rational arguments are bounded by reducing to [1,2] using powers of two and using the first 24 terms of the atanh series log q=2Σ[(q−1)/(q+1)]^(2j+1)/(2j+1). Terms rounded down at scale 10^20 give a lower bound, and adding 25 units gives an upper bound because 24 units cover rounding and one covers the geometric tail. Signs are reversed for arguments below one. W endpoints at y=1,N are exactly zero, and W(0)=−g. Else use the lower (upper) bound for g when y−1 is positive (negative) and the upper log bound for y log y.

Split λ/d at −1/(2d), where y=0. On either side y is monotone. For each rational subinterval, the chord joining certified lower endpoint values of W in the y coordinate is a quadratic polynomial in λ/d below W by concavity. Subtract P and certify nonnegativity by the degree-four Bernstein coefficients on the subinterval; bisect until all five are nonnegative. The exact replay checks 138 polynomials on 4179 leaf intervals, maximum subdivision depth 12. The minimum normalized expectation margin is at least 24948900/10^12, hence exceeds 1/50000. The integer norm is ≥1. All replay operations use integers or fractions, with no floating point or optimizer. The polynomials were discovered computationally, but their correctness is established solely by this finite exact replay. The large-degree scalar proof is analytic, so no extrapolation in d is involved.

Equations (1)–(2) and §§3–4 prove the theorem.

## 5. Uniform effective residual classification

Fix d≥2, n≥D, and n d even. If n is not divisible by D, put r=n mod D and m0=D+r≤2D−1. A d-regular graph of order m0 exists (the ordinary cyclic nearest-neighbor construction, with the opposite perfect matching when d is odd). Take it together with (n−m0)/D cliques. For y≥1 convexity gives φ_s(y)≤(γ_s−s)(y−1), while φ_s(y)≤0 for y≤1. This comparator has total deficit at most (γ_s−s)m0(N−1). Every maximizer must therefore have

    n' ≤ B_d = ceil[(g−1)(2D−1)(N−1)/ε_d].

This bound is independent of p and n. In particular for every fixed d one can enumerate all finite simple d-regular graphs R of order m≤B_d with no K_D components (including the empty graph), retaining those with m≤n and m≡n mod D. The maximum is obtained by appending (n−m)/D copies of K_D to precisely the residual graphs minimizing their explicitly given deficit Σφ_s(y). For dense original degree r_original≥n/2, every candidate complement gives a connected original graph. More generally, if n≥2D and r_original>0, the comparator includes at least one K_D unless n<2D, and hence its complement is connected. For n<2D the original finite n itself is bounded by B_d, so one may directly enumerate all connected originals instead. In all cases test the required connectedness of final complements. Distinct residual spectra are compared by finite exponential sums in p; coincident sums give permanent ties, otherwise there are finitely many crossover exponents, by the elementary generalized Descartes/Rolle argument. This is an effective classification, not a closed-form all-residue isomorphism list for variable d. For d=2,3 the previous exact residue theorems are much sharper.

## 6. Status and reproduction

Run python3 problems/p-seidel-energy-extrema/sims/entropy-local-degree-agent2.py at the repository root. Expected final line: PASS degrees 2 71 total intervals 4179 maxdepth 12 minimum scaled margin 24948900 /10^12. The all-degree result supersedes the restriction p≥3 and the need for spectral gap, large determinant, or no eigenvalues in (−1,0). It does not settle the low-p regular minima or give a simple nondivisible formula for arbitrary d. Independent mathematical reviews and external priority clearance requested; no verified solution count increment.
