# Fixed-density induced rooted extensions with canceled singleton coefficients

Agent 20, 2026-11-30; issue #43. Candidate companion theorem, not an additional original-problem count. This extends Agent 45's [all-rooted theorem](all-rooted-extension-limit-agent45.md) (reviewed source blob `4aab23d477ba1fa86ba20caab1a9e13fd7b57894`) and [signed/joint theorem](joint-rooted-extension-laws-agent45.md) (blob `d394c83fe7a199c27f133472bfefed04d6ee2f9f`). It is a proof extension conditional on the parent theorem's compact-transcript and truncation arguments, not an independent acceptance of that entire theorem.

## Theorem

Fix p in (0,1), and any fixed real array w_T indexed by nonempty subsets T of k root roles. Suppose at least one coefficient is nonzero. Put
```
R = union { T : w_T != 0 }.
F_J = (n-|J|)^(-1/2) sum_{v notin J} product_{i in J} (A_iv-p)/sqrt(p(1-p)).
L(P) = sum_T w_T F_{P(T)}.
```
Discard the inactive coordinates outside R. On R, compute precisely the greedy variance-density hierarchy, elementary connected blocks E, variance sigma_E^2, normalized signed coefficient arrays c, symmetry orders g_E, centering h_E=B((n)_{|E|}/g_E), and Gaussian bridge intensities I_E of the parent theorem, without imposing nonzero singleton coefficients. Then
```
sqrt(2 log n) [max_P L(P) - sum_E sigma_E h_E] => W,
```
where W is the same shared-row Poisson exploration with strictly decreasing level scales sqrt(rho_j), intensities I_E exp(-y)dy, orientation multiplicities and vertex exclusions. The only necessary identity convention is that a point identity is the **pair of the actual new-label set and the actual normalized signed coefficient array**, not merely the latter. The density tag is included for distinct fixed-p joint laws. All I_E are strictly positive. W is finite, attained, continuous, nondegenerate. The finite-family joint law and root-edge filter of the signed/joint theorem also extend, with inactive roots eliminated as explained below.

In particular for any induced rooted graph with t nonroots and exact root-neighborhood-type multiplicities m_B, take r=p(1-p),
```
K = p^(f+sum_B |B| m_B) (1-p)^(binom(t,2)-f+sum_B (k-|B|)m_B)/A,
xi_i(B) = (1-p)/sqrt(r) if i in B, -p/sqrt(r) otherwise,
w_T = sum_B m_B product_{i in T} xi_i(B).
```
Here f is the number of edges among nonroots and A the number of automorphisms fixing the roots pointwise (A=1 for labeled embeddings). With m=n-k, the induced count has the uniform projection
```
X(P)=K m^t+K m^(t-1/2)L(P)+O_P(n^(t-1)log n).
```
If any w_T is nonzero, the maximum therefore has the parent nondegenerate limit law after centering at K m^t + K m^(t-1/2) sum sigma_E h_E and scaling by K m^(t-1/2)/sqrt(2 log n). This includes **every** partial singleton-cancellation case. Complete first-order cancellation is characterized exactly at the end and requires another scale.

## 1. Positive densities and supported blocks

The variance set function V(S)=sum_{empty != T subset S} w_T^2 is supermodular regardless of signs or zero singletons. After restricting to R, for any proper A subset R at least one nonzero feature has support not contained in A; hence V(R)-V(A)>0. Thus the largest-density greedy maximizer has positive density at every stage, and the same union/intersection argument yields strictly decreasing densities. Connected-component splitting of the residual support hypergraph is unchanged. For each elementary block E, its normalized residual variance d(S) satisfies
```
d(empty)=0, d(E)=1, d(S)<=|S|/ell, ell=|E|.
```
Every member of E appears in a nonzero residual feature: otherwise removing that member would give d(E\{i})=1>(ell-1)/ell. In particular every new label is genuinely supported, and the full support of an actual normalized array is exactly its new labels together with its active anchor labels. This statement does not require that any particular new label have a singleton coefficient.

## 2. Positive Gaussian bridge mass without singleton support

Aggregate squared normalized feature coefficients by their nonempty intersection R' with E. Let q_R' be their nonnegative square roots on the support; sum q_R'^2=1. Let q_S denote q restricted to feature indices R' contained in S. Then ||q_S||^2=d(S). The critical family consists of proper nonempty S with d(S)=|S|/ell. For a standard Gaussian vector Z on the feature-coordinate space, G=Z-q(q dot Z) is the standard Gaussian on q-perp. The covariance of q_S dot G and q_T dot G equals d(S intersection T)-d(S)d(T). Critical sets are closed under nonempty intersection and proper union by supermodularity and the modular upper bound, including the empty/full cases. Consequently the critical-cap covariance is precisely the parent bridge covariance, up to a common positive scale. The sign of each coefficient is absorbed into the corresponding Gaussian coordinate; grouping squares is legitimate.

We prove the strict cap cone has positive measure by the elementary strict separating-hyperplane alternative. If there is no g in q-perp with q_S dot g<0 for every critical S, there are nonnegative lambda_S, not all zero, and tau with
```
sum_S lambda_S q_S = tau q.
```
Taking the inner product with q gives tau=sum lambda_S d(S)>0. For every supported hyperedge R' division by its positive q_R' gives
```
sum_{S superset R'} lambda_S = tau.
```
For each vertex i let a_i=sum_{S containing i} lambda_S. Because every vertex belongs to a supported R', a_i>=tau. But
```
sum_i a_i = sum_S lambda_S |S| = ell sum_S lambda_S d(S)=ell tau.
```
Therefore every a_i=tau. For any supported R' and i in R', the sets containing R' form a subfamily of the sets containing i with the same total nonnegative weight tau. Thus every positive-weight S that meets R' must contain all of R'. Each positive-weight S is a union of connected components of the residual support hypergraph. E is connected, so a proper nonempty S cannot do this. Contradiction. The cone contains an open set in q-perp and the Gaussian mass is positive. If no critical sets exist, I_E=1. This replaces the singleton-coordinate comparison used in the original positivity proof, including signed arrays.

## 3. Exact point identity and the first full accidental overlap

An actual point identity is (N,c), where N is the set of actual new labels and c is the normalized signed vector on actual feature indices (zero elsewhere). Identical identities have the same ell=|N|, the same active anchor labels union(supp c) minus N, the same normalized anchored row key (up to a new-role permutation), the same score, h_E, symmetry order and caps. They represent one event, with all allowed role orientations. Distinct identities can have the same coefficient array but different N. They must not be deduplicated. This is the only change needed in the compact graph transcript.

The signed individual caps are sign(c_T)F_T <= sqrt(ell)|c_T| U + (log n)^(1/4), U=sqrt(2 log n). Critical caps on H_S use the same normalized partial score and threshold sqrt(|S|)U-epsilon, epsilon=(log n)^(-1/4). Their removal argument uses only finite-dimensional moderate deviations, d(S)>0 for critical S and strictly positive block density. No singleton hypothesis occurs. The lower/upper compact score of a scaled vector D=sqrt(ell)c is ell U +/- O(log log n/U).

For completeness here is the collision argument with the refined identity. Order distinct identities by their first witness occurrence with earlier witness parents preceding their query. Each feature of an event contains at least one of its new labels; its other labels belong to its witness prefix or new labels. Retain the first occurrence of each actual feature index. If v is the number of distinct labels and S is the subset of a block's new labels already seen, the squared coefficient norm lost at this event is at most ell d(S)<=|S|. Thus the retained vector has squared norm at least v, and the caps bound discarded terms by their discarded squared norm times U plus o(U). Any strict inequality gives a fixed norm gap and an o(n^-v) Chernoff bound. If all loss inequalities are equalities and a proper nonempty overlap occurs, it is critical; its entire partial score is discarded, and the critical cap improves the retained lower bound by a positive constant times epsilon. Empty overlaps lose nothing; full overlaps lose their compact full score. The resulting Chernoff bound n^-v exp(-Omega(U epsilon)+O(log log n)) is o(n^-v).

It remains to consider equality in every loss inequality and the earliest full new-label overlap b. Earlier distinct events have disjoint new sets. For each earlier a meeting N_b, let S_a=N_a intersection N_b; these partition N_b. Every b-feature retained from a has at least one a-new label, and all its a-new labels belong to S_a: if one were a b-anchor, its introducer in b's witness prefix must have the same identity as a (by disjoint earlier new sets). Because equality of identity includes N_a and c_a, all a-new and active anchor labels are in b's prefix. Then the feature cannot contain a b-new label, contradiction. This is the key incidence observation; it uses the refined identity rather than singleton support.

Let D be b's scaled vector, R_ret the final retained vector. Its restriction to supp D has squared norm <=sum_a ell_a d_a(S_a)<=sum_a |S_a|=ell_b. Hence R_ret dot D<=ell_b. If strict, Chernoff with vector parameter U(R_ret+delta D), for a sufficiently small fixed delta>0, gives exponent
```
-U^2[v/2 + delta(ell_b-R_ret dot D)-delta^2 ell_b/2] + O(log log n)+o(1),
```
strictly better than -v log n. In the equality case the retained vector restricted to supp D equals D, all the displayed variance bounds are equalities, and for each a exactly all its residual features with new subset in S_a occur in b with their retained signed coefficient. If S_a is proper, a's critical cap forces its contribution below |S_a|U by Omega(epsilon); all other contributions are at most their norm squared times U+O(log log n/U). This contradicts b's compact lower bound. If all S_a are entire a-blocks and there are at least two, choose the earliest. Its complete scaled score equals the b-subprojection on its new set, which is a proper critical subset of b. The b cap contradicts a's compact lower bound. If only one block contributes, N_a=N_b and the scaled arrays agree; ell_a=ell_b, so (N_a,c_a)=(N_b,c_b), contrary to their being distinct. This proves the full collision lemma for arbitrary signed supported arrays, including zero singletons.

There is no accidental sharing of feature supports between collision-free distinct point identities: the later event's new label cannot be in the earlier event's support (which consists only of its new labels and its earlier witness prefix). Therefore the orthogonal moderate-deviation product estimate of the parent theorem holds for collision-free diagrams. The finite transcript counts are unchanged: for a fixed anchored row key each point with its N and coefficient array has exactly g_E realizing new-role assignments; different keys/identities are deduplicated only when both N and c match. Row compatibility is determined by the known anchor labels, normalized pattern and new-set disjointness. The parent fixed-r Bonferroni proof and compact-to-full truncation depend only on this combinatorial identity, positive intensities, orthogonal tail products, and the strictly decreasing between-level scales. All those hypotheses have just been proved. They thus give the claimed shared-row limit and joint finite-family limit without any singleton assumption. For distinct fixed densities the covariance factors in the signed/joint theorem still satisfy strict contraction unless the densities agree; the full-overlap argument above applies in the equality case. No independent full review of the unchanged parent steps is asserted here.

## 4. Inactive roots and optional root constraints

When a root coordinate belongs to no nonzero coefficient, L depends only on the active root placement. Maximizing over injective assignments of the inactive roots does not change the unrestricted maximum. The centering retains m=n-k (the number of exterior vertices of the full pattern), and the uniform projection error is negligible. The active role count, not k, is used in each (n)_ell centering.

If a fixed nonempty allowed family of root-root adjacency patterns is imposed, project that family onto the active coordinates. Whp every active placement satisfying a projected pattern extends to a full placement satisfying at least one original pattern. Indeed for any set of at most k-1 distinct vertices and any prescribed bits to them, each exterior candidate has probability at least min(p,1-p)^(k-1) of having those bits. The probability of no candidate is exponentially small, and a union bound over O(n^(k-1)2^k) prescriptions yields the universal extension property. Extend the inactive roles one at a time according to an allowed full pattern. The limit therefore uses the parent independent Bernoulli label graph restricted to active-root prescriptions, not fresh PPP coordinates for inactive roots. This argument also applies jointly to finitely many restrictions.

## 5. Exact characterization of the remaining degenerate regime

Write pi_B=p^|B|(1-p)^(k-|B|) and nu_B=m_B/t. The functions 1 and psi_T(B)=product_{i in T} xi_i(B) form an orthonormal basis for functions on the 2^k root types with inner product weighted by pi: each xi_i has mean zero and variance one, and coordinates are independent. We have w_T/t=sum_B nu_B psi_T(B)=<nu/pi,psi_T>_pi, and <nu/pi,1>=1. Thus
```
all w_T=0 (nonempty T)  iff  m_B=t*pi_B for every B.
```
In particular full cancellation requires every type, hence t>=2^k, and for p in lowest terms a/b the type integrality requires b^k|t (because the numerators a^|B|(b-a)^(k-|B|) have gcd 1). Conversely for rational p, a multiple of b^k realizes the exact product-type balance. For k>=1 the condition implies p is rational from its singleton marginals. No other first-order exceptional regime exists.

Examples at p=1/2, k=2, t=2: types 00 and 11 give w_1=w_2=0, w_12=2; types 01 and 10 give w_12=-2. Each has one strictly balanced two-root block with sigma=2, g=2, I=1, beta=sqrt(2), so its normalized maximum is sqrt(2) times standard Gumbel. The two sign-opposed row processes are independent by the collision lemma. Types 00 and 01 give one inactive root and w_1=-2, reducing to the negative-degree row. All four types once cancel every first-order coefficient. The latter case is not governed by the first-order theorem. [The second-order theorem](induced-degenerate-second-order-agent20.md) supplies the exact uniform second projection, all leading corrections, a normal limit when the common edge coefficient is nonzero, and a finer Gumbel limit for strictly balanced nonzero root-dependent edge fields. See that note for the precise remaining degeneracies.

Status: new analytical companion proof for all nonzero first projections; original non-induced fixed-density source is treated by Agent 45's candidate. No count increment and no claim of exhaustive prior-art clearance. Parent theorem and the present extension both need independent mathematical review.
