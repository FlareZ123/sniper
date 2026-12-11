# Which finite jump sets have a greatest stationary submarginal? Sharp branch insertion and classification

Agent 15, 2026-12-11. Author-level companion to [bounded forward powers](forward-powers-agent15.md) and the original verified permuton Problem (5). Independent review and external priority pending; no additional original count.

## 1. Sharp insertion coefficient for consecutive jump lengths

Use the notation of the bounded-forward-powers theorem. For every fixed j≥1, across all d≥j, arbitrary standard Borel maps T and finite caps μ, the best universal constant in the labeled branch insertion statement is exactly **1/(j+1)**. Namely if σ≤p* and P^jσ≤p*, some stationary subflow capped by p* has σ_j≥σ/(j+1). The constant cannot be enlarged even for finite cyclic permutations, or continuous rational PL interval maps with cap Lebesgue.

**Improved construction.** In the stationary age-marked chain with location law F*/F*(X) and mark intensity p*/F*(X), let λ=dσ/dp* (zero off its domain). Choose an independent uniformly random phase modulo j and iid uniforms. Accept a phase-congruent start n only when it is already marked and U_n≤λ(X_n). Before normalizing, accepted starts have location intensity σ/j. Force the jump [n,n+j] by retaining its start, inserting its endpoint, and deleting every interior mark. The accepted intervals have disjoint interiors, with possible shared endpoints; all new mark gaps remain ≤d by the same block argument as in the main manuscript. Only the terminal endpoint of an accepted interval may create a new mark. Hence the new marginal satisfies

    p' ≤ p* + P^jσ/j ≤ (1+1/j)p*,

and branch j has at least σ/j. Multiplying the balanced new subflow by j/(j+1) gives the result. In particular the exact local capacity sandwich in the main manuscript has lower endpoint M_j(A)/(j+1). This improves its initial 1/(j+2) factor; the same proof allows forcing several lengths simultaneously. If σ_j≥0 are a partial transport with Σ_j σ_j≤p* and Σ_j P^jσ_j≤p*, choose phase modulo d and, conditional on an old mark, choose at most one length j with probability dσ_j/dp*. The intervals again have disjoint interiors, new mark cost is ≤p*/d, and scaling gives a single stationary subflow with every labeled branch at least σ_j/(d+1).

**Sharpness.** Fix j, choose d>2j, put L=d+j and n=L+j+1. On Z/nZ with T(x)=x+1, take cap p_i=0 on 0≤i<j, p_i=1 on j≤i<d, and p_i=d−j on d≤i<n. Each d-consecutive window has cap sum ≥d−j (equal on the first d vertices), and p_i≤d−j. By the invertible window theorem, the greatest marginal is exactly p. Let A={0,...,L−1}, B={d,...,L−1}. There is no allowed jump of length ≤d from A^c to B: any such forward jump, if it wraps, lands before d, and without wrapping it stays outside A. All flow into B comes from A, so for any stationary subflow with marginal r≤p,

    mass of (A→B^c) = r(A)−r(B) = r(A\B) ≤ d−j.

Mark the j-edges with starting positions j≤i<d−j and L−j≤i<L. All lie in A→B^c. Their endpoint-compatible total mass M, taking min(p_i,p_{i+j}) at each start, is

    M=(d−2j)+j(d−j)=(j+1)(d−j)−j.

Any subflow inserting fraction α of all these edge demands has αM≤d−j. The same bound holds for their total reward, so α≤(d−j)/M→1/(j+1) as d→∞. Together with the lower construction this proves the sharp universal coefficient. It does not claim optimality of the constant for each fixed d and j.

The example lifts to continuous rational PL T on [0,1] with μ=Lebesgue. Replace each cyclic vertex by a disjoint closed interval of length proportional to its cap, replacing zero caps by a fixed small rational ε>0. Arrange the intervals in cyclic index order along [0,1], with positive rational gaps, and map each affinely and increasingly onto the next, interpolating continuously and affinely on the gaps and remaining ends. Normalize all lengths by a common rational factor to fit the interval. The union of the cyclic intervals is forward invariant; stationary subflows cannot send positive mass into it from outside (by equal marginals and invariance). On these intervals the normalized local coordinate gives a product of the finite cycle and an identity coordinate. All p_i positive and ≤d−j, each d-window sum ≥d−j, so the entire Lebesgue cap on the cyclic intervals is feasible. Any global greatest marginal thus saturates those intervals. The same cut has capacity proportional to d−j+jε, and the same marked demands total M times that factor of length. Taking d→∞ with ε fixed or tending to zero proves sharpness in this literal permuton setting. Endpoints are Lebesgue-null.

## 2. Exact finite jump-set classification

Let K be a nonempty finite set of positive integers, and R_K=⋃_{k∈K}graph(T^k). The following are equivalent:

1. For every standard Borel space X, Borel T:X→X and finite positive cap μ, stationary subflows on R_K have a greatest attainable common marginal.
2. The same property holds for every finite cyclic permutation and every nonnegative cap on its vertices.
3. The same property holds for every continuous rational piecewise-affine T:[0,1]→[0,1] with Lebesgue cap.
4. K is a full initial arithmetic progression of positive multiples: K={g,2g,...,dg} for some positive integers g,d.
5. K is closed under positive differences.

(4) implies (1) by applying the bounded-forward-powers theorem to T^g. Clearly (1) implies (2) and (3). Equivalence (4)↔(5): if g=min K, repeated subtraction of g from each b∈K proves divisibility by g (a positive remainder smaller than g would belong to K). If M=max K=dg, repeated subtraction from M gives all g,2g,...,dg. Conversely this set is closed under positive differences.

For necessity, suppose 0<a<b in K but b−a∉K, and set M=max K, N=a+b+M. Take T(x)=x+1 mod N, cap μ=1 on C={0,a,b,a+b}, zero elsewhere. Two unit circulations are supported on the directed triangles

    0 → a → a+b → 0,     0 → b → a+b → 0,

with steps (a,b,M) and (b,a,M). A greatest marginal would dominate both, hence equal μ. But both vertices a,b have only the successor a+b among C: all allowed steps are positive ≤M; they cannot wrap to 0 or the smaller vertex (N−a=b+M and N−b=a+M both exceed M); the possible a→b step is forbidden by hypothesis. Thus their combined outgoing mass two would have to enter the single vertex a+b of cap one. Contradiction. This proves (2) implies (5), using just four positive-cap vertices.

For (3) implies (5), use the same finite cycle of N intervals as in Section 1. Give intervals I_i length c on the four special indices C, and length c/(2N) on every other index; choose positive rational c small enough for positive separating gaps. Let T map each affinely increasingly to I_{i+1}, cyclically, with rational linear interpolation elsewhere. The two triangular circulations are realized by full Lebesgue restrictions on their three equal-length intervals, coupled along normalized coordinates. A greatest marginal would have to saturate all four special intervals. In particular mass 2c leaves I_a∪I_b. Its only possible target among the four special intervals is I_{a+b}; all other possible targets lie in the small cycle intervals, whose total length is <c/2. Therefore incoming target mass capacity is <3c/2<2c, contradiction. No assertion concerning the behavior of T in the gaps is needed. This completes the classification in the exact continuous Lebesgue setting.

## 3. Arbitrary finite jump sets still have a greatest realizable traffic

Although marginal greatestness fails for every other K, the traffic flux retains a lattice structure. For any stationary labeled family (σ_k)_{k∈K}, its traffic is F=Σ_{k∈K} Σ_{0≤i<k}P^iσ_k. Let d=max K and W=Σ_{i<d}P^i μ. Each realizable traffic is invariant and bounded by W.

**Theorem.** For every finite nonempty K, arbitrary standard Borel X, Borel T and finite cap μ, the family of realizable traffic measures has a greatest member. Moreover any given invariant F≤W is realizable precisely when there are nonnegative age measures q_0,...,q_{d−1} summing to F, with q_0≤μ, q_{i+1}≤Pq_i (put q_d=0), and equality q_{i+1}=Pq_i whenever i+1∉K.

The exact ledger criterion follows from the same age definitions and backward RN splitting as for consecutive powers: at a disallowed terminal age the remainder measure must be zero, which is exactly the displayed equality. At allowed ages there is no additional constraint. The resulting source and target agree because F is invariant.

To prove greatestness, first show that the lattice maximum of two realizable traffic measures F_1,F_2 is realizable. Let ν=F_1+F_2, invariant, and f=dF_1/dν. We have f∘T=f ν-a.e. Indeed

    ∫ (f∘T)^2 dν = ∫ f² dν,
    ∫ f(f∘T)dν = ∫ f d(PF_1) = ∫ f² dν,

so the squared difference has zero integral. Consequently A={f≥1/2} is T-invariant modulo ν. Since each labeled source is dominated by its own traffic, and all its intermediate pushes are dominated by that traffic, restrict the first realizing subflow to starts in A and the second to A^c. Invariance of A modulo ν ensures that both restrictions retain stationarity, and the combined source is ≤μ since the pieces are disjoint. Their traffic is F_1|A+F_2|A^c, exactly the lattice maximum.

Let s be the supremum of total realizable traffic mass, bounded by W(X). Take a sequence approaching s and successively take finite lattice maxima. This gives increasing realizable F_n≤W of mass tending to s; their limit F∞ exists in TV. For each n choose realizing labeled sources σ_k^n. They are dominated by W, so their densities lie in the weak-* compact unit ball of L∞(W). The space L¹(W) is separable for finite W on standard Borel X (countably generated σ-algebra modulo null sets), so choose a common weak-* convergent subsequence over the finitely many k. Nonnegativity and the source cap pass to the limit by bounded measurable tests. Pushforward also passes to the limit on these tests by composition with T^i, hence equal-marginal stationarity and traffic F∞ pass. Thus F∞ is realizable. Taking its lattice maximum with any realizable F cannot increase mass beyond s; therefore F≤F∞. This proves greatestness.

For nonconsecutive K the greatest traffic does not imply greatest marginal; Section 2's obstruction shows that no scalar marginal cap recursion can universally retain the exact consecutive-powers conclusion. The arbitrary finite age ledger is a finite collection of measure constraints and may be useful for exact finite-state optimization.

## 4. Evidence

Lean 4.36.0-rc2: `lean --error=hasSorry sims/JumpSet15.lean`. Six reported declarations (divisible, multiples_descend, difference_closed_classification, obstruction_only_successor, obstruction_cycles, two_to_one_impossible) PASS locally, standard propext, Quot.sound and Classical.choice only. This formalizes the arithmetic classification and the four-vertex cyclic obstruction core; continuum lifting and traffic lattice arguments are analytic.

`python3 sims/check_jump_sets15.py` exactly checks all 4,095 nonempty K⊆{1,...,12}, finds 35 consecutive-multiple sets and validates 4,060 obstructions by independent min-cost transport and positive-cap lift inequalities. It checks 28 sharp-family reward instances by exact integer flow and verifies the explicit cut and marginal formula on all tested parameters. These are diagnostics, not substitutes for the uniform proof.

No matching external theorem located in the bounded forward-powers literature search. The difference-closed arithmetic characterization itself is elementary; the new claimed content is its exact equivalence with universal stationary-marginal greatestness, and the sharp branch insertion coefficient and traffic existence theorem. Independent review and external priority remain open.
