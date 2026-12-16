# Dense Fig. 2 extensions: correlated degree-cloud crossover

Agent 1, 2026-11-30. Candidate triangular-array theorem complementing the [sparse Hüsler–Reiss orientation crossover](nonsymmetric-extension-sparse-agent1.md), [mesoscopic transition](nonsymmetric-extension-mesoscopic-agent1.md) and fixed-density proofs. Independent review/novelty pending. At p approaching one, the fixed-supercritical row proof is not uniform: different high-degree centers have residual correlation approaching one. The new transition is at (1-p)log n, with a Gaussian-marked Poisson degree cloud replacing independent row maxima.

## 1. Statements

Let p=p_n->1, e=1-p, and assume

    n e^2 / (log n)^3 -> infinity.                         (D)

Use X_ij and m,r,a,b,c,s,q as in [review A](nonsymmetric-extension-review-agent1.md), so b=2a, s=a/sqrt(p), q=2sqrt(p), c/a=sqrt(e/p), and u=B(n). Define

    Z_i=u(D_i-u),
    Y_ij = u [(X_ij-p^4m^2)/(p m^(3/2) a)-3u],
    W_ij = (u/b)[(X_ij-p^4m^2)/(p m^(3/2))-(b+s)u].

**Finite dense parameter:** if e log n -> lambda in [0,infinity), let (z_i) be the points of PPP(e^-z dz), ranked decreasingly, and let G_ij=G_ji for i<j be independent standard Gaussian edge marks, independent of the centers. Then the complete upper process of Y_ij, retaining endpoint incidence and orientation, converges to the directed scores on distinct vertices of the marked Poisson degree cloud

    z_i + 2 z_j + sqrt(2lambda) G_ij.                       (1)

This countable construction is locally finite above every fixed cutoff almost surely. In particular the maximum law is the law of

    max_(i<j) [min(z_i,z_j)+2max(z_i,z_j)+sqrt(2lambda)G_ij].

For lambda=0 it is exactly z_2+2z_1, not the fixed-supercritical Gumbel. In W normalization the limiting scores are (1) minus lambda, all divided by 2, since u^2(s/a-1)->lambda.

**Diverging dense parameter:** if e log n -> infinity, the W_ij upper process has the fixed-supercritical Cox limit with limiting q=2. Conditional on S it has intensity 2 S exp(-2w)dw, where

    E exp(-tS)=exp(-sqrt(pi) sqrt(t)).
    P(max W_ij<=x) -> exp(-sqrt(pi) exp(-x)).

The upper second-root partition has the stable Poisson–Dirichlet law of index 1/2; other endpoint overlaps vanish. These are precisely the limiting fixed-density supercritical constants, but the proof below establishes their uniformity in this triangular-array regime.

## 2. Projection and tail tools

Set L=log n. Under (D), C and d from the conditional expectation p(Cd-C) have uniform fluctuations O(sqrt(n e L)), by binomial Chernoff (for C use its missing-neighbor count, of parameter 1-p^2). Conditional exterior weighted-edge variance is O(n^2 e), so Bernstein and union over n^2 pairs give

    X_ij=p^4m^2+p m^(3/2)T_ij
        +O_P(n sqrt(e L)+L+n e L+n),
    T_ij=aD_i+bD_j+cP_ij.

All remainders are o_P(n^(3/2)sqrt(e)/sqrt(L)), the fluctuation scale; e.g. the diagonal n term ratio is O(sqrt(L/(n e))). Whole/exterior degree replacement costs O(1/sqrt(n e)), negligible after multiplying by u. Thus uniformly

    Y_ij=Z_i+2Z_j+gamma P_ij+o_P(1), gamma=u sqrt(e/p),
    W_ij=Z_j+G'_ij/q+o_P(1),
    G'_ij=u(R_ij/s-u), R_ij/s=(p m)^(-1/2) sum_(w in N(j) outside i,j) F_i(w).

For standardized degrees, uniform Gaussian moderate tails and local binomial masses hold at O(sqrt(L)) by the sparse-vector tilt proof with e replacing p. In particular all |D_i|<=C u whp for sufficiently large fixed C, nP(Z_i>A) tends to e^-A for each fixed A, and for integer l>=0

    nP(-l-1<=Z_i<=-l)<=K exp(l)

uniformly in l and finite endpoint configurations. For l<log n the lower degree threshold is a positive constant multiple of u, and Mills ratios prove the bound; l>=log n is trivial. Conditional on finitely many internal endpoint edges the exterior degrees are independent, with deterministic offsets O(1/sqrt(n e)) negligible on u scale. The bound extends to finitely many negative l with a constant depending on A.

## 3. Hypergeometric pair mark: conditional tail

Condition on both exterior degrees and their common internal edge. Their complement neighborhoods of respective sizes k_i,k_j are independent uniform subsets of an m-element set. On |D_i|,|D_j|<=C u, k_i,k_j=m e+O(sqrt(n e L)); let J be their intersection count. Then

    P_ij=(J-e(k_i+k_j)+m e^2)/(r sqrt(m)),
    E(P_ij|degrees)=D_i^ext D_j^ext/sqrt(m)=O(L/sqrt(n)),
    Var(P_ij|degrees)<=K,

where D_i^ext are the normalized exterior degree scores (with signs appropriate to complement counts, whose product is unchanged). Indeed J is hypergeometric with mean k_i k_j/m and variance at most k_i k_j/m=O(n e^2). Sampling-without-replacement exponential moments for the count are dominated by binomial sampling with replacement of k_j indicators of mean k_i/m (Hoeffding's convex-order inequality; also follows by the elementary symmetric mean inequality). Thus Bernstein for the corresponding binomial gives, uniformly on these degrees,

    P(gamma(P_ij-E P_ij)>t | degrees)
       <= exp(-t^2/[2(K gamma^2 + B_n t/3)]),
    B_n=gamma/(r sqrt(m))=O(u/sqrt(n e)).

For gamma bounded and 0<=t<=O(L), the denominator is bounded above by a constant since B_n L=o(1) under (D). In particular the tail is at most exp(-c t^2), uniformly. The same estimates hold for both signs, and for any fixed finite endpoint set after conditioning on its internal edges. This conditional concentration is important for degrees well below the maximum; merely checking a bounded degree cloud would be insufficient.

## 4. Finite degree windows and Gaussian edge marks

Fix a compact degree window [-A,A]. We establish convergence of the full marked graph on vertices with Z in this window.

If lambda>0, then e~lambda/L. For any fixed k distinct candidate vertices, condition on internal edges and remove their endpoints from each feature. The vector of k singleton and binom(k,2) pair features is a normalized sum of independent exterior vectors with identity covariance. Tilt the k degree coordinates jointly so each degree mean is u (each exterior degree is an independent binomial). The tilt parameters are u+o(1/u), by the cumulant expansion, and each pair coordinate under tilt has mean O(u^2/sqrt(n))=o(1), because its two factors remain independent at each exterior vertex. The tilted covariance tends to identity. Third-moment Berry–Esseen error is O(1/(e sqrt(n)))=o(u^-k) for every fixed k, since e~lambda/L. For a product of degree intervals Z_i in I_i⊂[-A,A] and any rectangle of pair marks whose boundary has Gaussian probability zero, integrate the tilted density factor exp(-sum t_i(D_i-u)) against the corresponding rectangle probabilities. On the degree intervals the factor is bounded, and multivariate integration by parts (or layer-cake separately in each degree coordinate) incurs error O(1/(e sqrt(n))). The approximating Gaussian assigns the degree intervals probability of order u^-k; on those intervals its conditional pair-mark law tends uniformly to independent N(0,1). Undoing the tilt, using n phi(u)/u->1, gives the factorial moment measure limit

    n^k P(Z_i in I_i all i, P_ij in J_ij all i<j)
       -> product_i integral_(I_i) e^-z dz
          times product_(i<j) integral_(J_ij) phi(g) dg.

One can see the constants directly: the tilted rate factor is exp(-k u^2/2+o(1)); the Gaussian degree density at the tilted mean is (2pi)^(-k/2)(1+o(1)); the lattice-scaled degree windows have width |I_i|/u and the inverse tilt contributes exp(-z_i). Endpoint corrections O(1/(e sqrt(n))) and normalization corrections do not alter the relative limit. This proves the factorial marked measures without assuming independence conditional on the random collection of all selected degrees.

To recover the exact finite marked graph law from these measures, for a bounded nonnegative symmetric test f of k vertices and their edge marks, multiply the sum over distinct k-tuples, divided by k!, by the indicator no additional vertices lie in the window. Expand that indicator with finite inclusion-exclusion (Bonferroni lower and upper bounds). The term with l additional window vertices is the (k+l)-tuple factorial measure against f ignoring their marks, divided by k!l!. The limits are the k-tuple marked integral times Lambda_A^l/(k!l!), with Lambda_A=integral_(-A)^A e^-z dz. Passing n->infinity then truncation order->infinity gives the factor exp(-Lambda_A). Tightness of the window vertex count follows from its bounded first moment. This identifies the entire window degree cloud and independent Gaussian edge marks.

If lambda=0, gamma->0. The degree point process itself converges to PPP(e^-z dz) by ordinary factorial moments of independent exterior degree tails. Conditional on any pair's compact-window degrees, the hypergeometric variance bound and negligible conditional mean from Section 3 give P(|gamma P_ij|>eta | degrees)=o(1) uniformly for every fixed eta>0. Multiplying by n^2 times the compact two-degree probability O(n^-2) proves that all window pair contributions vanish whp. This avoids requiring a multivariate local Berry–Esseen error smaller than u^-k for arbitrary k when e may be polynomially small. Thus the window graph score law holds for lambda=0 as well.

## 5. Uniform low-degree truncation

It remains to prove that no pair with one or both degree centers far below the window contributes to a fixed upper score cutoff x. Fix the high cap Z_i<=A, which costs at most O(e^-A) in probability. Also restrict all |D_i|<=Cu at cost o(1). Write Z_i in [-l-1,-l] and Z_j in [-k-1,-k], with integers l,k>=-ceil(A)-1 and bounded above by O(L). Conditional on edge ij, the two exterior degrees are independent. Their bin probabilities multiplied by n^2 are at most K_A exp(l+k). If Y_ij>x (using the projected version) then gamma P_ij > x+l+2k; the conditional mean is o(1). For l+k sufficiently large depending on A,x this threshold grows at least linearly in l+k and is at most O(L). Section 3 bounds its conditional probability by exp(-c(l+k)^2) with a possibly smaller fixed c. Hence the expected number of qualifying pairs with l or k>=B-1 and on the caps is at most

    K_A sum_(l,k>=-ceil(A)-1, max(l,k)>=B-1)
             exp(l+k-c(l+k)^2),

which tends to zero as B->infinity. This is a uniform summable bound, valid also if lambda=0. The infinite limiting cloud has the same low-degree truncation by the factorial Campbell formula and Gaussian tails (when gamma=0 the bound is immediate). For every high cap A its upper score process is locally finite; the highest degree center is finite a.s., so the unrestricted process is locally finite as well.

Finite-window convergence, first B->infinity then A->infinity, now proves (1) with endpoint incidence, orientation and multiplicity. The score thresholds have no limiting atoms: for lambda>0 this follows from continuous Gaussian marks; for lambda=0 from continuous joint Poisson center densities on every finite window and truncation. Transfer from the projection is therefore justified by threshold sandwiches and order-statistic continuity. At lambda=0 the maximizer uses the largest center as second root and second largest as first root, giving z_2+2z_1.

## 6. Diverging dense parameter: repair of the independent-row proof

Suppose eL->infinity. Then e>>1/L; all finite-dimensional tilted estimates below are uniform even with polynomial powers of 1/e. For k specified second roots with degrees u+O(1/u), condition on their internal edges and degrees. Their exterior neighborhoods are independent uniform sets of prescribed sizes. Pairwise intersections concentrate at p^2n+O(n^(3/4)) uniformly (hypergeometric variance O(n)); this error divided by n is o(e). Conditional residual coordinate variances are 1+O(sqrt(e L/n)+1/n), so thresholds u+g/u have the usual n^-1 e^-g tails after standardization. For two residual coordinates sharing a first root, their correlation rho=p+o(e), hence 1-rho~e.

A plain Chernoff exponent gap for shared first roots is not uniform when eL grows slowly. Instead standardize the two coordinates H_1,H_2 by their conditional variances and form K=(H_2-rho H_1)/sqrt(1-rho^2). The weights in this orthogonal two-coordinate system are bounded by O(e^-1/2); after multiplying by F_i, per-summand magnitudes are O(e^-1). Since e>>1/L, the log-mgf expansion at O(u) has o(1) remainder even with the crude third bound O(e^-3). Tilted Berry–Esseen error O(e^-3/sqrt(n)) is o(1/u). Under H_1>u+O(1/u), K is tight, H_1-u=O_P(1/u), while simultaneous H_2>u+O(1/u) would require

    K >= u(1-rho)/sqrt(1-rho^2)
             - O_P(1/(u sqrt(1-rho^2))) -> infinity.

The divergence follows from eL->infinity. Thus the joint tail is o(n^-1), uniformly over typical fixed center neighborhoods. For a first root appearing in h>=2 rows bound its h-fold event by any such pair; distinct first-root groups factor after removal of all internal edges. This establishes all mixed row factorial moments and asymptotically independent Poisson row processes, including exclusion of shared first roots.

The other delicate issue is a first root that is itself one of the conditioned high-degree centers. The fixed-p proof's O(1) variance and diverging mean gap are not enough here. Use instead

    R_ij/s=sqrt(p) D_i+sqrt(e) P_ij+O(1/sqrt(n e)).

Conditional on both center degrees and all internal edges, P_ij has variance O(1) and mean O(L/sqrt(n)), by Section 3 (with finitely many endpoints removed). The residual conditional fluctuation is therefore O_P(sqrt(e)). The threshold u+g/u exceeds sqrt(p)D_i by (1-sqrt(p))u+O(1/u); dividing by sqrt(e) gives a quantity asymptotic to sqrt(e)u/2->infinity. Chebyshev excludes the finitely many exceptional first/second center overlaps uniformly.

The marked finite-center factorial and Bonferroni argument from review A now applies with q_n->2. Low-degree truncation is uniform: for Z_j in [-l-1,-l], nP(bin)<=K e^l, and conditional on the center's whole row with |D_j|<=Cu, nP(G'_ij>q_n(x+l))<=K_x exp(-q_n l) by the uniform moderate-deviation tail, since the variance error times u^2 vanishes and thresholds are bounded multiples of u. Eventually q_n>=3/2, so the geometric sum over l>=A tends to zero uniformly. The high cap union bound is O(e^-A). Hence the upper process tends to the Cox construction with q=2, stable mixing index 1/2 and the stated Gamma shift. The partition formula and absence of all endpoint overlaps except shared second roots follow exactly as in the fixed-supercritical proof with the repaired shared-first and exceptional-center bounds.

## 7. Remaining density regimes

Together with the sparse and near-critical transition notes, this covers all subsequential density regimes as long as n min(p,1-p)^2≫log^3 n. For finite lambda on the dense side, the countable Gaussian-marked degree cloud is the explicit nondegenerate limit (not a claim that it has elementary cdf). The formulas recover the complete-dependence degree-pair limit at lambda=0 and the fixed-density independent-row mechanism when eL->infinity. More sparse or more nearly complete graphs, where the common-neighbor/rare-intersection local Gaussian approximation may break, remain open.
