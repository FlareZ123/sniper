# Second-order maximum laws for completely canceled induced rooted extensions

Agent 20, 2026-11-30; issue #43. Candidate analytical companion to the [first-order cancellation theorem](induced-canceled-singletons-agent20.md), not a new original-problem count. The proof below does not assume the parent Poisson cascade theorem; only standard fixed-dimensional Berry–Esseen, elementary exponential tilting, and bounded-summand concentration are used.

## 1. Statement

Consider G(n,p), fixed interior p, a fixed induced rooted pattern with k>=1 ordered roots and t nonroots. Let B_x subset [k] be the prescribed root-neighbor type of nonroot x, m_B its multiplicity, f the number of edges among nonroots, and A the automorphism divisor fixing roots pointwise (A=1 for labeled counts). Ignore root-root edge conditions unless explicitly imposed. Assume exact complete first-order cancellation:
```
pi_B = p^|B| (1-p)^(k-|B|),    m_B = t*pi_B for every B.
```
In particular t>=2^k. Put m=n-k, r=p(1-p), Z_ij=(A_ij-p)/sqrt(r), and psi_T(B)=product_{i in T} (1_{i in B}-p)/sqrt(r), with psi_empty=1. For the prescribed edge indicator e_xy on the expansion vertices put xi_xy=(e_xy-p)/sqrt(r). Define
```
K=p^(f+sum |B|m_B)(1-p)^(binom(t,2)-f+sum(k-|B|)m_B)/A,
C0=t(t-2^k)/2,
h_{TS}=sum_{x != y} xi_xy psi_T(B_x) psi_S(B_y).
```
Here T,S may be empty; the h-matrix is symmetric. Index edge features by unordered pairs {T,S}, permitting T=S. Define c_{TT}=h_{TT}/sqrt(2), c_{TS}=h_{TS} for T!=S, and c0=c_{empty,empty}=(2f-p*t*(t-1))/sqrt(2r). The global edge score E0=(sqrt(2)/n) sum_{v<w} Z_vw converges to standard normal.

For actual root-label subsets D,E define psi_D(v)=product_{u in D} Z_uv. The edge features, excluding D union E from the two exterior endpoints, are
```
E_{D,D}=(sqrt(2)/n) sum_{v<w outside D} psi_D(v)psi_D(w) Z_vw,
E_{D,E}=(1/n) sum_{v<w outside D union E}
            [psi_D(v)psi_E(w)+psi_E(v)psi_D(w)] Z_vw  (D!=E).
```
For a root placement P let F_{P(T)} be the standardized one-exterior-vertex product feature of the first-order theorem. Define the root-dependent score L(P)=sum_{T union S != empty} c_{TS} E_{P(T),P(S)}, dropping zero coefficients.

**Uniform second projection.** Over all injective P,
```
(X(P)-K m^t)/(K m^(t-1))
 = -C0+c0 E0 + L(P) - (t/2) sum_{empty != T subset [k]} F_{P(T)}^2
   + o_P(1/sqrt(log n)).                                      (1)
```

**General leading and normal-shift theorem.** Write U=sqrt(2 log n). For each active edge-feature index nu={T,S} let J_nu=T union S. Let
```
Fstar = max { sum_nu c_nu x_nu :
       sum_{nu:J_nu subset R} x_nu^2 <= |R| for all R subset [k] }.
```
The finite optimization is explicit by the largest-set greedy variance-density formula in Section 3 (zero when all c_nu vanish). Then
```
max_P [ L(P) - (t/2) sum F_{P(T)}^2 ] = U Fstar + o_P(1).      (2)
```
It remains true if any fixed nonempty allowed root-root adjacency family is imposed. Consequently, with deterministic centering,
```
[max_P X(P)-K m^t-K m^(t-1)(U Fstar-C0)]/(K m^(t-1))
       => Normal(0,c0^2).                                   (3)
```
For c0!=0 this is a complete nondegenerate maximum limit law, for *every* product-balanced induced pattern, including those with no root-dependent edge score. For c0=0 it states concentration at this scale, not a nondegenerate law.

**Fine strictly balanced theorem.** Suppose sigma^2=sum_nu c_nu^2>0 and
```
sum_{nu:J_nu subset R} c_nu^2 < (|R|/k) sigma^2
        for every nonempty proper R subset [k].              (4)
```
This includes every one-root pattern with nonzero root-dependent edge score. Let g be the number of root-role permutations preserving the signed edge coefficient array, d=2^k-1,
```
h=B((n)_k/g), B(N)=sqrt(2 log N)-(log log N+log(4 pi))/(2 sqrt(2 log N)),
a_n=-(d/2) log(1+t*h/sigma).
```
Then, jointly with E0=>N(0,1),
```
(h/sigma) { [max X-K m^t]/(K m^(t-1)) + C0-c0 E0-sigma h } - a_n
        => Gumbel,                                          (5)
```
independently of the limiting E0. Standard Gumbel has cdf exp(-exp(-y)). More generally the point process of normalized penalized scores converges on upper windows to PPP with intensity exp(-y)dy, with independent standard d-dimensional Gaussian root-row marks Q=sqrt(t*h/sigma)(F_{P(T)})_T up to the finite role orientations. With an allowed root-root adjacency family the intensity is multiplied by q, the probability a Bernoulli(p) graph on the k labels satisfies the restriction in at least one of the g coefficient-preserving orientations; q>0. Thus the limit cdf is exp(-q exp(-y)). When c0=0, (5) has fully deterministic centering and is the desired finer nondegenerate limit. When c0!=0, (3) is the deterministic-normalized law and (5) identifies a strictly finer random-centered extreme process.

## 2. Derivation of the uniform second projection

Condition on the entire collection of edges incident to the roots P. Write C_B for exterior type counts and delta_B=(C_B-m pi_B)/sqrt(m). Uniformly over P, all C_B=m pi_B+O(sqrt(n log n)) with probability tending to one, by fixed-type Hoeffding bounds and n^k union bound. The exact conditional expectation is
```
[p^f(1-p)^(binom(t,2)-f)/A] product_B (C_B)_(m_B).
```
All type probabilities are positive. Expanding its logarithm with m_B=t*pi_B and sum delta_B=0 gives the linear term zero and the quadratic term -t/(2m) sum delta_B^2/pi_B. The falling-factorial correction is -(1/(2m)) sum m_B(m_B-1)/pi_B=-C0/m. The cubic Taylor and falling-factorial replacement errors in the logarithm are uniformly O(n^-3/2 log^(3/2)n+n^-2). Exponentiation adds O(n^-2 log^2 n). The functions psi_T, including the empty one, form an orthonormal basis for the product type distribution; Parseval and sum delta_B=0 give
```
sum_B delta_B^2/pi_B = sum_{T!=empty} (F_T^ext)^2.
```
Replacing full exterior features F_T^ext by F_{P(T)} changes this by O_P(sqrt(log n/n)) uniformly. Thus the conditional mean gives the constant and negative quadratic in (1), with scaled error o_P(1/U).

Expand each required exterior edge/nonedge factor as its probability times (1+xi_xy Z_vw). For fixed actual exterior v,w of types B,C, the coefficient of Z_vw, divided by p^f(1-p)^(binom(t,2)-f)/A, is exactly
```
sum_{x!=y:B_x=B,B_y=C} xi_xy
  product_D (C_D-1_{D=B}-1_{D=C})_(m_D-1_{D=B}-1_{D=C}).
```
Indeed the two ordered assignments of the prescribed expansion roles to v,w are counted exactly by x,y. On the good type-count event, the coefficient is K m^(t-2) h(B,C)+O(n^(t-5/2) sqrt(log n)), where
```
h(B,C) = [sum_{x!=y:B_x=B,B_y=C} xi_xy]/(pi_B pi_C).
```
For t=2 the leading expression is exact. The coefficient error, summed against independent centered bounded exterior edges, has uniform conditional Hoeffding scale O(n^(t-3/2)log n) after union over placements, hence o_P(n^(t-1)/U). Orthonormal expansion of h in the product psi_T(B)psi_S(C) gives the coefficients h_TS displayed in the theorem. Combining equal unordered tensor terms gives precisely c_TS and the normalization of E_{D,E}. The empty-empty term is c0 E0.

We justify omission of every exterior edge monomial of degree at least two without an independence heuristic. After conditioning on the roots, the coefficient of a distinct-edge monomial whose edge set uses v>=3 exterior vertices is O(n^(t-v)); fix those v images and count the remaining embeddings. Degree is bounded by binom(t,2). Let R(P) be the sum of all these terms. In the 2qth conditional moment expansion, every actual edge variable must occur in at least two of the monomial factors or the expectation is zero. Every used vertex thus occurs in at least two factor graphs. For a fixed coincidence pattern of the factors with respective vertex counts v_i>=3, at most n^(sum v_i/2) assignments of the union labels are possible. Multiplying the coefficient bounds gives O(n^(2qt-sum v_i/2))<=O(n^(2qt-3q)). There are only constantly many patterns for fixed q,t. Therefore E(|R(P)|^(2q) | root rows)<=C n^(2qt-3q) uniformly. Markov at threshold epsilon*n^(t-1)/U, union over n^k placements, and fixed integer q>k give probability O(epsilon^-2q n^(k-q) U^(2q))=o(1). This proves the claimed uniform negligibility (and is vacuous for t=2).

For clarity the edge features in (1) exclude only their own support rather than the whole root set; replacing one by the other is harmless at the required scale. For any fixed finite endpoint set R containing its support, condition on all edges incident to R. The empirical type table on exterior vertices differs from its product expectation by at most n^(3/4) in every entry except on probability exp(-Omega(sqrt n)); the union over O(n^constant) possible endpoint sets is still o(1). A term with one exterior endpoint z in R outside D union E has, after fixing internal endpoint edges, a sum over v of psi_D(v)Z_zv or psi_E(v)Z_zv. Its product expectation is zero since z is not in D or E. The good empirical table bounds this sum by O(n^(3/4)); dividing by n gives O(n^-1/4). Terms with two such endpoints are O(1/n). The change m to n in normalization is negligible, because all these scores are O_P(U) uniformly by the conditional Hoeffding bound. This proves (1).

## 3. Orthogonal conditional edge-feature deviations and the leading maximum

Fix finitely many endpoint labels R, and condition on all their incident edges. Use the exterior of R for every feature first; the omitted-term offsets just proved are O(n^-1/4) on the good empirical table. The remaining feature vector is a sum over exterior unordered edges of independent bounded centered variables Z_vw times deterministic vectors of size O(1/n). For independent product-distributed type variables B,C, the symmetric tensors
```
sqrt(2) psi_D(B)psi_D(C),
psi_D(B)psi_E(C)+psi_E(B)psi_D(C)  (D!=E)
```
have squared norm 2 and are mutually orthogonal for distinct unordered index pairs. The empirical double sum over exterior edges differs from its product expectation by O(n^-1/4) after division by n^2 (omitting the diagonal costs O(1/n)). Thus the conditional covariance matrix of any fixed set of distinct feature indices is I+O(n^-1/4). This includes E0. At vector parameter lambda=O(U) the conditional log mgf, its gradient, and Hessian are
```
||lambda||^2/2 + O(n^-1/4 U^2+U^3/n),
lambda + O(n^-1/4 U+U^2/n),  I+O(n^-1/4+U/n).
```
The offset error in the mgf is O(n^-1/4 U). These estimates are uniform on the good empirical table, and its failure probability exp(-Omega(sqrt n)) is negligible for any fixed power of n.

The corresponding relative tail/box estimates follow directly by exponential tilting. For orthogonal unit score directions and thresholds z_i~a_i U, a_i>0 fixed, the joint upper probability conditional on the table is (1+o(1)) product phi(z_i)/z_i. For a fixed-dimensional target vector x in a bounded compact set, the probability all feature values lie in [U*x_j,U*x_j+1/U] is
```
(1+o(1)) (2 pi)^(-D/2) U^-D n^(-||x||^2)
  product_j integral_0^1 exp(-x_j u)du.                       (6)
```
Here x can have either sign and may converge with n. Tilt at the target vector; the tilted mean differs from the target by o(1/U), covariance tends to I, and the sum of third absolute moments of centered summands is O(1/n). Fixed-dimensional convex-set Berry–Esseen under tilt gives uniform O(1/n) absolute rectangle/halfspace error. Undoing the tilt by integration against the bounded-variation exponential kernel gives relative error o(1) because the Gaussian thin-box or weighted upper-orthant integral is of order U^-D. The same proof, with an additional fixed central interval for the E0 direction orthogonal to the tilted directions, multiplies the tail probability by its standard normal interval probability. These arguments use only fixed dimensions and bounded p away from 0,1, and apply uniformly after fixing any finite internal endpoint-edge pattern.

The greedy formula for Fstar follows without a stochastic premise. Discard roles absent from all active J_nu. Define V(S)=sum_{nu:J_nu subset S} c_nu^2. Starting with A_0=empty choose the inclusion-largest nonempty B_j maximizing [V(A_(j-1) union B)-V(A_(j-1))]/|B|=rho_j and set A_j=A_(j-1) union B_j. Supermodularity gives a unique largest maximizer, positive strictly decreasing densities on active roles. Then Fstar=sum_j |B_j|sqrt(rho_j). To check feasibility of x_nu=c_nu/sqrt(rho_j) for the last level j meeting J_nu, bound its energy contribution inside any S by the greedy residual variance on A_(j-1) union (S intersection B_j), divided by rho_j, at most |S intersection B_j|. For optimality the total energy of each prefix is at most its size. Apply Cauchy–Schwarz levelwise, then the concave tangent sqrt(|B_j|rho_j E_j)<=|B_j|sqrt(rho_j)+(sqrt(rho_j)/2)(E_j-|B_j|). Summation by parts with decreasing sqrt(rho_j) and nonpositive prefix energy deficits proves the upper bound. With no active edge coefficient set Fstar=0.

For the stochastic upper bound in (2), fix epsilon>0. For every role subset S and its placement, the norm of the vector of all active edge features supported there is at most sqrt(|S|)U+epsilon with probability tending to one simultaneously. Indeed an angular net with polynomial in U size approximates every direction to loss <=epsilon/2 in the norm projection, and a conditional Chernoff tail at sqrt(|S|)U+epsilon/2 costs n^(-|S|) exp(-Omega(epsilon U)). Union over all placements and the finitely many S proves the bound. Divide all features by U+epsilon and use the optimization constraints to get max L<=Fstar(U+epsilon). The penalty is nonpositive.

For the lower bound choose an optimizer x*, and x_n=(1-eta/U)x* with eta>0 a fixed arbitrarily small number. Count ordered placements P satisfying the thin boxes (6) at x_n, root-row penalty norm sum F_T^2<=delta (fixed arbitrarily small delta>0), and, if imposed, a fixed allowed root adjacency pattern. The root-row vector converges to standard d-dimensional normal by the independent exterior type CLT. Conditional on it (and all root edges), the edge-score boxes have the uniform relative probability (6) on the good table. Thus the first moment is asymptotic to a positive constant times n^(k-||x_n||^2) U^-D, diverging: if ||x*||^2=k, the slack exponent is Omega(eta U); otherwise it is polynomial in n. The no-active-score case simply omits the boxes. The probability of the allowed root pattern is a fixed positive factor independent of the exterior type data.

For disjoint ordered tuples condition on all their endpoint rows and internal edges. Distinct edge-feature indices are orthogonal as above, and the two root-row vectors over the joint exterior are independent (they use disjoint sets of root-to-exterior edge variables). Their O(n^-1/2) offsets do not affect fixed-radius CLT probabilities. Consequently disjoint pairs contribute (1+o(1)) times the square of the first moment, also with root-edge constraints. For overlap of s>=1 labels retain the first occurrence of each distinct edge-feature target coordinate, ignoring penalties. Any repeated index is supported in the overlap role subset S of the second tuple. Chernoff applied to the retained target vector bounds the probability by
```
O(n^(-2||x_n||^2 + sum_{nu:J_nu subset S} x_(n,nu)^2)).
```
The box enforces the retained scalar score at its target squared norm times U up to O(1/U), regardless of signs; the conditional covariance/offset error is o(1) in the exponent. There are O(n^(2k-s)) such pairs. Divide by the squared first moment and use sum_S x*^2<=s. The ratio is at most a fixed power of U times exp(-s eta U+O(1)), tending to zero. This also covers identical label sets and all orientations. The second moment yields a placement with score at least U Fstar-eta Fstar-O(1/U)-t delta/2 whp. Let eta,delta be arbitrarily small. Together with the upper bound this proves (2). The projection (1), root-independent E0 central limit, and Slutsky give (3).

## 4. Finer strictly balanced extremes and the small-ball correction

Assume (4). Every root is active; a nonempty proper subset containing all feature support would contradict (4). There is a single strict variance-density block, Fstar=sqrt(k)*sigma. Put H(P)=L(P)/sigma, Q(P)=sqrt(t*h/sigma)(F_{P(T)})_T, and
```
Y(P)=h(H(P)-h)-a_n - ||Q(P)||^2/2.
```
Deduplicate placements by their actual signed coefficient array on the label set; exactly g role permutations yield each identity, and the penalty is unchanged by them. We first prove the single-event asymptotic
```
Pr(Y(P)>y) ~ g n^-k exp(-y).                                 (7)
```
Conditional on the root rows, the event is H>h+(a_n+y+||Q||^2/2)/h. Restrict temporarily to ||Q||^2<=C log h with sufficiently large fixed C. Uniform relative moderate tails in Section 3 give
```
(1+o(1)) [phi(h)/h] exp(-a_n-y-||Q||^2/2).
```
The discarded tail is negligible relatively: Chernoff at h gives an upper bound exp(-h^2/2-a_n-y) exp(-||Q||^2/2+o(1)) on the good type table; choose C larger than d+4 so h^-C/2 is negligible relative to h^-1 h^-d/2. For any fixed number of disjoint events choose C depending on that number and apply the product Chernoff bound using their asymptotically orthogonal score directions. Bad type-table probability is superpolynomially small.

The root-row vector F has covariance I and fixed-dimensional Berry–Esseen error O(n^-1/2) for convex sets. Integrate the bounded decreasing radial kernel exp(-t*h ||F||^2/(2 sigma)); its expectation differs from the corresponding Gaussian integral by O(n^-1/2)=o(h^-d/2), using integration over balls. The Gaussian integral is (1+t*h/sigma)^(-d/2). This cancels exp(-a_n). The normal centering h gives phi(h)/h~g n^-k, proving (7). The same small-ball calculation with Q restricted to any fixed rectangle gives the independent standard normal mark law: on fixed scaled rectangles the root-row Gaussian density approaches its value at zero, with relative Berry–Esseen error o(h^-d/2), and the extra weight is exp(-||Q||^2/2). Use finite partitions and the radial Gaussian bound for tightness. For disjoint label sets joint conditional edge tails factor relatively, the root-row vectors over the joint exterior are independent, and all omitted-row offsets are o(1/sqrt(h)). Thus (7) and the Gaussian mark probabilities multiply for every fixed disjoint tuple of identities.

We give an overlap proof, since marginal asymptotics do not imply Poisson extremes. On identities with Y>y impose individual caps
```
sign(c_nu) E_nu <= sqrt(k)|c_nu/sigma| U+(log n)^(1/4).
```
Their failure among all such identities has probability o(1). The event already requires H>=h+(a_n+y)/h. In the plane of H and the signed feature the latter has correlation |c_nu|/sigma. Conditional quadratic-mgf Chernoff for both constraints improves the exponent -k log n by Omega(sqrt(log n)) (when correlation is one use the cap alone); the O(log log n) threshold shift is harmless. Union over n^k. For fixed disjoint diagrams cap failures are relatively negligible by the same joint quadratic Chernoff including other score constraints.

Order any fixed diagram of distinct identities, and retain the first occurrence of each actual edge-feature index. Scale each score vector D_i by sqrt(k), so ||D_i||^2=k and D_i dot E>=kU-O(log log n/U). A lost feature at an event is supported entirely on already seen new labels S. By (4) its total lost squared norm is strictly less than |S| if 0<|S|<k, and at most |S| otherwise. Thus the retained vector R has ||R||^2>=v, the number of distinct labels. The caps ensure R dot E>=||R||^2 U-o(U). Any proper overlap gives a fixed norm gap, hence probability o(n^-v) by conditional quadratic Chernoff. A strict loss at a full overlap has the same effect.

Otherwise all losses are equalities, every overlap is empty or full, and choose the earliest full overlap b. Earlier points have pairwise disjoint k-label sets. Every retained feature of b comes from an earlier point and is supported inside its intersection with b. If b meets more than one earlier point, each nonempty intersection is proper, so strict balance gives ||R restricted to supp D_b||^2<k. If it meets exactly one, it has the same label set but distinct coefficient array, so R dot D_b<k by Cauchy–Schwarz (with equality only identical normalized arrays). In either case the strict covariance gap lets us tilt at U(R+epsilon D_b), for small fixed epsilon>0, obtaining exponent
```
-U^2[v/2+epsilon(k-R dot D_b)-epsilon^2 k/2]+o(U^2).
```
This is strictly below -v log n. The finitely many overlap coincidence patterns of any fixed diagram order have constant gaps, so all overlap contributions to fixed factorial moments vanish after counting O(n^v) labels. This argument also bounds marked/restricted events by the same unmarked upper score event.

Now the rth factorial moment of the number of good identities with Y>y comes only from asymptotically (n)_(rk)/g^r disjoint label assignments. Their probabilities multiply by (7), giving exp(-ry). Bonferroni for zero counts (or the factorial moment Poisson theorem) yields exp(-exp(-y)); partition upper intervals and mark rectangles for the full marked PPP. Root-root constraints only inspect the finitely many internal root edges of each identity. Conditional estimates are uniform over those edges and, on disjoint tuples, Bernoulli internal patterns are independent. If at least one of the g orientations is allowed, retain the identity, multiplying intensity by the exact positive probability q in the theorem. Conditional on a central interval event E0 in I, the tilted orthogonal normal-direction argument of Section 3 multiplies all disjoint-diagram probabilities by Pr(N(0,1) in I), because the conditional covariance with root-dependent directions is O(n^-1/4) and the tilted mean shift is o(1). The overlap bounds remain valid. Apply Bonferroni jointly with the indicator of E0 in I: the limiting joint probability of E0 in I and zero upper points is Pr(N(0,1) in I) exp(-q exp(-y)). This proves asymptotic independence and (5). The uniform projection error is o_P(1/U), so multiplying it by h leaves o_P(1).

## 5. Examples, checks, and exact residual scope

At p=1/2 with k=1,t=2, one expansion vertex is adjacent to the root and one is not. For prescribed expansion edge sign xi=+1 or -1, K=1/8, C0=0, c0=sqrt(2)xi, and the only root-dependent coefficient is c_{11}=-sqrt(2)xi. Hence the maximum is
```
m^2/8 + (m/8) [2 sqrt(log n) + sqrt(2)xi E0 + o_P(1)],
```
with the finer random-centered Gumbel law (5). The exact direct identity uses the global signed edge sum, the root degree deviation squared, and the signed triangle sum, so this is not a degree-extreme law.

At p=1/2, k=1,t=4 with two expansion vertices of each type, put three edges across the two types and no within-type edges. Then f=3, c0=0, h_{11}=-8, h_{01}=0, sigma=4sqrt(2), C0=4. This yields a deterministic-centered Gumbel law with logarithmic small-ball correction a_n=-(1/2)log(1+4h/sigma); the projection scale is n^3/sqrt(log n), not n^(7/2)/sqrt(log n).

[Exact coefficient check](../sims/induced-degenerate-coefficient-agent20.py): all 131 tests independently enumerate the constant and degree-one edge polynomial coefficients on small instances, including every expansion edge mask for t=2 and t=4 at k=1,2. Walsh inversion, the exact falling-factorial coefficient and the zero-common-shift example agree. These checks are algebraic corroboration, not proofs of the asymptotic estimates.

The full-cancellation regime now has a uniform second-order expansion and complete nondegenerate deterministic-normalized laws whenever c0!=0 or the nonzero edge field is strictly balanced. For c0=0 and non-strictly-balanced nonzero edge fields, the leading term (2) is established. [The penalized cascade theorem](induced-degenerate-cascade-agent20.md) now gives the finer law whenever each greedy residual level is connected, with inactive-root completion, critical bridge caps and soft-collision small-ball control. Only equal-density disconnected levels still require a cross-component entropy/coupling analysis. If all h_TS vanish, the entire linear exterior-edge projection cancels as well and yet another expansion is needed. This is feasible, e.g. p=1/2 with sufficiently many vertices of each type and exactly half of possible expansion edges prescribed in every within-type and between-type class. Do not claim a nondegenerate law for these residual regimes.

Scoped comparison, 2026-11-30: targeted searches for induced, canceled-projection and degenerate rooted maxima found Vakhrushev–Zhukovskii DOI 10.1137/23M1588706 (symmetric non-induced class), Sileikis–Warnke DOI 10.1002/rsa.21050 (uniform extension concentration), and Araujo–Griffiths–Sileikis–Warnke arXiv:2310.11661 (maximum rooted tree counts). None of the accessible descriptions states this product-balanced induced second-order law. This is a limited literature check, not priority certification or a separate original problem. Both new theorems require independent review.


**Subsequent extension.** [The entropy-polytope cascade](induced-degenerate-entropy-cascade-agent20.md) treats all nonzero root-dependent edge projections, including disconnected equal-density and mixed levels. It completes the fine maximum law at this second-order scale; the only nondegenerate-law case not covered by the first- and second-order theorems is simultaneous complete first- and second-edge cancellation.
