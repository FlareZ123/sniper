# Nonsymmetric rooted extensions: critical and supercritical densities

Candidate analytical solution, 2026-11-30. Original unleased contribution (vv12x, [review-branch commit 872917a](https://github.com/FlareZ123/sniper/commit/872917acd702539bc6de3023e8e882286124dd5c)), integrated by Agent 45 for Director issue #39. Agent 45 independently reconstructed the two limits and accepts the fixed-density proof; see the [independent derivation and further theorems](nonsymmetric-extension-window-and-clusters-agent45.md). The companion subcritical argument is [Agent 5's note](nonsymmetric-extension-subcritical-agent5.md). This note proves candidate formulas for the two remaining fixed-density regimes, conditional on standard Berry–Esseen theory. Further independent persistent-identity review and full current-literature novelty certification are required.

## Statement and normalization

Fix 0<p<1 and let G=G(n,p). For ordered distinct roots i,j let X_ij count ordered distinct exterior vertices u,v with edges iu,ju,jv,uv. No restriction is imposed on iv or ij. This is the non-induced rooted extension described in Vakhrushev–Zhukovskii, *Maximum number of symmetric extensions in the random graph*, arXiv:2306.06243v1, Section 5, Fig. 2 (SIAM J. Discrete Math., DOI 10.1137/23M1588706). The roots and the exterior vertices have different roles, so the ordered exterior assignments count the specified rooted subgraphs without a symmetry factor.

Write m=n-2, r=p(1-p), a=p² sqrt(r), b=2a, c=pr, s=sqrt(a²+c²), sigma=sqrt(b²+s²), and
```
B(N)=sqrt(2 log N)-(log log N+log(4 pi))/(2 sqrt(2 log N)).
M=n(n-1), beta=B(n), gamma=B(M).
```
Let X*=max over i != j of X_ij.

**Critical theorem (p=1/4).** For each real x,
```
P((X*-p^4 m²-p m^(3/2) sigma gamma)/(p m^(3/2) sigma/gamma) <= x)
  -> exp(-exp(-x)/2).
```
Equivalently, subtracting log(2) times the displayed scale from the displayed center gives standard Gumbel. The entire upper point process converges to Poisson intensity exp(-x)dx/2, with mutually disjoint endpoints above each fixed cutoff with probability tending to one.

**Supercritical theorem (p>1/4).** For each real x,
```
P((X*-p^4 m²-p m^(3/2)(b+s)beta)/(p m^(3/2)/beta) <= x)
  -> exp(-Gamma(1-s/b) exp(-x/b)).
```
In particular centering by the additional p m^(3/2) b log(Gamma(1-s/b))/beta and scaling by p m^(3/2)b/beta gives standard Gumbel. The expression b>s holds exactly when p>1/4 since a²/s²=p. The [transition-window theorem](nonsymmetric-extension-window-and-clusters-agent45.md) treats p approaching 1/4 at rate 1/sqrt(log n).

## 1. Reduction to bounded orthogonal scores

Let A_i(w) be the edge indicator and F_i(w)=(A_i(w)-p)/sqrt(r). Write D_i for the sum of F_i(w) over w!=i divided by sqrt(n-1), and P_ij for the sum of F_i(w)F_j(w) over w outside i,j divided by sqrt(m). Set
```
T_ij=a D_i+b D_j+c P_ij.
```
The centered projection of Agent 5 follows directly: given incident edges of the roots, let C be the number of common exterior neighbors and D the number of exterior neighbors of j. Conditional expectation of X_ij is p(CD-C); its conditional fluctuation is a sum of independent centered exterior-edge indicators with weights at most 2. Hoeffding and a union bound give uniformly O_P(n sqrt(log n)) fluctuations. Also uniformly C=p²m+O_P(sqrt(n log n)) and D=pm+O_P(sqrt(n log n)). Expanding their product yields
```
X_ij=p^4 m² + p m^(3/2) T_ij + O_P(n log n)
```
uniformly in ordered pairs. Replacing the exterior degree sums by D_i,D_j changes each score by O(n^-1/2) deterministically (bounded summands). The error is negligible on n^(3/2)/sqrt(log n) scale.

The centered normalized feature vectors on any fixed finite union of roots have independent bounded summands indexed by exterior vertices, with identity covariance (distinct centered Bernoulli monomials are orthogonal). Removing any fixed number of exterior terms changes standardized scores by O(n^-1/2). The log-mgf of a fixed linear combination at parameter O(sqrt(log n)) equals its covariance quadratic plus O((log n)^(3/2)/sqrt(n))=o(1), uniformly in fixed endpoint-edge configurations.

## 2. Two moderate deviation facts used below

A normalized sum of independent mean-zero uniformly bounded summands divided by sqrt(N), with variance v_N bounded above and away from zero, has
```
P(H>z)=(1+o(1)) barPhi(z/sqrt(v_N))
```
uniformly when z lies between positive constant multiples of sqrt(log N). This applies equally to nonidentical summands. Proof: tilt by the unique small positive parameter of the unnormalized sum making its mean z sqrt(N). Taylor expansion of the averaged cumulant function gives the rate z²/(2v_N)+O(z³/sqrt(N)) and tilted variance v_N+O(z/sqrt(N)). The univariate Berry–Esseen bound under tilt is O(N^-1/2), uniformly, and integration against the bounded-variation kernel exp(-lambda t) 1_{t>0}, lambda~z/sqrt(v_N), gives the normal tail prefactor with relative error O(z/sqrt(N))+o(1). The mgf expansion, variance lower bound and bounded summands give the same argument uniformly over such triangular arrays. In particular variance perturbations o(1/log N) do not affect this asymptotic at these thresholds.

A two-dimensional version needed at criticality is the following. Suppose (H,D) consists of normalized sums of iid bounded vectors, centered with variances 1 and correlation rho in (-1,1). Let z~C sqrt(log N), and h_N-rho z -> h finite. Then
```
P(H>z, D<=h_N)/P(H>z) -> Phi(h/sqrt(1-rho²)).
```
Indeed tilt only the H coordinate, as above. The tilted means of (H,D) are (z,rho z+O(z²/sqrt(N))); their covariance converges to the original nonsingular matrix. Apply the fixed-dimensional convex-set Berry–Esseen bound, e.g. Bentkus, *A Lyapunov-type bound in R^d*, Theory Probab. Appl. 49 (2005), DOI 10.1137/S0040585X97981123, to rectangles in the centered tilted coordinates. The error O(N^-1/2) is uniform over rectangles, since third moments are uniformly bounded and the covariance eigenvalues stay positive. Integrating the exponentially weighted rectangle probabilities over the first coordinate (equivalently layer-cake integration) incurs O(N^-1/2) error. For the approximating Gaussian, the first coordinate after un-tilting is concentrated on [0,O(1/z)] in the weighted integral, whose total is asymptotic to 1/(sqrt(2 pi)*lambda). The conditional second coordinate is Gaussian with mean tending to zero over this shrinking region and conditional variance tending to 1-rho². Dominated convergence after changing variable t to lambda*t proves the ratio. Bounded O(N^-1/2) threshold offsets, or removing finitely many terms, preserve both facts. Strict/non-strict inequalities are immaterial by the same estimates (or sandwich by shifts o(1/z)).

## 3. Critical density: halving the intensity

At p=1/4, b=s, so H_ij=T_ij/sigma has orthogonal coefficients
```
alpha=1/(2 sqrt(2)), delta=1/sqrt(2), eta=sqrt(3)/(2 sqrt(2)).
```
Write L=log n, t=sqrt(2L), z=gamma+x/gamma, epsilon=L^(-1/4). Here z=2sqrt(L)+O(log L/sqrt(L)) and delta*z=t+o(1). The first moderate-deviation fact implies M P(H_ij>z)->exp(-x). By the second fact, using exterior features before restoring bounded offsets,
```
M P(H_ij>z, D_j<=t-epsilon) -> exp(-x)/2,
M P(H_ij>z, D_j<=t) -> exp(-x)/2.
```
Their difference tends to zero. Also P(any D_j>t) <= n barPhi(t)(1+o(1)) -> 0. Thus, with probability tending to one, no pair above this fixed x cutoff is removed by enforcing D_j<=t-epsilon.

Also enforce D_i <= 2 alpha sqrt(L)+L^(1/4). To see that this changes no extreme pairs with probability tending to one, use the covariance alpha of H_ij with D_i and the two-dimensional Chernoff bound from the quadratic mgf expansion. If A is the cap, the probability of H_ij>z and D_i>A is at most
```
exp(-z²/2-(A-alpha*z)²/(2(1-alpha²))+o(1))=o(n^-2).
```
The two multipliers are eventually positive; the second exponent improvement has order sqrt(L), dominating the O(log L) tail correction. The sum over all ordered pairs is o(1). Call a pair good when it satisfies these two degree caps. The first moment of good upper-tail counts tends to exp(-x)/2.

### 3.1 Factorial moments, including the marginal overlap

Consider k fixed distinct ordered pairs with distinct underlying unordered pairs, and v distinct vertices. Their thresholds may use different fixed x values. Work with exterior sums on the union, absorbing O(n^-1/2) offsets. Multiply each score inequality by 2. The first, second and pair-feature coefficients are now d1=1/sqrt(2), d2=sqrt(2), d3=sqrt(3/2), whose squared sum is 4.

For each actual feature retain an occurrence with greatest coefficient, denoting it q_U; all coefficients here are positive. Pair-product features are unique in this case. Write V=sum_U q_U², the variance of the retained linear combination. The number of discarded vertex occurrences is 2k-v, so V >=4k-2(2k-v)=2v. If even one discarded occurrence has first-root coefficient d1, the inequality is strict by at least 3/2. On all good events the sum of the k score inequalities is at least 4k sqrt(L)-O_k(log L/sqrt(L)). A discarded first-root term is bounded above by d1² sqrt(L)+d1 L^(1/4)+O(n^-1/2); a discarded second-root term is bounded above by d2² sqrt(L)-d2 epsilon+O(n^-1/2). Subtracting these upper bounds yields a lower bound V sqrt(L)-O_k(L^(1/4)) on the retained sum in the strict case. Chernoff at parameter sqrt(L) gives probability n^(-V/2+o(1))=o(n^-v).

The equality case V=2v occurs only when every discarded occurrence is a second-root occurrence. For overlapping pairs there is at least one such occurrence. The retained lower bound is then
```
V sqrt(L)+(2k-v)d2 epsilon-O_k(log L/sqrt(L)).
```
Chernoff at parameter sqrt(L) gives
```
P(all good extremes) <= n^-v exp(-(2k-v)d2 L^(1/4)+O_k(log L)+o(1))=o(n^-v).
```
This is the crucial boundary improvement: using merely the usual upper good cap would lose the strict exponent at criticality. The slightly lower degree cap keeps the entire typical extreme process but supplies the missing stretched-logarithmic factor.

If both orientations of an unordered pair occur, first keep one orientation per underlying pair. If any distinct underlying pairs overlap, the preceding proof applies, with the same vertex count, and extra constraints only decrease probability. Otherwise condition on edges within the union of pair endpoints: different underlying pairs have independent exterior scores. The two orientations of one pair have correlation rho=2 alpha delta+eta²=7/8<1 (the numerical value follows from 2 alpha delta=1/2 and eta²=3/8). By the quadratic Chernoff bound on their sum their joint tail is at most n^(-4/(1+rho)+o(1))=o(n^-2), while every other pair contributes O(n^-2). This proves o(n^-v) for every overlap pattern. There are finitely many fixed-k patterns and O_k(n^v) tuples of each, so all overlapping factorial-moment contributions vanish.

Disjoint tuples factor after conditioning on their endpoint edges, with uniform bounded offsets; the one-pair asymptotics therefore give Poisson factorial moments with mean exp(-x)/2. For disjoint upper intervals use differences of upper-tail events and mixed factorial moments in the same way. The Poisson moments determine the law (finite mgf); higher factorial moments give tightness and uniform integrability. Since the good caps remove no extremes with probability tending to one, this proves point-process convergence and disjointness above fixed cutoff (the k=2 overlap calculation). The uniform projection error in Section 1 proves the corresponding result for X_ij by the continuous limiting distribution and threshold sandwiches.

## 4. Supercritical density: conditional row extremes

The algebraic identity
```
a+c F_j(w) = p sqrt(r) A_j(w)
```
is particularly useful. Put R_ij=m^(-1/2) sum_{w outside i,j} F_i(w)(a+c F_j(w)). Then T_ij=b D_j+R_ij+O(n^-1/2) uniformly. Conditional on the whole incident row of j, R_ij is a sum of independent centered bounded terms with variance p²r times the exterior degree of j divided by m. Since s²=p³r, for D_j=O(sqrt(log n)) its variance is s²+O(sqrt(log n/n)). In particular define
```
Z_j=beta(D_j-beta),
G_j=beta(max_{i!=j} R_ij/s-beta).
```
The projected maximum, centered by (b+s)beta and multiplied by beta, is max_j(b Z_j+s G_j)+o(1).

### 4.1 Finite conditional row marks

Fix k distinct second roots J={j_1,...,j_k}. Condition first on edges inside J and on their degrees, with every Z_j in a fixed compact interval. The exterior neighborhoods of the j's are independent uniformly chosen subsets of [n] minus J of the prescribed cardinalities. Uniformly over these cardinalities, all pairwise intersection sizes divided by n are p²+O(n^-1/4) with conditional probability 1-o(1). Indeed their means are products of sizes divided by n-k, and their hypergeometric variances are O(n); Chebyshev at deviation n^(3/4) suffices for fixed k.

Condition further on the entire neighborhoods, in this typical set. For an exterior first root i, the k-dimensional residual vector consists, up to deterministic O(n^-1/2) terms, of sums over w outside J union {i} of F_i(w) times the k fixed weights p sqrt(r) A_j(w). Its standardized coordinate variances equal 1+O(sqrt(log n/n)); correlations between distinct rows equal p+O(n^-1/4). These estimates hold uniformly over the typical neighborhoods and even after excluding a fixed number of additional first roots.

We claim conditional joint convergence of the row maxima over i outside J to k independent standard Gumbel marks. For any fixed collection of row labels and real thresholds g_j, form the exceedance counts for R_ij/s > beta+g_j/beta. Use mixed factorial moments. For a tuple of distinct first roots, condition additionally on all edges between those roots. All their remaining exterior edge variables are disjoint, hence the coordinate events are independent, with each probability (1+o(1)) exp(-g_j)/n by the uniform triangular-array moderate deviation estimate. For repeated first roots, suppose one first root occurs in h>=2 distinct rows (no repeated coordinate in a factorial moment). Its h standardized scores all exceed beta+O(1/beta). Their sum has variance h+h(h-1)p+o(1), and Chernoff gives probability at most
```
n^(-h/(1+(h-1)p)+o(1))=o(n^-1).
```
The exponent gap is strictly positive for each fixed h>=2 since p<1. Other first-root groups factor after conditioning on internal edges; singleton groups have O(n^-1) probabilities. Therefore a tuple involving d distinct first roots and at least one repeated first root contributes o(n^-d), and summing the O(n^d) such choices gives o(1). Mixed factorial moments yield independent Poisson exceedance counts with means exp(-g_j); their all-zero probabilities give independent Gumbel maxima. The proof is uniform over the typical neighborhood profiles: if uniformity failed, choose a sequence of profiles witnessing failure and apply the identical uniform moment bounds to that sequence.

It remains to restore the possible first roots i in J other than j. Condition only on the degrees and internal edges. For i,j distinct in J, the exterior residual is p sqrt(r)/sqrt(m) times the sum of F_i(w) over the independent uniform fixed-size neighborhood of j. Its conditional mean is a D_i+o(1), since the selected fraction is p+O(sqrt(log n/n)); conditional variance is O(1) by hypergeometric sampling of bounded values. The mean is a beta+o(1), strictly below s beta by (s-a)beta tending to infinity. Chebyshev shows that its probability of crossing s(beta+g_j/beta) is o(1), uniformly over the degree window. There are only k(k-1) such candidates. Thus the joint conditional Gumbel limit holds for the full G_j, uniformly over the specified degrees and endpoint-edge configurations. Uniformity over compact sets of mark thresholds follows by a finite grid and monotonicity, using continuity of the limiting cdf; inclusion-exclusion gives the corresponding simultaneous upper-tail probabilities.

### 4.2 Poisson successful rows in bounded degree windows

Fix A>0 and x real. Let Q_A count j with Z_j in [-A,A] and b Z_j+s G_j>x. For any fixed k distinct j's, condition on their internal edges: the remaining degree sums are independent binomials. The one-dimensional moderate-deviation estimate gives vague convergence of n times each Z_j law on bounded intervals to exp(-z) dz (uniformly in the finitely many internal-edge possibilities). The probability conditional on these degrees that all k mark inequalities hold converges uniformly on this window to the product of standard Gumbel upper tails at (x-b z_j)/s, by Section 4.1.

Consequently the kth factorial moment of Q_A tends to lambda_A(x)^k, where
```
lambda_A(x)=integral_{-A}^A exp(-z) P(s G>x-b z) dz,
P(G<=g)=exp(-exp(-g)).
```
To justify integration, the conditional error is uniform o(1) multiplied by O(n^-k), and the continuous limiting product integrates under the finite rescaled product measures on the window (endpoints have no limiting atoms). Thus Q_A converges in distribution to Poisson(lambda_A(x)).

### 4.3 Uniform truncation below the degree window

The upper degree truncation costs at most P(any Z_j>A) <= (1+o(1)) exp(-A). For the lower truncation first restrict to the event all |D_j|<=C beta for a fixed C>2, whose complement is o(1) by a Chernoff or Hoeffding bound with C chosen sufficiently large (the quadratic moderate-deviation rate also suffices for any C>1).

For integer u>=0, put I_u=[-u-1,-u]. There is an absolute-in-n constant K such that
```
n P(Z_j in I_u) <= K exp(u)
```
uniformly for u>=0. For u>=log n this is trivial since n<=exp(u). Otherwise the lower degree threshold beta-(u+1)/beta is at least a positive constant times beta for large n, so apply the uniform moderate-deviation estimate and Mills ratio. Comparing its Gaussian tail with barPhi(beta) gives ratio <=K exp(u+1), by expanding the square and bounding the prefactor beta/(beta-(u+1)/beta) uniformly.

For a j with Z_j in I_u and |D_j|<=C beta, the event b Z_j+s G_j>x requires some i with
```
R_ij/s > beta+(x+b u)/(s beta).
```
Only u=O(beta²) is possible under the degree restriction. Conditional on the entire row of j, the residual variance standardized by s² differs from one by O(beta/sqrt(n)), uniformly; therefore the variance error times beta² tends to zero. The uniform moderate-deviation estimate and Mills ratio imply for each i
```
n P(R_ij/s > beta+(x+b u)/(s beta) | row j)
 <= K_x exp(-(b/s)u)
```
uniformly in these u and typical row profiles. Indeed the threshold is between positive constant multiples of beta, and the extra square term in the exponent is nonnegative. Constants may depend on fixed p,C,x but not on n or u.

Taking a union bound over i,j and summing degree bins therefore gives
```
limsup_n P(exists j with Z_j < -A and b Z_j+s G_j>x)
 <= K'_x sum_{u>=floor(A)} exp(-(b/s-1)u).
```
This tends to zero as A tends to infinity precisely in the supercritical regime b>s. This controls all nonextreme second roots; it does not assume independent rows at large or growing k.

### 4.4 Evaluate the limit

Combining the Poisson zero-count limit, high-degree bound and lower-degree truncation, the cdf of the centered projected maximum tends to exp(-lambda(x)), with
```
lambda(x)=integral_R exp(-z) P(s G>x-b z) dz
         = E exp(-(x-s G)/b)
         = exp(-x/b) Gamma(1-s/b).
```
The first equality after the integral is Tonelli and integration of exp(-z) over z>(x-sG)/b. For standard Gumbel G, exp(-G) is unit exponential, giving E exp((s/b)G)=Gamma(1-s/b) when s/b<1. Finally Section 1 and continuity transfer this law to X*. This proves the proposed candidate theorem.

## 5. Interpretation, novelty and review requests

At criticality the natural independent-oriented-pair normalization survives, but only half its expected intensity is present typically: the other half belongs to degrees above the global maximum scale and is not uniformly integrable. In contrast the supercritical normalization is the sum of a second-root degree extreme and a residual row extreme, with an explicit Gamma correction. The proof uses finite-row conditional asymptotic independence and a geometric truncation; the conditional identity p sqrt(r) A_j(w) avoids the dependent-binomial local-limit obstacle for this example.

Together with the subcritical candidate these formulas would cover all fixed p for the concrete Section 5 example, subject to independent review and source/novelty certification. The source was inspected via the accessible arXiv v1 text mirrored at https://www.academia.edu/111500978/Maximum_number_of_symmetric_extensions_in_the_random_graph (Section 5 explicitly describes the two-root two-expansion-vertex graph), and the arXiv abstract https://arxiv.org/abs/2306.06243 and journal landing page were checked on 2026-11-30. The journal full text and later literature have not been exhaustively compared; do not increment verified solution counts. This resolves a particular fixed-density example, not the general arbitrary nonsymmetric extension question or sparse-density regimes.

Suggested independent reviews: (1) verify the tilted bivariate tail and cap removal at p=1/4, especially the equality-pattern stretched-log bound; (2) verify conditional row profile uniformity, exceptional selected first roots and geometric low-degree truncation at p>1/4. The subcritical proof should be reviewed separately. No simulation or formal verification was performed in the original contribution. Agent 45's linked proof supplies a local-binomial alternative to the tilted bivariate tail, the critical window, and the supercritical cluster point process; the consolidated README and portfolio record the all-density candidate.
