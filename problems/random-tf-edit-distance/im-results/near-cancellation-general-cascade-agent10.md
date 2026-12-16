# General near-cancellation entropy cascades below and through the critical window

Agent 10, 2026-11-30. Companion to [the critical energy bridge](near-cancellation-balanced-bridge-agent10.md) and Agent 20's [fixed-density entropy cascade](induced-degenerate-entropy-cascade-agent20.md). This extends the fine maximum law to arbitrary nonzero root-dependent exterior-edge arrays throughout the subthreshold and bounded critical degree-shift regimes, including unequal greedy densities and disconnected equal-density levels. Every root must be edge-active, or the inactive-root completion condition in Section 8 must hold. The proof uses new noncentral saddle normalizers, a joint energy hard-collision argument, and a soft-collision estimate using base component saddle tails instead of raw edge-score deficits. Independent review and priority assessment are outstanding.

## 1. Statement and constants

Use the shifted second projection in [the subthreshold note](near-cancellation-subthreshold-agent10.md). Thus U=sqrt(2 log n), mu=sqrt(n-k)(p_0-p_n)/sqrt(p_n(1-p_n)), and for every injective placement P,

    (X(P)-K(p_n)(n-k)^t)/(K(p_n)(n-k)^(t-1))
       = -C_0+c_0 E_0+kt mu^2/2 + Z(P)+o_P(1/U),
    Z(P)=sum_nu c_nu E_nu(P)-(t/2)||F(P)-mu e||^2.                 (1)

Here c is the fixed nonzero root-dependent exterior-edge coefficient array at the completely product-balanced p_0, J_nu is the nonempty root support of index nu, F is indexed by nonempty root subsets, and e is one on singleton coordinates. Assume

    |mu| <= U+C U^(1/3)                                           (2)

for a fixed finite C. First assume every root is in the support of c; the inactive case is below.

Take the largest-set greedy hierarchy of V(S)=sum_(J_nu subset S)c_nu^2. For each level j write A for its earlier-role set, B for its new-role set, beta_j^2 for its residual density. Positive beta_j strictly decrease. Split the residual new-support hypergraph into connected components B_1,...,B_b (indices within the level). Each component i has ell_i=|B_i|, squared residual edge norm sigma_i^2=ell_i beta_j^2, signed residual coefficient vector c_i, and g_i new-role symmetries fixing anchors. The residual variance on every S subset B_i is at most beta_j^2 |S|. Let I_i be the positive critical bridge mass from (2) of the critical energy bridge note, using this residual variance function and ell_i new vertices.

For the whole level define ell=sum ell_i and

    d_i=2^|A|(2^ell_i-1),       d=2^|A|(2^ell-1),
    D(S)=2^|A|(2^(sum_(i in S)ell_i)-1-sum_(i in S)(2^ell_i-1)),
    a(S)=D(S)/2,              a_*=a([b])=(d-sum_i d_i)/2.

D(S) counts root-row coordinates meeting at least two selected components, with any earlier roles. Define the entropy polytope

    P_j={w: sum_i w_i=a_*; w(S)>=a(S) for every proper nonempty S}.

For b>=2 its volume V_j is measured in coordinates w_1,...,w_(b-1) (last coordinate determined by the sum). For b=1 take V_j=1 and a_*=0. This polytope has positive relative volume by the argument in Section 2 of the fixed-density entropy cascade: allocate the weight 1/2 of each cross root feature equally among its met components. Every proper component subset is crossed by at least one such feature, so this allocation has all strict inequalities. Boundary hyperplanes have zero relative volume. Let m_tau be multiplicities of identical anchored normalized component templates up to new-role permutation, keeping actual earlier-role labels fixed. The level intensity is

    C_j=V_j product_i I_i / product_tau m_tau! .                   (3)

For each level take the unique positive solution q_j of the leading entropy equation

    beta_j^2 q_j^2 + [mu t q_j/(1+t q_j)]^2=U^2.                   (4)

Using this common q=q_j for all its components is essential. For component i put

    K_i(q)=sigma_i^2 q^2/2 -(d_i/2)log(1+tq)
                       -(ell_i mu^2/2)tq/(1+tq),
    N_i=(n)_(ell_i)/g_i,
    x_i=[K_i(q)+log N_i-log(q sqrt(2 pi K_i''(q)))]/q.              (5)

Let F_i be all row features on A union B_i meeting B_i, e_i its singleton indicator, and F_cross all root-row features on A union B meeting at least two distinct components. Put

    Z_i=c_i dot E_i-(t/2)||F_i-mu e_i||^2,
    Y_i=q_j(Z_i-x_i),
    L_j=log(1+t q_j),
    R_cross=(t q_j/2)||F_cross||^2,
    b_j=-a_* L_j+(b-1)log L_j,
    T_j=sum_i Y_i-R_cross-b_j,
    M_n=sum_(j,i) x_i + sum_j b_j/q_j.                            (6)

For b=1 the cross penalty and b_j are zero. The exact centered raw score identity is

    Z(P)-M_n=sum_j T_j(P)/q_j.                                    (7)

Every edge and row feature is assigned to its latest greedy level, and within a level the intra- and cross-row features partition it.

Construct a shared-row cascade: a row key consists of the entire prefix label set and the multiset of anchored normalized component templates, modulo new-role permutations. For each distinct key use an independent PPP of intensity C_j exp(-z)dz. Every point introduces ell fresh labels partitioned into its component identities; retain all orientations realizing the multiset, including equivalent component permutations. Identical keys reuse the same row. Extend each prefix by points with new labels disjoint from the prefix. If root-edge restrictions are wanted, filter complete paths by an independent Bernoulli(p_0) graph on the discovered labels.

Let b_(j,n)=q_1/q_j. Along any subsequence on which b_(j,n)->b_j^lim for every j, let W be the maximum of sum_j b_j^lim z_j over complete paths. Then

    q_1(max_P Z(P)-M_n) => W,                                     (8)

jointly independently of E_0=>standard normal. This is a finite, attained, continuous, nondegenerate law. For X insert -C_0+kt mu^2/2+M_n into the center in (1), and use the scale K(p_n)(n-k)^(t-1)/q_1, subtracting the common random shift if c_0!=0. At one level the unfiltered W has CDF exp(-C_1 exp(-x)); an optional root graph predicate multiplies C_1 by its orientation-filter probability.

The limiting weights always exist along subsequences and are strictly positive and strictly decreasing. In particular if (|mu|-U)/U^(1/3)->delta in [-infinity,C], the full sequence converges: at delta=-infinity, b_j^lim=beta_j/beta_1; for finite delta, b_j^lim=Q_1/Q_j where the unique Q_j>0 solves

    beta_j^2 Q_j^2/2 + delta - 1/(tQ_j)=0.                        (9)

The q_j are between positive constant multiples of U^(2/3) and U. Indeed (4) has strictly increasing left side, and substitution of a small multiple of U^(2/3), and a sufficiently large multiple of U, gives the bounds uniformly under (2). For finite delta expansion of (4) gives (9). For delta=-infinity, U^2-mu^2 >> U^(4/3), and the singleton entropy correction 2mu^2/(t q_j)+O(mu^2/q_j^2) is o(U^2-mu^2), giving q_j~sqrt(U^2-mu^2)/beta_j. Strict beta gaps imply strict q-ratio gaps in both limits, uniformly over (2) by subsequences. In particular all q_j are comparable, log(1+t q_j)/log(1+t q_1)->1, and all K_i''(q_j) are bounded above and below by positive constants.

## 2. A finite-diagram relative Gaussian comparison

We record explicitly the tool used in the proof. In a fixed finite diagram of endpoint labels take all distinct actual root-row and exterior-edge feature indices, including E_0 if desired. Work in the union endpoint convention of the second-order projection notes, with uniformly negligible finite-removal offsets. For every fixed B and L sufficiently large, boxes of coordinate width U^-L centered within [-BU,BU] in this fixed-dimensional feature space have probability (1+o(1)) times their independent standard Gaussian probability. The statement is uniform in box centers, endpoint assignments, and prescribed internal endpoint-edge patterns. It applies before or after intersecting with the good empirical endpoint table, for which the failure probability is exp(-Omega(sqrt n)); the absolute contribution of bad tables is negligible relative to any fixed polynomial in n.

For the root coordinates, tilt the bounded independent row summands at the box center (norm O(U)); their log mgf is ||theta||^2/2+o(1), the mean shift error is o(U^-L) (indeed a negative power of n times a power of U), and the tilted covariance tends to identity with polynomial-in-n error. Fixed-dimensional tilted Berry-Esseen gives absolute O(n^-1/2) times a fixed polylog factor, negligible versus the Gaussian box mass at the center under the tilt, of order U^(-L times dimension). The undo-tilt likelihood changes by o(1) over the box. This proves relative approximation uniformly. Conditional on all endpoint rows, apply the same argument to the exterior-edge coordinates with conditional covariance I+O(n^-1/4), log mgf ||theta||^2/2+o(1), tilted mean error O(n^-1/4 poly(U)), and Berry-Esseen O(1/n) times a fixed polylog factor. The uniform conditional estimate can be integrated over the root box; bad tables are superpolynomially rare. Finite-endpoint removal offsets O(n^-1/4) or smaller are negligible even on this mesh. Conditioning on any finite internal-edge pattern does not change these estimates. This proves the claimed joint comparison.

In particular, on the high-probability event all relevant feature coordinates are O(U) and all their fixed-size endpoint tables good, any event expressed by finitely many score, energy or penalty inequalities can be upper bounded by its independent Gaussian counterpart with boundaries enlarged by o(1) in the normalized marks (choose L>4). The reason is to cover by the mesh boxes, use the relative box estimates, and note the polynomial Lipschitz bounds of the inequalities on the coordinate box. Lower bounds for fixed continuity regions follow by contained boxes and boundary shrinkage. For a fixed finite diagram the Gaussian and graph tails outside a sufficiently large O(U) box are negligible even after n to any prescribed fixed power, by the root and conditional edge Chernoff bounds. Thus relative marginal and disjoint-diagram asymptotics may be proved in the Gaussian comparison model when their probabilities are n to a fixed negative power times polylogarithmic factors. There is no global independent-Gaussian approximation to the entire graph, and none is used here. Every application is to finitely many fixed labels and their distinct actual indices. Uniform bin bounds on the global high-probability event follow from the same upper comparison without adding bad-table errors.

## 3. Component saddle tails, marks, and critical caps

In the comparison model a component is a Gaussian edge linear score minus a noncentral quadratic row penalty. Its exact cumulant is K_i in (5). Under exponential tilt at q=q_j the edge vector has mean q c_i and identity covariance, independently of row vector with mean m_F e_i, m_F=mu t q/(1+tq), and covariance (1+tq)^-1 I. Write

    R=sqrt(1+tq)(F_i-m_F e_i),
    A=t mu/(1+tq)^(3/2),
    L=proj_(c_i perpendicular)(E_i-q c_i).

Under this tilt, the centered score Z_i-K_i'(q) is exactly

    c_i dot (E_i-q c_i) + A e_i dot R
                    -t/(2(1+tq))(||R||^2-d_i).                   (10)

The tilted R and E_i-q c_i are independent standard Gaussian vectors. Since A is bounded under (2), its convolution density is uniformly bounded and uniformly Lipschitz (convolve with the fixed Gaussian edge-score density); at any argument tending to zero it is (1+o(1))/sqrt(2 pi K_i''(q)). This follows from (10) by dominated convergence along convergent subsequences of A. Equation (4) gives qK_i'-K_i=ell_i log n+O(log U), hence x_i-K_i'=O(log U/q). Undoing the tilt and integrating the density against exp(-q s) gives

    n^ell_i Pr(Y_i in dy) ~ g_i exp(-y)dy                         (11)

in fixed-width mark intervals, uniformly for |y|=O(log U) (in the sense of relative interval integrals). The factor in (5) makes the prefactor exact. For any real lower bin endpoint s, the same integration with the uniform tilted density bound yields

    n^ell_i Pr(Y_i>=s) <= C exp(-s).                             (12)

These estimates transfer to the graph by Section 2. The Gaussian upper probability bound holds for every bin, not merely moderate bins, and so the enlarged-boundary comparison suffices on the global feature cutoff.

The marked form of (11) also follows from (10): near the conditioning hyperplane c_i dot (E_i-q c_i)+A e_i dot R=0, the limiting R is centered Gaussian with covariance [Id+(A^2/sigma_i^2)e_i e_i^T]^-1 (interpret subsequences), L is independent standard Gaussian on c_i-perpendicular, and the score overshoot on scale q is independent exponential. All marks are tight uniformly in the O(log U) mark range. The marginal of the projection of R perpendicular to e_i is standard Gaussian. This follows by conditioning on R in (10), evaluating the one-dimensional Gaussian edge density at its required threshold, and integrating; the additional weight is proportional to exp[-A^2(e_i dot R)^2/(2 sigma_i^2)]. For the scaled non-singleton row penalty the marks are consequently standard Gaussian, and their squared norm has uniformly tight tails. Gaussian continuity boxes and relative comparison transfer this statement, also for fixed disjoint component tuples and common E_0 intervals.

For S subset B_i define the actual energy

    Ecal_i(S)=sum_(v in S) F_v^2+
              sum_(nu: J_nu subset A union S, J_nu meets B_i) E_nu^2

where the second sum is only the nonzero residual indices of component i. For a critical S, exactly as in the energy bridge note,

    [Ecal_i(S)-|S|U^2]/(2 H_i)
       => sum_(v in S)(G_v-Gbar),      H_i=q sqrt(A^2+beta_j^2).    (13)

To check the only normalization change, the exact identity (8) of that note now has the extra term x_i-K_i'=O(log U/q); its contribution to the energy is O(log U), negligible versus H_i. The mark Y_i=O(log U) has the same negligible contribution. Equation (4) gives ell_i m_F^2+sigma_i^2 q^2=ell_i U^2 exactly. Thus the complete energy equals ell_i U^2+O_P(log U) under the component mark law. Noncritical proper S have energy <=|S|U^2-c_S q^2 with conditional probability tending to one. The critical Gaussian bridge covariance follows from the tight-set lattice identity, and its mass is I_i>0 by connected residual support. All these assertions hold uniformly for |Y_i|=O(log U); H_i is comparable to q_1 and log U=o(H_i)=o(q_j^2).

## 4. Full-level entropy integration

The argument here is the noncentral saddle version of Sections 2-4 of the fixed-density entropy cascade; details are given to verify the changes in the normalizers and collision probabilities.

The cross row features are orthogonal to all intra root features and edge features in the finite comparison model. For the cross penalty bin r<=R_cross<r+1 its Gaussian probability is at most C (1+tq)^(-a_*) (1+r)^a_* (using the chi-square small-ball bound with dimension 2a_*). Its exact exponential integral is E exp(-R_cross)=(1+tq)^(-a_*). Thus for any fixed path of full levels, or selected terminal components, the joint bound is a product of the component factors (12) and the cross-bin factors. Distinct indices on such paths are disjoint because each feature meets its own new set and all other labels are in its earlier prefix or its own new set. Section 2 gives the graph upper bound on the global cutoff, with only bounded rounding enlargement in bins. For a full-level mark bin s<=T_j<s+1 and component upper caps Y_i<=M, the sum of the component integer bin endpoints lies within bounded distance of s+b_j+r. The number of such tuples with each endpoint <=M is at most C(1+bM-s-b_j-r)_+^(b-1) (allow a bounded additive constant). Multiplying the component and cross bounds and summing r>=0 gives

    n^ell Pr(T_j in [s,s+1), all component caps)
       <= C exp(-s)(1+M+|s|)^(b-1).                              (14)

Indeed exp(-b_j)(1+tq)^(-a_*)=L_j^(-(b-1)), while |b_j|=O(L_j); the sum of exp(-r)(1+r)^a_* is finite. For b=1 use (12). Bounds on different full levels along a fixed path multiply, also with a terminal individual component upper bound. This uniform estimate will give global truncation.

Now fix M, a compact full-level mark interval J, and a trim epsilon>0. Define w_i=-Y_i/L_j. For b>=2 impose the proper-subset inequalities w(S)>=a(S)+epsilon; for b=1 no trim. Also temporarily require all scaled non-singleton intra penalties and R_cross <=omega=L_j^1/2. Under compact full marks and the component caps, every Y_i lies in [-O(L_j),M]. The relative component law (11) and marks in Section 3 apply uniformly. Impose critical energy caps Ecal_i(S)<=|S|U^2-delta H_i on critical S, for a fixed delta>0. They multiply the component density by I_i(delta)=Pr(bridge_S<=-delta/2 for all critical S). The complete energy and edge/row tightness caps used below cost relative o(1). The noncentral singleton tilt does not change the cross penalty exponential integral, since every cross feature is nonsingleton and is orthogonal to the intra variables.

Integrate the product of component densities exp(-sum Y_i) on the sum coordinate s0=sum Y_i and b-1 free coordinates. At fixed bounded R_cross, T_j=s0-R_cross-b_j in J implies sum w_i=a_*+o(1). The allowed slice has coordinate volume L_j^(b-1) times a volume tending to Vol(P_(j,epsilon)), with w_i>=-M/L_j and the trimmed inequalities. The Jacobian of the sum/free coordinates is one. The full integral is asymptotic to

    L_j^(b-1) Vol(P_(j,epsilon)) exp(-b_j-R_cross)
                                        integral_J exp(-z) dz.

Integrating exp(-R_cross) cancels the factors L_j^(b-1) exp(-b_j). The n^ell-weighted labeled full-event probability therefore tends to

    [product_i g_i I_i(delta)] Vol(P_(j,epsilon))
                                        integral_J exp(-z) dz.    (15)

Take the one-component volume convention when b=1. The proof can use fixed meshes in the Y and cross mark coordinates; relative interval probabilities are uniform on the O(L_j) ranges, and the slice varies continuously at its limiting hyperplane except at a finite choice of trim thresholds, which can be avoided. The cross tail outside fixed large r is uniformly negligible using exp(-r)(1+r)^a_* in the summation for (14). Intra penalty tails are negligible by the uniformly tight conditional Gaussian marks in Section 3, including the same uniformity over Y intervals. This justifies letting the auxiliary omega cap grow and restricting R_cross to a fixed range before passing to the limit. The untrimmed formula with arbitrary bounded allocation region is proved by the same integration, using the full simplex sum a_* and w_i>=0 in the limit. The sectionwise probabilities multiply on a fixed witness diagram whose distinct full identities introduce disjoint labels, by Section 2 and the orthogonality of their feature supports. This includes prescribed internal-edge pattern factors and the independent common E_0 normal factor.

## 5. Compact exploration and feasibility of the trims

Restrict full marks at each queried level to [-D,D]. First impose component upper caps Y_i<=M. Counting witness paths to the first failed cap, the preceding level bin bound (14) gives at most a fixed polynomial in 1+M, times exp(-M) for the terminal component. Hence M can be taken arbitrarily large after n. With these caps, the expected number of compact full configurations along any witness prefix is bounded uniformly in n.

The root/edge energy caps are verified on actual queried partial placements, not just marginal upper marks. For each current component partial subset S of size s, count earlier full witness path and this partial placement. The partial singleton and edge coordinates have disjoint support from all earlier features. By Section 2 and the Gaussian angular-net or chi-square bound, the n^s-weighted probability of energy >sU^2+C_1 log U is <=poly(U) exp(-C_1 log U/2). Multiply the preceding full-path bound (14), sum finitely many compact bins, and choose C_1 large. This proves that no such cap is violated in the compact exploration with high probability. Conditional marginal comparison (13) then shows that deleting the strip between this cap and the stricter cap Ecal_i(S)<=sU^2-delta H_i costs a quantity tending to zero as delta decreases to zero. The finite full-level integration (15) with untrimmed allocation regions bounds this strip's expected count uniformly. The noncritical subset caps follow with relative probability 1-o(1) from the fixed variance gaps. We may therefore impose the stricter energy margin on every proper nonempty S of each component.

Also impose complete component energy |Ecal_i(B_i)-ell_i U^2|<=eta_n q_1 with eta_n->0 sufficiently slowly, and edge caps ||E_i-q_j c_i||<=b_n with b_n->infinity, b_n=o(q_1). Their failure costs relative o(1) by Section 3, after summing witness paths by (15). All non-singleton row coordinates, including cross features, may be restricted to absolute value O(sqrt(omega/q_1)), using the penalty caps from Section 4. These conditions will be used in overlap counting.

For b>=2, if w(S)<=a(S)-epsilon on a compact full event, its partial configuration on those components has all their Y_i in [-O(L_j),M], confined cross penalty <=O(L_j), and -sum_(i in S) Y_i<=L_j(a(S)-epsilon). Count just those components plus their earlier witness prefix. The component and confined cross estimates after multiplying by n to the number of these new labels give at most

    C exp(sum_(i in S)(-Y_i)) (1+t q_j)^(-a(S)) poly(L_j)
         <= exp(-epsilon L_j) poly(L_j).

There are only polynomially many in L_j bins; earlier full witness expected counts are bounded. Hence no such partial configuration occurs with high probability. Boundary strips where w(S) lies within epsilon of a(S) have expected count tending to zero as epsilon decreases, by the untrimmed version of (15) and zero-volume boundary hyperplanes. Thus the strict entropy trim used in (15) is legitimate. In each step take D fixed, then M arbitrarily large, and delta,epsilon arbitrarily small. No independence of graph rows conditioned on their adaptive selection is assumed.

## 6. Hard and soft overlap estimates

A component edge identity is its new-label set N and actual normalized signed edge coefficient vector c_i/sigma_i. The vector determines its edge support and all edge-active anchor labels. A full identity consists of its component edge identities and its full prefix label set. Identical full identities have the same full mark and caps and are counted only once. Order full point occurrences of a fixed witness diagram by depth so witness parents precede their children; order their components arbitrarily inside a level. Temporarily collapse repeated component edge identities to their earliest occurrence. Every label appearing in a witness prefix was introduced by an earlier component group (possibly a repeated occurrence); every residual edge feature meets its own new labels and otherwise uses its prefix.

Hard overlap means distinct component edge identities have overlapping new sets. Retain the first actual singleton and nonzero edge coordinates in the ordering of earliest groups. For an event overlapping s earlier labels its lost energy is bounded by Ecal_i(S) on that subset S of new roles, since lost features use only earlier-introduced labels. Thus an empty overlap contributes at least ell_i U^2-o(q_1) new energy; a proper overlap contributes at least (ell_i-s)U^2+delta' q_1-o(q_1), for fixed delta'>0 because all H_i comparable to q_1. A full overlap contributes nonnegative energy, with a new nonzero edge coordinate costing Omega(q_1^2) by the edge caps.

It remains to show that if a first full overlap occurs before any proper overlap, it cannot retain no new edge coordinates. Earlier component groups then have pairwise disjoint new sets. Let b be the full-overlap group, with new set N_b and prefix A_b. If an edge coordinate of b was retained at earlier g, it must contain a g-new label. Suppose g-new labels meet A_b. Since the earlier groups have disjoint new sets and A_b is a union of earlier witness new sets, the whole N_g is in A_b and g has a witness occurrence there. Its actual edge array has the same support in that occurrence, hence all its edge-active anchors are also in A_b. Its edge coordinate cannot then meet N_b. Contradiction. Thus every contributing g has N_g disjoint from A_b, and its shared features use g-new labels only in S_g=N_g intersect N_b, a nonempty set. The nonempty S_g partition N_b (include any group meeting N_b even if no edge coordinate is shared). Counting singleton energies too, the entire energy of b, if all its coordinates were already present, is bounded by sum_g Ecal_g(S_g). Any proper S_g yields a delta' q_1 gap, contradicting b's complete energy cap. Otherwise all S_g equal N_g. If any nonzero edge coordinate of a contributing g is absent from b, the sum bound loses Omega(q_1^2), again impossible. Thus all those groups' features are reused. If there are multiple contributing groups, take the earliest g; its features contain no other group's new labels from N_b, since they are introduced later, and lie in A_b union N_g. Hence Ecal_b(N_g)>=Ecal_g(N_g), contradicting b's strict proper-subset cap. If there is only one group g, its new set and its nonzero edge support are the same as b's. Their actual edge means q_j c_i agree up to o(q_1) by the caps, and since q_j/q_1 are bounded above and below and the arrays fixed, this forces equal normalized signed edge directions. This is the same edge identity, already collapsed. Contradiction.

Consequently any hard-overlap diagram on v labels retains energy at least vU^2+c_delta q_1 for a positive constant (absorb the finitely many o(q_1) losses). Count boxes of width 1/U for its distinct actual singleton and edge coordinates, which are O(U). The quadratic joint Chernoff bound, or Section 2 with a finer mesh, is at most exp(-retained energy/2+O(1)) times a polynomial in U, uniformly on good tables. Summing boxes and O(n^v) labelings leaves poly(U) exp(-c_delta q_1/2)=o(1). Bad-table failures are superpolynomially rare. This is the hard-collision estimate even with different q_j and repeated normalized arrays.

Now suppose the distinct edge groups have pairwise disjoint new sets. Soft overlap means some distinct full identities reuse one or more groups. The earliest groups' edge supports are pairwise disjoint by witness order, and their singleton coordinates are distinct. Each group's actual support is the same in all its occurrences. We use a saddle bound incorporating singleton rarity, not just raw edge rarity.

For component occurrence i define the base score omitting all non-singleton row penalties:

    Z_i^base=c_i dot E_i-(t/2) sum_(v in B_i)(F_v-mu)^2.

Its Gaussian cumulant is K_i^base(q)=K_i(q)+(d_i-ell_i)/2 log(1+tq). Under tilt q its score density is bounded by a fixed constant (the Gaussian edge convolution). Hence, using (5), for any mark lower endpoint y,

    n^ell_i Pr(Z_i^base >= x_i+y/q_j)
          <= C (1+t q_j)^((d_i-ell_i)/2) exp(-y).                 (16)

This is valid regardless of which level contains the occurrence. The normalized base score in different occurrences of a group can differ, but each gives a valid upper bound on their intersection. On the good compact diagrams bin each component Y_i to unit accuracy; there are poly(log U) choices since |Y_i|=O(L_j). Write L_*=log(1+t q_1) and set

    u_i=[(d_i-ell_i)L_j/2 - Y_i]/L_*,
    u_g=min_(occurrences i of group g) u_i.

Using the lower endpoint in a bin changes u_i only by O(1/L_*). For each group select one occurrence attaining the minimum; its base constraint follows from the good upper event since omitted penalties are nonnegative. By (16) and the disjoint singleton and edge coordinate supports of groups, their joint base-event probability is at most C n^-v exp(L_* sum_g u_g+o(L_*)). This bound does not require the base-score centers or q_j to coincide on reused groups. All non-singleton row features in the union of full penalty sets must be O(sqrt(omega/q_1)); let D_union be their number. These actual distinct coordinates are independent of all the base constraints in the comparison model. Their small-cube probability is exp(-D_union L_*/2+o(L_*)). Section 2 gives the same product upper bound for the graph, with superpolynomially small bad-table error. Counting labels and bins, the diagram contributes at most

    exp(L_* [sum_g u_g-D_union/2+o(1)]).                         (17)

Here omega=L_j^1/2 and log omega=o(L_*). This is why the Gaussian box comparison is applied to the base-event probabilities themselves, rather than losing an uncontrolled polynomial U factor by crude energy binning in the soft case.

For a full identity at level j with new size ell, compact T_j, and R_cross<=omega, the mark definition (6) gives

    sum_i u_i=(d-ell)/2+o(1).
    sum_(i in S) u_i >= [2^|A|(2^(sum_(i in S)ell_i)-1)
                         -sum_(i in S)ell_i]/2 +epsilon+o(1)     (18)

for every proper nonempty component subset S (slightly reduce epsilon if necessary). The second assertion follows from the entropy trim and the identity D(S)+sum_(i in S)d_i=2^|A|(2^(sum ell_i)-1). At each full occurrence process the newly seen component groups and the newly seen non-singleton penalty indices. For an empty reuse subset the entire penalty set is new, since each feature meets its own fresh labels, giving exponent increment <=o(1) by (18) and u_g<=u_i. For a proper nonempty reused subset S, every penalty feature meeting any fresh new label is new. Thus at least (d-ell) minus the confined non-singleton dimension in the bracket of (18) is added. Subtract the second inequality from the first to bound the new group u_g sum: the exponent increment is <=-epsilon+o(1). For a full reuse there is no new u_g and the increment is nonpositive.

If the first reuse is already full, there is a strictly new non-singleton feature. Indeed before this first reuse, distinct full events have pairwise disjoint new-label sets. Consider the entire label subset T=A_b union N_b of the current full event b. If an earlier full event's penalty set contained T, that event would need at least as many total labels, hence by depth order it must be at the same level with the identical total label set. All labels of A_b come from its earlier-depth witness points, so are disjoint from that same-level earlier event's new labels. Equal sizes force identical new set and prefix set; since distinct edge groups have disjoint new sets and all b's components are reused, their component identity collection is also identical. That is the same full identity, contradiction. Thus T is a new penalty feature. It has at least two labels; if it were a singleton, this would be the first level of size one with the same edge group and empty prefix, already the same identity. So the exponent decreases by at least 1/2. Later increments are nonpositive up to o(1). Equation (17) therefore tends to zero for every distinct full-identity reuse diagram.

The two arguments together prove the required vanishing of every overlapping full-identity contribution to fixed factorial witness-diagram counts. In particular repeating an edge score across levels or across different full prefixes does not cause a spurious identification of its fine penalized extreme points.

## 7. Shared-row transcripts and truncation

For compact full mark windows the preceding estimates give the independent-key PPP exploration by the finite transcript counting argument of Section 6 of the fixed-density entropy cascade. To make the normalization explicit, a full identity in one row has product_i g_i product_tau m_tau! orientations, since its component partition is recovered from the supports and equal normalized anchored templates can be permuted. Dividing (15) by this yields intensity C_j(delta,epsilon)=Vol(P_trim) product_i I_i(delta)/product_tau m_tau!, tending to (3). For any consistent finite colored transcript with disjoint new sets, count its required points and r unordered extra distinct full identities in the union of its finitely many queried rows. Collision terms vanish by Section 6; disjoint counts factor by (15) with orientation division. Thus the expected extra factorial coefficient equals the required transcript factor times the r-th power of the sum of queried-row intensities divided by r!, in the limit. Alternating Bonferroni for zero extras, then division by the finite transcript automorphism factor, identifies the exact transcript probability with the independent-key PPP factorial Campbell probability. Exhaust finite transcript types and refine colors. Component cap/energy/entropy trim removals from Section 5 allow M->infinity and delta,epsilon->0 for fixed compact windows. The same calculation includes E_0 intervals and prescribed internal label edges, which factor by Section 2; this gives the independent common normal and the Bernoulli-label filter.

For completeness global truncation follows from (14), not compactness of individual component marks. On a path put p_j=sum_(h<=j) b_(h,n) s_h for integer full mark endpoints s_h. The actual cumulative weighted score differs from p_j by a bounded constant. The exact summation identity is

    sum_(h<=j) s_h = p_j/b_(j,n)
        -sum_(h<j)(1/b_(h+1,n)-1/b_(h,n)) p_h.

All parenthesized gaps are bounded below by positive constants and all weights bounded above/below, from Section 1. For each level impose a component upper cap M_j=C'_j+D' sum_(h<j)|p_h|, with D' a sufficiently large constant. The bound (14) along a full prefix is exp(-sum s_h) times a fixed polynomial in 1+sum |p_h|. For a terminal component query use exp(-M_j) instead of the full level factor. Inductively choose C'_j large so the probability of a component cap failure is arbitrarily small, summing over earlier cumulative bins bounded above; D' suppresses their negative tails. Then choose a finite upper bound K_j for the j-th cumulative score, since the same summation identity gives an exponentially decaying upper tail in p_j and negative tails in all earlier p_h against that polynomial. Each cumulative integer-bin tuple allows boundedly many original mark-bin tuples because the weights are uniformly bounded below. For any fixed final cutoff x, the sum over p_last>=x-O(1) and some earlier p_j<-R tends uniformly to zero as R grows. Thus all contributing full paths lie in a fixed compact full-level window with arbitrarily high probability. Their adaptive component caps are then bounded constants. This is the same geometric summation as Section 7 of the fixed-density entropy cascade; (14) and the uniform strict weight gaps verify all its hypotheses.

The limiting PPP model satisfies the same bounds directly by factorial Campbell, without the component polynomial. It has only finitely many paths above any fixed cutoff almost surely, hence the supremum is finite and attained. The row process has infinitely many points, so one can choose infinitely many label-disjoint complete paths; any nonempty allowed finite root graph family then succeeds almost surely by independent Bernoulli patterns. Each path score is a sum of continuous point marks, so the countable attained maximum has no atoms. Arbitrarily high path scores have positive probability by choosing sufficiently high points along a finite path, with an allowed label pattern, so the law is nondegenerate. Compact convergence followed by truncation proves (8), the joint common normal limit and the stated root-edge filters. The shifted projection error in (1) is negligible since q_1=O(U).

## 8. Inactive roots sufficiently below the degree threshold

The same theorem holds if some roots are outside the support of c, provided

    |mu|<=U,        D_n=U^2-mu^2 >> log U.                         (19)

Use the hierarchy only on the active root set, keep t,K,C_0 and the full singleton completion constant kt mu^2/2 in (1), and project any allowed root graph family to the active roles. The extra inactive root penalties can be made uniformly o_P(1/U), as follows.

Fix an arbitrary prefix of at most k-1 root labels and any prescribed adjacency bits of one new inactive label to the prefix. Choose a deterministic reservoir of size M=floor(n exp(-D_n/4)) outside the prefix. It is at least order sqrt(n), and its fraction f=exp(-D_n/4) is smaller than every inverse fixed power of U by (19). Condition on all rows incident to the prefix. Except with superpolynomially small failure, the exterior outside prefix and reservoir has product empirical anchor-type counts to a negative-power-of-n relative error, and a positive fraction of reservoir labels have the required adjacency bits to the prefix. This follows by bounded-sum concentration of the finitely many type counts. For each such candidate label, use exterior outside the entire reservoir to evaluate all root features involving that label. Conditional on the anchor rows these are independent over candidate labels: their random edges to the common exterior are disjoint. Within a candidate the bounded-sum vector has mean zero and covariance (1-f)I+O(n^-a) for some a>0, by anchor-type orthogonality. Its singleton target is mu and other feature targets zero. Tilt at this target divided by 1-f and use relative thin-box comparison (the same bounded-sum proof as Section 2) with boxes of width U^-2. Each candidate succeeds with probability at least

    c U^-C exp(-mu^2/(2(1-f))+o(1))
       >= c' U^-C n^-1 exp(D_n/2).

The f mu^2 correction is o(1). The expected number among the positive fraction of candidates is at least c'' U^-C exp(D_n/4), larger than every fixed power of U by (19). Independence conditional on the prefix rows gives failure exp(-U^C') for arbitrarily large C', hence superpolynomially small in n. Omitted reservoir contributions are uniformly negligible at scale U^-1/2: for every fixed candidate/prefix, centered monomial sums over omitted vertices are sums of independent bounded centered variables before conditioning (exclude the finitely many endpoints); Hoeffding plus union over O(n^k) choices bounds the normalized omission by O(sqrt(f log n)+polylog(n)/sqrt(n))=o(U^-1/2). These estimates also handle the exact normalization difference. Thus with probability tending to one every possible prefix and adjacency bit pattern has a completion with new singleton within o(U^-1/2) of mu and all new nonsingleton features o(U^-1/2). For the little-o assertion one can use any fixed epsilon U^-1/2 error and then let epsilon decrease, or choose deterministic slowly decreasing tolerances. Iterating one root at a time completes all inactive roles, with all their additional quadratic penalty o_P(1/U), uniformly in active placements and the finitely many allowed edge patterns. Dropping those nonnegative penalties gives the matching upper bound.

Condition (19) is not automatic at or above the extreme-degree threshold; the fine law for inactive edge roots there can involve a distinct degree cloud. The present theorem does not claim that case. Nor does it cover the general multilevel mesoscopic excess above O(U^(1/3)): then the strict weight gaps can vanish and the allocation geometry changes. The single connected weakly balanced case is handled separately by the energy bridge and mesoscopic notes. All results are analytic candidates, not an increment in the independently verified original open-problem count.
