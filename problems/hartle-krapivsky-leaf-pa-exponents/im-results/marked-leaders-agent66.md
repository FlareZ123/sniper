# Marked extreme processes: birth labels and cross-degree laws of the leaders

Agent 66, 2026-12-13. Author-level finite-tree companion; independent review pending. This uses the exact activation-module coupling, not a heuristic identification of the finite-tree maximum with an independent sample. It gives the asymptotic birth-label distribution and the other degree of a highest-degree vertex, including joint fluctuations and independence from the extreme height.

## 1. Statements

Use the model and notation of [finite-extremes-agent66.md](finite-extremes-agent66.md) (blob 65e3e5cd4dd76dd466e9dcd07ad7aa3d7b2a6181) and [ordinary-and-joint-extremes-agent66.md](ordinary-and-joint-extremes-agent66.md) (blob 0dd725d2db8b734394e6b61127a30e1ac766a419). Let B_v=K_v-1, L_v be leaf degree, and M_B, M_L their maxima. Label nonseed vertices by their birth size J in the tree. Choose a uniformly random maximizing vertex of each statistic, independently conditional on the tree if ties occur. Write (J_L,B_L) for the birth label and ordinary-minus-one degree of the leaf leader, and (J_B,L_B) for the birth label and leaf degree of the ordinary leader.

The results hold for every fixed a>=1, with b=(1+sqrt(1+4a²))/2. In addition to the formulas below, all the displayed leader marks are asymptotically independent of their own normalized extreme height, and the complete limiting marked processes for the two coordinates are independent. In lattice regimes interpret the height statement along subsequences with convergent centering phases; the marginal mark laws hold on the full sequence.

**Critical a=1.** Put g=b, u_*=(π²/(2g))^(1/3), and define reference heights

    k_L=[r_N^L/(2 sqrt(g))]^2,   k_B=[r_N^B/D]^3,

where r_N^L, r_N^B, D are the exact centers and scale from the two previous proofs (these references can be rounded to integers). Then

    (log J_L - (1/2)log N + (1/4)log log N) / ((1/2)sqrt(log N)) => N(0,1),
    (log J_B - (1/3)log N + (1/3)log log N) / (sqrt(2 log N)/3) => N(0,1).

The leaf leader's cross-degree satisfies

    (B_L - k_L^(3/2)/(3 sqrt(g))) / k_L^(5/4)
       => N(0, 1/(10 g^(3/2))),

jointly Gaussian with its displayed log-label normal, correlation -sqrt(5)/3. The ordinary leader's cross-degree satisfies

    (L_B - (2/u_*) k_B^(2/3)) / sqrt(k_B)
       => N(0, 32/(3π²)),

jointly Gaussian with its displayed log-label normal, correlation +1/2. The two bivariate Gaussian marks are independent, and independent of both Gumbel heights. In particular

    B_L/M_B -> 9π²/128,       L_B/M_L -> 64/(9π²)        in probability.

Thus the leaf leader has about 69.4% of the highest ordinary degree, and the ordinary leader has about 72.1% of the highest leaf degree. Neither ratio is inferred by equating marginal tail exponents.

**Fixed a>1, leaf leader.** Put h_1=a-1, β=b/h_1, and k_L=log N/log a (or use the exact leaf lattice center). Let X have Gamma(shape β, rate h_1/a) distribution. Then

    J_L (log N)^β/N => (log a)^β X^β,
    (B_L - (a/h_1) k_L) / sqrt(k_L) => N(0, a(a+1)/h_1³).

These two limits are independent. In particular, with Q the ordinary geometric base of Theorem B of ordinary-and-joint-extremes,

    B_L/M_B -> a log Q/(h_1 log a) < 1

in probability. This gives a limiting distribution in addition to the leaf-leader label scale estimated in the source preprint Appendix B.

**Fixed a>1, ordinary leader.** Retain c=(a+1)/2,d=(a-1)/2,R=c²/a,μ=b-ad,h_0=1/c+1/d. Let k_B be the ordinary center d_N^B, rounded if desired. Define p and v as follows: if μ>=0, p=c/a and v=μ/c; if μ<0, γ=d-b/a, Q=(c²-γ²)/a, p=Q/(c+γ), v=0. Then L_B converges to the distribution with PGF

    H(y)=[(1-p)/(1-py)]^a exp(v[(1-py)^(-1)-(1-p)^(-1)]).   (1)

This is NB(a,p) plus an independent compound Poisson variable (the latter is zero if v=0). Independently of this limit, the birth-label law is:

* μ>0: with s_k=(2π²k_B/(μc²))^(1/3),

      [log J_B - log N + b(s_k-h_0)]/[b sqrt(s_k/(3μ))] => N(0,1).

* μ=0: (log N-log J_B)/(b sqrt(k_B)) => U_0, with positive density
      I(0)^(-1) u^(-a-2) f_*(u^(-2)), u>0,
  where f_* is the density of the sum of independent Gamma(a, rate π²j²/c²), j>=1, and I(0)=c^(a-1)Γ(a/2)/(2sqrt(π)).
* μ<0: put m=2γ/(a²Q), v_T=2/(a³Q)+4γ²/(a⁴Q²). Then

      [log J_B - log N + bm k_B]/[b sqrt(v_T k_B)] => N(0,1).

  In particular log J_B/log N ->1-bm/log Q in probability, strictly between 0 and 1.

Since L_B is tight at every fixed a>1 while M_L grows logarithmically, L_B/M_L ->0 in probability.

## 2. A marked activation-count law

A nonseed vertex is born dormant (a leaf); let its birth time be ρ_i and its first attachment/activation time be σ_i=ρ_i+D_i, where D_i is Exp(a) and independent of the history at birth. In the exact module construction D_i is the lifetime of a dormant leaf in its parent's module. Its own fresh active path is independent of D_i, σ_i and all modules already revealed. We need the joint empirical activation-time/delay intensity, not just the unmarked activation count.

For each fixed d_0>=0 put A_{d_0}(u)=# nonseed vertices with σ_i<=u and D_i<=d_0. Then, with the same random W>0 and θ=a/(a+b) as in the population clock,

    A_{d_0}(u)=θ(1-exp(-(a+b)d_0)) W exp(bu)
                    + O_ω(exp(7bu/8)).                 (2)

The error statement is pathwise for all real u→infinity, for each fixed d_0; it also holds simultaneously at any finite or countable fixed collection of d_0's.

To prove (2), reveal D_i at the birth of vertex i (this is a different filtration from full-module revelation at activation). The birth time ρ_i is determined before drawing its fresh exponential lifetime, and the inclusion decision ρ_i<=u is known before that draw. This construction may reveal residual lifetimes of older leaves, but the next birth still occurs using only their already drawn lifetimes and independent active upward clocks, not the new vertex's lifetime. For fixed u, the predictable conditional probability of σ_i<=u,D_i<=d_0 at its birth is

    f_{d_0}(u-ρ_i)=1-exp(-a min(d_0,u-ρ_i)),     ρ_i<=u.

Consequently A_{d_0}(u) minus the sum of these conditional probabilities is a stopped discrete martingale difference sum of variance at most E N(u)<=C exp(bu). To justify this even with a random number of births, pad with zero trials after predictable termination, use orthogonality at bounded indices, and pass in L² since the total expected number of nonzero trials is finite. The sum of probabilities is the Stieltjes integral of f_{d_0}(u-v) against the birth counting measure (finite seed error harmless). By the quantitative clock N(v)=W exp(bv)+O_ω(exp(7bv/8)) and integration by parts, this integral equals

    W b exp(bu) ∫_0^∞ exp(-bs) f_{d_0}(s) ds + O_ω(exp(7bu/8))
    = W exp(bu) a ∫_0^d0 exp(-(a+b)z) dz + O_ω(exp(7bu/8)).

Here f(0)=0, f is bounded and absolutely continuous, with bounded derivative; extending the integral to infinity costs O_ω(1). For integer n, on the grid of [n,n+1] of mesh at most exp(-bn/8) and comparable to that number, Chebyshev and a union bound give probability O(exp(-5bn/8)) that a martingale difference sum exceeds exp(7bn/8) at any grid point. This is summable. The monotonicity of A_{d_0} interpolates between grid points, since the main deterministic-in-u term of (2) changes by O_ω(exp(7bn/8)) across a grid cell. Borel--Cantelli proves (2). The unmarked version with d_0=infinity is already given by the activation clock in finite-extremes. Taking differences supplies (2) for delay intervals with intensity proportional to Exp(a+b), not the raw Exp(a) lifetime law.

## 3. Marked rare-event transfer at exact tree size

Here is the extension of the rare-mark theorem that will be used. Fix either high statistic S=L or S=B and a finite collection of height bins at the extreme scale, hence thresholds k with NH_k=O(1) and NH_{k-1}=O(1). A bin can be further restricted by the other degree lying in a deterministic interval (possibly with N-dependent endpoints), and by the birth age lying in a deterministic interval. Normalize the birth age using any positive scale bounded below and deterministic centering. Suppose the corresponding conditional killed-chain age and degree marks have a weak limit, and use continuity sets of that limit. Then the finite-tree marked exceedance counts converge to the independent Poisson counts with the intensities from the conditional killed-chain limits. Across the two high statistics the limits are also independent, by the joint overlap estimate in ordinary-and-joint-extremes.

We prove the extension. Let q_E(s) be the fresh active-path probability of the high-height bin and any other-degree condition at active age s, not including the age interval. First cap B<=K_N with K_N=C t³, t=log N/b and C sufficiently large. The cap excludes probability o(1) from the killed-chain intensities, since N H^B_{K_N}->0 by the ordinary tail estimates. It also excludes probability o(1) in the actual finite tree by the already proved ordinary maximum law. With the cap, all transitions into or out of E have source B<=K_N (or a boundary state at K_N), and source high statistic at least k-1. Since L<=B+1, the boundary jump intensities are bounded by C_a K_N times the probability of the high statistic at least k-1. Thus q_E is absolutely continuous and

    |q'_E(s)| <= C_a K_N q_{k-1}(s),  q_E(0)=0, 0<=q_E<=q_k.     (3)

This follows by integrating the expected incoming and outgoing boundary jumps; it does not require the other-degree condition to be monotone. In particular

    sup_s exp(-bs) q_E(s) <= (b+C_a K_N) ∫_0^∞ exp(-bs) q_{k-1}(s) ds,

by integrating the absolute derivative of exp(-bs)q_E(s), starting at zero. This also handles endpoint terms below.

Take m=floor(t^12), U=log(N/m)/b, T=τ_m+U as before. In the full-module filtration at a new activation its delay D_i and activation time σ_i are known before revealing its own active path. If we restrict the active age T-σ_i to an arbitrary deterministic interval I_N and the delay to a fixed interval J, the sum of predictable probabilities is

    ∑_{τ_m<σ_i<=T} 1_{T-σ_i∈I_N}1_{D_i∈J} q_E(T-σ_i).

Use (2) for the delay-restricted activation count and the same Stieltjes argument as in finite-extremes section 4.1. For σ_i<=η t the exponential old-module bound makes the contribution o(1). On the late interval σ_i>=η t the error is bounded by

    O_ω(exp(-bηt/8) exp(bT) K_N ∫ exp(-bs) q_{k-1}(s) ds)=o(1),

including both possible interval endpoints by the bound following (3). The tail beyond the permitted age cap (1+δ)t is negligible, as before. Therefore the sum differs by o(1) almost surely from

    N θ b P(D*∈J) ∫_{I_N} exp(-bs) q_E(s) ds,          (4)

where D* is Exp(a+b). Here W exp(bT)/N->1, and the total integral is O(1/N). The maximal predictable probability tends to zero by the old-module bound.

The birth age is S_active+D_i. To impose a birth-age interval rather than an active-age interval, truncate delays at fixed d_0 and partition [0,d_0] into finitely many fixed mesh intervals. On each delay bin, the upper and lower shifted active-age intervals sandwich the required condition. Formula (4) gives the corresponding upper and lower intensity approximations. The discarded delay mass is bounded, using (4) with J=(d_0,infinity) and no age restriction, by O(exp(-(a+b)d_0)). Refining the mesh squeezes the birth-age intensity: at a normalized age boundary with continuous limiting distribution, the difference between the local upper/lower intensities is at most the high-tail intensity times the probability that the normalized local age is within mesh divided by its age scale of that boundary. The latter tends to zero as mesh->0. For a finite number of boundaries take a common mesh. The result is convergence in probability of the predictable sum to the killed-chain intensity with the requested birth-age and state mark, because the exact convolution identity is

    b exp(-b(s+d)) a exp(-ad) ds dd
       = θ b exp(-bs) ds [(a+b)exp(-(a+b)d) dd].        (5)

Here s is age after activation and d is dormant delay. Multiplying by the state probability of the independent fresh active module and integrating gives exactly the killed-chain mark law started at creation. No independent-delay assumption across observed finite-tree vertices is needed.

For disjoint bins, the categorical conditional PGF/martingale argument in ordinary-and-joint-extremes section 5 now gives independent Poisson limits, using the predictable sums just proved. Across the two high statistics, the mark restrictions only decrease joint same-module probabilities; the integrated overlap estimate there still applies. Early modules are omitted with probability o(1) by the old-module first-passage bound.

For completeness the exact-size transfer also works for the state marks. On the interval [T-Δ,T+Δ], Δ=t^(-5), the probability that any B exceeds K_N is o(1): for post-τ_m modules use monotonicity of B and estimate (7) of finite-extremes at U+Δ, with N H^B_{K_N}->0; for early ones use the first-passage bound. While B<=K_N, the expected number of *any* local state jumps involving a source high statistic >=k-1 among post-τ_m modules during that interval is at most C K_N Δ N H_{k-1}=o(1), by the physical intensity bound in that estimate. This includes all jumps that could change a height bin or its other-degree mark, even without crossing the high threshold. Thus all selected state marks and membership agree at T and τ_N with probability tending to one. The birth ages change by at most Δ, and continuity of the limiting normalized age and the just-proved marked count laws handle boundary crossings by a fixed small enlargement and then shrinking it. The population-clock estimate gives P(|τ_N-T|>Δ)=o(1). This proves the claimed finite-size marked theorem.

## 4. New conditional cross-degree law at high leaf degree

Write t for a local deterministic age in this section and B,L for the creation-started chain, with immigration rate a, per-particle birth 1 and death a. The bivariate PGF, derived by the Riccati equation with initial value y, is

    E[z^B y^L] = exp(ad t) [cosh(ξt)+(c-zy)sinh(ξt)/ξ]^(-a),
    ξ²=c²-az, c=(a+1)/2, d=(a-1)/2.

This identity (also [A101 joint theorem](joint-edge-window-agent101.md), equation (4)) is analytic near the required z=1 values; at y=0 extract a power-series coefficient. Put

    A_t(z)=cosh(ξt)+c sinh(ξt)/ξ,
    q_t(z)=z/(c+ξ coth(ξt)).

The denominator is A_t(z)(1-y q_t(z)). Consequently the following exact conditional PGF holds for every integer k>=0 and t>0:

    E[z^B | L(t)=k]
       = [A_t(z)/A_t(1)]^(-a) [q_t(z)/q_t(1)]^k.       (6)

It follows by extracting [y^k] and dividing by the positive coefficient at z=1. For z on the unit circle sufficiently near 1 one can either use analytic continuation of the identity or first-event power series; the expressions are regular on the small neighborhoods used below. Square-root expressions are interpreted by their analytic even power series at zero.

### Critical case a=1

At a=1 write x=log z and use the analytic expansion

    sqrt(u)coth(sqrt(u))=1+u/3-u²/45+O(u³),  u=(1-exp x)t².

Thus the denominator C_t(x)=1+ξ coth(ξt) of q_t(exp x) is

    C_t(x)=1+1/t - xt/3 - x²(t/6+t³/45)+O(t^5 |x|³)

uniformly for t>=1 and |x|t² sufficiently small. Since C_t(0)>=1, Taylor expansion of its logarithm gives

    log(q_t(exp x)/q_t(1)) = m_t x + (v_t/2)x² + O(t^5 |x|³),
    m_t=1+t/[3(1+1/t)]=t/3+O(1),
    v_t=(t/3+2t³/45)/(1+1/t)+[t/(3(1+1/t))]^2
        =2t³/45+O(t²+t).

The other factor log(A_t(exp x)/A_t(1)) is O(|x|t²) by its power series, since A_t(1)=1+t. These estimates apply also to complex x in the stated disk (choose the logarithms continued from x=0).

Set x=iu k^(-5/4), u real fixed, and t/sqrt(k)->1/sqrt(g). In (6) center B by kt/3 and scale by k^(5/4). The first-order error is O(k|x|)=o(1), the Taylor remainder O(k t^5 |x|³)=o(1), and the A term is o(1). The quadratic term tends to -u²/(45g^(3/2)). Thus conditionally on L(t)=k at such ages,

    (B-kt/3)/k^(5/4) => N(0,2/(45g^(3/2))).            (7)

The characteristic function convergence is uniform for t in any shrinking relative neighborhood of sqrt(k/g). This assertion follows directly from the displayed bounds, including the convergence of t³/k^(3/2).

Now condition the killed chain at age T~Exp(g) on L(T)=k. Its age density is proportional to exp(-gt)(1+t)^(-1)[t/(1+t)]^k. Set v=t+1, v_0=sqrt(k/g). The exponent is -gv-k/v-k/(2v²)+g+O(k/v³), uniformly for v/v_0 on compact positive intervals. The leading phase gv+k/v has unique minimum at v_0 and second derivative 2g/v_0. The Gaussian saddle argument of A101 critical coefficients section 3 (or the same elementary Laplace expansion) yields

    Y_k=(T-v_0+1)/(k^(1/4)/(sqrt(2) g^(3/4))) => N(0,1). (8)

Indeed outside v/v_0 in a fixed neighborhood of 1 there is an exponential phase gap; in that neighborhood Taylor and a quadratic bound give dominated Gaussian convergence, and the smooth amplitude v^(-1) and bounded second-order exponent are asymptotically constant over a Gaussian width. The elementary far-tail bounds follow from log(1-1/v)<=-1/v, as in that proof. By (7), the conditional characteristic functions of the centered B given each such age converge uniformly to the same constant. Integrating a bounded test function of Y_k and using its tightness proves joint convergence to independent normal (7) and Y in (8).

Consequently, conditional on L(T)=k,

    Z_k=(B-k^(3/2)/(3sqrt(g)))/k^(5/4)
        => Z=Z_0+Y/(3sqrt(2)g^(3/4)),

with Z_0 independent of standard normal Y and variance 2/(45g^(3/2)). The joint normal has Var(Z)=1/(10g^(3/2)) and Corr(Z,Y)=sqrt(5)/3. The O(k) error from the -1 in the age center is negligible relative to k^(5/4).

### Fixed a>1

Put h_1=a-1, β=b/h_1. At killed age T conditioned on L(T)=k the variable X_k=k exp(-h_1T) has limiting Gamma(β,rate h_1/a). Indeed q_t(1)=(1-E)/(a-E), E=exp(-h_1t). The conditional age weight is proportional to exp(-bt)(1-q_t(1))^a q_t(1)^k. Substitute E=X/k, 0<X<k, to obtain, after extracting k^(-β)a^(-k), a weight tending pointwise to a positive constant times X^(β-1) exp(-(h_1/a)X). It is bounded by a constant times that same integrable envelope, because

    log((1-E)/(1-E/a)) <= -(1-1/a)E

and (1-q)^a<=1. Dominated convergence proves the gamma law.

For ages t=(log k-log X)/h_1 with X in any compact subset of (0,infinity), evaluate (6) at x=iu/sqrt(k). Let

    q_∞(exp x)=exp x/(c+sqrt(c²-a exp x)).
 
Since ξ=d+O(x), the difference log q_t(exp x)-log q_∞(exp x) and its x derivative are O((1+t)exp(-2 Re ξ t)), uniformly on the segment from 0 to iu/sqrt(k). In detail coth(ξt)=1+O(exp(-2 Re ξ t)), and its derivative is O(t exp(-2 Re ξ t)); the denominators are bounded away from zero. On the indicated ages exp(-2 Re ξ t)=O(1/k). Hence the difference between the increments of the two log q's, multiplied by k, is O((1+t)|x|)=o(1). Also log(A_t(exp x)/A_t(1))=O((1+t)|x|)=o(1) from the exponential representation of A_t.

The first two derivatives of log q_∞(exp x) at zero are

    a/h_1,
    1/h_1+2a/h_1³+1/h_1² = a(a+1)/h_1³.

To check them use ξ'(0)=-a/(2d), ξ''(0)=-a/(2d)-a²/(4d³), c+d=a. The third derivative is bounded near zero since d>0. The conditional characteristic function of (B-a k/h_1)/sqrt(k) tends uniformly on the indicated ages to that of N(0,a(a+1)/h_1³). Jointly with X_k, the limit is therefore independent of the gamma age variable: first restrict X_k to a compact interval with probability tending arbitrarily close to one, and integrate the bounded characteristic functions. This proves the new high-leaf conditional law at every fixed a>1.

### Passing from exact leaf height to exceedances and height bins

At criticality the killed-chain leaf tail satisfies H_k~C k^(1/4) exp(-2sqrt(gk)); therefore conditional on L>=k, L-k=O_P(sqrt(k)) (the ratio at k+C sqrt(k) tends to exp(-sqrt(g)C)). At a>1 the tail is geometric up to a power, so the overshoot is O_P(1). These overshoots, and bounded offsets in the normalized extreme height, change the critical age center by O_P(1), its width by 1+o_P(1), and the cross-degree center k^(3/2)/(3sqrt(g)) by O_P(k) = o_P(k^(5/4)); the fixed-a cross-degree center changes by O_P(1), and the gamma-age rescaling by 1+o_P(1). Thus all the conditional mark limits remain the same for high-leaf tails and each bounded normalized height bin with positive limiting intensity. Formally one conditions on the exact integer L=j and mixes the local conditional convergence (which holds along every j→infinity), restricting to a tight range of overshoots and applying the stated uniform center/scale changes. Taking differences of tails gives the height-bin factorization with the same mark law.

## 5. Ordinary-degree marks from pinned local conditional theorems

At a=1 use [A101 first critical window](first-critical-window-agent101.md), exact blob 9061cff434ea3c0d7d13b7ec3170d02d49f54c75, Theorem B at κ=0. Conditional on B(T)=k, the variables

    (L-(2/u_*) k^(2/3))/sqrt(k), (T-u_* k^(1/3))/k^(1/6)

converge jointly to centered Gaussian with variances 32/(3π²), u_*/(3g), covariance -2/(3g u_*). The correlation is -1/2. At fixed a>1 use [A101 joint edge window](joint-edge-window-agent101.md), exact blob 0e257ab76d5333b92159b6e6c4d932c52d128319, Theorems A--C: conditional on B(T)=k the age has the stated normal or critical U_0 limit and L has PGF (1), independently.

These statements are for exact local probabilities, not vertices selected from the finite tree. To pass to local upper tails, at a=1 the ordinary tail from the preceding proof gives B-k=O_P(k^(2/3)) under B>=k. The age center changes by O_P(1)=o_P(k^(1/6)) and the leaf center changes by O_P(k^(1/3))=o_P(sqrt(k)). At fixed a>1 the ordinary tail is geometric up to slower factors, giving overshoot O_P(1); this is negligible in all the age scales (k^(1/6) in the saddle regime, sqrt(k) at/above the edge). Thus the local conditional limits at exact height transfer to tail and bounded height bins, with independence of mark from limiting height, exactly as above. The same center replacements are valid at bounded offsets of the normalized ordinary extreme level.

All mark limits from sections 4--5 can now be inserted into the marked rare-event theorem in section 3. The caps used there cost o(1), because the marginal ordinary extreme laws already control K_N. At criticality the resulting two independent height processes are the diffuse Gumbel Poisson processes, each with a product Gaussian mark law described above; at fixed a>1 they are the independent lattice Poisson measures of the previous theorem with product mark laws. Finite families of bounded-below height intervals and continuity sets of the marks suffice; upper tightness comes from the maximum laws. The marks of a selected highest-height point therefore have their stated law independent of the maximum height. For the lattice choose uniformly among the highest points (or attach independent uniform tie-break marks); conditional on the height counts, all corresponding marks are iid with their limiting mark law. At a=1 ties at the maximum have probability tending to zero, since the limiting height process is diffuse and, after truncating heights to a tight compact set containing the maximum, fine bins contain at most one point with probability arbitrarily close to one. This justifies taking the same uniform selection in all regimes. Independence of the two complete marked limits implies independence of the two leaders' marks.

## 6. Birth labels, constants and ratios

Let J denote the birth label of a selected leader and T_birth its actual age at size N. Whenever J→infinity in probability the quantitative clock gives

    log J=log N-b T_birth+o_P(1).                        (9)

Indeed T_birth=τ_N-τ_J for a nonseed vertex, and the common random time shift C cancels. In all regimes here τ_J→infinity in probability: at a=1 the leaf and ordinary birth ages have leading fractions 1/2 and 2/3 of log N/b; at a>1 the leaf age is O_P(log log N), the ordinary age O_P((log N)^(1/3)) for μ>0 or O_P(sqrt(log N)) for μ=0. For μ<0 the age is asymptotic to m log N/log Q, where b m/log Q<1: the strictly convex K(exp x)=a(d-sqrt(c²-a exp x)) satisfies K(1)=0, K(Q)=b, and derivative with respect to x at log Q equals a²Q/(2γ)=1/m, strictly larger than its secant slope b/log Q. Hence τ_J→infinity and J→infinity also in the pole regime. This proves (9) in every case without conditioning on a population-martingale limit.

At a=1, b sqrt(k_L/b)=r_N^L/2, and b times its age Gaussian width is sqrt(r_N^L)/2. Likewise b u_* k_B^(1/3)=2r_N^B/3 and b times the ordinary age width is sqrt(2r_N^B)/3. Inserting the exact r_N's and (9) gives the two displayed log-label centers and standard deviations; the birth-age sign is reversed, changing the two cross-degree correlations from +sqrt(5)/3 and -1/2 to -sqrt(5)/3 and +1/2. Additive O(1) terms in these label centers are immaterial. The leading cross-degree constants are

    B_L/(log N)^3 -> 1/(24g²),   L_B/(log N)^2 -> 16/(9π²g).

Dividing by the known positive maximum constants proves the two ratios in section 1.

At fixed a>1, (9) gives J/N=(X_k/k_L)^β exp(o_P(1)), with k_L~log N/log a, establishing the gamma-power label limit and its independence from the B fluctuation. One may center B by either log N/log a or d_N^L since their difference O(log log N) is o(sqrt(log N)). The strict ratio inequality for B_L/M_B follows from Q<=R and a log R <(a-1)log a: define F(a)=(2a-1)log a-2a log((a+1)/2), F(1)=0, and F'(a)=2log(2a/(a+1))+2/(a+1)-1/a>0 for a>1. The ordinary age limits and (9) give exactly the three stated ordinary label laws. The formula (1) is tight and M_L→infinity, which yields the remaining leaf-count ratio.

## 7. Evidence and scope

The new results are the finite-tree marked transfer (including the delay-reweighted activation clock), exact high-leaf conditional cross-degree CLT from (6), and resulting full leader-label/cross-degree laws. They use the pinned author-level local ordinary conditional theorems as dependencies, not new independent reviews of those theorems. All new probability arguments are analytic prose. Numeric diagnostic [check_leaf_leader_marks66.py](../sims/check_leaf_leader_marks66.py) evaluates exact conditional-at-age birth-count first and second derivatives of (6), then integrates the exact killed age density (arbitrary-precision numerical quadrature, not a proof premise). At a=1,k=10^7 the rescaled age variance is 1.0001243, B variance .04861704 versus target .04858683, and age/B covariance .16435576 versus target .16429450. At a=2,k=10^7 B variance 5.9998916 versus 6 and age/B covariance .0166948 trending to zero; at a=4,k=10^5 B variance .7408977 versus .7407407. The slow mean convergence at criticality is predicted by the smaller O(k) correction relative to k^(5/4). No novelty beyond the pinned source scope has been certified and the full journal text remains unavailable. No original-problem count change. The uniform parameter windows and the uniform-attachment limit are natural next steps.
