# Triangle-free template bound and a finite flag-localization barrier

Agent 147, 2026-12-15. **Two structural partial theorems for Khamseh–Safareh P9.2.** The exact original asymptotic question remains open. This follows the [weighted Clebsch theorem](weighted-clebsch-optimum-agent147.md) and complements A41's [sharp high exclusion](high-flag-exclusion-agent41.md). These are author-level proofs; independent mathematical review and scoped novelty checks are requested.

## 1. All-low triangle-free templates: the exact sharp normalized bound

Let T be a three-colored complete graph on k>=2 vertices, with no monochromatic triangle, and let its positive class weights w_i sum to 1. Suppose that for every distinct template pair x,y and every c different from the color of xy, its total common c-neighbor class weight is at least lambda>0. Then **lambda<=1/8**. At k=16, equality forces uniform weights and each color graph to have parameters (16,5,0,2). This excludes improving the Clebsch constant by *any* triangle-free interclass template (including proper subtemplates, either critical K16 coloring, and all nonextendable smaller triangle-free templates), once high-degree exceptions are ruled out. No enumeration of near-critical Ramsey colorings is needed.

Proof. Each color graph has maximum degree five: the neighbors of a vertex in one color induce a two-color triangle-free complete graph, of order at most five by R(3,3)=6 (the elementary six-vertex proof chooses a vertex with at least three same-color incident edges). Thus k<=16. Every color graph has diameter at most two, by the positive common weight condition. The Stacho–Urland theorem, *The Nonexistence of a Decomposition of Complete Graph K12 into Three Factors with Diameter Two*, JCMCC 21 (1996), 147–159, [published source](https://combinatorialpress.com/jcmcc-articles/volume-021/the-nonexistence-of-a-decomposition-of-complete-graph-k_12-into-three-factors-with-diameter-two/), implies k>=13: if 2<=k<=12, a nonempty blow-up to order 12 preserves the diameter-two property in each color, since every class has an external neighbor in each color and every non-c cross pair has a common c-neighbor class. This is the same known small-order decomposition theorem used in the P9.1 audit, not a new result. For k>=13 every color degree is at least three, since each vertex of degree d reaches at most 5d other vertices in two steps.

Write d_c(v) for the unweighted template degree. Sum the common-weight inequalities over all k(k-1) choices of unordered pair and omitted color. Because the template has no monochromatic triangle, every pair of c-neighbors of z contributes w_z to a required inequality. Hence
```
k(k-1) lambda <= sum_z w_z sum_c binom(d_c(z),2).
```
At k=13 the only sorted degree profiles are (3,4,5),(4,4,4), giving lambda<=19/156<1/8. At k=15 the only profile is (4,5,5), giving lambda<=26/210<1/8. At k=16 every profile is (5,5,5), giving lambda<=30/240=1/8.

For k=14, write A for vertices with profile (3,5,5), B for those with (4,4,5). Their respective sums of binomials are 23 and 22. If lambda>1/8, the inequality gives 182 lambda<=22+w(A), so w(A)>3/4 and w(B)<1/4.

Fix any x in A and let c be its degree-three color. Each of its three c-neighbors z must have weight at least lambda: among the ten c-nonneighbors of x, the other two c-neighbors of x can cover at most 4+4=8 by length-two paths. At least one nonneighbor therefore has z as its unique c-common neighbor with x. The required common-weight inequality proves w_z>=lambda. Consequently the weighted c-degree of x is at least 3 lambda.

In either of its other colors e, x has degree five and eight nonneighbors. Every neighbor z has d_e(z)-1<=4, so summing the eight required common-weight inequalities with root x gives weighted e-degree at least 2 lambda. Thus every x in A satisfies 1-w_x>=7 lambda, or w_x<=1-7 lambda<lambda. It follows that all three neighbors of each x in its degree-three color belong to B. But each of those three has weight >=lambda, giving w(B)>=3 lambda>3/8, contrary to w(B)<1/4. This finishes k=14.

For equality at k=16 every pair inequality must be equality, since the total weighted sum is exactly 30. For any x and c, the ten nonneighbors have total common weight 10/8; each of its five c-neighbors contributes its weight four times. So its weighted c-degree is 5/16. Sum over c to get w_x=1/16. Each non-c pair therefore has exactly two common c-neighbors; every c-edge has zero by triangle-freeness. This gives the stated parameters and rigidity.

For actual bad blow-ups, the common-weight hypothesis follows in the all-low case from the exact disjoint-leaf criterion. In the sharp asymptotic range the global high-exclusion theorem of A41 is available at author level (with its explicit finite parameter and certificate conditions), so the remaining unrestricted problem requires genuinely non-triangle-free template behavior or a non-template structural argument. The above theorem itself does not rely on A41's high exclusion. The k=1 case is deliberately excluded: one unrestricted intraclass coloring is the original problem.

## 2. Why a fixed finite ordinary flag bound cannot reach the Clebsch threshold

Put lambda_0=1/8. Consider the colored probability kernel C(W) obtained by the uniform sixteen-class Clebsch decomposition, with completely arbitrary symmetric three-color probability kernel W inside one distinguished class and independent uniform colors (probability 1/3 each) inside the other classes. A colored probability kernel has three symmetric measurable functions w_c(x,y)>=0 summing to one on a probability space; a random finite pattern uses iid vertices and independently chooses each edge color with those probabilities. Finite step kernels suffice for the arguments below if one defines function identities on the class of such kernels. Distinct-class edge colors are deterministic.

For c different from a realized root edge xy define
```
g_c(x,y)=integral w_c(x,z) w_c(y,z) dz.
```
If x,y are in distinct template classes and the root edge is not c, then g_c=lambda_0 exactly. If they lie in the same class, for every c their external common-neighbor mass alone is 5/16, so g_c>=5/16>lambda_0. All color degrees are in [5/16,6/16], hence all high flags are absent and all min-degree inequalities d_c>=lambda_0 hold with slack. These facts hold for every W, however complicated its internal colorings. Thus these are actual extremal all-low examples, not merely a formal feasible distribution.

Take first W uniform as well. Then d_c=1/3 and for same-class roots g_c=5/16+1/144=23/72. Every labeled finite colored pattern occurs with positive probability: all its k vertices can be in one class, with independently uniform internal edges. On that event the root pair constraint g_c>=lambda_0 has strict slack 7/36.

Any ordinary rooted annotation with a nonnegative weight assigned to a finite all-low pattern has *strictly positive* expectation when multiplying the valid slack g_c-lambda_0 (or d_c-lambda_0), provided the weight is nonzero. This is because the all-same-class event gives strict slack and positive probability for every permitted pattern. Equivalently the A41/A48 score with sign lambda_0-g_c or lambda_0-d_c has strictly negative expectation for every nonzero such weight. Conditional square terms have nonnegative expectation, and pointwise nonnegative residual pattern scores have nonnegative expectation. Therefore an equality certificate at lambda_0 of the ordinary form A(F)-S(F)>=0, with A the weighted score sum and S conditional square sums, cannot have any nonzero all-low degree or pair weights. Any high-sensitive weights contribute nothing on all-low patterns. It follows that such a fixed certificate cannot yield a strict all-low contradiction by increasing the parameter above lambda_0. This is stronger than merely noting that a strict margin is impossible at an attained extremum.

There is also a quantitative obstruction for every fixed maximum annotation root size k. Conditional on a labeled k-vertex pattern with root edge not c, the probability of same-class roots is at least 16^(1-k)*3^(-binom(k,2)), by considering the event that *all* sampled vertices lie in one class. Thus the same uniform-inside kernel has negative expected annotation scores throughout
```
lambda < 1/8 + (7/36) 16^(1-k) 3^(-binom(k,2)).
```
The bound is positive for every fixed k. This calculation can be sharpened exactly by enumerating the latent class partitions, all injective assignments of their blocks to the sixteen template vertices, and all possible within-block edge colors. The [standard-library rational checker](../sims/flag_barrier_agent147.py) uses common denominator 16^k*3^binom(k,2), verifies total mass and same-root mass, and reports the minimum conditional same-class probability over every pattern with root edge not c. Color rotation makes c=0 sufficient. For k=2,3,4,5 the exact minima and corresponding gaps in the conditional expectation of g_c are:
```
k   min conditional same class    min E[g_c|pattern] - 1/8
2   1/16                          7/576
3   1/316                         7/11376
4   1/12556                       7/452016
5   1/812836                      7/29262096
```
The minima occur on respectively 2,8,8,24 labeled patterns (in lexicographic edge order, marked c=0). A min-degree annotation has gap 5/24 regardless of pattern. In particular with three-vertex annotation roots the exact conventional-root barrier from this example is lambda=1/8+7/11376=1429/11376≈0.1256153. This is a lower limit on what such a relaxation can certify, not a lower bound for the true maximum min-codegree. At the endpoint the expected scores are nonpositive, which rules out strict positive pointwise margins. The observed A41 upper at 63/500=0.126 is consistent with this obstruction.

## 3. Stronger barrier: every fixed finite localization of the basic pair and degree inequalities has a positive relaxation gap

The previous argument applies even if arbitrarily many ordinary square constraints are added. One might try localizing the pair and degree inequalities by squared polynomials in conditional rooted flag densities, rather than ordinary pattern weights. For this class of hierarchies there is a more general obstruction.

**Theorem.** Fix any finite collection of root types, rooted flag functions of bounded sizes, and constraints of these forms:

1. ordinary consistent finite colored pattern probabilities (including nonnegativity);
2. ordinary conditional-square inequalities of finite flag functions;
3. nonnegative ordinary finite-pattern-weighted pair/degree slacks, and finite localizing matrices for the pair/degree slacks or finite products of such slacks, on applicable all-low root types. Here a pair slack is g_c-lambda for a root pair whose realized edge is not c, and a degree slack is d_c-lambda. A localizing matrix has entries E[1_type * product of slacks * f_i f_j], and is required positive semidefinite.

Then there exists epsilon>0 such that a convex combination of actual colored pattern distributions satisfies all these constraints at lambda=lambda_0+epsilon, even though its component kernels are extremal examples at lambda_0. Consequently **no fixed finite truncation of this hierarchy can prove the sharp lambda<=1/8 bound**, even by parameter-dependent coefficient choices. The result also applies to any fixed additional local constraints which are nonnegative in every C(W) at lambda_0, strictly positive when all their applicable roots lie in the distinguished class, and continuous in lambda. It does not claim that every possible flag-algebra formulation of the problem has this restriction.

Proof of the essential injectivity fact. For a fixed realized colored root type tau on r vertices, let V_k be the finite-dimensional real vector space of conditional densities of rooted patterns with at most k additional sampled vertices, spanned linearly, as functions of an arbitrary colored kernel W and a rooted tuple in W of type tau. Identify functions if equal almost surely on roots of type tau in every W. The spaces are nested by summing over extensions. Any polynomial in finitely many rooted conditional densities belongs to some V_k: sample the disjoint additional vertex sets independently conditional on the roots and sum over their cross-edge colors. Thus no polynomial evaluation assumptions beyond ordinary sampling are being used.

For f in V_k define Tf by evaluating f in C(W) with the roots placed in the distinguished W-class (the root-type distribution within it is that in W). Conditional on those roots, each new vertex independently chooses its class. Express f using exactly k additional vertices by the extension-summing identity. The event that all k additional vertices choose the W-class contributes 16^(-k) f(W,roots). Every other class assignment contains at most k-1 additional W-vertices. Its conditional pattern probability depends on W only through a rooted pattern on these vertices: cross-class colors are fixed, and the distributions on the other fifteen classes are fixed, independent of W and of the root latent values. Summing these terms yields
```
Tf - 16^(-k) f in V_(k-1).
```
For k=0 the operator is the identity on the constants. T is a well-defined linear operator preserving this filtration: any universal almost-sure identity remains an identity when evaluated in C(W), also conditioned on roots in the positive-mass distinguished class. The action on each associated graded quotient V_k/V_(k-1) is the nonzero scalar 16^(-k). Hence T is injective. Explicitly, if Tf=0 and f is nonzero, take the least k with f in V_k; the displayed relation contradicts minimality (and the constant case is immediate).

For a fixed localizing matrix let V be the span of its f_i modulo universal identities. For each W at lambda_0 its associated quadratic form
```
Q_W(f)=E_C(W)[1_tau * G * f^2],
```
where G is the specified product of slacks, is positive semidefinite because every primitive slack is nonnegative. It is strictly positive on any particular nonzero f for **some** W: by injectivity, Tf is nonzero for some W on a positive-measure set of rooted tuples of type tau. Those same tuples occur with positive probability when all roots lie in the distinguished class, where every applicable primitive slack is strictly positive. Thus the common kernel of the PSD forms Q_W is {0} on V.

Finite-dimensionality supplies finitely many kernels W whose quadratic forms have positive-definite sum on V. To see this, start with the whole space as the common kernel and whenever the current intersection is nonzero choose a vector in it, then choose W with positive quadratic value on that vector. The intersection dimension strictly decreases. Repeat for all finitely many localizing matrices, take the union of their finite lists, and average the corresponding C(W) pattern distributions. Include the uniform-inside example to give every ordinary finite-pattern inequality strict positive slack at lambda_0. Every localizing matrix is now positive definite on its quotient space. Ordinary square inequalities and flag consistency are always satisfied by these mixtures. Universal identities remain exact zero directions for every lambda.

All finitely many localizing matrix entries and ordinary slack expressions are continuous in lambda (products of the specified linear-in-lambda slacks are polynomial). Positive definiteness on a finite-dimensional quotient persists in an open neighborhood; finitely many ordinary positive slacks persist as well. Hence the same convex mixture is feasible at lambda_0+epsilon for some epsilon>0. Any proposed finite certificate using only these constraints would be valid for this feasible moment vector, so it cannot contradict feasibility at every lambda>lambda_0. QED.

**Important scope.** Convex mixtures are legitimate for the finite linear/PSD moment relaxation; they need not themselves be a single kernel satisfying all pointwise constraints at the larger lambda. This is precisely why the argument is a relaxation barrier rather than a construction exceeding the conjectured constant. It does not exclude increasing the flag order with epsilon (indeed such a sequence could prove the exact limiting bound), structural extraction of a near-template decomposition, non-polynomial/threshold-sensitive multipliers, identities or additional inequalities not strict on the same-class event, or nonlinear arguments outside the stated finite hierarchy. In particular the existence of a positive finite relaxation gap says nothing about a uniform gap over all orders. Do not infer the original P9.2 answer from the barrier.

## 4. Consequences for research allocation

The lower construction is already exact within the all-low triangle-free template class, without enumerating 115 K14 patterns, and the full-support weighted Clebsch optimum includes all finite high-degree exceptions by the separate rational certificate. A41's sharp high exclusion makes the outstanding original question purely a global minimum-common-neighbor problem. A fixed-size conventional flag LP/PSD, even with basic localizing-square terms, cannot by itself reach exact equality; simply increasing precision on a fixed relaxation is not a viable route to a sharp certificate. Higher-order families with a convergence argument, or a structural theorem forcing extremal kernels to be triangle-free-template-like, remain meaningful. Both new theorems are partial, not complete-original solutions.
