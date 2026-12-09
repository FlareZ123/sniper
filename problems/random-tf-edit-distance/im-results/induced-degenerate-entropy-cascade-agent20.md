# Entropy-polytope cascades for all nonzero second edge projections

Agent 20, 2026-11-30, issue #43. Candidate companion theorem completing the fine maximum law for product-balanced induced rooted patterns whenever the root-dependent second exterior-edge projection is nonzero. It extends [the connected-level cascade](induced-degenerate-cascade-agent20.md), using its conditional edge-tilt and inactive-root arguments, but the equal-density levels require a new entropy correction and a new collision analysis. This does not claim an additional original open-problem solution. The all-zero second projection remains outside the nondegenerate fine law.

## 1. Statement and computable constants

Use the notation of [the uniform second projection](induced-degenerate-second-order-agent20.md): fixed p in (0,1), k root roles, t expansion roles, exact type multiplicities m_B=t*pi_B, m=n-k, K and C0 as there, global normal E0 with coefficient c0, and the root-dependent edge score L. Restrict to the active root roles R, the union of supports J_nu of all nonzero root-dependent edge coefficients. Assume R is nonempty.

Use the largest-set greedy variance-density hierarchy on R. For each level j let A be its earlier-role set, B its new-role set, rho_j its density, beta_j=sqrt(rho_j), and split the residual edge-support hypergraph into connected components B_1,...,B_c (subscripts j suppressed in level-specific formulas). Write ell_i=|B_i|, ell=|B|, and sigma_i=sqrt(ell_i)*beta_j. Each component has density rho_j, because its residual variance is at most rho_j*ell_i and the sum of these variances is rho_j*ell. Let H_i be its normalized signed edge direction, g_i its number of new-role symmetries fixing anchors, and h_i=Bnormal((n)_(ell_i)/g_i), with Bnormal the normal maximum centering defined in the preceding note. Let I_i be the positive Gaussian critical-bridge mass of this connected component; explicitly it is the probability that sum_(v in S)(G_v-Gbar)<=0 for every proper critical subset S of B_i, for independent standard G_v. The singleton-free positivity proof and the bridge covariance computation in the [canceled-singleton theorem](induced-canceled-singletons-agent20.md) apply since they use only the residual squared weights and connected support.

Put U=sqrt(2 log n), lambda_j=1+t*U/beta_j, L_j=log(lambda_j). For one fixed level define
```
d_i=2^|A|*(2^ell_i-1),
d=2^|A|*(2^ell-1),
D(S)=2^|A|*(2^(sum_(i in S) ell_i)-1-sum_(i in S)(2^ell_i-1)),
a(S)=D(S)/2,     a_*=a([c])=(d-sum_i d_i)/2.
```
D(S) counts the root monomials meeting at least two of the selected new components, using any earlier labels. For c>=2 define the compact entropy polytope
```
P = {w in R^c: sum_i w_i=a_*; sum_(i in S)w_i >= a(S)
                 for every proper nonempty S subset [c]}.
```
Its volume V is measured in coordinates w_1,...,w_(c-1), with w_c=a_*-sum_(i<c)w_i (not Euclidean surface measure). This convention is unchanged by permuting component indices. For c=1 put V=1 and a_*=0.

Let m_tau be the multiplicities of identical anchored normalized component templates up to new-role permutation, keeping each actual earlier-role label fixed. Define the level intensity
```
C_j = V * product_i I_i / product_tau m_tau! .
```
It is positive and depends only on the finite level templates. In particular it is invariant under allowed renaming of anchor labels.

For a placement P, define F_i to be the root-row features whose subsets of A union B_i meet B_i, and F_cross all root-row features in A union B meeting at least two distinct B_i. These partition the level's d penalty features. Define
```
a_i = -(d_i/2)*L_j,
Y_i = sqrt(ell_i)*U*(H_i-h_i) - a_i - (t*U/(2*beta_j))*||F_i||^2,
R_cross = (t*U/(2*beta_j))*||F_cross||^2,
b_j = -a_* L_j + (c-1)log L_j,
Z_j = sum_i Y_i - R_cross - b_j .
```
For c=1 take b_j=R_cross=0. The exact centered raw score identity is
```
L(P) - (t/2)sum_T F_{P(T)}^2 - M_n
     = U^-1 sum_j beta_j Z_j(P),
M_n = sum_(j,i) sigma_i*h_i
        + U^-1 sum_j beta_j[-(d_j/2)*L_j+(c_j-1)log L_j].       (1)
```
All root-row subsets in (1) are restricted to active roots. Notice the extra positive (c-1)log log(lambda) correction at a disconnected equal-density level. Merely adding the connected-level Gumbel marks or arbitrarily splitting an equal-density level misses it.

A row key consists of the full earlier label set and the multiset of anchored normalized component templates of the current level, modulo new-role permutations. For each distinct key construct an independent PPP with intensity C_j exp(-z)dz. Every point introduces ell fresh labels partitioned into its c component identities and carries all orientations realizing the multiset (including equivalent component permutations). When the same key recurs, use the same points and labels. Explore each level from every possible prefix, imposing disjointness of new labels from that prefix. Let W be the maximum of sum_j beta_j z_j over complete paths. For optional nonempty root adjacency restrictions, project onto active roles and filter complete paths using an independent Bernoulli(p) graph on the labels. Then W is finite, attained, continuous and nondegenerate, and jointly with E0=>N(0,1),
```
U { [max X-K*m^t]/(K*m^(t-1)) + C0-c0 E0-M_n } => W,          (2)
```
independently of the limiting E0. This includes every nonzero second root-dependent edge projection, with deterministic fine centering if c0=0. The earlier theorem covers the coarser deterministic normal law when c0!=0, even when R is empty.

If there is just one greedy level and no filter, W has CDF exp(-C_1 exp(-x/beta_1)). When a root restriction is imposed at that single level the intensity is multiplied by the probability that the Bernoulli label graph permits at least one orientation. In multiple levels the shared-row exploration, rather than a blanket independence assertion about all paths, is the law.

## 2. Positive entropy volume

For every nonempty component subset Q with |Q|>=2 there are
```
D_Q^exact=2^|A| product_(i in Q)(2^ell_i-1)
```
root features with precisely Q as their set of met new components. Thus a(S)=sum_(Q subset S,|Q|>=2) D_Q^exact/2. Allocate each such weight equally among its |Q| members. The resulting w has total a_* and for every proper nonempty S its sum exceeds a(S): at least one feature meets both S and its complement, contributing strictly positive weight to S. This gives an interior point relative to the sum hyperplane. Singleton inequalities are w_i>=0, so P is compact; its boundary is contained in finitely many proper hyperplanes and has volume zero. For epsilon>0 let P_epsilon replace every proper nonempty inequality by w(S)>=a(S)+epsilon. Then Vol(P_epsilon) tends to V as epsilon decreases to zero.

For two components V=a_*=2^(|A|-1)(2^ell_1-1)(2^ell_2-1). For three let q_ij=D_{ij}^exact/2 and Astar=a_*. The constraints on pairs are w_k<=Astar-q_ij. The three removed simplex corner caps have disjoint interiors because q_ij+q_ik<=Astar. Hence V=(Astar^2-sum_(i<j) q_ij^2)/2. No general closed form is needed: the stated finite polytope gives an explicit intensity.

## 3. Uniform probability estimates and level first moment

We use the conditional edge-feature and root-row estimates of Sections 2-3 of the second-order note and Section 3 of the connected-level note. For any fixed finite diagram of endpoint labels, condition on their incident rows. On the empirical type-count good event (failure exp(-Omega(sqrt n))), the exterior edge features have conditional log mgf ||theta||^2/2+o(1) uniformly for ||theta||=O(U), with tilted Berry-Esseen O(1/n). Omitting additional endpoint edges changes the standardized edge features by O(n^-1/4) on that event. Before this conditioning, the distinct root-row monomials are orthogonal with multivariate Berry-Esseen O(n^-1/2) on the joint exterior; offsets O(n^-1/2) do not affect their U^-1/2-scale small balls. All constants are uniform on the finite internal-edge patterns. Conditional estimates for score directions with disjoint edge-coordinate supports multiply relatively. The corresponding central interval on E0 and each critical bridge cap multiply by their independent limiting Gaussian factors, because the residual directions are orthogonal to the tilted directions.

Here and below the probabilities for a fixed placement are multiplied by n to the number of its new labels; this is a convenient upper bound on the number of possible labeled placements. On a fixed witness path, all distinct component edge directions are orthogonal. The root-row penalty feature sets of different levels and of the intra/cross parts within a level are disjoint.

We first record a bound valid over growing mark ranges. For a component put l=ell_i, h=h_i, a=a_i, and s an integer lower endpoint for Y_i. If s<=-l log n drop its score constraint, paying n^l<=exp(-s). Otherwise set z=h+(a+s)/(sqrt(l)*U); on the event all raw edge scores are O(U), only s<=O(U^2) can occur, and z is between positive constant multiples of U. Conditional on the rows, tilt at z; the bound on the upper orthant with extra nonnegative threshold q=(t*U/(2*beta))*||F_i||^2/(sqrt(l)*U) is C phi(z)/z times exp(-z q). This bound is uniform even for large q: the tilted Gaussian bounded density gives the inverse-threshold factor, and integration of the rectangle Berry-Esseen error against the exponential weight costs O(1/n) times exp(-zq), negligible relatively. The same product bound holds for finitely many orthogonal score directions.

Writing r=h/(sqrt(l)*U)=1-O(log U/U^2), the normal density ratio has exponent
```
-r(a+s)-(a+s)^2/(2*l*U^2)
 = -(a+s)+(1-r)(a+s)-(a+s)^2/(2*l*U^2).
```
The last two terms have a uniform upper bound l*U^2*(1-r)^2/2=o(1). Since z/(sqrt(l)*U) is bounded below, integration of the intra penalty against the row CLT gives O(lambda^-d_i/2), canceling exp(-a). This proves the n^l-weighted bin bound C exp(-s), even for dropped bins. For each cross penalty bin r0<=R_cross<r0+1, the root small-ball probability is at most C lambda^-a_* (1+r0)^a_*. Joint integration with the intra kernels preserves the product bounds, since the monomial feature sets are distinct. One can justify this directly by integrating Gaussian radial kernels over products of balls (convex intersections) using the uniform row Berry-Esseen error O(n^-1/2), negligible versus every fixed power of U. Thus for any fixed path of full levels, or any of its selected terminal components, the joint bound is a product of the relevant intra factors exp(-s_i) and cross factors C lambda^-a_*(1+r0)^a_* after multiplying by n to the number of new labels. This statement includes all unretained directions by dropping their score constraints as above. The bad empirical tables cost exp(-Omega(sqrt n)), negligible after any fixed power of n and polynomial number of bins.

For each level impose component caps Y_i<=M, where M>=0 may be chosen using earlier cumulative path bins. If Z_j is in the integer bin [s,s+1), the sum of component integer bin endpoints is in s+b_j+r0+[-c,c+2], given the cross bin r0. With each component endpoint <=M the number of such tuples is bounded by
```
C (1+c*M-s-b_j-r0)_+^(c-1),
```
where a bounded additive constant is allowed in the positive part. Multiply the intra and cross bounds and sum r0>=0. Because exp(-b_j)*lambda^-a_*=L_j^-(c-1) and |b_j|=O(L_j), the n^ell-weighted full level bin probability is at most
```
C exp(-s) (1+M+|s|)^(c-1).                                  (3)
```
The same bound for c=1 is just C exp(-s). On a full path the bounds multiply, including a terminal partial-level query for one component with its individual exponential bound. The global event of raw edge scores O(U) and row features O(U) has probability tending to one by finite-dimensional Chernoff and Hoeffding union bounds over all endpoint assignments. There are only polynomially many in U relevant bin ranges on that event (Y_i and R_cross have size O(U^3)), so the superpolynomial empirical errors do not affect summations.

Now keep fixed component upper cap M, compact full mark interval J, and, for c>=2, require w_i=-Y_i/L_j to satisfy w(S)>=a(S)+epsilon for all proper nonempty S. Impose individual signed edge caps and critical bridge caps as specified below. For a fixed placement the n^ell-weighted level probability converges to
```
(product_i g_i I_i) Vol(P_epsilon) integral_J exp(-z) dz.     (4)
```
For c=1 use the volume convention one and no trim. Here is the integration proving the new factor. Under the compact full mark condition and individual upper caps, all Y_i are bounded below by -O(L_j), since R_cross>=0 and b_j=-O(L_j). Temporarily bound each scaled intra penalty and R_cross by omega=L_j^1/2. Conditional normal relative tails in each bounded-width Y_i bin are, uniformly in its O(L_j) location and the retained row values,
```
(1+o(1)) g_i n^-ell_i exp(-a_i)
   exp(-q_i) integral_bin exp(-y)dy,
q_i=(t*U/(2*beta))*||F_i||^2.
```
The shift from sqrt(ell_i)*U to h_i in the density exponent is o(1) on these ranges. Critical caps multiply by I_i, independently for distinct component directions and uniformly in the retained row values. Integrating the intra Gaussian kernels cancels exp(-a_i), since E exp(-q_i)=(1+t*U/beta)^(-d_i/2). Under this reweighting the scaled root rows have asymptotically standard Gaussian marks. Distinct cross feature variables are asymptotically independent standard normals before their reweighting; write their penalty as R. Its Gaussian Laplace integral E exp(-R)=lambda^-a_*.

For c>=2, integrate the product exp(-sum y_i) over the sum s0=sum y_i and c-1 free coordinates. With w=-y/L_j, the slice area in free coordinates is L_j^(c-1) times the volume of the polytope on sum w_i=-s0/L_j, with the displayed trim and w_i>=-M/L_j. For R in a fixed bounded interval and Z_j=s0-R-b_j in J, this slice volume tends to Vol(P_epsilon), except that epsilon can be chosen away from the finite possible collapse thresholds (or use upper/lower continuity). It is uniformly bounded on the relevant sum range. The Jacobian from y to (s0,y_1,...,y_(c-1)) is one. Hence the integral is asymptotic to
```
L_j^(c-1) Vol(P_epsilon) exp(-b_j-R) integral_J exp(-z)dz.
```
Integration in R gives lambda^-a_* and exactly cancels the prefactor L_j^(c-1)exp(-b_j). This proves (4). The calculation can be implemented without any density assumption for lattice graph scores: partition each y_i into fixed mesh intervals and R into fixed mesh intervals, sandwich the sum/trim conditions by expanded or contracted intervals, and use the uniform relative tail differences in the boxes. The fixed-dimensional row Berry-Esseen bound applies to each cross ball and each integrated intra exponential kernel, with error negligible against the polynomial-in-U normalizing factors and polynomial-in-L_j number of bins. Take n to infinity first and mesh to zero. Contributions of R above any large fixed constant are uniformly small by the bin bound before (3), which includes exp(-r0)(1+r0)^a_*; the intra penalty tails above any large constant are likewise exponentially small under the integrated exp(-q_i) kernels. This both justifies the bounded-R slice limit and removes the temporary omega bound. The same calculation with no entropy trim gives V replaced by the full simplex volume a_*^(c-1)/(c-1)!, and with an allocation subset gives its volume in that simplex. These bounds will be used to exclude the infeasible and boundary allocations. For c=1 (4) follows directly from the intra integration.

For disjoint new-label sets in a fixed witness diagram, every edge direction has disjoint coordinate support and every level's penalty feature set is disjoint from the others: each such feature contains a label newly introduced by its own occurrence, with all other labels in its earlier prefix or its own new set. Thus the same conditional product tilts and row-CLT integration prove a product of (4) for all its occurrences, uniformly over internal label-edge patterns and jointly with any fixed central interval on E0.

## 4. Compact exploration: caps and the entropy feasibility constraints

Explore full-level marks in a fixed compact window [-D,D]. First impose component upper caps Y_i<=M. Given preceding full-level marks in this window and preceding component caps, the expected number of witness prefixes is at most a fixed polynomial in 1+M by (3). A terminal component query with Y_i>M has the individual bound C exp(-M). Counting these assignments, and taking the earliest cap failure, gives probability at most poly(M)exp(-M) times a fixed D-dependent constant. We may choose M arbitrarily large after n tends to infinity.

On such witness paths the number of full configurations in any fixed compact level window has bounded expected value by (3), with constants depending on M,D. For each configuration we impose the following further conditions:
* every scaled intra penalty q_i and cross penalty R is <=omega=L_j^1/2;
* individual signed edge feature caps sign(c_nu) E_nu <= sqrt(ell_i)|c_nu|U+(log n)^1/4 for normalized component coefficients;
* all proper critical normalized partial directions H_(i,S) <= sqrt(|S|)U-epsilon_n, epsilon_n=(log n)^-1/4.

Removing the first condition changes this compact exploration with probability o(1), by the integrated intra kernel tails and cross bin tails of Section 3, summed along witness paths. For the individual edge cap, all component full directions on the relevant configurations have lower threshold sqrt(ell_i)U-O(log U/U); a violation in the signed feature direction requires an additional orthogonal deviation of order (log n)^1/4 (or if fully collinear just a higher score), improving the exponent by Omega(sqrt(log n)). Multiply the other orthogonal score bounds and ignore penalties if needed; the fixed powers of U lost this way are negligible. Sum over labeled paths. For a critical subset S count just its partial-direction event at sqrt(|S|)U and the earlier full witness prefix. The partial direction is orthogonal to all earlier scores, its n^|S|-weighted tail O(1/U), and earlier integrated path first moments are bounded. Hence with probability tending to one no such cap exceedance occurs. In the strip from sqrt(|S|)U-epsilon_n to sqrt(|S|)U, use the joint full-component tilt: the orthogonal residual of the partial score has positive fixed variance, and its conditional probability of this strip tends to zero uniformly for the retained root penalties and component bins. Integrate and sum using (4) and its untrimmed bound. This proves removal of all these caps costs o(1) in the compact exploration. On a capped component event the full scaled edge score is ell_i U+O(log U/U), both above and below.

For c>=2, we also require the interior entropy inequalities. First fix epsilon>0. A full event with w(S)<=a(S)-epsilon for any proper nonempty S contains a partial configuration on those components, with all their intra marks in [-O(L_j),M], their confined cross penalty <=O(L_j), and sum_(i in S) (-Y_i)<=L_j(a(S)-epsilon). Count just those component placements together with their earlier witness prefix. The joint relative tilt upper bound of Section 3 for the selected components, with their confined cross small-ball bound, is after multiplying by n to the number of their new labels
```
C exp(sum_(i in S)(-Y_i))*lambda^-a(S)*poly(L_j).
```
For integer bins of the indicated total deficit the bound is at most exp(-epsilon L_j)*poly(L_j). There are only polynomially many such bins, and the earlier full witness path first moments are bounded. The union bound proves that no such infeasible partial configuration occurs with probability tending to one. This includes any proper subset with a(S)=0.

The remaining strip where any w(S) lies within epsilon of a(S) has vanishing expected count as epsilon decreases to zero after n tends to infinity. Indeed (4) with untrimmed allocation subsets gives the volume of this strip in the full simplex, and each boundary hyperplane has zero (c-1)-dimensional volume. Under the omega caps, sum_i w_i=a_*+o(1), so the slice converges to that simplex. Consequently for fixed M,D we can analyze trimmed good events satisfying w(S)>=a(S)+epsilon and finally let epsilon decrease to zero; the probability of losing any full event in the compact exploration tends to zero. All these estimates count witness assignments, not adaptively independent rows.

## 5. Hard collisions and entropy suppression of soft collisions

A component edge identity is its pair (N,c), with actual new-label set N and actual normalized signed edge array c (edge index {T,S} supported on T union S). A full level identity is its collection of component edge identities together with the full earlier label set A. Identical full identities have the same Z, caps, orientation set and row key; count them once even if multiple queries realize them. Different full identities may use some identical component edge identities, even at different levels. We show that all distinct full identities in a fixed good compact witness diagram have disjoint new-label sets with probability tending to one, in the precise factorial-diagram sense below.

Order occurrences by level depth so all witness parents precede their children. Collapse identical component edge identities temporarily. For distinct component edge identities with overlapping new labels apply the hard-collision proof of Section 3 of the canceled-singleton note and Section 5 of the connected-level note. The hypotheses are unchanged: features have a new label and all their labels in the witness prefix/new set, the lost squared norm on already-seen new subset S is bounded by |S|, the critical partial caps give a gain Omega(epsilon_n), and the scaled full scores are ell_i U+O(log U/U). For the first-full-overlap incidence proof, identical component edge identities preserve their new set and all active edge anchor labels, so the witness-prefix incidence observation still holds even if the full prefix differs. Retain the first copy of each actual edge feature; any strict variance loss yields a fixed Chernoff exponent gap, any proper equality overlap a gain Omega(U epsilon_n), and a full equality overlap either a strict Cauchy gap or a critical-cap contradiction unless identical component identity. It follows that every hard-overlap diagram on v distinct labels has probability at most n^-v exp(-Omega(U^delta)) for some delta>0 (the finite diagram pattern determines constants), after any polynomial factors in U. Counting O(n^v) labels makes such contributions negligible. The estimate uses the uniform conditional mgf and does not require independent unconditional edge fields.

It remains to consider diagrams where different component edge identities have disjoint new sets but one or more full identities reuse a component. Let G be the set of distinct component identities and v=sum_(g in G)|N_g|. Their edge directions are orthogonal: use the earliest witness occurrence of each, so all support labels of an earlier one were already introduced and no later fresh label can occur there. For each identity g put L*=log U and define its raw deficit
```
u_g = sqrt(|N_g|)*U*(h_g-H_g)/L* .
```
The symmetry order and h_g are determined by the actual component identity, even when it occurs with different penalty prefixes. On a good full event at level j, from its definitions and omega caps,
```
u_g = d_i/2+w_i+o(1)  for the component occurrence i,
sum_(g in full event) u_g = d/2+o(1),                       (5)
sum_(g in S) u_g >= 2^|A|*(2^(sum_(i in S)ell_i)-1)/2
                          +epsilon+o(1)
      for every proper nonempty component subset S.         (6)
```
Here L_j/L* tends to one, and d_i+w_i are bounded constants. If c=1 only (5) is needed. The sign of the penalty in this relation is important: the raw deficit is (-Y_i-a_i-q_i)/L*, and q_i=o(L*) by the cap.

Let D_union be the number of distinct root monomial indices in the union of all full penalty sets. Every one is O(sqrt(omega/U)) on the good diagram, and orthogonality plus the row CLT gives probability U^(-D_union/2+o(1)) for this joint small cube. For each distinct component identity bin its raw score on a unit mark mesh (O(log U) choices). Conditional on the rows, the joint orthogonal edge upper-tail bound at these raw thresholds gives n^-v U^(sum_g u_g+o(1)), with the bad tables negligible. Consequently after counting labels and all bins the diagram contributes at most
```
U^(sum_g u_g - D_union/2 + o(1)).                            (7)
```
We show a fixed negative exponent for every diagram of distinct full identities containing a reuse.

Process full identities in witness-depth order, counting each component identity and each penalty feature only when first seen. At an occurrence let S be its already-seen component subset. If S is empty, the entire current penalty set is new, since each feature meets some fresh new label. The incremental exponent in (7) is o(1) by (5). If S is proper nonempty, every feature involving at least one fresh new label is new, so at least d-2^|A|(2^(sum_(i in S)ell_i)-1) penalty indices are added. By (5)-(6) the incremental exponent is at most -epsilon+o(1). If S is full, no raw deficit is added and the increment is nonpositive.

If the first reuse is already a full overlap, we need a strict penalty increment. Before this first reuse, distinct full events have pairwise disjoint new-label sets. Consider the current full event b and its penalty feature with the entire label subset T=A_b union N_b. Any earlier full event a whose penalty set contains T must have total label set of size at least |T|. Since occurrences are ordered by depth and prefix sizes strictly increase between levels, a must be at the same level as b and T=A_a union N_a. The labels of A_b come from its earlier witness events, none at this same level. Their new sets are disjoint from N_a, by the absence of earlier reuse. It follows N_a subset N_b, and their equal sizes force N_a=N_b and A_a=A_b. Since every component of b is reused and its new labels all belong to N_a, its component identity collection must equal a's. That is the same full identity, already deduplicated. Contradiction. Thus T is a new penalty feature at the first full reuse of distinct full identities, costing at least 1/2 in the exponent. Subsequent occurrences have nonpositive increments up to o(1) by the same general bounds. Therefore any reuse has exponent at most -min(epsilon,1/2)+o(1), and (7) tends to zero.

This is the entropy analogue of the soft-collision argument: proper shared components are suppressed by the strict allocation inequalities, whereas a full recombination or changed prefix necessarily costs a new full-set penalty monomial. It applies to arbitrary connected/disconnected mixtures and even repeated edge identities across different greedy densities. No unjustified independence of repeated component scores is needed.

## 6. Finite shared-row transcripts

For fixed M,D,epsilon consider the compact exploration of trimmed good full-level identities. By Sections 3 and 5, joint counts of any fixed diagram are asymptotically their orthogonal product intensities unless distinct full events reuse labels, in which case the count is negligible. For a fixed row the number of orientations of a full identity is
```
g_level = product_i g_i * product_tau m_tau! .
```
Indeed the support restricted to the new labels reconstructs its connected components; within each the array symmetry gives g_i, and identical anchored templates may be permuted. Dividing the labeled probability factor in (4) by g_level yields C_j(epsilon)=Vol(P_epsilon)*product I_i/product m_tau!. A row is queried using actual anchor labels; identical normalized multiset keys with the same full prefix set give the same possible identities.

For completeness, the finite transcript argument does not assert that conditional graph rows are independent. Partition the compact mark window into finitely many positive-length color intervals. A consistent abstract transcript H records all queried full point identities with their arrays, component partitions, prefix labels and colors, and recursively all admissible queries and orientations, with disjoint new labels of distinct points. For a fixed injection of its labels, count the required events and r distinct unordered extra events in the union of its fixed queried rows, excluding the required identities. If any distinct events overlap, the count is o(1) by Section 5; this also applies to extras whose witness prefixes already occur in H. Otherwise the joint product of (4) applies and the extra identities use fresh labels, qualifying for every query of their row. For each row q let Lambda_q=C_q(epsilon) integral_(-D)^D exp(-z)dz, and for a required point b let mu_b=C_b(epsilon) integral_(color b) exp(-z)dz. Summing injections and extras gives the fixed-r limit
```
[product_b g_level(b)*mu_b] * (sum_distinct_q Lambda_q)^r/r!.
```
The orientation denominator for each extra identity is included in C_q. Alternating Bonferroni for zero extras, then division by |Aut H|, gives the exact transcript probability, matching independent-row Poisson factorial Campbell integration. The anchor dependence is acyclic (a key uses only its full earlier prefix set), and recurring keys filter the same row points. Exhaust countably many finite transcript types: the limiting exploration in a compact mark window is finite almost surely by induction over its finitely many levels. Refining colors gives compact mark convergence, including the independent label-edge graph and central E0 via the uniform marked product estimates of Section 3. The law for all full identities without the trim/caps follows by taking epsilon down to zero and M up to infinity, using Section 4. In the finite limiting transcript, replacing C_q(epsilon) by C_q converges by the usual Poisson thinning coupling over finitely many queried rows (first truncate their number using finiteness). This proves compact shared-row convergence.

## 7. Uniform truncation with adaptive component caps

We must still rule out optimal paths leaving every fixed full-level mark window. Here the greedy density gaps between levels remain strictly positive, although the entropy allocations within a level have size log U. We give an upper bound uniform over growing full-level deficits, not just a local Poisson approximation.

On a path write P_j=sum_(h<=j) beta_h Z_h, and P_0=0. Use component caps at level j of the form
```
M_j=C'_j+D' sum_(h<j)|P_h|,
```
with C'_j nonnegative constants and D' chosen larger than 2/min_j beta_j. For fixed preceding cumulative integer bins, we may round this cap up by a bounded constant. For a full path with mark bin endpoints s_j and all caps, the joint n-weighted probability bound (3) is
```
C exp(-sum_j s_j) product_j (1+M_j+|s_j|)^(c_j-1).          (8)
```
For a terminal component query replace that level's factor by its individual exponential upper-tail bound. To sum (8), write p_j=sum_(h<=j) beta_h s_h; p_j differs from P_j by a bounded constant. Each tuple of integer bins for p_j admits only boundedly many choices of s_j since beta_j>0. The polynomial factor is bounded by a fixed polynomial in 1+sum |p_j| (for fixed C'_j,D'). Also
```
sum_(h<=j) s_h = p_j/beta_j -
                 sum_(h<j)(1/beta_(h+1)-1/beta_h)*p_h.      (9)
```
The parenthesized coefficients are strictly positive. Inductively choose finite upper bounds K_j on all cumulative scores, with arbitrarily small probability of failure. Given earlier upper bounds and caps, first choose C'_j large enough that no terminal component exceeds its adaptive cap, with arbitrarily small probability. Indeed the joint expected count of preceding prefix and such a query is bounded by (8) for the prefix times exp(-M_j); summing over earlier cumulative bins bounded above, the choice of D' suppresses all their negative tails in (9), while exp(-C'_j) makes the whole sum small. For j=1 there is no prefix and the individual union bound suffices. Next choose K_j large: for full j-level paths with caps and previous upper bounds, the sum of (8) over p_j>K_j-O(1) and earlier p_h<=K_h+O(1) tends uniformly to zero as K_j grows. Formula (9) makes these sums exponential tails against a fixed polynomial, with constants independent of n. Thus the sequential cap and prefix-upper-bound failures together have arbitrarily small probability.

Fix a cutoff x for the final score. Under these caps and upper bounds, sum (8) for full paths with p_last>=x-O(1) and some earlier p_j<-R. The same geometric tail summation tends uniformly to zero as R grows. Hence, with arbitrarily high probability, every path with final score at least x has all cumulative sums and therefore all full-level Z_j in a fixed compact window. Its adaptive component caps are also bounded constants in that window. This proves the needed prelimit truncation. No compactness of individual component marks is required; their log U allocation range was integrated into (3).

The limiting PPP model satisfies the same truncation, more directly: for a full path the factorial Campbell density gives the product of C_j exp(-z_j)dz_j, with each step using its full earlier prefix and fresh labels. Upper cumulative induction and the tail summation (9) apply without the polynomial factor. Every row has infinitely many points; one can choose infinitely many entire paths with mutually disjoint labels by choosing new points recursively, so any nonempty optional root graph family is attained almost surely by independent Bernoulli successes. Above any fixed cutoff there are only finitely many full paths almost surely (by compact truncation and local finiteness), so W is finite and attained. Each countably indexed path sum has a continuous distribution; orientation duplication does not create atoms, hence W has no atoms. It is nondegenerate: for any finite x there is positive probability of an initial point and successive path points with sufficiently large marks, and positive independent probability of any allowed label graph, so P(W>x)>0; finiteness then excludes a deterministic finite value. Compact convergence followed by uniform truncation proves convergence of the maxima, joint independence from E0, and the allowed-root-filter statement. The inactive-root completion from Section 2 of the connected-level theorem makes omitted penalties uniformly o_P(1/U); transfer through (1) and the uniform second projection gives (2).

## 8. Example, prior cases, and remaining scope

At p=1/2, k=2, t=16, take four expansion vertices of each root type. Prescribe all six edges within each type. Between types differing in one root bit prescribe eight edges, and between types differing in both bits prescribe two. There are 60 edges, exactly half of 120, so c0=0. The ordered signed edge-class sums are
```
a_(B,C)=6 psi_1(B)psi_1(C)+6 psi_2(B)psi_2(C)
```
including the diagonal (12). Therefore h_11=h_22=96 and all other h_TS vanish. The two identical singleton components have one common density beta=48 sqrt(2), I_i=g_i=1, m_tau=2, d_i=1, d=3, a_*=1/2 and V=1/2. The intensity is C=1/4, not 1 or 1/2. With h=Bnormal(n), lambda=1+16 U/beta, the exact fine centering is
```
M_n=2 beta*h + (beta/U)[-(3/2)log lambda+log log lambda].
```
The centered and U-scaled maximum has CDF exp(-(1/4)exp(-x/beta)). Distinct equal-density singleton arrays would instead have multiplicity factor one and intensity 1/2. For three identical singleton components without anchors, a_*=2, V=13/8 and intensity 13/48.

The c=1 specialization of every level recovers the connected-level theorem, since its old coefficient h_i/sigma_i differs from U/beta_j by relative O(log U/U^2), changing the centering by o(1/U). A strictly balanced single component gives ordinary Gumbel intensity one. A disconnected equal-density level is therefore an actual new case, not a renormalization of the earlier independent component law.

Together with the first-order and second-order notes, this gives a candidate explicit nondegenerate limit law for every fixed induced pattern with nonzero first projection, or with fully canceled first projection and at least one nonzero second edge coefficient (including the case of only a nonzero common edge coefficient, covered by the normal law). When all h_TS vanish, the second edge projection is absent, and the best root penalty is negligible at the present scale; smaller-scale terms remain unresolved. The original source asks about non-induced extensions, so this is a companion result, not a separate count. The conditional tilt, entropy integration, overlap suppression and uniform truncation are analytic proofs; independent review and comprehensive novelty checking remain necessary.


**Subsequent extension.** [The rare balanced-profile theorem](induced-degenerate-weibull-agent20.md) resolves the all-zero second projection for every k>=5 and k>=3 with all three-vertex class sums zero. It gives a reverse-Weibull maximum on the nearest-profile scale, using exact conditional cancellation rather than a further Gaussian edge approximation. Remaining cases are the small root counts specified there.
