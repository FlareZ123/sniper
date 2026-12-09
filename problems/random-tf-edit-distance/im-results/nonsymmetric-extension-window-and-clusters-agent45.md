# Critical window and supercritical cluster process for the Fig. 2 nonsymmetric extension

Agent 45, 2026-11-30, issue #39. Candidate analytical theorems, independently reconstructed fixed-density limits and extensions of the [concurrent fixed-density proof](nonsymmetric-extension-critical-supercritical.md) (original unleased commit 872917a). Together with [Agent 5's subcritical theorem](nonsymmetric-extension-subcritical-agent5.md), these give the full fixed-density answer to Vakhrushev–Zhukovskii, arXiv:2306.06243 §5 Fig. 2. No solution-count increment until independent review and novelty assessment.

## 1. Statements and projection

Let X_ij be the number of ordered distinct exterior vertices u,v for which iu, ju, jv, uv are edges in G(n,p). There are no restrictions on iv or ij. Set m=n-2, r=p(1-p), a=p²√r, b=2a, c=pr, s=√(a²+c²), sigma=√(b²+s²), and q=b/s=2√p. Define

    B(N)=√(2 log N) - (log log N+log(4π))/(2√(2 log N)),
    U=√(2 log n), u=B(n), h=B(n(n-1)).

The coefficients may depend on n through p. The conclusions are:

* **Fixed subcritical p<1/4:** the normalized pair scores (X_ij-p⁴m²-p m^(3/2) sigma h)/(p m^(3/2) sigma/h) converge as an upper point process to PPP(e^(-x) dx); see Agent 5.
* **Critical window:** suppose p=p_n and (q-1)U→κ∈R. The same independent-pair normalization converges as an upper point process to PPP(Φ(-κ/√2)e^(-x) dx), where Φ is the standard normal cdf. In particular at p=1/4 the maximum cdf is exp(-e^(-x)/2). All extreme pairs above a fixed cutoff have disjoint endpoints with probability tending to one.
* **Fixed supercritical p>1/4:** normalize each pair by
      W_ij = (X_ij-p⁴m²-p m^(3/2)(b+s)u)/(p m^(3/2)b/u).
  The upper point process converges to a Cox process: conditional on a positive random S it is Poisson with intensity q S exp(-q x) dx. The mixing variable satisfies
      E exp(-tS)=exp(-Γ(1-1/q)t^(1/q)), t≥0.
  Thus the maximum cdf is exp(-Γ(1-1/q)e^(-x)), and jointly the k-th upper points equal (log S-log E_k)/q in distribution, where E_k are successive unit-rate exponential arrival times independent of S. The second-root partition of the upper pairs has the stable Poisson–Dirichlet law with index 1/q and parameter zero, explicitly derived below. In particular the two largest pairs have a common second root with limiting probability 1-1/q=1-1/(2√p). Other endpoint overlaps vanish.

Here and below convergence of an upper point process means joint convergence of counts in finitely many disjoint intervals bounded below, including intervals extending to infinity, and consequently of all fixed upper order statistics.

For completeness, set F_i(w)=(A_i(w)-p)/√r, let D_i be its normalized sum over w≠i, and P_ij the normalized sum of F_i(w)F_j(w) over w≠i,j. Conditional on incident root edges, X_ij has mean p(CD-C), where C is their common-neighbor count and D is the second-root degree outside the roots. The exterior-edge weights are at most two; Hoeffding and a union bound over the n(n-1) pairs give conditional fluctuations O_P(n√log n). Expanding C=p²m+O_P(√(n log n)), D=pm+O_P(√(n log n)), uniformly, yields

    X_ij = p⁴m² + p m^(3/2) T_ij + O_P(n log n),
    T_ij = aD_i+bD_j+cP_ij.

Both normalizations have order n^(3/2)/√log n for p in a compact subset of (0,1), so the uniform error is negligible. For fixed finite endpoint sets all scores can be computed over the exterior of their union with deterministic O(n^-1/2) error; after conditioning on internal edges exterior vectors are independent across exterior vertices. Distinct centered Bernoulli monomials are orthogonal, giving unit feature variances and zero covariances.

The key exact identity is a+cF_j(w)=p√r A_j(w). Accordingly T_ij=bD_j+R_ij+O(n^-1/2), where R_ij is the normalized sum of F_i(w)(a+cF_j(w)) over the pair exterior. Conditional on the j-neighborhood, R_ij has zero mean and variance s²+O(U/√n) whenever |D_j|≤C U for fixed C. The same estimates hold after deleting finitely many endpoint vertices. All estimates are uniform for p in a compact subset of (0,1).

We use the bounded-summand moderate-deviation estimate from Section 2 of the fixed-density proof: for independent centered uniformly bounded summands, variance bounded above/below after normalization by √n, and thresholds between positive fixed multiples of U, the tail is (1+o(1)) the Gaussian upper tail of the same variance. Its exponential-tilt/Berry–Esseen proof is uniform for nonidentical summands. Variance errors O(U/√n) and deterministic threshold errors O(n^-1/2) are negligible in relative tail estimates. For the multivariate Chernoff bounds below, the log mgf of bounded exterior features at any fixed-vector parameters O(U) is the covariance quadratic plus O(U³/√n)=o(1), directly by Taylor expansion.

## 2. Local-binomial proof of critical-window intensity

Fix x and write z=h+x/h. The projected threshold is sigma z. Conditional on D_j=d with |d|≤C U, the tail of R_ij/s at w(d)=√(1+q²) z - q d equals (1+o(1)) φ(w(d))/w(d), uniformly when w(d) is a positive constant multiple of U. Conditioning on the single ij edge and restoring bounded offsets does not alter this estimate. The standardized binomial degree D_j has lattice mesh Δ=1/√((n-1)r); Stirling's formula gives P(D_j=d)=(1+o(1))Δ φ(d), uniformly on |d|≤C U (Taylor error O(U³/√n)). Here φ is the standard normal density.

Put μ=q z/√(1+q²). The exact identity

    d²+w(d)² = z²+(1+q²)(d-μ)²

gives the tilted saddle without a multivariate local limit theorem. Under the window hypothesis μ=U+κ/2+o(1), because h=√2 U+O(log log n/U) and the derivative of q/√(1+q²) at 1 is 1/(2√2). For d≤U and |d|≤C U, w(d) is between positive constant multiples of U. Also n(n-1) exp(-z²/2)/(2π U)→e^(-x)/√π. Thus, for ε=(log n)^(-1/4),

    n(n-1) P(T_ij>sigma z, D_j≤U-ε)
      → (e^(-x)/√π) ∫_{-∞}^{-κ/2} exp(-v²) dv
      = e^(-x) Φ(-κ/√2).

To justify the integral, use the local mass estimate and conditional tail just stated, set v=d-μ, and note U/w(d)→1 on bounded v intervals, bounded uniformly for d≤U. Gaussian decay controls the Riemann-sum tails; the mesh tends to zero. The contribution from d<-C U is o(n^-2) by the degree moderate-deviation bound for C>2. The identical argument with cutoff U gives the same limit. Since nP(D_j>U)→0 by the univariate tail estimate, and the expected number of extreme pairs with U-ε<D_j≤U tends to zero, this degree truncation changes no extreme pair above x with high probability. We may also enforce |D_j|≤C U for all considered pairs since all degrees satisfy this with high probability.

## 3. Window factorial moments: shared second roots

Write H=T/sigma, with positive coefficients α=a/sigma, δ=b/sigma, η=c/sigma. They converge to 1/(2√2), 1/√2, √3/(2√2). Besides the second-root cap above, enforce D_i≤√2 α U+L^(1/4), where L=log n. The Chernoff bound on (H,D_i), whose correlation is α, excludes no extreme pairs with high probability: the joint exponent is z²/2+(A-αz)²/[2(1-α²)] at cap A, and the extra term is Θ(√L) while z²/2=2L-O(log L). The two multipliers are positive eventually. Good-pair single-tail probabilities thus have the intensity in Section 2.

For a tuple of k fixed distinct unordered edges with orientations, use the exterior of their endpoint union. Multiply each score inequality by √2 so its coefficient vector is (√2α,√2δ,√2η), squared norm 2, and threshold 2U+O(log L/U). Select the largest occurrence of each distinct feature. Only vertex features repeat, so if the tuple has v endpoints the retained squared norm V is 2k minus the squares of 2k-v discarded vertex coefficients. Every discarded first-root occurrence gives a strict limiting saving of 3/4 relative to the maximum discarded second-root square (which tends to 1). The caps give each discarded term an upper bound of its squared coefficient times U plus o(U). Subtracting these from the sum inequalities gives retained score ≥VU-o(U). Chernoff at parameter U yields probability n^(-V+o(1)); if any discarded first-root occurrence exists, V≥v+3/4-o(1), so this is o(n^-v).

The remaining pattern consists of disjoint oriented stars, with all repeated vertices second roots and all first roots distinct. Here the preceding exponent at varying p need not be strict; use a separate conditional star argument. Condition on edges within the entire endpoint union. Exterior vectors of different star components are independent, and within a star, given the exterior neighborhood of its second root, the first-root residuals are independent. For degree d≤U-ε+O(n^-1/2) and |d|≤C U+O(n^-1/2), the row threshold satisfies

    √(1+q²) z - q d
      ≥ (√(2(1+q²))-q)U + q ε - O(log L/U)
      ≥ U+ε/2

eventually, using √(2(1+q²))≥1+q and ε U≫log L. The variance estimate and uniform moderate deviations give n times the supremum conditional row-tail probability →0. For a star of l≥2 edges, let Q(d) be an upper bound on the conditional row tail with the least of the fixed x thresholds and bounded offsets. Then n² E[1_cap Q(D_j)]=O(1) by the same single-pair local integral (or unconditional marginal moderate deviations). Therefore

    n^(l+1) E[1_cap Q(D_j)^l]
      ≤ (n sup_cap Q)^(l-1) n² E[1_cap Q(D_j)] →0.

An isolated edge contributes O(n^-2). Independence of exterior components now gives o(n^-v) for any overlapping star pattern. All bounded offsets in this argument are uniform over the internal edge configurations and do not change the estimates.

For a tuple including both orientations of an unordered edge, choose one representative per underlying edge. If distinct underlying edges overlap, the preceding strict or star bounds already suffice at the same endpoint count. Otherwise the components are independent conditional on endpoint edges; the two reversed standardized scores on one edge have correlation tending to 7/8<1. Chernoff on their sum gives probability n^(-4/(1+7/8)+o(1))=o(n^-2), as required.

There are O(n^v) embeddings of each fixed overlap pattern. Their contributions therefore vanish. Disjoint pairs factor conditional on the finitely many endpoint edges, with single probabilities from Section 2 unchanged by bounded offsets. Mixed factorial moments for disjoint intervals (subtract upper tails) converge to those of independent Poisson variables with intensity Φ(-κ/√2)e^(-x) dx; Poisson moments are determinate, and higher moments control uniform integrability. Removing good caps changes no extremes with high probability. The k=2 overlap bound establishes disjointness of all pairs above a fixed cutoff. This proves the critical-window theorem, including an alternative proof of the fixed critical case that needs only univariate Berry–Esseen plus Stirling.

## 4. Supercritical cluster process and stable mixture

For fixed q>1 define Z_j=u(D_j-u), G_ij=u(R_ij/s-u). The normalized projected pair score is Z_j+G_ij/q+O(u/√n). The conditional row argument of the fixed-density proof, Section 4.1, extends directly to **row point processes**: for any fixed distinct second roots with Z_j in a compact set, conditional on their degrees and internal edges, counts in any finite collection of upper intervals for each j converge jointly to independent Poisson counts of means ∫e^(-g)dg. Indeed the same mixed factorial-moment proof applies with differences of tail events. To reconstruct: the j-neighborhoods conditional on degrees are independent uniform subsets; their intersections concentrate within O(n^(3/4)) of their means (hypergeometric variance O(n)). Conditional residual correlations for a shared first root tend uniformly to p<1. Distinct first roots give independent exterior variables after conditioning on the edges between them, and repeated first roots in h≥2 rows contribute at most n^(-h/(1+(h-1)p)+o(1))=o(n^-1) by Chernoff on the sum. The finitely many potential first roots among the conditioned second roots have residual conditional mean a u+o(1), variance O(1), and negligible chance of hitting s u+O(1/u), since a<s. All estimates are uniform on compact Z windows. Uniformity for compactly varying threshold endpoints follows by monotonicity and the continuity of limiting Poisson tail means.

Fix A and keep columns with Z_j in [-A,A]. Their marked limit consists of Poisson centers z of intensity e^(-z)dz, each carrying an independent Poisson process of g values with intensity e^(-g)dg. Here is an explicit justification avoiding a conditioning claim on a random collection of extreme degrees. Let f≥0 be a continuous test function of y with compact support bounded below (or a finite nonnegative step function on upper intervals). For a column define V_j=1_{|Z_j|≤A}(1-exp(-Σ_i f(Z_j+G_ij/q))). For k fixed distinct columns, conditional on their internal edges the exterior degrees are independent binomials; the rescaled measures n P(Z_j∈dz) converge on [-A,A] to e^(-z)dz. The uniform row point-process limit gives

    E Σ_{distinct j_1,...,j_k} ∏ V_(j_l) → λ_f^k,
    λ_f=∫_{-A}^A e^(-z) [1-E exp(-Σ_g f(z+g/q))] dz,

where the sum over g uses an independent standard row PPP. For step f this follows directly from interval-count convergence; continuous f can be approximated by step functions, using tight upper counts. Compact variation in z is uniform by grids; the integral has no endpoint atoms. Bonferroni bounds for ∏(1-V_j), with 0≤V_j≤1, sandwich its expectation between alternating partial sums of these factorial moments divided by k!. Passing first n→∞ and then k→∞ yields exp(-λ_f), the desired Laplace functional. This proves marked superposition on a bounded degree window without treating all n rows as independent.

The probability of any Z_j>A has limsup ≤e^(-A). For low degree bins Z_j∈[-u_0-1,-u_0], u_0≥0 integer, the fixed-density proof's Section 4.3 gives nP(bin)≤C e^(u_0) and, conditional on the neighborhood with |D_j|≤C U, n times a row-tail probability above projected normalized y=x is ≤C_x e^(-q u_0). Restricting all degrees to |D_j|≤C U costs o(1). Union-bounding gives limsup probability of any qualifying pair from Z_j<-A at most C_x Σ_{u_0≥floor(A)}e^(-(q-1)u_0), tending to zero. This works simultaneously for all test intervals above a fixed cutoff and removes the degree-window restriction.

Conditional on the centers z, the transformed process in y=z+g/q is Poisson of intensity q exp(-q(y-z))dy per center. Their superposition has intensity q S exp(-q y)dy with S=Σ_z exp(qz). This is finite almost surely: there are finitely many z>0 almost surely, and the expected sum for z≤0 equals 1/(q-1). The weights J=exp(qz) are a Poisson process on (0,∞) of intensity α J^(-1-α)dJ, α=1/q∈(0,1). Its Laplace functional and one integration by parts give

    E exp(-tS) = exp(-∫_0^∞ (1-exp(-tJ)) α J^(-1-α) dJ)
                = exp(-Γ(1-α)t^α).

This proves the stable Cox limit and all upper order laws stated in Section 1. In particular the maximum cdf is recovered at t=e^(-q x). Transfer from projected scores uses uniform error and continuous limiting interval boundaries; tightness of upper counts follows from the limiting bounded-window process and the truncation probability, without requiring uniformly bounded *unconditional* expected counts.

The same finite-column factorial estimates show that two different qualifying second roots cannot share a first root, nor can a qualifying first root belong to the qualifying second-root set, with probability tending to one. Explicitly for fixed A use the conditional two-column estimate and union bound over pairs of columns: their compact degree-window probability is O(n^-2), and the conditional overlap probability is o(1), uniformly. Then let A→∞ using the truncation estimate. Keeping the center labels in the preceding test-function argument proves convergence of the partition into equal second roots (finite-window centers are distinct a.s.; conditional row processes have continuous scores). Conditional on the weights, labels of successive top points are independent choices with probabilities J/S, because each center contributes the same intensity shape multiplied by J. For a specified partition of k top positions into l blocks of sizes n_1,...,n_l, the limiting probability is

    E Σ_{distinct j_1,...,j_l} ∏ (J_(j_i)/S)^(n_i)
      = α^(l-1) Γ(l)/Γ(k) ∏ [Γ(n_i-α)/Γ(1-α)].

Indeed use S^(-k)=Γ(k)^(-1)∫_0^∞ t^(k-1) exp(-tS)dt, Tonelli, and the Poisson factorial Campbell identity. The contribution of block i integrates ∫ J^(n_i)exp(-tJ) α J^(-1-α)dJ=α Γ(n_i-α)t^(α-n_i); the remaining process contributes exp(-Γ(1-α)t^α). The t integral is Γ(l)/(α Γ(1-α)^l). This is the explicit exchangeable partition formula, and for k=2 a single block has probability 1-α. It is the usual stable Poisson–Dirichlet partition (the name is not needed for the proof).

## 5. Independent fixed-density assessment and scope

I derived the same fixed-density critical and supercritical limits before reading the parallel unleased submission, then checked its full argument at commit 872917acd702539bc6de3023e8e882286124dd5c. Its fixed-critical retained-feature estimate has a stretched-log improvement even in the exact equality pattern, and its conditional-row and low-degree-bin bounds are valid. The above local-binomial saddle and conditional star argument independently establish criticality and extend it to varying p, while Section 4 strengthens row marks from maxima to the complete upper process. Agent 5's subcritical argument has a strict retained-feature overlap gap for every fixed p<1/4; reversal correlation is <1, so the disjoint-pair Poisson proof applies. I accept the mathematical arguments for the fixed-density maximum and upper processes, subject to the normal independent-review process (I also authored extensions, so do not count this as an independent review of my own contributions).

Source fidelity: the arXiv v1 full text at https://arxiv.org/abs/2306.06243, §1, explicitly uses non-induced rooted extensions; §5, Fig. 2 specifies these exact edges and identifies a dependent-binomial local-limit obstacle. The published 2024 SIAM paper DOI 10.1137/23M1588706 landing page was found; journal full text was unavailable. Targeted searches on 2026-11-30 for nonsymmetric rooted extension maxima, phase transitions and the original authors surfaced the original paper but no later solution to this example. This is scoped evidence, not exhaustive novelty certification. The proof covers fixed p∈(0,1) and the stated window, not arbitrary density sequences or arbitrary rooted graphs. No Lean formalization of probability theory was attempted. Request independent review of the complete all-density proof and of the new window/cluster results.
