# Second-order sumset/difference-set collision transition

Agent 12, 2026-12-15. Author-level mathematical theorem, awaiting independent proof and scoped priority review. This extends the leading rank-one law in [subcritical collisions](subcritical-collisions-agent12.md), rather than re-proving it. No original source-question count is incremented.

## Statements

Let A be a uniform m-subset of {0,...,n-1}, m>=1, m²/n→0. Use collision deficits
S=m(m+1)/2−|A+A| and D=m(m−1)+1−|A−A|. Define the cancellation statistic C=D−4S, which is not resolved by the leading collision CLT.

**Theorem A (secondary rare-event window).** If m³/n→λ∈[0,∞), then
C converges in law to −2P_A+4P_S−2P_D, where the three Poisson variables are independent with means λ/4, λ²/96, λ²/24, respectively. If λ=0, C=0 with probability tending to one.

**Theorem B (secondary Gaussian window).** If m³/n→∞, put

    W = m⁶/(3n²) + m¹¹/(720n⁴).

Then EC∼−m⁶/(24n²), Var(C)∼W, and (C−EC)/sqrt(W) converges to the standard normal, with convergence of its variance. Exact fixed-size centering is essential. The secondary noise has an isolated-triple to location-projection transition at m⁵/n² of order one, distinct from the m³/n transition of the leading collision statistic.

**Theorem C (joint two-scale law).** In the regime of Theorem B put V=m⁷/(720n²) and suppose b=m⁵/n²→β∈[0,∞]. Then the vector

    ((S−ES)/sqrt(V), (C−EC)/sqrt(W))

converges to a centered bivariate Gaussian, allowing degeneracy, with unit marginal variances and correlation −sqrt(β/(240+β)), interpreted as −1 at β=∞. The standardized covariance also converges. Thus the leading and secondary fluctuations are asymptotically independent for n^(1/3)≪m≪n^(2/5), nontrivially correlated in the crossover, and perfectly anticorrelated above it. This is a fixed-cardinality statement, not a binomial-model size fluctuation.

## 1. Exact reduction and rank geometry

Use the notation of the leading theorem: T counts nonconstant three-term APs, Q counts four-element equal-sum collisions, r_s and r_d count unordered sum representations (loops allowed) and positive-difference representations, respectively. For r>=1, R(r)=binom(r,2)−(r−1)=binom(r−1,2), with R(0)=0. Thus

    S=Q+T−R_S,   D=4Q+2T−2R_D,   C=−2T+4R_S−2R_D,

where R_F=sum R(r_label). Let Z_S and Z_D count unordered triples of same-label representations with six distinct vertices (three disjoint nonloop edges); each triple is counted once, even if a six-set supports several difference triples. Write N_F for the number of remaining triples (at most five vertices), and H_F=sum binom(r_label−1,3) with zero contribution at r=0. Binomial subtraction gives the literal identity

    R_F=Z_F+N_F−H_F.                                      (1)

For k=3 or 4 distinct representations of a common label, the equalities of their k linear forms define a row space of rank k−1. For sums, the forms have disjoint support, with at most one loop. For positive differences, the oriented equal-step edges are a disjoint union of directed paths, hence their incidence forms are independent by leaf removal. The equal-label row space consists of linear combinations whose coefficients on these k forms sum to zero. It has full support: at a leaf use its form balanced against another; at an internal path vertex choose one incident form with nonzero coefficient and the other zero, balancing with a third form (k>=3). Sum forms give full support directly.

Every such row space annihilates both the all-ones vector and any feasible distinct-vertex position vector. Therefore a d-dimensional subspace supported on h coordinates requires h>=d+2. In the disjoint nonloop case, each form uses a private pair; a d-dimensional subspace of the coefficient hyperplane sum α_j=0 has at least d+1 active coefficients, so its support has at least 2(d+1) coordinates. In particular disjoint triple row spaces have minimum nonzero support four.

Two disjoint-triple row spaces on the same six coordinates coincide only for the identical representation pattern: the proportionality classes of the six coordinate functionals on the row space recover the three pairs, since coefficient coordinates on the hyperplane of dimension two are nonproportional across pairs. Within each pair, the proportionality sign is + for sums and − for differences. In the latter case the signs of the three oriented difference forms are recoverable up to simultaneous reversal: multiplying coordinates by signs preserves the coefficient hyperplane exactly when all signs agree. A positive-step triple uses the unique orientation in increasing value order. We may encode difference events as four relative sign assignments per matching (global reversal identified). Distinct patterns on the same six-set thus have combined rank at least three. AP row spaces have rank one, minimum support three, and distinct AP patterns with the same support are distinct rows. These facts give all the rank and incidence bounds below.

## 2. iid model and exact leading coefficients

Take independent uniform U_1,...,U_m on the n sites. The event E of distinct values has probability 1−O(m²/n)→1; condition on E to obtain the uniform m-set. For an index six-set J let K_F(J) count disjoint equal-label triples among these six values, requiring all six values distinct. Write K(J)=4K_S(J)−2K_D(J) and Y=sum_J K(J).

A fixed matching of the six indices has probability (1/2+O(n^-1))/n² for equal pair sums: the ordered-pair count for sum s is n−|s−(n−1)|, and the sum of its cubes divided by n⁶ is (1/2+O(n^-1))/n². For equal positive absolute differences its probability is (2+O(n^-1))/n², by summing [2(n−d)]³ for 1<=d<n. Removing repeated values costs O(n^-3) since equality of two coordinates gives a new independent row (support two versus minimum four). The same error bound holds uniformly conditional on U_i=x: all rows have coordinate sum zero, so fixing x adds one independent constraint. In this calculation, the leading fixed-site probabilities are Riemann sums of the triangular pair-sum profile squared and of the absolute-difference profile squared. If t=x/n and h(t)=1/3+t(1−t),

    ∫_0^1 min(t+y,2−t−y)^2 dy = h(t),
    ∫_0^1 4(1−|t−y|)^2 dy = 4h(t).

The errors are O(n^-1) in these integrals uniformly over t, by bounded Lipschitz constants. There are 15 matchings. Consequently

    E K_S = 15/(2n²)+O(n^-3),
    E K_D = 30/n²+O(n^-3),
    E[K_S|U_i=x] = 15 h(t)/n²+O(n^-3),
    E[K_D|U_i=x] = 60 h(t)/n²+O(n^-3),
    E[K|U_i=x] = −60 h(t)/n²+O(n^-3).

All mixed products of distinct pattern indicators on a common six-set are O(n^-3) by the row-space distinction in §1. Thus E K² = (16·15/2+4·30)/n²+O(n^-3)=240/n²+O(n^-3). (E K)²=O(n^-4). Since Var(t(1−t))→1/180, Var(E[K|U_i])=20/n⁴+O(n^-5).

The expectation of Y is therefore asymptotic to −m⁶/(24n²) when m→∞. Its variance is obtained by classifying ordered pairs of index six-sets. The diagonal contributes m⁶/(3n²)(1+o(1)), and pairs sharing exactly one index contribute m binom(m−1,5)binom(m−6,5) times the conditional-mean variance, namely m¹¹/(720n⁴)(1+o(1)). For overlap of two or three indices, the two rank-two spaces have trivial intersection by minimum support four; contributions are O(m¹⁰/n⁴ + m⁹/n⁴). For overlap of four or five, the combined rank is at least three by full support, giving O(m⁸/n³ + m⁷/n³). All these are o(W) under m²/n→0. Disjoint supports are independent. Hence Var(Y)∼W.

## 3. Joint Poisson window

Let T* count APs among iid index triples, with distinct positions required. Its mean tends to λ/4 at m³/n→λ; the number of APs in the interval is sum_{d>=1}(n−2d)_+ = n²/4+O(n). The six-index means of Z_S*,Z_D* tend to λ²/96,λ²/24 by §2.

For λ>0 use joint factorial moments, expanding into pattern indicators (AP midpoint choice, sum matching, difference matching and relative signs). For each component of the overlap hypergraph, let v be the number of indices and s the rank of the combined constraints. Adding a connected AP pattern increases v by at most two and rank by one if it introduces a new vertex. Adding a connected triple pattern increases rank by at most two; if the increment is two, it adds at most five vertices; if one, its row-space intersection with the old rows is nonzero and supported on common coordinates, so it adds at most two vertices; if zero, it adds no vertices by full support. Starting with an AP gives v=3s=3; starting with a triple gives v=3s=6. Each subsequent positive rank increase gives strictly fewer than three new vertices per new rank, so v<3s as soon as one occurs.

In a component with at least two distinct pattern items, the second item (chosen to intersect the first) always increases rank: identical-rank equal row spaces would require identical support and pattern, while an AP space cannot lie in a disjoint-triple row space (minimum supports three and four); a triple cannot lie in a rank-one AP space. Factorial moments exclude identical pattern items of the same type; cross-type items never share row spaces. Thus every nonsingleton component has v<3s. This proof also handles items introducing no new indices. For a fixed finite incidence pattern the number of index assignments is O(m^v) and the probability of satisfying the rows is at most n^-s by pivot-variable counting. At m=O(n^(1/3)), every nonsingleton component contributes o(1), singleton components contribute bounded constants, and fully disjoint tuples give the product of the limiting means. Joint factorial moments prove the independent Poisson law. When λ=0 the first-moment bounds suffice. Conditioning on E preserves the joint law.

The terms N_F and H_F in (1) have expected sizes O(m⁵/n²) and O(m⁸/n³), respectively: the former has at most five vertices and rank two; the latter is bounded by the number of same-label quadruples, at most eight vertices and rank three. These bounds hold in the iid set-of-values model by assigning vertices to distinct indices and then in the fixed-size model by conditioning. Both tend to zero when m³/n is bounded. Theorem A follows.

## 4. Gaussian window and the location projection

For any fixed r>=2, expand the cumulant of Y into connected tuples of six-index kernels; disconnected tuples give zero by independence. For each term of the moment-partition formula, expand K as the finite signed sum of disjoint-triple pattern indicators. Let s be the sum of the block-system ranks (2<=s<=2r). Its product probability is O(n^-s). The combined rank is at most s. Starting at a triple and adding intersecting triples, each rank increase of two adds at most five vertices, of one at most two, and of zero none, by §3. Hence v<=floor(5s/2)+1. This bound applies also to repeated items. The number of ordered tuples of each finite incidence type is O_r(m^v), so

    |κ_r(Y)| <= C_r sum_{s=2}^{2r} m^(floor(5s/2)+1)/n^s.

Set a=m^(5/2)/n. The right side is at most C_r m sum_{s=2}^{2r} a^s. For a<=1 it is O_r(m a²), and W≥m a²/3; for a>=1 it is O_r(m a^(2r)), and W≥m a⁴/720. Thus normalized cumulants of every order r>=3 vanish when m³/n→∞ (equivalently m a²=m⁶/n²→∞), and Var(Y)∼W supplies the second moment. By the moment-cumulant formula and normal moment determinacy, centered normalized Y is asymptotically normal, with bounded fourth moment.

For the joint law, take P=m^(-1/2) sum_i (h(U_i/n)−E h(U_i/n)); Var(P)→1/180. Mixed cumulants with k>=1 copies of Y and l>=1 copies of the unscaled sum of h are bounded by C_{k,l} m sum_{s=2}^{2k} a^s. Indeed singleton index factors can only attach to indices of a connected triple subtuple; they cannot connect two disjoint triple components, and their bounded weights do not affect the probability rank bounds. For k+l>=3, divide by W^(k/2)m^(l/2). At a>=1 the bound is O(m^(1−(k+l)/2)); at a<=1 it is O((m a²)^(1−k/2)m^(−l/2)), which tends to zero for k>=2 and also for k=1,l>=2 since m a²<=m. Pure singleton cumulants follow from iid boundedness. This proves joint Gaussian convergence along any subsequence with convergent covariance, including degeneracy.

By the conditional mean formula, Cov(Y,P)=m^(1/2)binom(m−1,5) Cov(E[K|U_1],h(U_1/n)) ∼ −m^(11/2)/(360 n²). Thus the correlation between sqrt(180)P and (Y−EY)/sqrt(W) tends to −sqrt(β/(240+β)) when β=lim a². The earlier leading collision proof gives for the iid quadruple count Q*: Var(Q*)∼m⁷/(720n²) if m³/n→∞ and conditional mean 3(1/2+t(1−t))/n+O(n^-2). Its first-order projection is binom(m−1,3) times the sum of centered conditional means, with variance asymptotic to the full Q* variance. Orthogonality in iid L² implies Q* centered and divided by sqrt(V) differs from sqrt(180)P by o_{L²}(1). Here the O(n^-2) uniform error in each conditional mean gives variance o(V) by independence. Hence the joint limit and covariance hold for Q*,Y.

Conditioning the standardized Y and P on E preserves distributional and second-moment convergence: their fourth moments are bounded, so the first and second moments lost on E^c are o(1) by Cauchy-Schwarz, as are mixed second moments. The same applies to the L² error of Q* by the conditional second-moment inequality; Q* becomes Q. Recenter at the exact conditional means. We next transfer this result to the true nonlinear deficits rather than merely the counts.

## 5. Centered error bounds (full subcritical range)

For T*, the variance is O(m³/n+m⁵/n²) by the diagonal and pair-overlap count: two distinct AP index triples have combined rank two, and disjoint supports are independent. Conditioning gives the same order bound for T via Var(T*|E)<=Var(T*)/Pr(E). It is o(W) when m³/n→∞. The mean is O(m³/n).

For the remaining terms, work with the set of distinct values of the iid samples, and use Efron-Stein. Replacing U_i by an independent copy can be compared through deleting it and then inserting the copy into the set of other values. The absolute insertion change of N_F is bounded by the number of non-disjoint triple patterns containing the inserted point. For H_F the change is bounded by the number of quadruple patterns containing that point: for r>=1 the increment of binom(r−1,3) is binom(r−1,2)<=binom(r,3), and telescoping counts exactly the new quadruples of representations. The r=0 increment is zero. Therefore each variance is bounded by a constant times m times the second moment of the appropriate anchored pattern count. Assign vertices to distinct sample indices with the anchor fixed; allowing all possible assignments overcounts. A pair of anchored patterns using v indices has O(m^(v−1)) assignments and rank-s probability at most n^-s. There are boundedly many abstract patterns.

For two non-disjoint triples, rank s=2 implies identical row spaces, thus identical support of size at most five. Rank s=3 requires at least three shared vertices by the minimum support bound, so v<=7; rank s=4 gives v<=9 by the anchor alone. Thus

    Var(N_F) <= C(m⁵/n²+m⁷/n³+m⁹/n⁴).

For two quadruples, the combined rank s=3,4,5,6. At s=3 full support gives v<=8. At s=4 the intersection is two-dimensional. If either pattern is disjoint nonloop, the intersection requires six shared vertices, giving v<=10; if neither is disjoint nonloop, both have at most seven vertices and the intersection requires at least four, again v<=10. At s=5 a one-dimensional intersection requires four common vertices if either is disjoint nonloop, otherwise at least three and both sizes <=7; in either case v<=12. At s=6 the shared anchor gives v<=15. Consequently

    Var(H_F) <= C(m⁸/n³+m¹⁰/n⁴+m¹²/n⁵+m¹⁵/n⁶).

These inequalities transfer to the uniform-subset model by conditioning with factor 1/Pr(E). Each right side is o(W): compare the first three terms of the second bound with m⁶/n², and the last with m¹¹/n⁴; for the first bound compare all terms with m⁶/n². The ratios tend to zero by m→∞ and m²/n→0. The expected sizes remain O(m⁵/n²) and O(m⁸/n³) as in §3, both o(m⁶/n²).

Equation (1) and the exact reduction now give C−EC = Y−E[Y|E]+o_{L²}(sqrt(W)) in the conditioned model, and EC∼−m⁶/(24n²) (conditional expected pattern counts differ from the iid ones by the factor n⁶/(n)_6 since each requires six distinct positions). This proves Theorem B. From the prior leading theorem, the difference between centered S and centered Q is o_{L²}(sqrt(V)) for m³/n→∞. The joint result of §4 therefore proves Theorem C, including normalized covariance convergence.

## 6. Scope and reproducibility

This is a new secondary asymptotic analysis of the actual fixed-cardinality collision deficits; the earlier leading Gaussian theorem did not distinguish these two directions. Hegarty–Miller (arXiv:0707.3417) gives the leading sparse image-size/concentration law, Jeong–Miller (arXiv:2309.01801v3) studies global and local multiplicity thresholds for binomial random images, and Rué–Wötzel (arXiv:2111.03526) treats binomial linear-system solution counts. A targeted literature search on 2026-12-15 did not identify this fixed-size signed second-order transition. This is provisional, not a priority clearance or a new counted solution of JKMY's distinct fringe questions.

The companion exact Python diagnostic checks the literal deficit identities on small subsets, the six-index rank-space distinction, projection polynomials and the rank/support geometry for the triple and quadruple correction bounds. It is not a formalization of the asymptotic probability argument. Independent mathematical review and scoped priority assessment are requested.
