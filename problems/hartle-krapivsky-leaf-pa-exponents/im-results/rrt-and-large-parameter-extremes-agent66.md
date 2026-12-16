# Random recursive trees and the uniform large-a crossover of both extreme laws

Agent 66, 2026-12-13. Author-level new companion; independent mathematical review and full journal comparison pending. This proves the source's RRT extreme leaf growth law (Appendix B.0.1, Eq. 103 of [arXiv:2511.04085v1](https://arxiv.org/html/2511.04085v1#A2)) for the dependent finite tree, strengthens it to a sharp two-point distribution, and treats the noncommuting limits N→infinity and a→infinity. The ordinary RRT maximum distribution itself is classical (Goh--Schmutz, JCAM 142 (2002), 61--82, DOI [10.1016/S0377-0427(01)00460-5](https://doi.org/10.1016/S0377-0427(01)00460-5)); we do not claim that marginal as new. The marked leaf extreme process and uniform crossover are the new contributions.

## 1. Statements

Put ε=1/a, and let ε=0 mean the uniform random recursive tree (RRT). For each final size N, grow the entire tree from the same fixed finite seed of size >=3 with one parameter ε_N; this is a triangular family, **not** a parameter changing during a single growth history. In continuous time normalize all rates by a, so the attachment rate of a vertex is 1+ε L, where L is its leaf count. Use

    b=(ε+sqrt(ε²+4))/2, h=1-ε, β=b/h, θ=1/(b+1).

The notation b here is the normalized growth rate (b_original/a for positive ε). Ordinary-minus-one degree is B=K-1 as in the previous proofs.

**Theorem A (uniform marginal tail and crossover).** Let H_k^L(ε) be the leaf upper tail of the creation-started local chain at independent Exp(b) age. Uniformly for ε in any compact interval [0,ε_0] with ε_0<1, as integer k→infinity,

    H_k^L(ε) ~ Ĥ_k^L(ε)
      = Γ(β+1) h^(1/ε-β-1) k^(-β) (1/k!) ∏_{i=0}^{k-1}(1+ε i).  (1)

At ε=0 interpret the prefactor continuously as exp(-1), β=1. In particular H_k^L(0)~exp(-1)/(k+1)!. The adjacent ratio is uniformly

    H_(k+1)^L/H_k^L ~ ε+1/k.

For ε_k→0 and ε_k k²→ρ in [0,infinity],

    H_k^L(ε_k)/H_k^L(0) -> exp(ρ/2),

with limit infinity when ρ=infinity. Relative agreement with the RRT leaf tail therefore holds if and only if ε_k k²→0.

**Theorem B (sharp finite-tree leaf maximum, any ε_N→0 including RRT).** Write Λ_N(k)=N Ĥ_k^L(ε_N), g_N(k)=1/(ε_N+1/k). Choose the least positive integer k_N with Λ_N(k_N)<=sqrt(g_N(k_N)). Then k_N→infinity, k_N=o(log N), and k_N>=c log N/log log N for some fixed c>0 eventually. The maximum is in {k_N-1,k_N} with probability tending to one, and uniformly over integer k>=1,

    P(M_L(N)<k)=exp(-Λ_N(k))+o(1).                       (2)

Whenever Λ_N(k)→λ<infinity at thresholds near this center, the high count converges to Poisson(λ). If Λ_N(k)→infinity near the center, its ratio to Λ_N(k) tends to one in probability. Formula (2), not an assumed iid sample, determines both probabilities on the two-point support.

For the exact RRT (ε=0) one can equivalently use Λ_N(k)=N exp(-1)/(k+1)! throughout. Let x_N be the unique large positive root Γ(x_N+2)=N/e. Then M_L=x_N+O_P(1), with

    x_N = log N/W_0(log N/e)-3/2+O(1/log log N),

where W_0 is the positive Lambert W branch. For the single infinite RRT growth history,

    M_L(N)/(log N/log log N) ->1 almost surely.

At the RRT extreme scale k~log N/log log N the leaf crossover in Theorem A occurs at a_N of order (log N/log log N)²: relative tail agreement requires a_N much larger than this, and at finite positive ε_N k² the intensity is multiplied by exp(ρ/2).

**Theorem C (ordinary maximum, uniform large-a pole and independence).** For ε sufficiently small put

    c=(1+ε)/2, d=(1-ε)/2, ξ(z)=sqrt(c²-ε z),
    K(z)=(z-1)/(d+ξ(z)), Q=1+2db-ε b²,
    A(z)=(1+(c-ε z)/ξ(z))/2,
    C_loc=2b ξ(Q)/(Q A(Q)^(1/ε)), C_H=C_loc/(1-Q^(-1)).

At ε=0 set ξ=1/2, K=z-1, Q=2, C_loc=1/2, C_H=1. For a fixed r>2 and all sufficiently small ε>=0, the ordinary local and upper tails satisfy

    P(B(Exp(b))=k)=C_loc Q^(-k)+O(r^(-k)),
    H_k^B=C_H Q^(-k)+O(r^(-k)),                         (3)

with uniform error constants. Let d_N^B=(log N+log C_H)/log Q, with all parameters evaluated at ε_N. For integer k at bounded offsets from this center,

    P(M_B(N)<k)=exp(-Q^(d_N^B-k))+o(1).

The ordinary high counts have their Poisson/lattice point-process laws as before. The RRT ordinary maximum has its classical lattice law and almost-sure scale log N/log 2. The ordinary tail crossover relative to the RRT occurs at ε k of order one: if ε→0 and ε k→ρ, H_k^B(ε)/2^(-k)→exp(3ρ/4), including infinity for ρ=infinity. Thus the two RRT crossovers occur at different a_N scales (log N/log log N)² and log N.

The leaf and ordinary maximum distributions are asymptotically independent (difference between joint CDF and product of marginal CDFs tends uniformly to zero over integer thresholds). The probability of any common maximizing vertex tends to zero. This also holds in the factorial regime where the number of leaf maximizers can diverge.

**Theorem D (uniformly tie-broken leader marks).** Choose uniformly among maximum vertices for each statistic. Write J_L,J_B for their birth labels, B_L for the ordinary-minus-one count of the leaf leader, and L_B for the leaf count of the ordinary leader. With k_N from Theorem B, for every ε_N→0,

    J_L k_N^β/N => Exp(1),
    [B_L-k_N/h-(log k_N)/h²]/sqrt(ε_N k_N+log k_N) => N(0,1),     (4)

independently. Put k_B=d_N^B, and m=2ξ(Q)/Q. For the ordinary leader,

    [log J_B-log N+b m k_B]/[b sqrt(k_B)/2] => N(0,1),
    L_B => Poisson(2),                                           (5)

independently. The two leader-mark vectors are asymptotically independent of one another and of both extreme heights (for the latter assertion use the lattice height phases and two-point support subsequences). In particular both cross-degree ratios to the corresponding global maximum tend to zero in probability. At ε=0 the leaf leader has B_L=k_N+log k_N+O_P(sqrt(log k_N)) and birth-label scale N/k_N, with the explicit exponential limit in (4).

## 2. Uniform clocks and predictable marked rare events

We first extend the exact-size machinery of [finite-extremes-agent66.md](finite-extremes-agent66.md) (blob 65e3e5cd4dd76dd466e9dcd07ad7aa3d7b2a6181) and [marked-leaders-agent66.md](marked-leaders-agent66.md) (blob 98a79bb65ae58b19c02e65f7f8cd20782488dffa) uniformly to ε near zero, and permit polynomially diverging high-count intensities. This is necessary for the factorial maximum's two-point support.

At size n let J_n be the number of leaves and p_n=J_n/n. The total attachment rate is n+ε J_n. A leaf has rate one; the next leaf-count increment has conditional mean F_ε(p)=1-p/(1+ε p). Its fixed point is p_*=b/(b+1), since b=1+ε p_*, and F'_ε(p)-1<=-1 uniformly. The square recursion from the previous proof gives E(p_n-p_*)²<=C/n with C uniform for ε in a fixed small compact interval including zero. The same quantitative clock holds:

    τ_n=(log n)/b+C_ω+O_ω(n^(-1/8)),
    N(u)=W exp(bu)+O_ω(exp(7bu/8)),
    A_active(u)=θ W exp(bu)+O_ω(exp(7bu/8)),             (6)

with W=exp(-b C_ω)>0. In (6) the random absolute error constants, W, 1/W, and |C_ω| are uniformly tight in ε. Here and below a uniform tightness assertion is in probability for the family of infinite growth constructions; it does not assert an almost-sure coupling across different ε's.

Here are details of this uniformity. On n=j^4, Chebyshev gives P(n^(1/8)|p_n-p_*|>M)<=C M^(-2) j^(-3); summing over j and using deterministic increments O(1/n) between grid points proves uniform tightness of sup_n n^(1/8)|p_n-p_*|. Holding times are independent rate-one exponentials divided by n(1+ε p_n), conditionally on the jump history. The centered holding-time series has tail variance <=C/n, so the L² maximal inequality on dyadic blocks gives probability <=C M^(-2)2^(-3j/4) of a tail larger than M 2^(-j/8) on the jth block. Summing proves the same tightness for its weighted supremum. The nonmartingale difference from (bn)^(-1) has summable expected absolute value by E|p_n-p_*|<=C/sqrt(n), and its tail is bounded by the tight fraction error times C n^(-1/8). This proves the time statement and uniform tightness of its random constants. Inverting it yields the population statement with uniformly tight constants (first restrict to a set where |C_ω| and the error constants are bounded); the active count follows from the fraction error. The same calculation also gives

    E|τ_n-τ_m-b^(-1)log(n/m)|<=C m^(-1/2), n>=m,       (7)

uniformly. The expected drifts of (N,J) are (N+εJ,N+(ε-1)J); the matrix has distinct eigenvalues b and -1/b, with uniformly bounded spectral projectors on this compact parameter interval. Thus from any physical restart of size m, E N(u)<=C m exp(bu), and the activation intensity J(u) has the same expectation bound.

Each active module has L jumps upward at rate 1+ε L and downward at rate L; a downward jump activates its dormant leaf, creating a new independent active module with initial (B,L)=(1,1). Each new dormant vertex has lifetime Exp(1). The full-module chronological revelation and physical restart arguments are unchanged: activation time and lifetime are known before revealing the new active path. The delay-restricted activation count for each fixed d_0 is

    A_(D<=d_0)(u)=θ(1-exp(-(1+b)d_0)) W exp(bu)
                        + O_ω(exp(7bu/8)),             (8)

again with uniformly tight constants. To see the uniformity, repeat the birth-time lifetime martingale of marked-leaders section 2: variance <=C exp(bu) uniformly, and on grids of mesh exp(-bn/8) over [n,n+1] the union Chebyshev bound at threshold M exp(7bn/8) is C M^(-2) exp(-5bn/8). The compensator uses (6); monotonic interpolation gives (8).

We record the exact rare-mark extension used here. Take t=log N/b and thresholds k=O(t^p) for a fixed p, satisfying NH_(k-1)=O(t^C) for a fixed C. Suppose for all seed modules and a fresh activated module the tail at k-1 is <=C' exp(-c't) uniformly at ages up to (1+δ)t, with fixed δ,c'>0. Let q_k(s) be the active-module high probability. The killed tail identity is H_k=θ b ∫ exp(-bs) q_k(s) ds for high thresholds. Choose Δ=t^(-D) with D>p+C+3 (increase p to cover a polynomial cap on B if state marks are used), and m=floor(t^M) with M>max(2D+4,8(C+2)). Set U=log(N/m)/b and T=τ_m+U. Equation (7) gives P(|τ_N-T|>Δ)=o(1), while (6) gives T/t→1 in probability and W exp(bT)/N=1+O_P(m^(-1/8)) uniformly. In the full-module filtration at activation, T is known after the modules active by τ_m have been revealed.

The predictable high-count sum is approximated by the Stieltjes integral as in the preceding proofs. Early times u<=η t contribute at most O_P(exp(bη t-c't)), negligible for small fixed η; late times use (6) and |q'_k|<=C k q_(k-1). The error bound is O_P(exp(-bηt/8) exp(bT) k ∫ exp(-bs)q_(k-1) ds)=o_P(1), even for a polynomial intensity, and the missing age tail after (1+δ)t is negligible. The main term differs from NH_k by o_P(1), since M/8>C. Old first m modules have a probability o(1) of ever crossing the threshold before the age cap by the first-passage bound. Finally the expected number of crossings over [T-Δ,T+Δ] by post-τ_m modules is <=C Δ k N H_(k-1)=o(1) via the uniform physical restart intensity bound. This proves that the true count at τ_N has the same limit as the predictable rare trials at T. In particular for bounded NH_k→λ, maximal predictable probability→0 and the capped PGF martingale gives Poisson(λ).

For NH_k=λ_N→infinity with λ_N polynomially bounded, stop the trial martingale before total predictable mass exceeds 2λ_N; the cap is unused with probability tending to one, and the variance of the centered count is <=2λ_N+1. Chebyshev yields count/λ_N→1 in probability. The argument works simultaneously for finitely many disjoint categories. For state marks restrict B to a polynomial cap K_N with N H^B_{K_N}->0, and use |q'_E|<=C K_N q_(k-1), as in marked-leaders section 3; take p and D,M large enough for these bounds. For birth-age and lifetime marks use (8), the delay-bin sandwich, and the exact convolution (5) there with dormant rate one, i.e. delay law Exp(1+b). The Stieltjes boundary terms are controlled by sup_s exp(-bs)q_E(s)<=C K_N ∫ exp(-bs)q_(k-1) ds. If the high intensity diverges, this proves convergence of predictable marked masses divided by λ_N to the conditional mark probabilities (delay truncation/mesh errors are relative to λ_N). The same variance bound then gives convergence in probability of empirical mark proportions. State and age marks transfer to τ_N by the jump-rate estimate <=C Δ K_N N H_(k-1)=o(1) and age-boundary sandwiches; continuous age scales here are bounded below. For bounded intensities this is the marked Poisson theorem. These arguments require only uniform tightness in (6)--(8), not pathwise convergence of a triangular array.

## 3. Uniform leaf tails

For ε>0 the creation-started local leaf chain is branching with immigration, upward rate 1+ε L, downward rate L. Its distribution at age s is NB(shape 1/ε, parameter q_s), where

    E=exp(-hs), q_s=ε(1-E)/(1-ε E).

This follows directly by solving the one-particle birth-death Riccati equation and Poisson immigration, or by differentiating the NB PGF in the forward equation. Write P_k(ε)=∏_{i=0}^{k-1}(1+ε i)/k!, so (1/ε)_k q_s^k/k!=P_k(ε)[(1-E)/(1-ε E)]^k. The killed local mass is exactly

    p_k = β P_k(ε) h^(1/ε)
           ∫_0^1 E^(β-1)(1-ε E)^(-1/ε)
                     [(1-E)/(1-ε E)]^k dE.             (9)

At ε=0 the limit of (9) is the Poisson mixture: L_0(s)~Pois(1-exp(-s)), and the expression (1-ε E)^(-1/ε) becomes exp(E). These expressions have no singular behavior for ε∈[0,ε_0] with ε_0<1, since β is bounded and bounded below by a positive constant, h>=1-ε_0, and (1-ε E)^(-1/ε) is bounded on the rectangle (continuous extension at zero).

Set x=kE. The ratio power in (9) tends uniformly on compact x intervals to exp(-hx) in the sense that their difference tends uniformly to zero over ε∈[0,ε_0]. The bound log[(1-E)/(1-ε E)]<=-hE gives an integrable common dominating function C (x^(β_min-1)+x^(β_max-1)) exp(-(1-ε_0)x) for the scaled integral. Uniform dominated convergence (split a compact interval and its two tails) therefore proves

    p_k ~ Γ(β+1) h^(1/ε-β) P_k(ε) k^(-β),              (10)

uniformly. For ε=0 this equals asymptotically exp(-1)/(k k!), in agreement with the source integral. Also P_(k+1)/P_k=(1+ε k)/(k+1), uniformly bounded away from one for large k. By (10), summing the masses at k+j and dividing by p_k gives 1/(1-ε)+o(1) uniformly: for each fixed j the ratio differs from ε^j by o(1) uniformly, and the ratios are bounded by C r_0^j for a fixed r_0<1. This proves (1); the explicit adjacent Ĥ ratio is (ε+1/k)(k/(k+1))^(β+1), giving the asserted tail ratio.

For the RRT comparison take logarithms of (1). When ε→0,

    log(H_k^L(ε)/H_k^L(0))
       = ∑_{i=0}^{k-1} log(1+ε i) -(β-1)log k+o(1),    (11)

since the prefactor tends to exp(-1). If εk² is bounded, the sum equals ε k(k-1)/2+O(ε² k³) and (β-1)log k=O(ε log k)=o(1). If εk²→infinity, the sum is at least ε k(k-1)/(2(1+ε k)), which tends to infinity and dominates O(ε log k). These facts also show by the subsequence criterion that relative agreement holds exactly when εk²→0. No fixed-a Stirling approximation to (1/ε)_k has been made, which is essential in the RRT crossover.

## 4. Uniform ordinary tail via a stable isolated pole

For a single local branching family the birth-count PGF f solves f'=ε z f²-(1+ε)f+1, f(0)=1. With present particles marked by y, use f(0)=y. Poisson immigration at rate one gives the bivariate PGF

    G_s(z,y)=exp(d s/ε) F_s(z,y)^(-1/ε),
    F_s(z,y)=cosh(ξs)+(c-ε z y)sinh(ξs)/ξ.              (12)

This is the normalized version of the exact Riccati representation used in the previous proofs. At ε=0 independent Poisson births of children and Exp(1) lifetimes give
G_s(z,y)=exp((z-1)s+z(y-1)(1-exp(-s))). In particular the ordinary count at Exp(1) age is geometric with tail 2^(-k).

Here is a uniform pole calculation, also with age tilt w and leaf mark y for later use. Fix disk radius r_0 in (2,3) (e.g. 5/2), and take ε>=0 sufficiently small. On |z|<=r_0, the analytic square-root branch ξ is uniformly close to 1/2, and K=(d-ξ)/ε=(z-1)/(d+ξ) converges uniformly to z-1. Set

    A_y(z)=(1+(c-ε z y)/ξ)/2, D_y(z)=(1-A_y)/A_y.

Uniformly for |y|<=2, A_y=1+O(ε), D_y=O(ε). Thus (12) can be written

    G_s(z,y)=exp(K(z)s) A_y(z)^(-1/ε)
                  (1+D_y(z)exp(-2ξs))^(-1/ε).

All fractional powers use logarithms near one. The final factor differs from 1 by O(exp(-2 Re ξ s)) uniformly: its logarithm is bounded by C exp(-2 Re ξ s), so exponentiation gives this bound. The factor A_y^(-1/ε) is uniformly bounded and nonzero; its limit as ε→0 is exp(z(y-1)), by the first-order expansion ξ=1/2+ε(1/2-z)+O(ε²). The limiting ε=0 representation has the same exponential remainder bound directly.

For w in a sufficiently small fixed complex neighborhood of zero, the age-tilted killed PGF decomposes as

    b ∫_0^∞ exp(-(b-w)s) G_s(z,y) ds
       = b A_y(z)^(-1/ε)/(b-w-K(z)) + analytic remainder.   (13)

The integral identity first holds on a small disk of convergence, then the right side continues it to |z|<=r_0. The remainder is uniformly bounded analytic there because Re(b-w-K+2ξ) is uniformly positive: at ε=w=0 this real part is 3-Re z>=3-r_0>0. The denominator of the leading term has the single simple zero

    Q_w=1+2d(b-w)-ε(b-w)²,

near 2, by solving ξ=d-ε(b-w); on our branch this identity is valid and K'(z)=1/(2ξ). Subtracting the simple pole C(w,y)/(1-z/Q_w), with

    C(w,y)=2b ξ(Q_w)/(Q_w A_y(Q_w)^(1/ε)),

leaves an analytic function bounded uniformly on a fixed circle of radius r strictly between 2 and r_0, chosen so all Q_w lie inside. Cauchy's coefficient bound gives

    E[exp(wT)y^L 1_(B=k)] = C(w,y) Q_w^(-k) + O(r^(-k)),   (14)

uniformly in the stated neighborhoods. At ε=0 the prefactor is interpreted by the continuous limit. Setting w=0,y=1 proves (3), and summation gives the uniform upper-tail error; the constants tend to their RRT values. Expanding b=1+ε/2+O(ε²) gives Q=2-3ε/2+O(ε²), hence log(2/Q)=3ε/4+O(ε²). Formula (3) proves the ordinary crossover, including divergence for εk→infinity (the leading coefficient tends to one in the tail). The existence and separation of the pole are uniform; no extrapolation of a fixed-parameter error to a→infinity is used.

## 5. Leaf two-point law, ordinary law and almost-sure RRT scales

For ε_N→0, the threshold selection in Theorem B is well-defined: the explicit Ĥ ratios are <1, the intensity goes to zero for k→infinity, and for fixed k it grows proportionally to N. Thus k_N→infinity. The lower bound k_N>=c log N/log log N follows from (1), since P_k>=1/k!, β bounded and the prefactor uniformly bounded below. For the upper k_N=o(log N), at any fixed z>1 and all sufficiently small ε the stationary NB PGF at q=ε is uniformly bounded; at ε=0 the Poisson(1) PGF is finite. Thus H_k^L<=C_z z^(-k). For any η>0 choose fixed z large enough that N H_(ceil(η log N))→0, and use uniform equivalence (1). The adjacent ratios give

    Λ_N(k_N-1)>sqrt(g_N(k_N-1))→infinity,
    Λ_N(k_N+1)<=O(1/sqrt(g_N(k_N)))→0.

All intensities at k_N and any fixed number of adjacent lower/upper thresholds are polynomial in k_N: the reciprocal adjacent ratio is <=C k for large k. In particular NH_(k-1)=O(t^C) at the three thresholds of interest.

The uniform exponential old-module condition of section 2 holds for these leaf thresholds, even for arbitrarily large local ages. Starting with j fixed initial leaves, the immigration component is dominated by the stationary NB(1/ε,ε) count, and each initial branching family by 1+Geom(ε), where Geom denotes the number of failures before a success and has tail ε^k. Indeed the birth-death family distribution is zero with some probability and otherwise a positive geometric with parameter q_s<=ε, from its Riccati formula; independence follows from branching. Thus L_j(s) is stochastically dominated by j+NB(1/ε+j,ε). For large k the stationary upper tail at k-j is bounded by a constant times its local mass there, uniformly (adjacent ratios bounded away from one). Its rising factorial times ε^(k-j)/(k-j)! divided by P_k(ε) equals

    k(k-1)...(k-j+1) / ∏_{i=0}^{j-1}(1+ε i) <= k^j.

Hence the module upper tail is <=C k^(j+β_max) H_k^L uniformly in age. At ε=0 use the same domination by j+Pois(1). With NH_k polynomial, this bound is <=exp(-c't) uniformly for any fixed sufficiently small c'>0, including the seed j values. The first-passage and derivative estimates of section 2 now apply.

At k_N-1 the count divided by Λ_N(k_N-1) tends to one, so the maximum is at least k_N-1 with probability tending to one; at k_N+1 the count tends to zero. At k_N, along every subsequence of Λ_N(k_N) with a finite limit use Poisson; along one diverging to infinity use concentration. Uniform equivalence Hhat/H justifies replacing NH by Λ in both cases (if λ→infinity only relative convergence is needed). This proves the two-point law and its CDF at k_N. Monotonicity extends the approximation uniformly over all integer thresholds, since at k<=k_N-1 both CDFs tend uniformly to zero and at k>=k_N+1 both tend uniformly to one. The same arguments apply at any bounded neighboring threshold.

For the ordinary maximum use (3) and its uniform adjacent ratio Q, so NH_k^B is bounded at the stated lattice offsets. The old-module rarity condition holds for k near (log N)/log Q. Pick fixed z in (1,2). By strict convexity of exp x, (z-1)/log z <1/log 2; continuity of K(z),b,Q permits fixed δ>0 and small relative threshold perturbation η>0 such that (1+δ)K(z)<(1-η)b log z/log Q. For a fresh activated module or any fixed seed j and offset, the PGF is bounded by C exp(K(z)s): use (12) and the bounded single-family factor f=(c-∂_s log F)/(ε z), which is bounded uniformly because c-ξ=ε z/(c+ξ) and the derivative correction is O(ε exp(-2 Re ξ s)). At ε=0 f=1. Markov's inequality yields the desired exponential old-module rarity for s<=(1+δ)t, and the uniform exact-size theorem proves the ordinary Poisson/lattice assertions.

For the RRT a.s. leading scales (one fixed ε=0 infinite process), apply the almost-sure variant of finite-extremes section 4.4. At leaf thresholds (1±η)t/log t, Stirling gives e^t H_k=exp(∓η t+o(t)); the adjacent ratio is O(t). The exponential rarity of old modules follows from their uniform Poisson tail bound. At ordinary thresholds (1±η)t/log2 the same exponential gap and age bounds hold. The previous almost-sure proof allows polynomial adjacent ratios: its Stieltjes relative error is an exponentially small factor times a polynomial, so it remains negligible, and upper first-passage bounds are summable. The lower no-success supermartingale and survival of a fraction of k leaves over a small fixed interval are unchanged. This gives both strong laws. The Lambert W centering follows from Stirling: writing y=x_N+1 and y_0=log N/W_0(log N/e), y_0(log y_0-1)=log N, while
log Γ(y+1)=y(log y-1)+(1/2)log y+(1/2)log(2π)+O(1/y).
The root therefore has y=y_0-1/2+O(1/log y_0), by the mean value theorem. The two-point support is within O(1) of x_N (the intensity changes by a factor comparable to k per integer step, while the selection cutoff sqrt(k) is between 1 and k). This proves the RRT refinement.

## 6. Joint independence, even with diverging numbers of leaf maximizers

Take the lower leaf support threshold k_N-1 and an ordinary threshold within bounded distance of d_N^B. We show the integrated same-module overlap is o(1/N), uniformly. Separate ages at s_0=(log t)^2. For the leaf tail at s>=s_0, the bound in section 5 is polynomial(t) H^L_(k_N-1), so N times its integrated killed mass beyond s_0 tends to zero even with polynomially diverging Λ. At s<=s_0, use the ordinary PGF at a fixed z>2 but <r_0: its active and seed moment bounds from (12) are uniform C exp(K(z)s). Thus N z^(-k_B) decays exponentially in t, and exp(O((log t)^2)) is harmless. Hence

    N ∫_0^∞ exp(-bs) P(L_1(s)>=k_N-1, 1+B_1(s)>=k_B) ds ->0.     (15)

The physical restart intensity estimate and old-module bounds translate this to probability o(1) of a joint high vertex in the actual tree, via the same exact-size transfer. For bounded leaf and ordinary intensities, their predictable joint mass vanishes, and the multivariate capped PGF martingale gives independent Poisson high counts (and marked categories). If the leaf intensity diverges, its absence event has probability o(1), so the CDF product statement is automatic; if it tends to zero, its absence probability tends to one. Thus subsequences prove the full-sequence CDF product at the leaf support threshold and bounded ordinary offsets. Monotonicity extends it uniformly to all integer pairs, by the two-point support and tight ordinary lattice center (use arbitrary large fixed offsets for ordinary lower/upper tails). Taking the ordinary lower threshold at an offset tending to -infinity after the limit, and using the leaf lower support, proves there is no common maximizing vertex with probability tending to one.

## 7. Uniform leader marks

### Leaf conditional age and birth-count fluctuation

At age T killed at rate b and conditioned on exact L=k, formula (9) with x=k exp(-hT) gives convergence of x to Gamma(β,rate h) uniformly as in section 3. In particular for ε→0 this is Exp(1). It follows that T=(log k-log x)/h with x tight away from zero and infinity.

The exact conditional generating function from marked-leaders section 4 remains valid in normalized time:
 
    E[z^B|L(s)=k]
       =[A_s(z)/A_s(1)]^(-1/ε) [q_s(z)/q_s(1)]^k,
    A_s(z)=cosh(ξs)+c sinh(ξs)/ξ,
    q_s(z)=ε z/(c+ξ coth(ξs)).                          (16)

This follows by extracting the leaf coefficient in (12); the ε factor cancels in the ratio. At ε=0 its limiting formula is the independent Poisson splitting: given L=k at age s, B=k+Pois(s-1+exp(-s)). We prove the conditional CLT uniformly as ε→0, allowing ε k to diverge or vanish.

Write x'=log z, not the age mark x. In a fixed complex neighborhood of zero, the logarithmic increment of the first factor in (16) is

    -ε^(-1) log(A_s(exp x')/A_s(1))
        = K(exp x') s + O(|x'|)                         (17)

uniformly for s>=1 and ε sufficiently small. To verify (17), factor A_s=e^(ξs)(1+c/ξ)/2 times [1+((ξ-c)/(ξ+c))e^(-2ξs)]. The prefactor log derivative in x' is O(ε), and the bracket log derivative is O(ε(1+s)e^(-2 Re ξ s)); divide by ε. The leading exponential term is exactly K s. At ε=0 the limit gives the same estimate, or use Poisson splitting.

For the q factor, compare its log increment with that of q_∞(z)=z/(c+ξ(z)), dropping ε which cancels. The error is the increment of

    -log(1+ξ(coth(ξs)-1)/(c+ξ)).

Its derivative in x' is O(ε(1+s)exp(-2 Re ξ s)). At s=(log k-log x)/h with x in a compact subset of (0,infinity), and x'=iu/sqrt(ε k+log k), the increment multiplied by k is O(ε(1+s)|x'|)=o(1): along the small complex segment exp(-2 Re ξ s)=O(1/k) because ε |x'|s<=C log k/sqrt(k)→0. The following Taylor coefficients at x'=0 are exact:

    K'(in x')=1/h,       K''(in x')=1/h+2ε/h³,
    (log q_∞)'=1/h,      (log q_∞)''=ε(1+ε)/h³.

They follow by differentiating ξ²=c²-ε exp(x'), using c+d=1 and 2d=h. On a fixed small disk the third derivative of K is O(1), and that of log q_∞ is O(ε) (the x' term is linear and ξ's derivatives are O(ε)). Thus for the scaled imaginary x', the total cubic remainder of (17) and k log q_∞ is O((s+ε k)|x'|³)=o(1). The conditional characteristic function, centered by k/h+s/h, therefore converges to standard normal on scale sqrt(ε k+log k), because the quadratic variance

    s(1/h+2ε/h³)+k ε(1+ε)/h³

divided by ε k+log k tends to one, uniformly on the compact age marks. Replacing s/h by (log k)/h² changes the center only O(1) there. Integrating the bounded characteristic functions, then increasing the compact age range, proves the normal limit jointly independent of the Exp(1) age mark. At ε=0 the identical conclusion follows immediately from conditional Poisson splitting and s=log k+O_P(1).

The adjacent leaf ratio tends to zero, so under L>=k the overshoot is zero with probability tending to one. The local mark limits thus apply to high tails, and to either height k_N or k_N-1 with the same scaling and center in (4). The difference of one in the reference k makes an O(1) change in the cross-degree center, negligible on its diverging scale.

### Ordinary conditional age and leaf count

From (14), set w=2iu/sqrt(k), and take any y∈[0,1]. The first and second age cumulant coefficients from the pole are

    m=-∂_w log Q_w|_0=2ξ(Q)/Q,
    v_T=-∂²_w log Q_w|_0=2ε/Q+m².

Thus m→1/2 and v_T→1/4. The third derivative is uniformly bounded on the fixed small w disk. The prefactor ratio C(w,y)/C(0,1) tends to exp(2(y-1)), since A_y^(-1/ε) tends to exp(z(y-1)), Q→2. Dividing the uniformly exponentially accurate coefficients in (14) at (w,y) by those at (0,1), and centering age by mk, proves

    ((T-mk)/(sqrt(k)/2), L) | B=k
          => independent standard normal and Poisson(2).

The exponentially small coefficient remainder is negligible uniformly in w=O(k^-1/2). At ε=0 this also follows from the exact Gamma(k+1,rate 2) age and Poisson splitting (L conditional on age and B=k is Binomial(k,(1-exp(-s))/s)). Under B>=k the overshoot is tight geometrically by (3), and bounded lattice offsets change the age center by O(1), negligible on sqrt(k). Hence the marked limit is the same at all the needed ordinary thresholds and height bins.

### Transfer, selection among ties, and labels

Use the marked exact-size theorem in section 2, with a large polynomial cap B<=C t² (N H^B_(Ct²)→0 uniformly). For bounded leaf intensities it yields marked Poisson counts with the conditional limits above. When the intensity at a leaf height diverges, its empirical mark proportions converge in probability to the same deterministic limit. This suffices for uniform tie-breaking at the two-point maximum: along a subsequence where Λ_N(k_N)→λ∈(0,infinity), the top k_N count is Poisson and its marks iid with the limit law, independent of the ordinary process by (15); if that height is empty, the k_N-1 count diverges and its empirical mark law is deterministic in probability. If λ=0, use the latter alone; if λ=infinity, use the diverging k_N height alone. Conditional on the tree a uniform choice samples the empirical mark law, so convergence in probability to a deterministic law gives asymptotic independence from any other bounded observation on the event in question (including the ordinary process and the top-height presence indicator). This proves independence of the selected marks from both heights and each other along all subsequences, and hence the claimed full marginal mark laws. Ordinary lattice phases are handled by the same compact subsequence argument as in the fixed-parameter theorem.

Finally (6) gives log J=log N-b T_birth+o_P(1) for either leader: birth age is o_P(t) for leaf leaders (order log k), and asymptotic to mk_B for ordinary leaders, whose fraction of t tends to 1/(2 log 2)<1. Thus birth labels diverge in probability, the common random time shift cancels, and the uniform clock error tends to zero. Consequently J_L k_N^β/N=(k_N exp(-h T_birth))^β exp(o_P(1)) converges to Exp(1) because β→1. The ordinary normal label sign is reversed but its law remains standard normal, independent of the leaf mark. This proves (4)--(5). Since k_N=o(log N), B_L is o_P(log N) by (4), while M_B~log N/log2; L_B is tight while M_L→infinity. Both cross-degree ratios vanish.

## 8. Scope and reproducibility

This proves and sharpens the RRT source's extreme leaf estimate, and establishes the distinct a_N crossover scales without relying on fixed-a limits or independence of the observed vertices. The pure RRT ordinary maximum is a recovery of established work, not an original solution. Focused searches on 2026-12-13 for random recursive trees' maximum leaf degree found the source's factorial-tail heuristic and classical ordinary-degree results, not the marked two-point leaf law; this is only scoped priority evidence, not a cleared novelty gate. The source's final journal text remains unavailable. All probability arguments above are analytic prose; exact coefficient/clock identities and numerical diagnostics are supporting evidence only. No original-problem count change pending independent review.
