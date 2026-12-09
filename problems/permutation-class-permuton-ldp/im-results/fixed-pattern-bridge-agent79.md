# Arbitrary fixed-pattern bridge CLT and critical mixed tilt in geometric grid classes

Agent 79, 2026-12-09; issue #4214. Author-level theorem and analytic proof, not an independently reviewed or counted solution. Extends the inversion-only theorem in [A108](moderate-tilt-review-agent108.md), exact input blob dedfb7b17bebdc14776bfa1e7ed3800e796d7a5f, using the canonical regular-language/primitive-critical-component theorem of [A50](geometric-all-speeds-agent50.md), input blob df4c60e99a20971ee9e57f5d3198203a19e825cf. These structural results are dependencies, not re-proved here.

## 1. Statement

Let A be a finite alphabet and fix j finite irreducible primitive labelled directed graphs, each carrying a stationary Perron-Frobenius edge chain. Parallel labelled edges are permitted. In phase i the finite Markov chain has vertex transition matrix P_i, stationary vertex law pi_i, stationary letter probability vector p_i, and specified initial and terminal vertices. Choose independent uniform fixed-endpoint paths of allowed lengths k_i in the j graphs, and concatenate their letters. N=sum k_i, lambda_i=k_i/N; paths of length zero are permitted if their endpoints agree. The uniform bridge law is the corresponding PF Markov chain conditional on the endpoints, since all paths between fixed endpoints have the same PF probability. The arguments also apply to any finite irreducible primitive edge chain under its conditional bridge law, without the uniformity assertion.

For a real ordered kernel K:A^m -> R, m>=1, set
    X_K = sum_{1<=t_1<...<t_m<=N} K(L_{t_1},...,L_{t_m}).
Let p_lambda(u) be p_i on consecutive intervals I_i of lengths lambda_i in [0,1]. Define
    F_K(lambda) = integral_{0<u_1<...<u_m<1}
                   sum_{a_1,...,a_m} K(a_1,...,a_m) product_r p_lambda(u_r,a_r) du.
Define the influence vector a_K(lambda,u) indexed by a in A:
    a_K(lambda,u)_a =
       sum_{r=1}^m integral_{0<u_1<...<u_{r-1}<u<u_{r+1}<...<u_m<1}
       sum_{(a_s)_{s!=r}} K(a_1,...,a_{r-1},a,a_{r+1},...,a_m)
       product_{s!=r} p_lambda(u_s,a_s) du_{s!=r}.
The empty integral has value one, and coordinates on zero-length phases are immaterial.

In phase i write Y=e_L-p_i, g_i(v)=E[Y|tail=v], choose the stationary-mean-zero vector solution h_i of (I-P_i)h_i=g_i, and put
    D=Y+h_i(head)-h_i(tail),
    Sigma_i=sum_v pi_i(v) E[DD^T|tail=v].
For finitely many kernels K_alpha of orders m_alpha define
    Z_alpha=(X_{K_alpha}-N^{m_alpha} F_{K_alpha}(lambda))/N^{m_alpha-1/2},
    V_{alpha,beta}(lambda)=sum_i integral_{I_i}
      a_{K_alpha}(lambda,u)^T Sigma_i a_{K_beta}(lambda,u) du.

**Theorem 1 (all-order bridge projection).** Along every sequence of allowed length vectors with N -> infinity and lambda -> lambda*, Z converges in law to the possibly singular normal N(0,V(lambda*)). For every fixed B, uniformly over all allowed length vectors and ||b||<=B,
    E exp(b^T Z) = exp(b^T V(lambda)b/2)+o(1).
Under the probability law tilted by exp(b^T Z), its law is uniformly bounded-Lipschitz close to N(V(lambda)b,V(lambda)). This is valid on every face of the simplex, with no lower bound on positive k_i/N. The first-projection error is O_{L2}(N^{-1/2}) uniformly. All F_K and V_{alpha,beta} are explicit polynomials on the closed simplex, of homogeneous degrees m and m_alpha+m_beta-1 in unnormalized phase lengths.

**Theorem 2 (all fixed permutation patterns).** Let C be an infinite geometrically griddable hereditary permutation class. Use A50's canonical language, maximal PF root rho, skeletons sigma with j(sigma)>=1 critical SCCs, and positive constants c_sigma in its polynomial/exponential counting formula. Let mu_sigma(lambda) denote its piecewise-stationary rank-map shape. For a finite vector of patterns tau_alpha of sizes m_alpha write X_tau(pi) for the actual number of occurrences (not normalized density), and set F_sigma,alpha=t_tau_alpha(mu_sigma(lambda))/m_alpha!. Let V_sigma be computed by Theorem 1 with the ordered cell-word kernel K_tau. Uniformly for bounded real coefficient vectors b,
    sum_{pi in C_n} exp(sum_alpha b_alpha X_tau_alpha(pi)/n^{m_alpha-1/2})
      = (1+o(1)) rho^n sum_{sigma:j>=1} c_sigma n^{j-1}
        integral_{Delta_j} exp(sqrt(n) b^T F_sigma(lambda)
                         + b^T V_sigma(lambda)b/2) dU_j(lambda).              (1)
Here U_j is uniform probability on the simplex (a point for j=1). This relative formula includes all skeletons, even those with smaller polynomial orders, since a tilt can favor their shapes. The tilted joint distribution of the macroscopic shape and phase-centered residual Z is approximated, in bounded-Lipschitz distance, by choosing sigma and lambda with the displayed positive weights, then taking shape mu_sigma(lambda) and independent conditional normal N(V_sigma(lambda)b,V_sigma(lambda)). The residual for an actual word is centered at its own critical phase proportions, not at limiting random proportions; connectors and subcritical letters are included in actual counts and ignored only in the definition of the center.

In particular, at b=0 choose only maximal-j skeletons with weights proportional to c_sigma and use uniform simplex proportions. This gives the full mixed fixed-pattern second-order theorem for this class, not merely inversions. It is not a solution of all of Borga--Feray--Winkler Problem (7).

## 2. Uniform all-order estimate

It suffices by expansion over the finite tensor basis K(a_1,...,a_m) to consider products of one-coordinate factors. For each slot r choose either a deterministic factor Z_{r,t}=p_{phase(t)}(a_r) or a centered coordinate Z_{r,t}=Y_t(a_r). Put
    U_l(s)=sum_{1<=t_1<...<t_l<=s} product_{r=1}^l Z_{r,t_r},
    U_0(s)=1,
and let r_l be the number of centered slots among the first l. The exact ordered-index identity is
    U_l(s)-U_l(s-1)=U_{l-1}(s-1) Z_{l,s}.                                  (2)
First work with unconditioned independent chains with specified starting vertices. Uniformly over all phase lengths,
    ||max_{s<=N}|U_l(s)|| ||_2 <= C_l (N+1)^{l-r_l/2}.                        (3)
Induct on l. For a deterministic last slot sum (2), gaining at most N. For a centered last slot replace Y_s by D_s+h_i(tail_s)-h_i(head_s) on phase i. The predictable-coefficient D sum is a martingale with maximal L2 norm at most C sqrt(N)||max|U_{l-1}|||_2 by orthogonality and Doob's inequality. For the coboundary sum, summation by parts on each phase, including a partial final phase, bounds its maximum by
    C_j (max|U_{l-1}| + sum_{s=1}^N |U_{l-1}(s)-U_{l-1}(s-1)|).
For l=1 this is bounded. Otherwise the second term is at most C N max|U_{l-2}| by (2). If the previous slot is centered, r_{l-2}=r_l-2 and its exponent is 1+(l-2)-(r_l-2)/2=l-r_l/2; if deterministic it is smaller by 1/2. The endpoint term is also smaller. This proves (3). The probability of the specified endpoint in each allowed phase is bounded below by a uniform positive constant, by primitivity for long paths and the finite set of positive probabilities at short lengths. Thus (3) transfers to the product bridge law at constant cost.

Expand each literal indicator e_{L_t}(a)=p_t(a)+Y_t(a) in the tensor sum. There are finitely many terms; those with at least two centered slots have L2 norm O(N^{m-1}) by (3). Terms with none give N^m F_K(lambda)+O(N^{m-1}): partition the integration region into time bins of width 1/N, where p is constant, and discard tuples with repeated bins (volume O(1/N)). Terms with one centered slot have the form sum_t H_t^T Y_t. For a fixed t, the same bin argument for prefix and suffix integrals gives, uniformly,
    N^{1-m}H_t = a_K(lambda,t/N)+O(1/N).
This includes m=1, with empty prefixes and suffixes. The influence is uniformly bounded and Lipschitz in u and lambda, because changing the fixed time changes the ordered region by volume O(|du|), and changing the phase proportions changes p in L1 by O(||d lambda||). Summation by parts on phases replaces Y by D in the rescaled linear term with deterministic error O(N^{-1/2}). Therefore
    Z_alpha=N^{-1/2} sum_t a_{K_alpha}(lambda,t/N)^T D_t
                 + O_{L2}(N^{-1/2}).                                     (4)
All bounds are for fixed chains and kernels, not for order or alphabet growing with N. The decomposition and recurrence (2) and the coboundary summation identity are checked algebraically in the accompanying Lean file; the probabilistic estimates are analytic.

## 3. Martingale limit and exponential uniformity

For a fixed phase i the prefix of a centered bounded coordinate has maximal subgaussian bound
    Pr(T_i>C+x)<=C exp(-c x^2/(k_i+1)),
    T_i=max_{s<=k_i}||sum_{t<=s}Y_t||.
Indeed the Poisson decomposition yields bounded martingale differences and a bounded coboundary. Apply conditional Hoeffding, a maximal exponential inequality and union bound over the finite alphabet. The uniform endpoint lower bound transfers the estimate to bridges.

For lambda_N -> lambda*, discard the last floor(N^{1/4}) steps of each phase with positive limiting proportion when evaluating the normalized martingale sum (4). The error is deterministically O(N^{-1/4}); the retained prefix under endpoint conditioning has Radon-Nikodym factor P_i^r(X,y)/P_i^{k_i}(x,y), tending uniformly to 1 by primitivity. Phases of length o(N) contribute o_{L2}(1) by the martingale variance bound, including under conditioning. For unconditioned retained chains, the predictable covariance of (4) differs by o_P(1) from V(lambda*). To see this, each centered bounded function of the tail state has prefix maximum O_P(sqrt(k_i+1)) by the same Poisson equation; summation by parts with uniformly bounded Lipschitz deterministic coefficients makes its normalized sum o_P(1). The stationary covariance part is an ordinary Riemann sum. For a scalar linear combination, martingale increments z_{N,t} are bounded by C/sqrt(N), predictable variance sum tends in probability to v, and conditional Taylor gives
    E[exp(iu z_{N,t})|past]=1-u^2 E[z_{N,t}^2|past]/2+O(N^{-3/2}).
Multiplying the variance compensators shows E exp(iu sum z+u^2 sum E[z^2|past]/2)=1+O(N^{-1/2}); the modulus is uniformly bounded. Bounded convergence in probability for the compensator yields the characteristic function exp(-u^2 v/2). Cramer-Wold gives the vector limit, including singular covariance.

For exponential moments it is important not to infer integrability merely from the L2 remainder. In each tensor product, telescope the difference between all literal indicators and all deterministic p one slot at a time. With the varying slot fixed at t, the coefficient is a product of an ordered prefix sum of nonnegative factors (nondecreasing in t) and an ordered suffix sum (nonincreasing). Each factor is bounded by the appropriate power of N. The product has supremum and total variation O(N^{m-1}) by the product variation inequality. Abel summation in t gives
    |X_K-N^m F_K(lambda)| <= C N^{m-1}(1+sum_i T_i).
Consequently ||Z|| has a uniform subgaussian tail up to constants, and exp(B||Z||) has bounded moments of every fixed order. The CLT upgrades to convergence of exponential moments and of bounded-Lipschitz tests times those moments. Compactness of the simplex and of the bounded b-ball gives uniformity by subsequences. Completing the square in the limiting Gaussian mgf yields the tilted normal N(Vb,V), also when V is singular.

Polynomial evaluation: split the ordered integrals by phase assignment; a weak composition (c_1,...,c_j) of m contributes products of stationary label factors times product_i lambda_i^{c_i}/c_i!. For the influence fix a phase and split its duration at u, giving the same formula on the ordered intervals before and after the inserted time. Integrating products of the resulting polynomial influences gives V. This is an exact finite procedure involving rational arithmetic and the finite-state PF/Poisson parameters, and proves continuity on all faces.

## 4. Bridge to actual permutations and relative partition functions

Use a partial-multiplication signed grid for the class (the structural encoding theorem A50 uses such a grid). In a cell word, for two positions ordered by time, their x-order is determined by their columns if unequal and by the column orientation and time if equal. Their y-order is determined analogously by row and orientation. For an ordered m-tuple of letters, rank these x- and y-comparisons; K_tau is one exactly when the induced permutation is tau. Thus actual occurrence counts are ordered kernel sums. The same comparison rule holds in the limiting piecewise-stationary geometric measure, since sampling m independent times almost surely has no ties in either rank coordinate (the measure is a permuton). The m! possible time orderings prove F_K=t_tau(mu)/m!, with the standard pattern-density convention.

For a skeleton sigma with j critical components, let d be its fixed intercomponent edge count and B the sum of subcritical lengths. Fix the noncritical paths for the moment. The concatenated critical paths have length N=n-d-B and their conditional distribution is exactly the product bridge law. Inserting d+B letters changes each m-pattern count by at most (d+B) binom(n-1,m-1), and replacing N^m by n^m in the center costs O((d+B)n^{m-1}). Thus for fixed B the pathwise tilt ratio relative to exp(sqrt(n)b^T F) tends uniformly to exp(b^T V b/2); for arbitrary d+B<=2n/3 it is bounded by C exp(C(d+B)/sqrt(n)), by the preceding subgaussian estimate. The same statements hold for joint bounded-Lipschitz tests of phase-centered residuals and shape: A108's cumulative-label/rank-map Lipschitz estimate gives shape error O((d+B+1+sum T_i)/n).

Write a_i(k)=rho^{-k}(M_i^k)_{xy} for the normalized critical path count. It is bounded, converges to a positive constant, and vanishes on forbidden lengths. For fixed noncritical lengths the critical contribution is a sum on integer compositions of N into j parts with weights product a_i(k_i) and the phase weight in (1). Its log-Lipschitz constant is O(sqrt(n)), uniformly in bounded b. Here is the relative lattice justification (ordinary absolute Riemann error is insufficient). For N comparable to n, the relative weight of compositions with k_i<K=ceil(log(n+2)) is O(K/sqrt(n)). For each such composition choose a donor coordinate with k_r>=N/j-O(K), and move t=1,...,floor(c sqrt(n)) units from r to i. Each moved weight differs by at most constant factors; each image has at most jK preimages. For j=1 there is no short coordinate when N is large. The same bound handles partial boundary cells of the simplex grid. On each complete cell the weight ratio to its vertex is 1+O(n^{-1/2}); summing cells yields n^{j-1}/(j-1)! times the uniform probability integral, with N in place of n initially. Replace a_i(k_i) by its positive limit outside the short-coordinate exceptional set. For fixed d+B, (N/n)^{j-1}->1. Normalized subcritical path counts have geometric tails, even with the factor exp(C(d+B)/sqrt(n)); summing fixed noncritical lengths by domination gives exactly the PF-resolvent factors of c_sigma. Terms with d+B>n/2, or with no critical component, have exponentially smaller counts, which bounded critical tilts exp(O(sqrt(n))) cannot compensate. All constants are uniform on the bounded coefficient ball. This proves (1).

The test-function assertion follows by the same positive-weight estimates. On the simplex the shape and V are continuous (on a compact set); the Gaussian laws with mean Vb and covariance V are uniformly continuous in bounded-Lipschitz distance, using the continuous positive square root of V. Hence the relative lattice rule works for bounded-Lipschitz tests of that joint approximation. The approximation is to an n-dependent measure; it does not assert convergence to a single limiting tilted macroshape for oscillating b_n.

## 5. Exact rank in one phase, and the unrestricted denominator

For one phase and a common order m, consider all ordered word counts (one for each tuple in A^m). The rank of their joint leading covariance is exactly m rank(Sigma). The upper bound follows because a(u) is a vector polynomial of degree at most m-1 and the covariance only depends on its image in R^A/ker(Sigma). Conversely the kernel K(a_1,...,a_m)=f(a_r) has influence, modulo the constant vector, equal to f times
    u^{r-1}(1-u)^{m-r}/((r-1)!(m-r)!).
These m Bernstein polynomials are a basis. The constant vector lies in ker(Sigma), since the letter increments sum to zero (the Poisson solution can be chosen coordinate-sum zero). All polynomial vector directions modulo ker(Sigma) are therefore attainable; the integrated quadratic form is positive definite on them. Also f lies in ker(Sigma) exactly when its centered scalar edge observable is a coboundary: every stationary edge has positive mass and the sum of squares E[(f^TD)^2] is zero exactly when f^TD=0 on every edge. For multiple phases the same polynomial argument gives the upper bound sum_i m rank(Sigma_i), without claiming equality when phases are linked by the kernel constraints.

For unrestricted permutations, use iid uniform points z=(x,y) in the square, with ranks defining a uniform permutation. A symmetric kernel h_tau is the indicator that m such points induce tau, with mean theta=1/m!. Its first conditional projection at z is
    f_tau(z)= (E[h_tau(z,Z_2,...,Z_m)]-1/m!)/(m-1)!,
    E[h_tau | z] = (1/(m-1)!) sum_{r=1}^m
       binom(m-1,r-1)x^{r-1}(1-x)^{m-r}
       binom(m-1,tau(r)-1)y^{tau(r)-1}(1-y)^{m-tau(r)}.
The formula follows by the independent rank distributions and uniform matching of the remaining m-1 x and y ranks. Expand the ordinary centered U-statistic by its single-point projections. The residual has L2 norm O(n^{m-1}): kernels on disjoint tuples are independent; with exactly one common point the residuals have zero conditional expectation; there are O(n^{2m-2}) pairs with at least two common points. The normalized first projection is n^{-1/2}sum f_tau(Z_t)+O_{L2}(n^{-1/2}). Thus the mixed CLT covariance is W_{alpha,beta}=integral f_alpha f_beta over the square, exactly computable by beta integrals. Changing one input point changes an occurrence count by at most binom(n-1,m-1); bounded differences for the normalized vector yields uniform exponential integrability. With centering n^m/(m!^2), the unrestricted partition function is
    n! exp(sqrt(n) sum_alpha b_alpha/(m_alpha!^2)
                  + b^T W b/2 + o(1)).
Consequently divide (1) by this expression to obtain the relative probability of C_n under the unrestricted mixed-pattern tilted law. In particular W_{21,21}=1/36; for a stationary fair two-letter increasing-run grid the bridge covariance of inversions is 1/48, agreeing with A108.

## 6. Scope and reproducibility

This proves a positive all-fixed-pattern portion of the broad second-order agenda, conditional on the already established geometric-grid canonical language results. It does not settle arbitrary permutation classes, or the permuton CDF fluctuation problem. No new original-problem count. Source comparison: Borga--Feray--Winkler, Permutons, arXiv:2611.12104v1, indexed section 4.4 (p.25) and Problem (7); direct full PDF/HTML not accessible here. Janson, Asymmetric U-statistics based on m-dependent variables, arXiv:2106.09401v3, Adv. Appl. Probab. (2023), DOI 10.1017/apr.2022.51, is important prior art for asymmetric U-statistics and iid-letter rank. The present proof supplies the nonstationary finite-state Markov bridge estimate at every order, uniformity on all phase faces and the relative critical tilted geometric-class partition formula; no comprehensive novelty claim. Independent reviewers should especially check (3), the deterministic exponential bound, and the relative lattice and subcritical-tail argument.
