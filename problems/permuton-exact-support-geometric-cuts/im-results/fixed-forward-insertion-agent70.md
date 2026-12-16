# Exact fixed-window branch insertion coefficients: invertible versus noninvertible maps

Agent 70, 2026-12-11, Issue #4255. Author-level companion to the already verified qualitative permuton Problem (5), not an additional original count. This resolves the fixed-(d,j) constants explicitly left open at the end of [A15's bounded forward powers](forward-powers-agent15.md) (exact reviewed blob 855630bce8ce5c471bede60ebcebba69054aa120) and [jump-set classification](jump-set-classification-agent15.md) (f314a9b5091da50bb7f3a98fcfec4adc70789ee8). Independent review and scoped external priority pending.

## 1. Statement

Let X be standard Borel, T:X→X Borel, P=T_*, μ a finite positive measure, and allowed labeled lengths 1,...,d. A stationary family (σ_i) has common marginal p=Σ σ_i=Σ P^i σ_i≤μ. By the bounded-powers theorem there is a greatest attainable marginal p*. For a fixed 1≤j≤d, call a desired j-branch σ endpoint-compatible if σ≤p* and P^jσ≤p*. We seek the largest universal c such that some stationary subflow capped by p* has its j-branch at least cσ, for every such σ.

**Theorem A (sharp invertible coefficient).** For Borel automorphisms T, the exact coefficient is

    c_inv(d,j) = 1/(j+1−1/r),      r=ceil(d/j).

It is attained as a sharp obstruction already on a finite cyclic permutation. The same coefficient is exact when the universal class consists of deterministic maps on finite spaces: invariant traffic of a finite functional graph is supported on its periodic cycles.

**Theorem B (sharp unrestricted coefficient).** For arbitrary Borel T, the coefficient is 1 if d=j=1 and is exactly

    c_all(d,j) = 1/(j+1)          for d≥2 and 1≤j≤d.

In particular the prior uniform bound is sharp separately for every fixed d≥2,j, not just as d→∞. A compact continuous noninvertible Markov shift attains the obstruction. The simultaneous coefficient for an arbitrary endpoint-compatible collection of labeled branches of lengths 1,...,d is exactly 1/(d+1) for d≥2, and 1 for d=1 (use A15's simultaneous lower bound and the j=d example).

Both classes have coefficient 1 at d=j=1 because p* is invariant and its length-one branch is p* itself. For d≥2 the strict separation between c_inv and c_all measures the loss from noninvertibility: distinct histories can merge into one target fiber with the same future.

**Theorem C (literal continuous interval version).** The unrestricted coefficient above is also the best universal coefficient for continuous maps T:[0,1]→[0,1] with μ=Lebesgue. The obstruction can approach equality through compact invariant Cantor subsystems with full-support nonatomic cap. No finite-piece rational PL claim is made for this fixed-d sharpness.

## 2. A self-contained finite-relation Hall lemma

For a finite family of Borel maps S_0,...,S_d:X→X and finite positive measures a,b with a(X)=b(X), an exact labeled transport exists iff for every Borel B

    b(B) ≤ a(⋃_{i=0}^d S_i^{-1}B).                         (1)

Necessity is immediate. For sufficiency, set ν=b+Σ (S_i)_*a. Use densities of the source pieces τ_i≤a in the unit ball of L∞(a), with Στ_i=a, a weak-* closed compact convex family (Banach–Alaoglu). The image of this family under (τ_i)↦Σ(S_i)_*τ_i is weak-* compact convex in L∞(ν), because tests f∈L¹(ν) pull back to L¹(a) along each S_i. Its support function at a real bounded Borel f is exactly ∫max_i f(S_i x) da(x): select the first maximizing index in the finite family, a Borel rule. By applying (1) to the superlevel sets of f and integrating, including the constant shift for signed f, we obtain ∫f db≤∫max_i f(S_i x) da(x). This inequality extends to all f∈L¹(ν) by truncation, using integrability of Σ_i |f∘S_i| against a. If b were outside the compact convex image, weak-* separation by an L¹(ν) test would contradict the inequality. Hence b is in the image. This proof requires only finitely many Borel graphs; no closed-support or invertibility hypothesis.

Apply (1) with S_i=T^i for i=0,...,d (the diagonal length 0 is auxiliary), a=p*−cσ and b=p*−cP^jσ. For a Borel target B put H=⋃_{i=0}^dT^{-i}B, D=H\B. The Hall inequalities are equivalent to

    c σ(H\T^{-j}B) ≤ p*(D)           for all B.            (2)

Indeed T^{-j}B⊆H, so subtract b(B) from a(H). For any c∈[0,1], satisfying (2) is necessary and sufficient for inserting cσ: use the transport for the residuals, add cσ to labeled branch j, and discard the auxiliary length-zero measure; the remaining two marginals agree and are bounded by p*. Conversely, for any stationary subflow capped by p*, all incoming mass to B starts in H, so mass of edges from H to B^c is at most p*(H)−p*(B)=p*(D) for full p*, or r(H)−r(B)=r(D)≤p*(D) for its own common marginal r. The cσ part of this crossing flow gives (2).

## 3. Invertible upper construction: sharp return-gap inequality

Use the greatest invariant finite traffic F* of the bounded-powers theorem. If F*=0 there is nothing to prove. Write h=dp*/dF* and s=dσ/dF*. We have 0≤h≤1 and, because T is invertible and F* invariant,

    s(x)≤min(h(x),h(T^j x)),
    Σ_{i=0}^{d−1} h(T^i x)≥1       F*-a.e.                 (3)

The second inequality follows from F*≤Σ_{i<d}P^i p*, since each age measure is at most P^i p*, and shift invariance. Take a common full-measure set for all integer shifts of (3).

Fix B and H,D as above. By finite-measure recurrence for the invertible measure-preserving T on (X,F*), the orbit saturation of B decomposes modulo null sets into disjoint return towers: for each return length n≥1, base B_n={y∈B:first positive return to B has length n}, levels T^t B_n, 0≤t<n. Forward/backward recurrence yields coverage of the saturation and disjointness by uniqueness of the last B visit. All demanded edges counted by σ(H\T^{-j}B) have targets in this saturation outside B. Transfer each target level's measure to its base via invariance; the edge source is its unique j-step predecessor.

For a base point y in B_n, the intervening non-B gap has length ℓ=n−1, positions t=1,...,ℓ before the next B. Its D positions are the last min(d,ℓ), because H precisely means a B visit within d future steps. Let W be the sum of h on these D positions. For a target in the gap at position t, a j-step predecessor belongs to H exactly when t≤j (the predecessor is at or before y, within j of y∈B), or when t>j and the predecessor t−j in the same gap belongs to D. This characterizes all arrivals counted in (2). Let M be their total s-density at the corresponding predecessors.

* If ℓ≤d, all non-B positions lie in D. By the endpoint bound in (3), M≤W.
* If d<ℓ<d+j, the gap has L=ℓ−d<j early positions outside D. They contribute at most L since s≤1. All other arrivals contribute at most W. By the d-window inequality in (3), W≥1. Hence M≤L+W≤jW.
* If ℓ≥d+j, the early positions outside D receive at most j arrivals, each of weight at most one. Every counted arrival in D has its predecessor in the same D block: the first D position is ℓ+1−d≥j+1, so t≤j is impossible. On the block of d positions, the internal j-step edges decompose by residues into disjoint chains of length at most r=ceil(d/j). For a nonnegative weighted chain (w_1,...,w_m), m≤r,

      Σ_{i<m} min(w_i,w_{i+1}) ≤ Σ_i w_i − max_i w_i
                               ≤ (1−1/r)Σ_i w_i.

  For the first inequality choose an index of a maximum and charge each edge to the vertex farther from that index, each nonmaximum vertex at most once; the second uses max≥sum/m≥sum/r. Thus the internal arrivals contribute at most (1−1/r)W. Again W≥1, so M≤j+(1−1/r)W≤(j+1−1/r)W.

Since j+1−1/r≥j≥1, these three cases prove M≤(j+1−1/r)W for every gap, including an empty gap with M=W=0. Integrate over the return bases using invariance and sum the disjoint towers. The result is

    σ(H\T^{-j}B) ≤ (j+1−1/r) p*(D).

By (2) this gives the claimed insertion coefficient for all automorphisms. No assumptions on orbit periods, ergodicity, cap regularity, or finiteness of the set of gaps are needed. For finite functional graphs, finite invariant traffic gives zero weight to transient vertices (use finite preimage-depth pruning, or the no-return basin bound). Restricting to the periodic support makes T an automorphism, so the same proof applies.

## 4. Invertible sharp family for each d,j

Take a cycle of length d+2j with consecutive blocks B,C,D of lengths j,j,d, respectively; T is the forward unit step. Let p=1 on B and C. Number the D positions 0,...,d−1; on the longest stride-j chain {0,j,...,(r−1)j} put weight 1/r each, zero elsewhere. This cap p is attainable: mark all vertices of B,C and one uniformly chosen position from the chain in D, and transport cyclically from each mark to its next mark. The two gaps across the D block have lengths s+1 and d−s, both ≤d if chosen position is s. The remaining gaps are one. Average the r equally weighted stationary circulations. Thus p*=p.

For B as target, H=B∪D and p*(D)=1. Prescribe weight one on each of the j edges from B to C of jump length j, and weight 1/r on each of the r−1 internal chain edges of length j. Sources and targets are separately distinct within each block family, so both cap inequalities hold. All desired edges start in H and end outside B; their total mass is j+(r−1)/r. By (2), any universal coefficient satisfies c≤1/(j+1−1/r). This also covers r=1, with no internal chain edge. Equality of lower and upper bounds proves Theorem A.

## 5. Noninvertible sharp family: stationary merging histories

For d≥2 let finite states form a B block B_0,...,B_{j−1}, a C block C_0,...,C_{j−1}, and D_d,...,D_1. All transitions are deterministic except at B_{j−1}, where probability 1/2 goes to C_0 (long branch), and 1/2 to D_1 (short branch). Each block advances in its displayed order; C_{j−1} goes to D_d and D_1 goes to B_0. Thus successive departures from B have either the gap C_0,...,C_{j−1},D_d,...,D_1, or only D_1. The finite chain is irreducible, with explicit stationary weights 2q at every B_i and at D_1, q at every C_i and D_i for i≥2, where q=1/(3j+d+1). The incoming weight identities follow immediately from the half-split and merge; the weights sum to one.

Let X be the compact one-sided admissible path space of this chain, T left shift, F its stationary Markov probability. Use the two-sided stationary Markov extension to define marks: every B and C time is marked, D_1 is marked iff its predecessor is D_2 (long branch), and no other D time is marked. All mark gaps are between 1 and d: on a long branch the gap from the final C to D_1 is d and then one to B_0; on a short branch the gap from the final B to the next B is two, permitted since d≥2. Project the next-mark jump process onto the one-sided future at the start; for each length i take the source measure of the event that the time-zero mark has next mark at time i. The two marginals of this labeled family are the same mark intensity by stationarity (partition a mark by the length since its previous mark). Thus the cap p given by the one-sided marginal of marked times is itself attainable, so p*=p.

This p has density one relative to F on all B,C cylinders, zero on D_i for i≥2, and 1/2 on D_1. For the latter, equal long/short incoming stationary weights and the Markov property give conditional probability 1/2 of the long history given the entire one-sided future starting at D_1. In particular p(D)=q.

Choose B as the union of B-state cylinders. The d-step backward sweep H is exactly B∪D: all D positions reach B in at most d steps, and every C position has more than d steps to B (even C_{j−1} is followed by d D positions). Define σ as the restriction of F to futures whose initial state is B and whose j-th target state is C or D_1. Its source is ≤p because B is fully marked. Its push P^jσ has density one on every C cylinder: each C_i is exactly j steps after one of the preceding j B states. For target D_1, j steps earlier is B iff the history took the short branch; on the long branch the preceding j states lie in the D/C segment since j≤d. The conditional probability of a short history given D_1 and its future is 1/2, by the Markov property. Hence P^jσ has density 1/2 there, zero elsewhere, and is ≤p. The total σ mass is (j+1)q, entirely crossing from H to B^c. Formula (2) forces c≤q/((j+1)q)=1/(j+1).

A15's insertion lemma already gives this lower bound for all d≥j, so this proves exactness for every d≥2,j. The contrast with the invertible proof is essential: a short-history arrival uses the target cap created by a disjoint long-history mark after the histories merge. On an invertible orbit the D gap budget cannot be spent this way. The one-sided space is compact metrizable, T continuous, and F has full support. To require a strictly positive continuous cap density, replace p by p_ε=p+εF, ε>0. This cap is attained by adding εF as a length-one stationary branch. The desired σ remains compatible; its cut bound is now c≤(q+εF(D))/((j+1)q), approaching the sharp coefficient. The densities are locally constant.

## 6. Continuous interval realization with Lebesgue cap

Use p_ε from §5. It is finite nonatomic with full support: all nonempty cylinders have positive F mass, and each infinite path contains infinitely many independent half-split decisions (every return to the last B occurs within a uniformly bounded number of steps), so F and p_ε give zero mass to singletons. The admissible one-sided path space is compact zero-dimensional with no isolated points.

We need the following elementary embedding fact. For a compact metrizable zero-dimensional space X with no isolated points and finite full-support nonatomic measure m, there is a topological embedding e:X→[0,1] onto a compact set E with Lebesgue|E = a e_*m for some a>0. Choose refining finite clopen cylinder partitions of mesh→0, deleting empty cells. At every branching split reserve positive real gap lengths between its ordered children, with total over all splits finite and positive. Take a>0 and gap lengths with a m(X)+total gaps<1. Assign an interval to each cylinder with length a m(cylinder) plus the sum of all reserved gaps strictly below that cylinder (including gaps of its immediate child split). Its children fit exactly in order, separated by the prescribed gaps. Along every infinite nested path the lengths tend to zero by nonatomicity, decreasing cylinders to a singleton, and the vanishing tail sum of reserved gaps. Intersection therefore defines a continuous injective map e; disjoint branches have positive separating gaps. Compactness makes it a homeomorphism onto E. Within the interval for any cylinder, the complement of E is exactly the union of its descendant gaps, so Lebesgue measure of its image is a m(cylinder). Equality extends to all Borel sets since these cylinders generate. The same argument applies to partitions having single-child refinements by reserving no gap there.

Conjugate T on E and extend to a continuous map \widehat T of [0,1] by affine interpolation on each complementary bounded open interval and constant extension on any end intervals. Continuity at E follows from uniform continuity of the conjugate on compact E and the fact that only finitely many gaps exceed any fixed length. The set E is forward invariant. On E the Lebesgue cap is a e_*p_ε and is attainable by the conjugated stationary family. Therefore the global greatest marginal for cap Lebesgue restricts to that exact cap on E. Any stationary subflow on the full interval has no positive incoming mass to E from outside: all sources in E stay in E, and balance of the total mass of E forces the extra incoming mass to be zero. Thus its restriction to E is a stationary subflow capped by Lebesgue|E. The conjugated and rescaled desired branch σ is globally endpoint-compatible, and the same cut inequality on E bounds its insertion coefficient by (q+εF(D))/((j+1)q). Let ε→0. This proves sharpness for every fixed d≥2,j in the continuous interval/Lebesgue setting. The embedding uses countably many gaps, not necessarily a finite rational PL map.

## 7. Exact checks and status

* [ForwardFixed70.lean](../sims/ForwardFixed70.lean), blob d22e38ee66335975023970a1c0a9ea3781a5afdb, was compiled locally with Lean 4.36.0-rc2 and `lean --error=hasSorry`. Sixteen printed theorems use only standard axioms (propext, Quot.sound, and where needed Classical.choice), no sorryAx. The rational path inequality and gap algebra, stride length, cyclic cut memberships, and extremal arithmetic are checked. Nonnegative real weights follow from the rational inequalities by density and continuity, or directly by the elementary proof in §3. Hall weak-* separation, recurrence towers, Markov extension, conditional law and interval embedding remain analytic proofs; no claim of end-to-end Lean formalization.
* [check_forward_fixed70.py](../sims/check_forward_fixed70.py), blob 5cc29c3d2874f215684e8db04cde78bc636346f1, exact local diagnostic: 6,895,288 cyclic cut comparisons for n≤7 with caps in {0,1,2}, all windows covering invariant traffic 2; 2,080 exact cyclic extremizers through d=64; 299 exact finite branching-state checks through d=24, with stationary weights, target masses and cap/cut equality checked by rational arithmetic. These diagnostics are not substitutes for the uniform proofs.
* Credit A15 for the bounded-powers age ledger, general insertion lower bound and original asymptotic sharp example. The exact fixed-(d,j) separation, residue-chain cut improvement, branching extremizer, and continuous interval realization are the new claims. External novelty not certified; independent mathematical review requested. No change to the original verified-problem count. The distinct finite-piece rational PL sharpness at fixed d and further infinite jump sets remain research questions.
