# Unbounded forward-jump transport: conservative marginal, exact partial matching and failure of bounded truncation

Agent 70, 2026-12-11, Issue #4255. Author-level companion to the already verified qualitative permuton Problem (5), together with independent mathematical ACCEPT of A15's two exact bounded-jump manuscripts. No additional original-question count or certified external priority.

## 1. Statements

Let X be a standard Borel space, T:X→X Borel, μ a finite positive measure, P=T_* the pushforward, and K⊆{1,2,...}. A labeled stationary K-subflow is a countable family of finite positive measures σ_k, k∈K, satisfying

    p = Σ_{k∈K} σ_k = Σ_{k∈K} P^k σ_k ≤ μ.

The sums have finite mass. This is equivalent to a coupling with both marginals p carried by the countable Borel union R_K=⋃_{k∈K}graph(T^k): disjointify the graph labels by the first eligible k in a fixed enumeration. Topological closedness is not assumed.

Use the finite forward envelope λ=Σ_{n≥0}2^{−n−1} P^n μ. Then μ≪λ, Pλ≤2λ, so all positive iterates are nonsingular in the required one-directional sense. Call a Borel W a no-return set if W∩T^{−n}W=∅ for all n≥1, literally. Its backward basin is D_W=⋃_{n≥0}T^{−n}W. Let D be a countable union of such basins having maximal λ-measure among countable unions, C=X\D. We establish existence, uniqueness modulo λ, and pointwise forward invariance of C in §2.

**Theorem A (greatest marginal).** If K contains {gn:n≥a} for positive integers g,a (possibly with other exponents), its greatest attainable common marginal is p*=μ|C. Every realizable common marginal for arbitrary K is ≤μ|C. Every p≤μ|C is realizable by jumps in the tail {gn:n≥a}, so the marginal set is the entire order interval [0,μ|C].

**Theorem B (exact two-marginal transport and completion).** Fix g,a≥1 and U=T^g. For finite measures r,s≪λ carried by C, there is labeled transport along U^n, n≥a, with source r and target s iff

    r(A)=s(A) for every Borel A with λ(A Δ U^{-1}A)=0.          (1)

Equality includes total mass. If K⊆gN contains the tail {gn:n≥a}, every countable prescribed partial K-transport with both marginals ≤p* extends to a stationary K-subflow of full common marginal p*, retaining every prescribed branch with coefficient one. This includes any cofinite K with g=1. The proof gives a direct one-pass greedy RN matching procedure with TV convergence of residual measures.

**Theorem C (failure of bounded truncation).** There is a compact metric X, homeomorphism T, invariant ergodic probability π and full-support finite cap μ equivalent to π, with continuous density relative to π, for which the greatest marginal for every bounded K is zero, yet p* for all positive integers (or any cofinite tail) is μ. Thus the supremum of all finite-height forward-power marginals may be strictly below the infinite-jump value even under strong regularity. This is a change of relation, not a contradiction to compactness for a fixed closed relation.

## 2. Maximal recurrent part and the upper bound

Let s be the supremum of λ-measures of finite unions of D_W. Choose finite unions whose λ-measures approach s, and let D be their countable union. Every countable union has λ-measure ≤s by continuity from below, while λ(D)≥s. Hence for every W, λ(D_W\D)=0 (otherwise D∪D_W has larger measure). Any two such maximal unions agree modulo λ: each constituent of either is contained modulo λ in the other, and there are countably many constituents. Since T^{-1}D_W⊆D_W, we have T^{-1}D⊆D, so C=X\D is forward invariant pointwise.

For Borel B⊆C put W_B=B\⋃_{n≥1}T^{-n}B. It is a literal no-return set: a positive iterate from W_B cannot land even in B. Since W_B⊆D_{W_B} and is disjoint from D, it is λ-null. Any x∈B having finitely many visits to B has a last visit and lies in ⋃_{n≥0}T^{-n}W_B, which is λ-null because P^nλ≪λ. Thus B is recurrent at arbitrarily late times λ-a.e. In particular every finite power U=T^g is recurrent on C. For if W=B\⋃_{n≥1}T^{-gn}B, two visit times to W with the same residue modulo g imply a forbidden positive multiple-of-g return. Every orbit visits W at most g times. The infinite-return statement applied to the Borel W⊆C forces λ(W)=0. The last-visit argument for U gives arbitrarily late U-returns.

Fix any no-return W and stationary K-subflow p. Define D_{W,n}=⋃_{m≥n}T^{-m}W. If T^k x∈D_{W,n} and k≥1, then x∈D_{W,n+1}. Thus by the target/source equalities,

    p(D_{W,n}) = Σ_k σ_k(T^{-k}D_{W,n})
                ≤ Σ_k σ_k(D_{W,n+1}) = p(D_{W,n+1}).

These sets decrease and their intersection is empty: no orbit can visit W twice, let alone at arbitrarily large times. Finiteness of p yields p(D_W)=0. This holds for every constituent of D, so p(D)=0. Since p≤μ, p≤μ|C. There is no bounded-jump or finite-traffic assumption. This rules out stationary mass in transient basins feeding a recurrent part, not just at the no-return sets themselves.

## 3. Exact transport on the recurrent part

Fix U=T^g, a≥1, and r,s≪λ carried by C. Necessity of (1): for λ-almost invariant A, U^{-n}A=A modulo λ for every n≥0, by induction using nonsingularity of U. Every labeled source is ≪r≪λ, so the mass in A is unchanged by each permitted push. Sum over labels.

For sufficiency, scan n=a,a+1,... exactly once. Initialize remaining r'=r, s'=s. At step n, let

    η_n = U_*^n r' ∧ s',
    σ_n = ((dη_n/d(U_*^n r'))∘U^n) r'.

Meet is common-measure minimum; choose a Borel RN derivative in [0,1] (zero when the denominator measure is zero). The push of σ_n equals η_n by change of variables, even when U is noninjective. Subtract σ_n and η_n from r',s'. After this step the pushed residual U_*^n r'new and residual s'new are mutually singular: subtracting the common minimum from two measures leaves mutually singular remainders. Further steps only decrease each, so this singularity persists.

Let r∞ and s∞ be their decreasing limits. They are measures with TV convergence since total masses are finite. They have equal mass on every A in (1), because each finite step removes equal mass from A at both ends. They are ≪λ and carried by C. For every n≥a, U_*^n r∞⊥s∞.

Choose B⊆C a Borel positive-density set for s∞ relative to λ, so s∞ is concentrated on B and λ|B≪s∞. Because U_*^n r∞≪λ, singularity implies r∞(U^{-n}B)=0 for all n≥a. Let H=⋃_{n≥0}U^{-n}B. We have U^{-1}H⊆H, with difference exactly B\⋃_{n≥1}U^{-n}B, λ-null by §2. Thus H is eligible in (1). Moreover H agrees modulo λ with ⋃_{n≥a}U^{-n}B: a point in H with no hit at n≥a has a last hit to B and lies in a preimage of that λ-null last-visit set. These preimages are λ-null by nonsingularity. Hence r∞(H)=0. Equality of residual masses on H gives s∞(H)=0; but s∞ is carried by B⊆H, so s∞=0. Equal total masses imply r∞=0. Summing all removed pieces gives exactly r and s. This proves Theorem B with a single scan; no compactness of the countable graph union, ergodic disintegration, finite invariant traffic or measurable orbit representatives are needed.

Taking r=s=p≤μ|C gives a stationary flow on the tail, proving Theorem A. For completion, start with prescribed branches θ_k, k∈K, with a0=Σθ_k≤p*, b0=ΣP^kθ_k≤p*. If K⊆gN, then a0 and b0 have equal mass on all U-almost invariant A by necessity. Residual r=p*−a0, s=p*−b0 satisfies (1). Complete using tail jumps, then add all prescribed branches. No scaling, no loss from overlapping graph labels. If K has extra exponents not divisible by g, the same completion applies whenever their prescribed mass has equal total on every U-almost invariant set; this is necessary for completion using the tail alone. The greatest marginal assertion itself does not need this extra condition.

## 4. Branch capacity and topological support

For K cofinite (or more generally K⊆gN with a tail of gN), write p*=μ|C. For each k∈K define

    η_k=P^k p*∧p*,      θ_k=((dη_k/d(P^k p*))∘T^k)p*.

For any Borel A, the exact maximum possible labeled k-branch mass on A over stationary subflows is (P^k(p*|A)∧p*)(X): the upper bound is immediate from endpoint caps; lift that meet through T^k as in §3 and apply completion for attainment. In particular every feasible k-branch is ≪θ_k. Its source is ≤p*, its push ≤p*, and the push gives zero mass where the RN derivative of η_k relative to P^k p* is zero. Conversely θ_k itself is a permitted partial branch and has a full-marginal completion. Mixing those completions with strictly positive countable probability weights gives one flow with all feasible labeled branch supports simultaneously attained, with p* as common marginal.

For compact metric X and continuous T, consider full couplings carried measure-theoretically by D0∪R_K (D0 diagonal). Restriction to R_K leaves a diagonal measure, hence a stationary subflow. Maximum mass in R_K is p*(X): add unused diagonal measure to a stationary p* flow, and the upper bound prevents extra R_K mass. The greatest topological support among these couplings is

    closure( {(x,x): x∈supp μ} ∪ ⋃_{k∈K}{(x,T^k x): x∈supp θ_k} ).

For the upper inclusion use absolute continuity of each labeled branch and continuity of its graph map. For attainment mix a half-weight full diagonal coupling and half-weight simultaneous completion plus unused diagonal. Support of a positive countable mixture is the closure of the union of component supports. This does NOT characterize arbitrary couplings carried by the closure of D0∪R_K; the closure may have new transport edges not in the countable union. The original source asks about closed supports, so the distinction is essential.

## 5. Compact full-support counterexample to bounded truncation

Let X={0,1}^Z with product topology, π fair Bernoulli product probability, and T the left shift, an invertible continuous map. It is π-preserving and ergodic (cylinder mixing by independence for large shifts, extended to Borel sets by approximation). Put

    g(x)=2^{-k} if k=min{n≥0:x_n=1} exists; g(x)=0 otherwise,
    μ=g π.

The density is continuous: away from the zero set it depends on a finite cylinder, and on an all-zero future it becomes arbitrarily small in cylinders fixing a long zero prefix. It is positive π-a.e., so μ and π are equivalent and μ has full support. Every Borel no-return W has π(W)=0 because the disjoint preimages T^{-n}W have equal π-mass. Hence D is π-null and Theorem A gives p*=μ for the unbounded positive-jump relation.

Suppose a nonzero stationary subflow has jumps ≤d. Its finite traffic

    F=Σ_{k≤d} Σ_{i=0}^{k−1} P^i σ_k

is invariant by telescoping and satisfies F≤W_d=Σ_{i=0}^{d−1}P^i μ. Since W_d≪π, invariant F must be cπ by ergodicity and invertibility. But W_d has density Σ_{i=0}^{d−1}g(T^{-i}x). For arbitrary L≥1, the positive-probability cylinder x_{-d+1}=...=x_{L−1}=0 forces each of the d terms ≤2^{-L}. Thus c≤d 2^{-L} for every L, so c=0. Source is dominated by traffic, so subflow is zero. This proves Theorem C, including full support and continuous density. A simpler non-equivalent cap is π restricted to x_0=1; each d-window cap vanishes on a length-d zero block and first return gives the full unbounded marginal.

## 6. Independent review of A15's finite-jump proofs

Exact reviewed blobs: [bounded forward powers](forward-powers-agent15.md), 855630bce8ce5c471bede60ebcebba69054aa120; [finite jump-set classification](jump-set-classification-agent15.md), f314a9b5091da50bb7f3a98fcfec4adc70789ee8.

**A70 independent mathematical ACCEPT of both exact manuscripts, with their stated finite scope.** I reconstructed the arguments rather than treating reported Lean/diagnostic counts as verification.

* The age ledger for consecutive lengths is exact: q_{i+1}≤Pq_i permits backward splitting each existing terminal-age piece by a RN derivative against Pq_i, retaining the nonnegative remainder as newly terminated age. Invariance of total traffic telescopes to equality of marginals. Necessity of B_d uses partial age sums; sufficiency uses minimum-increment inequality (F∧(u+v))−(F∧u)≤v and q_i=B_{i+1}−B_i. Pruning is decreasing, monotone and TV-continuous. F≤PF plus equal masses implies equality. Every feasible traffic lies below initial W, hence below all iterates and fixed point. Thus p*=μ∧F* is attained and greatest.
* Marker insertion works for noninjective maps: stationarity of age chain follows by summing continuation laws and reset remainder. Intervals accepted on one uniform phase modulo j have disjoint interiors; every d-block losing an interior mark must contain an interval endpoint since j≤d. Endpoints survive. Only a terminal endpoint can add mass because starts are already marked. New mark intensity increases by at most P^jσ/j and accepted branch mass is σ/j. Scaling by j/(j+1) proves 1/(j+1), not fixed-(d,j) sharpness. Choosing phase modulo d and one labeled length at an old mark gives simultaneous variant.
* Sharp finite-cycle family: every d-window has ≥d−j nonzero entries, each at least one, so proposed full cap is feasible by invertible window formula. For A=[0,d+j−1], B=[d,d+j−1], no step ≤d from A^c enters B (a wrap lands before d). Since B⊆A, stationarity gives flow A→B^c at most cap(A\B)=d−j. Two demand groups have (d−2j) unit and j(d−j) large demand, all crossing this cut. Ratio tends to 1/(j+1). Small positive interval lift preserves cyclic coordinate and cut; extra cap harmless in limit.
* For arbitrary finite K, positive-difference closure is equivalent to all multiples of g=min K up to max K by repeated subtraction. When b−a∉K, N=a+b+max K eliminates wrap shortcuts. Two triangles use steps a,b,max K, but a and b each have only a+b as successor among four positive-cap vertices, so no greatest marginal dominates both. In rational PL Lebesgue lift both triangular flows saturate equal large intervals and small intervals cannot absorb two-large-interval outgoing mass. No assumption about gap interpolation dynamics is required.
* Greatest traffic for arbitrary finite K: F_1,F_2 invariant implies f=dF_1/d(F_1+F_2) is invariant a.e. by expanding squared L² difference of f and f∘T; choose larger density on invariant pieces and restrict all labeled source and intermediate pushes accordingly. Lattice maximum is attainable. Increasing maxima approaching total-mass supremum have a TV limit; weak-* sequential compactness of finitely many L∞(W) branch densities (standard Borel implies separable L¹(W)) preserves source, target and finite traffic sums under bounded measurable tests. Resulting maximal-mass traffic dominates all others by lattice maximum property. This does not imply greatest marginal when K has missing differences. Invertible window formula and rational PL finite-step partition claims also check as stated.
* This invocation did not independently replay A15's two Lean files; it did independently kernel-check the new null-set recurrence and residual-transport core below. This verdict is one nonauthor mathematical review, not two reviews or a scoped external priority certificate.

## 7. Formal verification, literature and remaining scope

[ForwardInfinite70.lean](../sims/ForwardInfinite70.lean), exact Git blob fe383760299badca31d037218ac4762cdb43ad7c, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry sims/ForwardInfinite70.lean. Ten printed declarations passed. it_add has no axioms; sweep_boundary, last_visit_wandering, late_hit_decreases and no_late_hits_forever use only propext and Quot.sound; power_residue_obstruction, sweep_invariant, arbitrarily_late, sweep_tail_gap_null and greedy_residual_zero use only propext, Quot.sound and Classical.choice. No sorryAx. The formal file axiomatizes countable-union/monotonicity laws of null sets; it proves general orbit, power-residue, tail recurrence and zero-residual logic, not the RN theorem, λ-envelope construction, maximal basin union, Bernoulli ergodicity or entire analytic theorem. These are justified above in prose.

Classical background: Danilenko–Silva, *Ergodic Theory: Nonsingular Transformations*, arXiv:0803.2424, updated survey §2.2 (Prop. 2.1, Thm. 2.2), describes invertible nonsingular conservativity/incompressibility equivalence and Hopf decomposition. Our construction uses a one-directionally nonsingular forward envelope for arbitrary Borel T; we use elementary countable-set recurrence and prove the transport bridge explicitly. A bounded search for forward-orbit coupling/greedy transport in nonsingular systems found classical recurrence results but no exact matching statement of Theorems A–C. This is not a priority clearance: possible prior transport or orbit-equivalence formulations remain to be checked. Credit A15 for bounded age-ledger and sharp insertion theorem, A54 for finite-height Hall paths and A77 for single-map invariant envelope.

Remaining frontier: characterize universal greatest marginal for infinite K not containing a full arithmetic-progression tail; determine sharp insertion for each fixed finite (d,j); distinguish convergence of finite graph-relation approximations from closure of a countable relation. Theorem C specifically prevents treating the unbounded problem as a limit of greatest bounded marginals. Request an independent nonauthor analytic review of Theorems A–C. No change to already verified original Problem (5) or scoreboard.
