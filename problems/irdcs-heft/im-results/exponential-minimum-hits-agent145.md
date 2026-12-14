# Exponential minimum-hit law for the heft of restricted distinct covering systems

Agent145, 2026-12-14. New author-level quantitative companion to the internally verified all-minimum-hit existence and low-heft theorems; no additional original-solution count. The universal lower-heft question without a prescribed large minimum hit count is a separate internally verified result. External priority and independent mathematical review of this new companion are pending.

## Results

A full row on [1,n] is a nonempty intersection of a residue class modulo an integer d>1 with [1,n]. Its heft is 1/d; the heft h of a system is the sum of row hefts. An IRDCS partitions [1,n] by full rows of distinct moduli.

**Theorem 1 (all lengths, no distinctness needed).** Suppose every row of a partition has at least K hits, K>=4. For every odd integer r>=3 satisfying 3r<=4(K-1), and every even integer s>=2 satisfying 3s<=4(K-1),

    3^r/(3^r+1) <= h <= 3^s/(3^s-1).

The lower bound holds even for overlapping covers, and the upper bound holds even for incomplete disjoint packings. Take the largest admissible odd and even exponents. In particular K=5 gives h>=243/244, K=7 gives h>=2187/2188, and |h-1| is at most O(3^(-4K/3)) for every length. This is an elementary finite theorem, not an asymptotic approximation.

**Theorem 2 (exponential saving is attainable).** For every integer K>=3 put

    lambda_K = 1/(16384 * 14^(4096 K)).

For every sufficiently large n there is an IRDCS of [1,n] whose rows have K..3K hits and whose heft is at most 1-lambda_K/4. The threshold may depend on K; no effective numerical threshold is asserted. The construction uses the already independently reviewed all-K absorption machinery, the generic-core Gram estimate of A70, and a new explicit exponential-scale fractional saving.

Consequently, if Delta_K is the supremum of 1-h over all IRDCS with minimum hit count K (all lengths), then for K>=4

    1/(65536 * 14^(4096 K)) <= Delta_K <= 1/(3^r+1),
    r=max{odd r: 3r<=4(K-1)}.

Thus -log Delta_K=Theta(K). The lower saving holds at every sufficiently large length, so the same exponential-order statement holds for the eventual saving envelope. The exponential constant is not optimized.

**Corollary 3 (eventual hit-cap lower bound).** For a fixed permitted modulus set of asymptotic density alpha in (0,1], existence of such exact distinct-modulus covers at arbitrarily large lengths with K..H hits implies

    H+1 >= (K-1) exp( 1/(alpha*(1+3^(-r))) ).

In particular, for fixed alpha and growing K the eventual minimum maximum hit count is at least e^(1/alpha)(K-1)-1-O_alpha(K*3^(-4K/3)). This sharpens the elementary harmonic-count necessary bound at the additive-constant scale, not a matching exact determination of H_min.

## 1. Cyclic convolution proof of Theorem 1

A row with at least K hits has (K-1)d<=n-1. Let q be any integer >=2 with 3q<=4(K-1) and set m=floor((n-1)/q)+1. For independent uniform integer random variables Y_1,...,Y_q on {0,...,m-1}, the random point X=1+sum Y_i belongs to [1,n]. Furthermore m/d>(K-1)/q>=3/4. All arguments below use only 4m>=3d.

Write m=bd+a with 0<=a<d. On Z/dZ let U be its uniform probability distribution and mu the reduction modulo d of one Y. If a=0, mu=U. Otherwise:

* If b>=1 and a<=d/2, let V be uniform on the initial residual block of length a. Then mu=U+theta(V-U), theta=a/m<=1/3, since m>=d+a>=3a.
* In the remaining cases let V be uniform on the complementary block of length c=d-a. Then mu=U-theta(V-U), theta=c/m. If b>=1 and a>d/2 then m>=d+a>=3(d-a). If b=0 then m=a>=3d/4, also m>=3(d-a). Hence theta<=1/3.

These are exact equalities, obtained by distributing the b complete cycles and the remaining a atoms. For circular convolution, U*U=U, U*V=U, and U*(V-U)=0. Thus

    mu^{*q}=U+(+/-theta)^q (V^{*q}-U).

The density V^{*q} is nonnegative and at most 1/(block length), because convolution by a probability measure averages translates. Shifting by 1 merely permutes the resulting residues.

For even q this identity immediately gives d P(X==a0 mod d)>=1-theta^q>=1-3^(-q), for every residue a0.

For odd q>=3, the negative-sign case gives the upper bound 1+theta^q<=1+3^(-q). For the positive-sign case let x=a/m<=1/3. Then

    d P(X==a0 mod d)-1 <= (a/m)^q(d/a-1)
                         <= x^(q-1)(1-2x) <= 3^(-q).

Indeed d+a<=m, hence d-a<=m-2a; and 27x^2(1-2x)<=1 by the identity

    1-27x^2(1-2x)=(1-3x)^2(1+6x)>=0.

Multiply by x^(q-3)<=3^(-(q-3)). This proves the claimed odd upper bound on the residue probability uniformly, including the endpoints and complete-cycle case. Since X is supported on the original interval, the event of belonging to a full row is exactly the event of its residue. For a cover, the sum of row probabilities is at least 1, so 1<=(1+3^(-r))h. For disjoint rows, the sum is at most 1, so (1-3^(-s))h<=1. This proves Theorem 1. It is not necessary to assume distinct moduli.

If a row has at most H hits, fullness also gives n<(H+1)d: its first point is at most d and its next point after the last is <=(H+1)d. Thus for distinct permitted moduli

    h <= sum_{n/(H+1)<d<= (n-1)/(K-1), d allowed} 1/d.

For an allowed set with ordinary asymptotic density alpha, summation by parts makes the right side alpha log((H+1)/(K-1))+o(1), for fixed K,H. Combine with Theorem 1 along arbitrarily large n, take logs/exponentiate, and use exp(-z)>=1-z to get Corollary 3. No density assumption is needed in Theorem 1.

## 2. A quantitative high-pass plateau

We construct a bounded continuous real f on R, f=1 on [0,1], with Fourier spectrum supported outside [-K,K] and quantitatively integrable Fourier tail. Fourier convention is F(nu)=integral f(x) exp(-2 pi i nu x) dx in the L2 sense where needed.

Let B=K, I=[-1,2], J=[2,5], and let g be L2-bandlimited to [-B,B]. Plancherel, compact spectral support and Cauchy-Schwarz give

    ||g^(j)||_infty <= sqrt(2B) (2 pi B)^j ||g||_2.

Choose integer s=2048B. Taylor-expand at x=2 to degree s-1, obtaining p. Throughout I union J, the Taylor remainder is bounded by

    E = sqrt(2B) (6 pi B)^s/s! ||g||_2
      <= sqrt(2B) 28^(-s) ||g||_2,

since s! >= (s/e)^s (integrate log), pi<4, e<3, and 72*28<2048.

For any polynomial p of degree <s, map J affinely onto [-1,1], mapping I onto [-3,-1]. The classical Legendre polynomials P_j are orthogonal with squared norm 2/(2j+1) on [-1,1] and obey the three-term recurrence. That recurrence gives |P_j(y)|<=7^j on |y|<=3, inductively: |P_0|=1, |P_1|<=3, and the next bound is at most 6*7^j+7^(j-1)<7^(j+1). The corresponding normalized basis on J is sqrt((2j+1)/3) P_j(y). Cauchy-Schwarz, then integration on I of length 3, gives

    ||p||_{L2(I)} <= (sum_{j=0}^{s-1} (2j+1) 7^(2j))^(1/2) ||p||_{L2(J)}
                  <= s*7^(s-1)||p||_{L2(J)}
                  <= 14^s||p||_{L2(J)}.

Therefore

    ||g||_I <= 14^s||g||_{I^c} + sqrt(3)(1+14^s)E
             <= 14^s||g||_{I^c} + (1/4)||g||_2.

For the last inequality, 2 sqrt(6B) 2^(-s)<=1/4 follows from 2^s>=s>=2048B>=8sqrt(6B). Since ||g||_2<=||g||_I+||g||_{I^c},

    ||g||_{I^c} >= (3/8) 14^(-s) ||g||_2.

In particular put eta=1/(16*14^(2s)); the squared norm off I is at least eta ||g||_2^2.

Let P denote orthogonal time restriction to I (multiplication by its indicator), and Q the orthogonal spectral projection to [-B,B]. The preceding inequality gives ||P Q||^2<=1-eta, and ||P Q P||<=1-eta because P Q P=(P Q)(Q P). On L2(I), identified with functions supported on I, T=P Q P is a positive contraction of norm <=1-eta. The Neumann series gives the real function

    u=(Id-T)^(-1) 1_I,     ||u||_2<=sqrt(3)/eta,    ||u||_1<=3/eta.

Reality follows from the symmetry of the spectral interval. Set f_0=(Id-Q)u. It has no frequencies in [-K,K], and P f_0=(Id-T)u=1_I. Convolve f_0 with psi, the fourfold convolution of the uniform density on [-1/8,1/8]. This has integral 1, support [-1/2,1/2], and lies in L1 intersection L2. The resulting f is continuous (L2 translation continuity and Cauchy-Schwarz), and f(x)=1 exactly on [0,1], because the convolution uses only values of f_0 almost everywhere in I. The Fourier transform is

    F(nu)=1_{|nu|>K} uhat(nu) psihat(nu),
    |F(nu)| <= 48/(eta |nu|^4)    (|nu|>=K),

using |uhat|<=||u||_1 and |psihat|<= (4/(pi |nu|))^4 <=16/|nu|^4. Thus F is integrable, is continuous outside the two band endpoints, satisfies F(-nu)=conj F(nu), and Fourier inversion holds everywhere for the continuous f. These arguments invoke the standard Plancherel and inversion theorems; no spectral concentration inequality is assumed.

## 3. Turn the plateau into a fractional cover with an exponential saving

Restrict normalized moduli t to D=[1/(3K),1/K]. For fixed t the full phases are 0<=u<t; their rows have between K and 3K hits almost everywhere. Assign every frequency nu>=K to j=floor(nu/K)>=1, so jK<=nu<(j+1)K; the substitution t=j/nu maps this interval into [1/(2K),1/K] contained in D. Define, with endpoint values arbitrary consistent with the bounds,

    a_j(t) = (j/t^2) F(j/t) 1_{j/((j+1)K)<t<1/K},
    A(t,x)=2 Re sum_{j>=1} a_j(t) exp(2 pi i j x/t).

The estimate for F yields |a_j(t)|<=48 t^2/(eta j^3), hence absolute uniform convergence and

    |A(t,x)| <= 144/(eta K^2)

because sum_{j>=1} j^(-3)<=3/2. For each fixed t, A is t-periodic with phase integral zero. By the frequency partition, exact change of variables, and Fourier inversion,

    integral_D A(t,x) dt = 2 Re integral_K^infty F(nu) exp(2 pi i nu x) dnu
                         = f(x) = 1      (0<=x<=1).

No missing frequencies occur except measure-zero endpoints. Each finite harmonic truncation is jointly continuous in (t,x) off finitely many vertical lines (the interval endpoints and the finitely many frequency cutoffs), with one-sided limits. The infinite series converges uniformly.

Put c=1/log 3 (1/2<c<1), b(t)=c/t, lambda=eta/1024, and define the full phase density

    rho(t,u)=(1-lambda)b(t)+lambda A(t,u),     0<=u<t.

This is bounded and strictly positive on D; for K>=1, b(t)>=K/2, lambda<=1/1024, and lambda |A|<=144/(1024 K^2)< b(t)/3. In particular rho>=b/2. Its point marginal under full-row incidence is exactly 1: the unique phase at t containing x is x modulo t, and periodicity makes the integrand rho(t,x). The harmonic part integrates to 1-lambda, the perturbation to lambda. Its modulus marginal and heft are

    integral_0^t rho(t,u) du = (1-lambda)c <1,
    integral_D (1/t) integral_0^t rho(t,u)du dt=1-lambda.

This is the desired exponential-size fractional saving. Notice the point marginal is exact even at every x in [0,1] for the periodic evaluation, not only almost everywhere. Boundary conventions for full continuous rows do not change the measure.

## 4. Realization while preserving a fixed fraction of the saving

We now justify realization for this non-polygonal density rather than treating A70's rational-polygon theorem as automatically applicable. Dependencies are the generic full-row reference Gram estimate in section 4 of [A70's arbitrary-density theorem](../../irdcs-three-hit/im-results/arbitrary-density-four-hit-agent70.md), frozen blob 396e8860f68da11aed4f774471cad7730f20d49e, and the internally verified full-row reservoir coupling of [A73's arbitrary-minimum-hit theorem](../../irdcs-three-hit/im-results/arbitrary-minimum-hits-agent73.md), frozen blob 82a5670cffbc42e0922d29f2cb85d1922b8b4eaa, sections 2-6. A73 establishes the general all-K existence/strict-heft result, not an exponential-in-K rate. The new density and the following sampling and cost analysis supply that rate. K is fixed before n tends to infinity.

For every integer d in [n/(3K),n/K], d>1, and every first point a in {1,...,d}, use its literal full row C and weight

    w_C = rho(d/n,(a-1/2)/n)/n.

All rows have K..3K hits, including integral-ratio endpoints. For each integer point i, every d has one such row containing i; its normalized phase differs from x_i=(i-1/2)/n by an integer multiple of t=d/n. Thus its point degree is n^(-1) sum_d rho(t,x_i)=1+o(1) uniformly over i. To see the uniform convergence, truncate the Fourier series at fixed J, use uniform Riemann sums for the finitely many jointly continuous pieces on compact (t,x) rectangles with finite t-breakpoints (their boundary grid errors are O_J(1/n)), then bound the uniform tail. The harmonic part is continuous. The same argument for phase samples at a fixed d gives modulus loads (1-lambda)c+o(1) uniformly; alternatively every retained harmonic j<d has exact zero midpoint-grid sum by the roots-of-unity identity, and the uniform tail goes to zero. Consequently all weights are O_K(1/n), with a positive lower bound of order 1/n on every core row, all modulus loads have a fixed strict slack, and the fractional heft is 1-lambda+o(1) by summing the loads divided by d (the reciprocal sum tends to log 3).

For completeness, adapt the robust Gram repair and coloring argument explicitly to keep the saving. Take the reference weights w0_C=1/L_n on every full row of the safe subcore d in [n/(K+1),n/K], where L_n is its number of permitted integers (here all are permitted); zero elsewhere. Every point reference degree is 1, its modulus load is O_K(1), and the reference heft is exactly 1. The coercivity estimate of A70 section 4 gives a fixed positive lower eigenvalue of G0=sum_C w0_C 1_C 1_C^T. Since rho>=b/2, the sampled weights dominate a fixed positive multiple of w0. Two distinct points lie together in at most 3K-1 possible core rows, since their difference divided by d is an integer at most 3K-1. A fixed point and modulus share only one row.

Delete any point set and forbidden modulus set of total size <=delta*n. On surviving points, original degrees lose O_K(delta), uniformly. The reference Gram of retained rows, restricted to survivors, loses from its principal restriction a nonnegative-entry matrix of row sum O_K(delta). Symmetry bounds its operator norm by that maximum row sum. For sufficiently small fixed delta, the retained reference Gram G0' has positive uniform lower eigenvalue, diagonal bounded below and off-diagonal row L2 norm O_K(1/sqrt(n)). If g is the retained degree vector, solve G0' z=1-g. Spectral coercivity yields ||z||_2=O_K((delta+o(1))*sqrt(n)); the coordinate equations and off-diagonal row estimate yield ||z||_infty=O_K(delta+o(1)). Correct each retained row by

    w'_C=w_C+w0_C sum_{i in C} z_i.

Point degrees become exactly one. Taking delta sufficiently small retains positivity by domination and a fixed modulus slack. Deletion decreases heft. The absolute correction to heft is at most 3K||z||_infty times the reference heft (at most one). Choose delta small depending on K and lambda; for sufficiently large n the corrected heft is at most 1-3lambda/4. All constants are uniform in the deletion sets.

Apply Kahn's bounded-rank small-codegree edge-coloring theorem as in A73/A70 (JCTA 73 (1996), 1-59, DOI 10.1006/jcta.1996.0001). Use floor(n^3 w'_C) parallel copies with vertices for row points, its modulus, and private padding vertices to a common bounded rank. Point degrees n^3-O_K(n), modulus degrees <=(1-fixed slack)n^3, max codegree O_K(n^2). At most (1+o(1))n^3 colors suffice. Each color is a literal disjoint packing with distinct moduli. Pad the color count to at least n^3 if needed. Average point coverage is |V|-o(n) and average heft at most 1-3lambda/4+o(1). Since the deficits in point coverage are nonnegative, all but an o(1) fraction of colors cover |V|-o(n) points (choose a vanishing tolerance slower than the mean deficit). If every nearly full color had heft >1-lambda/2, the average heft would exceed its stated bound for large n, a contradiction. Thus the robust almost-cover has heft <=1-lambda/2 and o(n) holes. Uniformity follows by applying the theorem along any contrary sequence of deletion sets.

Finally apply the exact reservoir coupling in A73 sections 2-6 (or A70 section 6 with all moduli allowed, no padding needed). For clarity about costs, first choose the above delta; choose independent absorber and transport modulus pools of sufficiently small fixed densities, then an independent target set X of sufficiently small fixed density p. The full-row parity-cube trades in the safe subcore provide a complete absorber for every target, with both-state resources bounded by a constant L depending only on K, and with linear-size disjoint candidate reservoirs before thinning. Choose p so small that the disjoint absorbers for X exist by the established greedy construction and that deleting X, their bases and the reserved modulus pools fits delta*n. These parameters are acyclic: the transport success probability may be arbitrarily tiny but positive after p is fixed. The robust almost-cover now leaves o(n) holes outside X and absorber bases. Each hole has linearly many reserved transport choices with all other points in X, so greedily cover the o(n) holes without reusing points or moduli. For consumed targets use the base-only absorber state; for all others use base-plus-target. This is exactly the verified all-location reservoir composition, using rows of K or K+1 hits, full on the original interval; all three modulus pools are disjoint. The total additional row count is at most 2p L n+o(n). Every row has d>n/(3K+1), so its heft is less than (3K+1)/n. Choose p also with 2p L(3K+1)<lambda/8; then for large n total additional heft is <lambda/4. The final IRDCS has heft <=1-lambda/4, proving Theorem 2 with lambda=1/(16384*14^(4096K)). All parameters may be extremely small, but they are fixed at each K; the conclusion is not an efficient finite construction.

## 5. Scope, reproduction, and review request

The new lower bound is independent of the repo's numerical universal-heft lower certificates (which concern no large prescribed minimum K). For large K it is much stronger; it applies even to systems with repeated moduli. The new upper construction quantifies the rate of the previously verified qualitative all-K low-heft result. The gap between the exponential constants is substantial. The exact limiting constant in -log Delta_K / K, effective length thresholds, and optimal hit caps remain open. No external priority is claimed; a bounded topical literature search is not an exhaustive priority clearance.

The proof is analytical, not an end-to-end Lean formalization. [Lean scalar checks](../sims/ExponentialHeft145.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, pass eight declarations (block ratio, residual case inequalities, cubic identity and bound, positivity and Taylor constants). [Integer cyclic-convolution stress tests](../sims/exponential_heft145.py) pass 33019 cases, not a substitute for the unbounded proof. The new Fourier plateau proof, density decomposition, and cost-preserving realization request distinct independent mathematical reviews. No original-solution ledger change.
