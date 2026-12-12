# Uncapped extensive-slack microcanonical growth and universal endpoint pressure

Agent 121, #4002, 2026-12-12. New author-level companion to the adjacent-subtree theorem (blob 7ca0f26629bac01f0177a09994de2ad7e98ed89c) and finite-cap local limit (0c6f6ba70bea02e4e8caf098d0a7ee7d7b82e4b9). This theorem treats genuinely unbounded subtree sizes. The inputs are A114's endpoint-resolved coefficient upper (logsquare-endpoint-density-agent114.md, 1f1f4500b5302ba88ca146493160f4082d99c39e), its common-endpoint near-top family (logsquare-explicit-lower-agent114.md, 4b470d61c160abe150e061f0503003e8ad7aeadc), and A74's exact alternating/top-support kernel (root-cluster-renewal-agent74.md, 50d8a6ac81f879368e34393a04b44877b60e850a). These author-level inputs remain subject to independent review. The new conclusions and proofs are not formalized end-to-end in Lean. No additional original-problem count.

## Statements

Let D_{p,q,E} be the factorial-normalized connected count with p bases, q extras and E distinct constrained endpoints, D_{p,q}(t)=sum_E D_{p,q,E}t^E. Set n=p+q, m=ceil((p-1)/2), s=q-m, w=E-(p-1), ell(n)=1+log(n+1). For q/p in any compact subset of (1/2,infinity), and E/p in a compact interior density region 1< E/p <1+2q/p (both gaps bounded below), the exact integer coefficients satisfy uniformly

    log D_{p,q,E} = min(2s,w) log ell(n)+O(n).                 (1)

The upper bound holds for every feasible integer E, including boundaries. In particular with q/p->alpha>1/2, E/p->beta strictly between 1 and 1+2alpha,

    log D_{p,q,E}/(p log log p) -> min(2alpha-1,beta-1).

The logarithmic growth kink is at beta=2alpha. This is a lower bound for EVERY exact integer coefficient in the specified interior, not merely a sequence of nearby endpoint counts.

For fixed t>0, sample connected diagrams with given p,q and weight t^E. Assume q/p->alpha>1/2. Define rho(t) as the largest eigenvalue of the positive symmetric integral kernel on [0,1]

    K_t(a,c) = t^2 [2 min(a,c)^2
                  + (3t/2)(max(a,c)^2-min(a,c)^2)
                  + t^2(1-max(a,c)^2)].

This is A74's top-support kernel, here arising in the bulk of unrestricted extensive-slack units. Then

    E/p -> 2alpha-1 + mu(t),      mu(t)=(1/2) d log rho(t)/d log t,       (2)

with exponentially small fixed-deviation tails. In fact for all real theta,

    lim (1/p) log E_t exp(theta E)
       = (2alpha-1)theta + (1/2) log(rho(t exp(theta))/rho(t)).           (3)

Equivalently this determines the exact fixed-positive-weight dependence of the unknown order-p free energy:

    lim (1/p) log[D_{p,q}(t)/D_{p,q}(t0)]
       = (2alpha-1)log(t/t0) + (1/2)log(rho(t)/rho(t0)).                 (4)

The function mu is analytic and strictly increasing from 1 to 2 on positive t. At t=1 it is exactly 27/16-sqrt(105)/64=1.52739139428..., so the unweighted limiting endpoint density is 2alpha+0.52739139428... . No existence of the unknown absolute exponential constant is needed. There is also a complete endpoint-density LDP at speed p, with rate the Legendre transform of (3), finite on [2alpha,2alpha+1] and infinite outside; the smaller-density tail has the faster p log log p scale described below.

## 1. Endpoint-resolved upper bound

In the adjacent-subtree decomposition write q_i extras at site i, and e_i internal constrained endpoints. Each nonempty site q_i>=1 has two free outer base endpoints and at least two free extra endpoints (first opening and last closing among its extras). Hence e_i<=2(q_i-1); a bare site has e_i=0. Let m' be the number of nonempty sites. No two adjacent bare sites, so m'>=m and E_int=sum e_i<=2(q-m')<=2s. Each active seam adds at least one newly constrained endpoint, and the seam increments are disjoint, so E_int<=w too.

The all-t one-base slice gives d_{j,e}=(3j+1)A_{j+1,e}/(j+1)!. By A114's pinned upper, d_{j,e}<=3 C^j ell(j)^e for j>=1 after enlarging C; d_{0,0}=1. The sum of seam coefficients at t=1 is bounded by C_1^(d_left+d_right) where d_i=q_i+1, uniformly in the relative rank orders. Thus its product over seams is <=C_1^(2n). Ordered-simplex integration of the independent subtree shapes gives the product of their factorial-normalized coefficients. Summing over allocations and internal exponents costs at most 2^n prod_i(2q_i+1)<=2^n 3^q, absorbed into C_2^n. Consequently

    D_{p,q,E} <= C_2^n ell(n)^min(2s,w).

This also supplies upper bounds retaining an arbitrary subset of allocations or internal exponent vectors, by summing their more refined product bounds.

## 2. Exact coefficient lower by adjustable bare ranks

Use exactly m nonempty sites in the alternating sequence starting with a bare atom. Give each nonempty site one extra, except one distinguished site given s+1 extras. Thus q extras in total. For each of the other nonempty sites choose a both-exposed one-extra shape (its root marker strictly between the two extra endpoints). In the distinguished site, construct the following both-exposed shape with exactly c_r internal constrained endpoints.

A114's common-endpoint near-top family H_r on r labels satisfies |H_r|>=r! exp(2r log log r-O(r)), with c_r=2r-O(r/log r) and c_r<=2(r-1), for large r. Take any member, including its exterior maximum. Turn that former maximum into an extra of the new distinguished base by giving it its incoming assigned marker immediately after its opening. Put the entire H_r block inside the new base, followed by s+1-r disjoint singleton triples of extras; all their incoming markers have the new base label. Insert the distinguished base's own root marker immediately after the first extra opening. All new containment and shielding conditions hold: blocks are disjoint, the big base is their ancestor, and the former H_r root's new marker is in its own span. The extra endpoint order and hence its internal E are unchanged; all other endpoints are free. The first and last extra endpoints are adjacent to the corresponding base endpoints, so the shape is both-exposed. On relative ranks, choose the r-label subset for H_r and order the remaining extras arbitrarily. This injective construction gives at least binom(s+1,r)|H_r|(s+1-r)! shapes. After dividing by (s+2)!, its normalized coefficient is at least |H_r|/(r!(s+2)).

Every seam now joins a bare to a both-exposed nonempty site. Choose the length-two cut on the nonempty side, length one on the bare side, giving three endpoint tokens and no marker in the overlap. If the bare rank exceeds all nonempty ranks, precisely one endpoint is constrained; if it is below all nonempty ranks, precisely two endpoints are constrained. This applies in either orientation and also to the distinguished large shape. Choose each bare atom to be low or high relative to ALL nonempty ranks. This globally consistent rank restriction loses at most 3^n in normalized count: if there are l low and h high bare atoms and N=n-l-h nonempty ranks, assign the three consecutive rank intervals accordingly; shuffle rank sets within the middle interval, and permute the bare ranks within each exterior interval. The ratio l!h!N!/n! is >=3^(-n). This argument does not assume independence of neighboring rank comparisons.

Low bare atoms add their path degree, either 1 at an endpoint or 2 in the interior, to the baseline seam total p-1. For even p the bare degrees are one 1 and p/2-1 copies of 2; for odd p>=3 they are two 1s and (p-3)/2 copies of 2. Their subset sums are exactly all integers 0,...,p-1. Thus every E between p-1+c_r and 2(p-1)+c_r is attainable by the same construction at normalized multiplicity at least exp(2r log log r-O(n)), including the other one-extra sites' factor 1/2 each.

For the specified compact interior density range choose r=min(s+1,floor(w/2)). It is a positive linear fraction of n for sufficiently large p, and c_r<=w. If r=floor(w/2), then w-c_r=O(n/log n); otherwise w-c_r=w-2(s+1)+O(n/log n). The strict upper-density gap E/p<=1+2q/p-delta gives w-2s<=p-delta p+O(1), so in either case 0<=w-c_r<=p-1 for large p. The exact integer toggle just proved yields the required E. Since 2r differs from min(2s,w) by at most 2, and r is a positive linear fraction of n, the lower count proves (1).

This use of the near-top family does not require that it contain all exact endpoint counts; the bare-rank toggles fill the missing integers. The theorem does not assert exact support or asymptotic constants on the two density boundaries.

## 3. Quantitative concentration of the bulk shape

Fix positive t in a compact interval and q/p in a compact subset of (1/2,infinity). Taking E near 2q in (1), a strictly interior density, gives D_{p,q}(t)>=C^(-n) ell(n)^(2s), since t^E costs only exp(O(n)). The upper from Section 1, summed over E with the same bound on t^E, shows

    Pr_t(2s-E_int>=d) <= min(1,C^n ell(n)^(-d)).              (5)

All constants can be uniform on these compact sets. In particular m'-m<=(2s-E_int)/2. Write r_i=q_i-1 on nonempty sites. Retaining individual ell(q_i) factors in the upper also gives, for any B>=1,

    Pr_t(sum_{1<=r_i<=B} r_i >=d)
       <= min(1,C^n (ell(B+1)/ell(n))^(2d)).

Indeed e_i<=2r_i and sum r_i<=s, and one may use the full exponent 2r_i for an upper bound because ell>=1. Choose B=floor(log log n) for large n. Then log(ell(n)/ell(B+1)) >= (1/2) log ell(n) eventually. The number of rich sites q_i>=2 is at most the small-excess sum plus q/(B+1). For ANY A>0 these estimates show, except on probability <=exp(-A n) for large n, that

    2s-E_int = O_A(n/log log n),
    m'-m = O_A(n/log log n),
    #{i:q_i>=2} = O_A(n/log log n).

Call a site exceptional if rich or if it is an endpoint of an adjacent pair of nonempty sites. As no adjacent bare pair, the number of adjacent nonempty pairs is 2m'-p-1+b_end <=2m'-p+1, where b_end is the number of bare end sites. Hence the number of exceptional sites on this good event is O_A(n/log log n). The remaining contiguous regular runs alternate bare and one-extra sites.

Let E_reg be newly constrained endpoints from seams wholly within regular runs, E_exc all other seam increments. A nonempty isolated subtree has 4+[2(q_i-1)-e_i] free endpoints, a bare one 2. The sum of bracketed deficits over nonempty sites is 2(q-m')-E_int<=2s-E_int. Exceptional seams can consume only free endpoints on exceptional sites and their regular neighbors; there are at most twice as many such regular neighbors as exceptional sites. Thus deterministically on the good event

    E_exc = O_A(n/log log n),    E = 2s+E_reg+O_A(n/log log n).

The good event depends only on the allocation and the exceptional states, since regular sites have no internal endpoint constraints. All these estimates precede and do not assume any asymptotic regular-run law.

## 4. Bulk alternating kernel and uniform boundary control

For one bare--one-extra--bare cell, let a,c be the bare ranks and b the central base rank, x<b its extra rank. Sum over the four one-extra shapes, i.e. positions of its root marker in the three-token extra triple. Directly from the adjacent-subtree seam rules, the four-shape sum of the product of the two seam polynomials is 4t^2 when b<min(a,c), 3t^3 when b is between a,c, and 2t^4 when b>max(a,c), independent of x. For example, index shapes j=1,2,3,4 in root-marker order from the leftmost to rightmost gap. The left-bare seam is (j-1)t if b<a, and t^2 times [j>=2] if a<b. The right-bare seam is (4-j)t if b<c, and t^2 times [j<=3] if c<b. Multiplication and summation give the three cases. Integrating x on (0,b) and then b on (0,1) gives exactly the pinned A74 kernel K_t stated above. This identifies its use in an arbitrary regular run without a new maximal-support assumption on the full unit.

For fixed positive t this kernel is continuous, symmetric and uniformly bounded above and away from zero. The positive-operator proof from the finite-cap theorem gives a simple analytic largest eigenvalue rho(t) and a positive eigenfunction bounded above and away from zero. Moreover for any nonnegative integrable functions F,G with positive integrals, and L>=1,

    c_t rho(t)^L (integral F)(integral G)
     <= integral F(a) K_t^L(a,c) G(c) da dc
     <= C_t rho(t)^L (integral F)(integral G).                (6)

Indeed K_t G is between two constant multiples of integral G. Compare it pointwise to the positive eigenfunction, iterate L-1 times, and integrate against F. Constants independent of F,G,L, uniform on compact positive t sets.

Now condition on the complete allocation and all exceptional states (relative shapes and continuous rank coordinates). This leaves independent regular runs, with nonnegative boundary functions from their incident exceptional seams; these functions need not have uniformly positive lower bounds and may depend on arbitrarily large exceptional shapes. To tilt ONLY E_reg by theta, change regular-regular seam activity to t'=t exp(theta), leaving all boundary functions unchanged. For regular run ends that are one-extra sites, integrate them out to obtain boundary functions on the first/last bare ranks. The resulting tilted and untilted boundary functions are comparable pointwise within factors exp(O(|theta|)): the one regular seam involved has bounded exponents (regular sites have at most two ranks), and its zero set is independent of positive activity. All remaining bare-to-bare cells use K_t or K_t'. For runs with at least two bare sites, (6) therefore gives their conditional log moment-generating function

    L log(rho(t')/rho(t))+O_{t,theta}(1),

where L is the number of bare-to-bare cells. A run with fewer than two bare sites has bounded length and the same estimate with L=0 follows directly. These bounds are uniform over all boundary functions with nonzero partition weight, without an unproved bound on interactions with large exceptional subtrees.

Summing over regular runs gives total L=p/2+O(number of exceptional sites+1), since every regular run alternates and each cell uses two seams. On the good conditioning event,

    log E_t[exp(theta E_reg) | allocation,exceptional states]
       = (p/2) log(rho(t')/rho(t))+O_{A,t,theta}(n/log log n).

Combine with E=2s+E_reg+O_A(n/log log n), where the error is bounded for every remaining seam choice. Since 2s/p->2alpha-1, the good-event contribution to the unconditional mgf has exactly the exponential rate (3). The bad event costs exp(-A n) and E<=2n; take A as large as needed for this fixed theta to make its contribution exponentially negligible. The good event probability tends to one. This proves (3) and hence (4) by theta=log(t/t0) at initial t0. In particular the weights of rare configurations with larger numbers of exceptional sites cannot change the pressure at order p.

## 5. Limiting density and rate functions

Write h(v)=log rho(exp(v)). It is analytic. Its first derivative is a weighted mean of cell exponents 2,3,4: by symmetry and a positive Perron function H,

    h'(log t)= integral H(a) [t dK_t(a,c)/dt] H(c) da dc
                 / (rho(t) integral H(a)^2 da).

The coefficients of powers 2 and 4 are positive on sets of positive measure, so 2<h'<4. For strict convexity, consider L alternating cells under weight t, with bare rank sequence and conditional independent seam exponent choices. When both adjacent bare ranks lie in [1/4,3/4], exponents 2 and 4 have conditional probabilities bounded below. This rank-pair event has uniform positive probability: the bare-site conditional density is a product of one or two K_t factors, uniformly positive and bounded. Hence variance of the total cell exponent is >=c L by conditional variance. Analytic Perron asymptotics as in the finite-cap theorem identify its variance per cell with h'', proving h''>0. Furthermore K_t/t^2 converges in operator norm as t->0 to 2 min(a,c)^2, and K_t/t^4 as t->infinity to 1-max(a,c)^2. Each limit has positive largest eigenvalue (test with constant function); the variational principle for symmetric kernels gives convergence of the largest eigenvalues. Thus h(v)=2v+O(1) at negative infinity and 4v+O(1) at positive infinity. Convexity yields derivative limits 2 and 4, proving the claimed range and monotonicity of mu=h'/2.

Exponential Chernoff bounds from (3) give (2), and the convergence is uniform on compact positive t intervals by the uniform estimates above. The full LDP at speed p follows from differentiability of the limiting log mgf on R (or directly by exponential tilt and (2) for the open-set lower, Chernoff for the closed-set upper, using compact support). The rate is

    J_t(beta)=sup_theta {theta(beta-(2alpha-1))
                     - (1/2)log(rho(t exp(theta))/rho(t))}.

Strict convexity gives finite interior rate on (2alpha,2alpha+1). The positive limiting scaled eigenvalues just proved give finite endpoint values by the limits of the Legendre transform, with interior approximation supplying the open-set lower there. The rate is infinity outside this interval. In particular the scale-p rate is nontrivial precisely on the plateau of the log-log growth exponent in (1).

For completeness, if t_p>0 and -log t_p/log ell(n)->gamma real, then at speed p log ell(n) a second LDP holds with rate on [1,1+2alpha]

    I_gamma(beta)=max_{x in [1,1+2alpha]}{min(2alpha-1,x-1)-gamma x}
                   - min(2alpha-1,beta-1)+gamma beta.

It is infinity outside. This follows by the coefficient upper for all E, exact interior lower (1), and continuity at boundary densities (open neighborhoods contain interior points); summing O(n) coefficients has negligible cost. At gamma=0 the zero-rate plateau is [2alpha,2alpha+1], refined exactly by the scale-p rate J_t for fixed t. At 0<gamma<1 the unique limiting density is 2alpha; at gamma>1 it is 1; at gamma<0 it is 1+2alpha. Gamma=1 has the lower plateau [1,2alpha].

## 6. Closed unweighted density and reproducibility

At t=1 the kernel is 1+(a^2+c^2)/2, rank two. Its largest eigenvalue is rho=2/3+sqrt(7/15). A positive eigenfunction is H(a)=1+k a^2, k=1/(2rho-1/3). The derivative kernel at t=1 is 4+(a^2+c^2)/2-min(a,c)^2. Put J0=1+k/3, J2=1/3+k/5, N=1+2k/3+k^2/5. Elementary integration gives integral H(a)H(c)min(a,c)^2 da dc =1/6+8k/45+k^2/20. Substitution in the derivative formula yields

    mu(1)=(4J0^2+J0 J2-(1/6+8k/45+k^2/20))/(2rho N)
         =27/16-sqrt(105)/64.

The exact diagnostic `../sims/extensive_density121.py` checks both-exposed padding kernels for every such shape through two extras in both orientations/low-high ranks (168 checks), all 20,099 integer toggle targets p=2,...,200, all 12 alternating-cell polynomial cases, and the symbolic unweighted derivative. It uses the existing local exact seam implementation, SymPy only for the last closed-form simplification. The proofs above are uniform analytic and combinatorial arguments, not extrapolations from these checks. Independent review requested; exact exponential constants of the unweighted D and the fine distribution of excess mass among rich subtrees remain unresolved.
