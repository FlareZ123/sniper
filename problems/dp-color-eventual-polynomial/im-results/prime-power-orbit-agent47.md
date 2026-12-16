# First-rank orbit separation: exact DP quasiperiods for every cyclic prime-power triangle group

Agent47, 2026-12-02. New analytic companion to the original DP eventual-polynomiality question. Extends [finite-triangle-group-period-agent47.md](finite-triangle-group-period-agent47.md) beyond the even-shortest-visible-cycle assumption. Independent review and scoped external priority pending; no additional original-problem count. In contrast to the mixed macroscopic orbit construction in [mixed-orbit-period-agent47.md](mixed-orbit-period-agent47.md), the subgroup-chain case admits a complete greedy optimization, not merely an invisible-orbit sufficient condition.

## 1. General finite-group first-rank separation theorem

Let G be a finite connected simple graph on n vertices and M edges. Gauge a full q-cover along a spanning tree, and let Gamma be its triangle group (edge generators, reversed edges inverse, tree generators trivial, all oriented triangle products trivial). Assume Gamma is finite of order N. A triangle-flat cover is exactly a finite Gamma-action. All sufficiently large minimum full covers are flat, by the finite-group linear repair argument recalled below.

For each transitive Gamma-set O and each nonempty connected edge-subgraph K of G define the rational normalized profile
```
v_O(K) = |{x in O : every closed-walk gain at a root of K fixes x}| / |O|.
```
Changing the root conjugates the gains and bijects the fixed points. Here K denotes its edge set and incident vertices; different edge sets on the same vertex set are counted separately. Define rank r(K)=|V(K)|-1. Two transitive types are **profile-equivalent** if their entire v vectors agree, not merely their marginal cycle fixed-point counts.

For two nonequivalent types O,U let r(O,U) be the smallest rank at which their connected-subgraph profiles differ, and put
```
Delta(O,U) = sum_{K connected, r(K)=r(O,U)}
                  (-1)^|E(K)| (v_O(K)-v_U(K)).
```
This is a finite rational sum. Say U is **first-rank preferred** to O when Delta(O,U)>0. It is not sufficient to compare later ranks if the first differing rank has cancellation.

**Theorem A.** Suppose some type U is first-rank preferred to every type not profile-equivalent to U. Let S be the set of sizes of transitive types profile-equivalent to U, and d=gcd(S). Then:

1. Every sufficiently large optimal full cover uses only boundedly many points outside the preferred profile class; more precisely it contains fewer than N/|O| copies of each inferior type O.
2. The DP color function is eventually a quasipolynomial of **minimal period exactly d**. Its constituents have rational coefficients. On all sufficiently large multiples of d the optimum is the single formal preferred-profile polynomial Q_U(q). On all other sufficiently large q the optimum is strictly larger than Q_U(q).
3. The hypothesis and d are finite, computable from the graph and its finite triangle group. It is enough to check U against all other profiles, not to impose pairwise separation between inferior types.

If all profiles are equivalent the condition is vacuous; the trivial orbit belongs to the class, so d=1. The theorem includes nonabelian finite groups whenever the stated connected-profile test succeeds.

### Proof of Theorem A

We recall the needed eventual flatness, including the uniformity in q. Choose a representative word w_g for each g in Gamma, w_1 empty. For the input tree-gauged permutations sigma_g=p(w_g), the finite list of relations w_g w_h w_(gh)^(-1) and w_(g_e)^(-1)e is expressible as products of conjugates of presentation relators. Let D be the sum of Hamming defects of all triangle gains. Bi-invariance of Hamming distance bounds the sum of all word-relation defects by a constant times D. Remove the set B of points at which any multiplication sigma_g sigma_h=sigma_(gh) fails. Its complement is invariant under every sigma_k: at any good x,
sigma_g sigma_h sigma_k x=sigma_g sigma_(hk)x=sigma_(g(hk))x=sigma_((gh)k)x=sigma_(gh)sigma_k x.
The good restrictions form an action, extended by fixing B. Comparing with the input edge words gives H<=C(G)D edge-point disagreements. The equality-assignment count for edge subset F is the product over connected components of their root fixed-point counts; denote rank r(F)=n-c(F), with all n vertices included. Two covers differing at H edge-points differ in this count by at most H q^(c(F)-1): an assignment in the symmetric difference has a changed edge-point and propagation along a component spanning tree determines its entire component. Forest terms agree. Rank-two nonforest terms are exactly triangles with isolated vertices, and repair reduces their proper-color contribution by D q^(n-3). Other affected ranks are >=3, with total error at most H 2^M q^(n-4). Thus q>C(G)2^M forces every minimizing full cover flat. Partial matchings cannot improve the minimum because completing them only removes colorings. This is the same repair lemma as in the preceding finite-group manuscript; no new stability theorem is assumed.

For a flat action A write f_A(K) for its connected-component equality count, including f_A(singleton)=q. If the action has multiplicities m_O then
```
f_A(K) = sum_O m_O |O| v_O(K),
P_A(q) = sum_{F subset E(G)} (-1)^|F| product_{K component of F} f_A(K).
```
All terms with only tree components are independent of the action. The profiles are additive in the number of points.

Replace a points consisting of copies of an inferior O by a points consisting of copies of U. For every K the change in f is a(v_O-v_U), with absolute value <=a. Nothing changes below rank r=r(O,U). At rank r, an affected component must have rank at least r; the rank of an edge subset is the sum of component ranks. Thus an affected rank-r edge subset has exactly one connected component of positive rank, on r+1 vertices, and all other vertices isolated. Its aggregate contribution to the difference old minus new is exactly
```
a Delta(O,U) q^(n-r-1).
```
For a higher-rank subset, telescope its product of at most n factors, each between 0 and q. The absolute difference is at most n a q^(n-r(F)-1); summing gives at most n a 2^M q^(n-r-2). If there are no higher ranks the error is zero. Consequently the replacement strictly improves for q>n 2^M/Delta(O,U), uniformly in the surrounding action and in the replacement size a. There are finitely many transitive types. Every orbit size divides N, so N/|O| copies of O can be replaced by N/|U| copies of U. This proves the claimed bound on inferior multiplicities.

Fix a bounded pattern of inferior multiplicities, with total size b. Every other point lies in the preferred class and contributes its common profile v_U. Thus the connected counts are the affine functions
```
f(K) = (q-b) v_U(K) + sum_inferior m_O |O| v_O(K).
```
The resulting proper-color polynomial has rational coefficients. The remaining mass q-b must lie in the additive semigroup generated by S. For a finite set of positive integers of gcd d, this semigroup contains every sufficiently large multiple of d and no nonmultiples: divide by d, reduce mod a chosen generator, use the fact that nonnegative sums generate the entire finite cyclic residue group, and add copies of that generator to a fixed representative in each residue. Therefore, for large q, the feasibility of each of the finitely many bounded patterns depends precisely on q mod d. A finite set of rational polynomials has an eventual minimum equal to one of them. This proves eventual period d.

For minimality, define Q_U by substituting f(K)=q v_U(K) even when q points of that profile are not feasible. Consider any nonempty bounded inferior pattern. Choose the smallest distinguishing rank r among its occupied types relative to U. All terms below r agree with Q_U. The leading difference at rank r is
```
q^(n-r-1) sum_{O:r(O,U)=r} m_O |O| Delta(O,U) > 0.
```
Every other difference has degree at most n-r-2 by the same telescoping bound, because b is constant. Thus every nonempty bounded pattern has strictly greater count than Q_U for all sufficiently large q. The empty pattern is feasible exactly on sufficiently large multiples of d. If t were an eventual period not divisible by d, the polynomial on residue 0 mod t would agree with Q_U on infinitely many multiples of lcm(t,d), hence identically; but infinitely many multiples of t are not divisible by d and have strictly larger values. Contradiction. This proves minimality.

We will also use a uniform **mixed replacement** version. If U is preferred to each O used in a block of at most N points, all block types may be replaced together by U whenever the block size is divisible by |U|. Let r be the smallest distinguishing rank of the occupied types. The leading coefficient of the difference is a sum of strictly positive terms as above. If delta is the minimum positive Delta over all preferred pairs in the graph, that coefficient is at least delta (the changed nonempty mass is integral). The error bound is n N 2^M q^(n-r-2). Thus every such mixed replacement strictly improves for q>n N 2^M/delta, uniformly. No assertion is made for cancellations or for pairs whose first-rank signed sum is zero.

## 2. Exact theorem for cyclic prime-power triangle groups

**Theorem B.** Suppose Gamma=C_(p^a), p prime, a>=1, with no restriction on odd cycles, transitive orientation, or parity of the shortest visible cycle. For i=0,...,a let O_i be the transitive action on p^i points, with stabilizer H_i=p^i Gamma. For every unoriented simple cycle C of G with nonidentity gain, let v(C) be the p-adic valuation of that gain in the range 0,...,a-1 (invariant under reversal and choice of generator). Define
```
L_v = min{|C| : v(C)=v}, with min empty = infinity.
```
For i<j set L(i,j)=min_{i<=v<j} L_v. Then:

* If L(i,j)=infinity, the two types have identical full connected profiles.
* If L(i,j) is finite and even, O_j is first-rank preferred to O_i. If it is odd, O_i is first-rank preferred to O_j.
* These comparisons give a total preference order on profile classes, with each class a contiguous interval in i. Let b be the least exponent in the unique best class. The exact minimal eventual DP quasiperiod is p^b.
* After replacing equivalent orbit types by copies of the smallest type in their class, every sufficiently large optimum has the same canonical orbit multiplicity pattern. Start with remaining mass q, visit class representatives in preference order (best first), take as many copies of each size p^i as fit, and pass the remainder to the next type. This greedy algorithm gives the exact minimum count by the inclusion-exclusion formula above. The bulk mass is p^b floor(q/p^b), and the residual pattern is a deterministic function of q mod p^b.

In particular **every graph with finite cyclic prime-power triangle group has an eventual quasipolynomial**, and it is polynomial exactly when b=0. The best orbit need not be regular or invisible. All large-q claims are uniform for the fixed graph.

### Proof

Because Gamma is abelian, every point of O_i has stabilizer H_i, so v_i(K) is 1 if every simple-cycle gain of K belongs to H_i and 0 otherwise. Fundamental cycles of a component spanning tree generate its gain subgroup; equivalently all simple cycles suffice. Reversals and conjugations do not change membership. Thus for i<j we have v_i(K)>=v_j(K) on every connected edge-subgraph.

If the profiles differ, some connected K has a simple cycle whose gain lies in H_i but not H_j. Such a gain has valuation in [i,j-1]; conversely a single cycle of that valuation distinguishes the types. Hence the least differing rank is L(i,j)-1, or there is no difference. At this least rank an affected K has exactly L(i,j) vertices and contains a distinguishing simple cycle C on them. If K includes a chord of C, split C along that chord into two strictly shorter simple cycles. Since v_i(K)=1, both subcycle gains lie in H_i. By minimality of L(i,j), both then lie in H_j, so their signed sum (the gain of C) lies in H_j, contradiction. Thus K is precisely the distinguishing cycle and the least-rank signed sum is (-1)^L times the positive number of such cycles. This proves both the parity comparison and absence of first-rank cancellation.

For transitivity, form the finite vector s_i whose rank-r entry is sum_{K connected,r(K)=r}(-1)^|E(K)| v_i(K). For nonequivalent types the first nonzero difference between these vectors has precisely the above sign, since all earlier connected profiles agree. Hence lexicographic order of s_i is exactly the preference order. Equality of vectors here occurs exactly for profile-equivalent types. Equivalence classes are intervals because each adjacent valuation absent from all simple cycles makes the adjacent profiles equal, and any present valuation separates across that boundary. The best class therefore satisfies Theorem A, with gcd of its p-power sizes p^b.

For the exact greedy statement, normalize equivalent types to the smallest size: this preserves every connected count since the original orbit size is a multiple of the representative. At a stage with remaining mass R let O_i be the highest-preferred representative with size p^i<=R, ignoring classes already fixed at previous stages. Larger sizes than R are impossible. Any worse type larger than p^i can be replaced by copies of O_i, improving strictly. For the remaining worse types of sizes <p^i, any multiset of p-powers of total mass at least p^i contains a submultiset of sum exactly p^i: iteratively bundle p tokens of equal size into one token of the next size, recording the original tokens. If no token of size p^i is ever produced, the total is at most sum_{j=0}^{i-1}(p-1)p^j=p^i-1, contradiction. Every such bundle can be replaced by one O_i and strictly improves by the mixed replacement bound of section 1. Each exchange involves at most N points. Consequently an optimum must take floor(R/p^i) copies of the best feasible type. The residual is smaller than p^i; repeat with the remaining worse types. Since size 1 is available this terminates. The finite uniform threshold applies to all stages and all q, so no lexicographic asymptotic approximation is being substituted for exact optimum. The greedy pattern is unique after normalization; original equivalent larger orbits may of course occur at no change in count.

For the best class R=q at the first feasible stage once q>=p^b. All subsequent masses and decisions depend only on q mod p^b. Substitution of the affine bulk count and the fixed residual counts gives the promised explicit rational-polynomial constituents. Theorem A already proves minimality even if some nonzero residue constituents happen to coincide.

## 3. Complete realizability of strict preference orders

The previous theorem determines the optimal type from the shortest-cycle spectrum. We can also classify which strict preference orders can occur.

Call an ordering of 0,...,a **separable** if it is obtained recursively as follows: split a consecutive interval of indices into two nonempty consecutive intervals, recursively order each, and concatenate the two ordered blocks in either order. The singleton interval has its unique order. This is the usual direct/skew-sum definition of separable permutations, stated here without relying on their pattern-avoidance characterization.

**Theorem C.** For every p and a>=1, the strict preference orders of the a+1 distinct profile types in graphs with triangle group C_(p^a) are exactly the separable orders. In particular every b in 0,...,a is realized as the best exponent with distinct profiles, so all periods p^b occur for the same fixed abstract triangle group. For b<a the theorem gives graphs outside the even-shortest-visible-cycle hypothesis, including eventual polynomiality for a nontrivial finite triangle group.

Necessity: distinct adjacent types mean every L_v is finite. Select a globally shortest L_v in the interval of valuations. Every comparison crossing its cut v|v+1 uses that same minimal length and parity; ties at equal length have identical parity. Thus the two consecutive blocks are wholly ordered in one direction. Recurse on each interval, proving separability.

For sufficiency, take a recursive split tree for the desired order. Assign the a cut valuations distinct lengths L_v in preorder, every ancestor cut preceding its descendants. Choose each length even if its right block is preferred, odd if its left block is preferred. Pick a sufficiently large even L0>=2a+4; the successive lengths can be chosen strictly increasing in [L0,L0+2a), hence all >=4 and <2L0. Then all comparisons of Theorem B realize exactly the desired order, provided these are the actual shortest simple-cycle lengths at each valuation. We now construct a graph realizing the whole spectrum, not just its pairwise comparisons.

### 3.1 Realizing the spectrum with a long relator collar

Start with a triangle-free wedge B at one root of a private simple cycle C_v of length L_v for every v=0,...,a-1. Give one oriented edge on C_v gain p^v in C_(p^a) and all other edges gain zero (reverse edges have negative gain). A spanning tree deletes the gain edges. The free graph group has generators t_v given by the oriented cycles. Attach relator disks along closed walks representing
```
t_0^(p^a)=1,
t_v t_0^(-p^v)=1 for 1<=v<a.
```
These walks have no stationary steps, length ell>=4 and total gain zero. For each walk u_0,...,u_ell=u_0 use its own D=2L0 collar layers. Write v_(0,i)=u_i and introduce distinct new vertices v_(h,i), h=1,...,D and i mod ell. Join horizontal neighbors v_(h,i),v_(h,i+1), vertical pairs v_(h,i),v_(h-1,i), and diagonals v_(h,i),v_(h-1,i+1). Add a private cap joined to all last-layer vertices. The strip triangles and cap triangles are actual graph triangles, even if the walk revisits base vertices. Assign vertical gain zero, horizontal/diagonal gain equal to the corresponding oriented base step, and cap-to-last-layer gains the cumulative base-step sums; the sum around the closed relator is zero.

The triangle group is exactly C_(p^a). To see it algebraically, extend the base spanning tree by every vertical and one cap edge to position zero per disk. Each new generator is eliminated by the two strip triangles per step and the cone triangles, leaving exactly the base generators with the displayed relator walks. This presentation is cyclic of order p^a. Extra graph triangles can only take a quotient; the indicated gain assignment satisfies every triangle and maps onto C_(p^a). Indeed a triangle avoiding caps projects to a base closed walk of length <=3 after deleting collapsed edges, and such a walk has zero gain in the triangle-free B. Triangles meeting a cap are cone triangles and have zero gain by the cumulative assignment. This proves the group assertion without a topological realization assumption.

### 3.2 No new shorter valuation cycles

Outside caps, project v_(h,i) to u_i. Each edge either collapses (vertical) or projects to one base edge with the same gain. A simple cycle of length <2L0 meeting a base vertex cannot meet a cap, since cap-to-base distance is D+1. A cycle meeting no base vertex lies in one disk and has zero gain: the prefix-sum potential at position i, the same at every layer, and zero at its cap gives all gains as differences. Thus any nonzero-gain simple cycle of length <2L0 projects to a base closed walk of length at most its own.

Every nonzero-gain base closed walk decomposes by repeated-vertex splitting and backtrack deletion into simple base cycles, with summed gains. The only simple base cycles are the wedge cycles C_v, each of length >=L0. A walk of length <2L0 contains at most one such cycle, so its nonzero gain is +/-p^v, and its length is at least L_v. The original C_v is retained and attains that length. As L_v<2L0, no shorter simple cycle of valuation v can have appeared. The entire designated shortest-cycle spectrum is therefore exact. This completes the constructive proof of Theorem C.

The strict first-rank preference orders include every possible best exponent: recursively put the interval containing b before the other interval until b is isolated, choosing the remaining interval orders arbitrarily. For b<a the class b fixes some nonidentity gains and thus is not invisible; if all shortest visible cycles for that orbit were even, the regular orbit would be preferred by the rank comparison. In fact L(b,a) must be odd. These examples show that the prime-power theorem is genuinely outside the earlier even-cycle sufficient criterion.

## 4. Exact diagnostics and limits

[Standalone exact Python diagnostic](../sims/prime_power_orbit_agent47.py) checks greedy signed-rank optimization by independent unbounded-knapsack DP, covering all spectra in {4,5,6,7,infinity} through four valuations, p=2,3 (also p=5 through three), q through 2p^a+3. Output:
```
greedy: 1715 spectra, 170110 exact knapsack decisions, 135886 exact residual-period comparisons PASS
2 types: 2 priority/sign cases, 2 separable orders PASS
3 types: 8 priority/sign cases, 6 separable orders PASS
4 types: 48 priority/sign cases, 22 separable orders PASS
5 types: 384 priority/sign cases, 90 separable orders PASS
6 types: 3840 priority/sign cases, 394 separable orders PASS
7 types: 46080 priority/sign cases, 1806 separable orders PASS
```
The preference-order check enumerates every distinct cut-priority permutation and parity vector through seven types and compares to an independent recursive separable-order generator. The tests are finite combinatorial diagnostics, not substitutes for the all-order graph proofs.

Theorem A does not assume that single-cycle marginals determine profiles for arbitrary nonabelian actions, and it does not assert an answer when first-rank differences cancel. In particular the mixed-orbit theorem for (Z/2)^k is not contradicted: competing orbit types there tie in the first signed rank while differing in connected profiles. Whether arbitrary finite triangle groups always yield eventual quasipolynomiality remains open in this investigation. The present theorem resolves the entire cyclic prime-power class without parity hypotheses and gives a new computable sufficient criterion for general finite groups. No claim of external publication or a new counted original problem; independent review and literature priority remain pending.
