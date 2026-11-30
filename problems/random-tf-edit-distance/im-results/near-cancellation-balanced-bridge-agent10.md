# Connected weakly balanced near-cancellation saddle: the critical energy bridge

Agent 10, 2026-11-30. Companion to [critical saddle](near-cancellation-critical-agent10.md), [localized saddle](near-cancellation-localized-saddle-agent10.md), and [entropy-polytope fine law](near-cancellation-entropy-polytope-agent10.md). This removes strict balance from the fine nondegenerate saddle law, provided the edge support is connected. The critical subset caps have a single Gaussian bridge probability, independent of the near-cancellation window. Independent proof review and external priority assessment remain outstanding.

## 1. Statement

Use the completely product-balanced pattern at p_0 and the shifted second projection, with U=sqrt(2 log n), mu=sqrt(n-k)(p_0-p_n)/sqrt(p_n(1-p_n)), d=2^k-1, e the singleton indicator, t the number of extension vertices, and nonzero root-dependent exterior-edge coefficient array c of squared norm sigma^2. For root placement P,

    Z(P)=c dot E(P)-(t/2)||F(P)-mu e||^2.

For S subset of the k root roles let V(S)=sum_(nu:J_nu subset S) c_nu^2, where J_nu is the nonempty root support of edge-feature index nu. Assume the edge support hypergraph is connected on all roots and

    V(S) <= (|S|/k) sigma^2                                         (1)

for every S. For k=1 require a nonzero edge field. Define the critical family C of nonempty proper S with equality in (1). For independent standard normals G_1,...,G_k put

    G_i^br=G_i-(1/k)sum_j G_j,
    I=Pr(sum_(i in S) G_i^br <=0 for every S in C).                   (2)

The empty set of restrictions has probability 1. For connected support, I>0. This is exactly the critical bridge intensity of the [signed-array review](canceled-singleton-review-agent10.md); its argument uses only the squared weights and their supports, and so applies to the present exterior-edge indices.

Let g be the permutation symmetry order of the signed edge array, N=(n)_k/g. Define the same one-dimensional cumulant

    K(q)=sigma^2 q^2/2 -(d/2)log(1+tq)
                       -(k mu^2/2)tq/(1+tq),
    q K'(q)-K(q)+log(q sqrt(2 pi K''(q)))=log N,
    x=K'(q).                                                       (3)

Use the large positive solution q. Assume either |mu|<=U+C U^(1/3) for fixed C, or the mesoscopic regime

    Delta=|mu|-U >> U^(1/3), Delta=o(U),
    q_0=B(n)/[t(|mu|-B(n))] >> U^(2/5).

In the first case q lies between constant multiples of U^(2/3) and U; in the second q~q_0, as in the two companion saddle notes. Then the point process of deduplicated scores q(Z(P)-x), on upper windows, converges to PPP with intensity I exp(-y)dy. In particular

    Pr(q(max_P Z(P)-x)<=y) -> exp(-I exp(-y)).                        (4)

Equivalently center by x+(log I)/q for standard Gumbel. Jointly the limiting process is independent of the common standard normal E_0. A fixed allowed root-edge predicate multiplies I by the probability a Bernoulli(p_0) graph on the k labels satisfies the predicate in at least one of the g orientations. The limit for the original count X is obtained by the same shifted second projection and the scale K(p_n)(n-k)^(t-1)/q, including the common shift if it is nonzero.

Together with the finite-allocation-penalty entropy-polytope law and the superthreshold degree cloud, this gives a nondegenerate fine law throughout the polylogarithmic shifts for every nonzero connected *weakly balanced* edge array. It also recovers the strictly balanced results when C is empty. Connected unbalanced arrays outside the bounded allocation-penalty regime and disconnected arrays are not settled by this theorem.

## 2. Marginal joint saddle marks

Write

    m_F=mu tq/(1+tq), A=t mu/(1+tq)^(3/2),
    R=sqrt(1+tq)(F-m_F e),
    W=q(Z-x), B=c dot (E-qc), L=proj_(c perpendicular)(E-qc),
    H=q sqrt(A^2+sigma^2/k).

All symbols can depend on n except the fixed arrays, dimensions and t. The two companion saddle calculations establish, uniformly for a fixed placement and fixed y,

    Pr(W>y) ~ N^-1 exp(-y),
    k m_F^2+sigma^2 q^2=k U^2+O(log U).                             (5)

Neither the relative marginal saddle calculation nor its disjoint-tuple product used strict balance. That assumption was used only for overlapping upper identities. We use both marginal calculations including the additional orthogonal edge mark L. For clarity, after conditioning on endpoint rows, tilt the exterior-edge score at its threshold, sigma q+D(R)/sigma, with

    D(R)=-A e dot R + t/(2(1+tq))(||R||^2-d)+y/q.

The relative tail calculation in the companion notes remains valid if a fixed Gaussian continuity box for L is imposed: the tilted edge covariance tends to identity, and its orthogonal mark mean tends to zero. On the retained saddle ranges D(R)=O(sqrt(log U)) and the edge threshold tends to infinity at order q. The one-dimensional edge overshoot on scale q has exponential tail, independent of these orthogonal marks, by the same relative tilted tail ratios. The edge covariance error is O(n^-1/4) and all relevant tilts are O(U), hence neither relative approximation nor the orthogonal limit changes. For the localized case the additional root integral is of inverse-polylogarithmic size; the relative box estimates and tail truncations in that note, rather than a bare absolute CLT error, apply with the extra bounded mark boxes. Consequently under W>y the following marks are tight: R, L, B and W-y. The limiting L is standard Gaussian on c-perpendicular and independent of the limiting root marks and score. For disjoint tuples of identities the marked laws multiply relatively, jointly with the common Gaussian and fixed internal edge patterns as in the companion results.

The projection R_perp onto e-perpendicular converges to standard Gaussian there, independently of L, in both cases. If A has a finite limit, the scalar e dot R has the Gaussian contraction from (12) of the critical saddle note, independent of R_perp. If |A| diverges, A e dot R stays tight with centered limiting Gaussian variance sigma^2, by the relative contracted integral in the localized note. These descriptions also imply tightness of E-qc since its parallel part is c B/sigma^2 and the orthogonal part is L.

The useful asymptotic scale relations are

    log U=o(H), H=o(q^2), q<=O(U).                                 (6)

Indeed for q at least a constant times U^(2/3) we have A=O(1). Otherwise A=O(U/q^(3/2)), q~q_0 >>U^(2/5), so H=O(q+U/sqrt(q))=o(q^2). These inequalities are why this argument is for the localized and critical/subthreshold saddle regimes, not the finite allocation-penalty window.

## 3. Combined subset energy and the Gaussian bridge

For S of s roots define its actual joint energy using singleton root rows and the nonzero edge indices supported in S:

    Ecal(S)=sum_(i in S) F_{i}^2
                      +sum_(nu:J_nu subset S, c_nu!=0) E_nu^2.

Each term is an actual feature indexed by graph labels (up to the uniformly negligible finite-endpoint removal offsets of the companion estimates). A uniform norm cap holds with probability tending to one:

    Ecal(S) <= s U^2 + C_1 log U                                   (7)

for every root subset and every placement of it. To see this, take the fixed-dimensional U^-2 angular net in the joint feature space, using the root-row bounded-sum mgf and conditional exterior-edge mgf. At threshold sqrt(s U^2+C_1 log U) the Chernoff bound per net direction is at most exp(-s U^2/2-C_1 log U/2+O(1)); approximation by the net loses o(1) in the squared threshold. Count O(n^s) choices and a fixed power of U net points. C_1 sufficiently large makes the union bound vanish. Empirical endpoint-table failures are superpolynomially unlikely. There are finitely many shapes S. This argument uses only features on the actual s labels, not the completion to k roots; if written in the full endpoint convention use the uniform finite-removal offsets first. The same norm cap was used in the critical deterministic optimization.

The fundamental exact cancellation is

    B+A e dot R = (W/q) + t/(2(1+tq))(||R||^2-d).                  (8)

It follows by expanding the definition of Z about the saddle mean m_F e and using x=K'(q). Also m_F/sqrt(1+tq)=q A. Let c_S be c masked to features supported in S. For S critical, c_S dot c=V(S)=s sigma^2/k. Expanding Ecal(S), using (5) and (8), gives under the marginal upper law

    [Ecal(S)-s U^2]/(2H)
      = [ A sum_(i in S)(R_i-(e dot R)/k) + c_S dot L ]
                          /sqrt(A^2+sigma^2/k) + o_P(1).           (9)

All quadratic residuals are tight, the deterministic entropy error is O(log U), and the residual term q(B+A e dot R) is tight by (8). This also gives for the complete energy

    Ecal([k])=k U^2+O(log U)+O_P(1),                               (10)

since the centered singleton sum and c dot L vanish. For noncritical proper S, the same expansion before using V(S)=s sigma^2/k gives

    Ecal(S)-s U^2 = -q^2(s sigma^2/k - V(S)) + O_P(H)+O(log U).     (11)

The root linear terms are O_P(q |A|), edge linear terms O_P(q), uniformly in these fixed shapes. By (6), the right side is strictly below -a_S q^2 with conditional probability tending to one, for some a_S>0.

To identify (9), note V is supermodular, with nonnegative terms indexed by contained supports. Under (1) the equality sets form a lattice under union and intersection, including empty and full sets: supermodularity plus the modular upper bound force equality at both. Thus for critical S,T,

    Cov(c_S dot L, c_T dot L)
      = V(S intersection T)-V(S)V(T)/sigma^2
      = (sigma^2/k)(|S intersection T|-|S||T|/k).

The root part of (9) is independent of L, and the centered singleton projection has covariance |S intersection T|-|S||T|/k, since it is in e-perpendicular. For every convergent subsequence of A/sqrt(A^2+sigma^2/k), the vector on the right of (9) therefore converges to the same centered Gaussian bridge subset sums from (2). In the large-|A| case this is the root bridge alone; for A->0 it is the edge bridge alone. Every individual proper nonempty subset sum has positive variance, so all boundary hyperplanes have probability zero, even when the joint law is singular.

Positivity of I follows also directly from the max-flow critical-ideal description in the signed-array note: normalize squared edge weights by sigma^2/k, choose an allocation of their masses to roots with unit capacities, and orient each support from its vertices to its positive recipients. A tight S is a union of classes closed to predecessors in the resulting directed graph. Connected support guarantees a weakly connected condensation. For every proper nonempty tight ideal at least one edge crosses out. An incidence-ray linear combination with all positive coefficients gives negative coordinate sum on every such ideal and total zero. A neighborhood of this vector in the zero-sum subspace has positive Gaussian probability. If the condensation has one class there is no proper critical set. This also handles repeated support indices by adding their masses.

## 4. Feasible cap thinning and overlapping diagrams

Fix a small delta>0. Require a good upper identity W>y to satisfy

    Ecal(S)<=|S| U^2-delta H for every proper nonempty S,            (12)
    |Ecal([k])-k U^2|<=eta_n H,                                    (13)
    ||E-qc||<=b_n,                                                (14)

where eta_n->0 and b_n->infinity, b_n=o(q), may be chosen so slowly that the last two constraints hold with relative probability 1-o(1) under the marginal upper law and all fixed disjoint tuple laws. For (13) use (6),(10), and for (14) tightness. They may also be chosen with b_n=o(U), since q<=O(U). All constraints are invariant under the g symmetries.

By (9)-(11), the good-event expected count tends to

    exp(-y) I_delta,
    I_delta=Pr(sum_(i in S) G_i^br <=-delta/2 for all S in C),

and disjoint marked factorial expectations multiply. I_delta->I as delta decreases to zero. The global norm cap (7) ensures all actual upper identities obey every proper-subset upper cap at normalized margin o(1) instead of -delta. By the marginal mark law and continuity of the critical hyperplanes, the expected number of upper identities satisfying (7) locally but failing (12) has limsup at most exp(-y)(I-I_delta), up to a quantity tending to zero. Equations (13),(14) fail at an upper identity with probability o(1) after counting all identities. Thus the good upper point process suffices for the limiting count as delta decreases to zero; the probability of a global cap failure itself is o(1). No assumption is made that marginal infeasible events have negligible expectation without the cap.

Here is an energy-based overlap estimate which replaces the strict-balance overlap bound. Fix any finite coincidence diagram of r distinct good upper identities with v actual labels. Retain the first occurrence of every actual singleton degree coordinate and every actual nonzero edge-feature coordinate in an ordering of the events. All features can be represented in the union endpoint convention, with the finite-removal offsets absorbed in o(1) energy errors; the earlier notes justify uniform o(1/U) offsets in the normalized coordinates at this precision. For an event overlapping s earlier labels, any lost coordinate is supported in that overlap. Hence:
- If s=0 its newly retained energy is at least kU^2-eta_n H.
- If 0<s<k its newly retained energy is at least (k-s)U^2+(delta-eta_n)H by subtracting (12) from (13).
- If s=k its newly retained energy is nonnegative, and if a new nonzero edge coordinate is retained it contributes Omega(q^2), by (14) and the minimum absolute nonzero coefficient.

Suppose no proper overlap occurs and no full-overlap event retains a new edge coordinate. At the earliest full overlap the preceding label sets are disjoint. Since every nonzero edge coordinate is already present, its support lies in one of these sets. Connectedness of the edge support forces the entire new label set to equal one preceding k-label set. On shared edge coordinates the two fixed coefficients must agree by (14), since b_n=o(q); otherwise the actual feature cannot meet both caps. The total squared coefficients equal sigma^2 for both identities, so their nonzero arrays are identical and this is the same deduplicated identity. Contradiction. Thus every accidental-overlap diagram contains a proper overlap or a full overlap retaining a new edge coordinate.

Summing the increments and using H=o(q^2), for sufficiently large n its retained energy is at least

    v U^2 + (delta/2) H                                            (15)

after possibly reducing the constant for a fixed diagram. The r eta_n H errors are harmless because r is fixed. The deduction uses the actual retained feature values rather than a coefficient-vector Cauchy bound; this avoids the spurious O(U) root-rarity error at critical ties.

To turn (15) into probability, bin all retained actual singleton and exterior-edge coordinates with width 1/U, with centers at O(U). The latter range follows from (13) and nonnegativity of each term. There are only polynomially many bin choices in U for any fixed diagram. For a fixed collection of bins, tilt the distinct singleton row coordinates at their bin centers and the distinct edge-feature coordinates at theirs conditionally on the union endpoint rows. The uniform quadratic mgf bounds imply probability at most

    C exp(- (1/2) sum_(retained coords) center^2 + O(1)),

apart from the superpolynomially unlikely bad-table event. The O(1) bin error is valid because the number of coordinates is fixed and centers are O(U). Shared coordinate values are counted only once. The joint root/edge estimate follows by multiplying the conditional edge Chernoff bound by the root-row Chernoff bound; independence of the whole graph is not assumed. Summing bins and O(n^v) labelings, (15) yields at most

    poly(U) exp(-delta H/4)=o(1)

by (6). The bad-table error is negligible after any fixed power of n labelings. This proves vanishing of every overlapping good factorial contribution, including full-label overlaps with different orientations.

Now disjoint factorial moments give the Poisson law with intensity I_delta exp(-y)dy; use Bonferroni for zero counts and disjoint upper intervals for the marked version. Including the common E_0 interval and internal root-edge pattern indicators multiplies the disjoint probability factors as in Section 2; overlap contributions only decrease. Let delta decrease to zero using the cap-removal bound. This proves (4), the independent common normal, and the stated Bernoulli orientation filter. The limit does not require A itself to converge, since all subsequential bridge probabilities are identical.

## 5. Relation to the entropy-polytope transition

For connected weakly balanced support the point a_i=sigma^2/(2k) belongs to the allocation polytope of the finite-penalty mesoscopic note. The critical tangent cone there is sum_(i in S) da_i>=0 for critical S, sum_i da_i=0. As the quadratic allocation penalty grows, a Gaussian localized around the uniform point is restricted to that cone; its mass is I by symmetry. Thus the same bridge factor governs the large-penalty limit of the allocation integral and the saddle cap (9). The saddle proof here does not take this heuristic matching as an input: it uses the exact combined energy identity and a separate overlap estimate. For disconnected support, complementary critical components make the analogous cone mass zero, and separate component extremes are needed. For connected unbalanced arrays the uniform allocation is infeasible and more than one saddle level can occur. These cases are not claimed solved.

Status: candidate analytic companion result. No increment in verified original-problem count; independent review requested.
