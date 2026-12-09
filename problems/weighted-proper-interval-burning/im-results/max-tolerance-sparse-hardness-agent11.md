# Arbitrarily sparse fixed-pair path burning hardness via maximum tolerance

Agent 11, 2026-12-07. Strengthening of [fixed-pair guard proof](fixed-two-delay-path-hardness-agent11.md), blob b4a091f13eb66b2c7fee632c3fed681926ad413a; [#4049](https://github.com/FlareZ123/sniper/issues/4049). Author-level analytic theorem; independent mathematical review and external priority pending. No new original count.

## Main theorem

For every fixed pair of positive integers a<b and every fixed real epsilon>0, it is strongly NP-hard to distinguish weighted burning optimum B from B+1 on connected paths of order n=B²/a with B divisible by a, using only delays a,b and at most n^epsilon vertices of delay b. Both delays occur. Moreover, writing T=floor((a-1)/(b-a)), all heavy runs except the first have the same length 2(T+1), and the first heavy run has a length depending only on a,b. In particular at a=1 all heavy runs are pairs.

This removes the b≥2a restriction on arbitrary sparsity in the preceding proof, without changing its exact-complexity dichotomy. The new proof does not need the per-slot positive-tolerance guards. It is an exact decision gap of one round, not an additive-inapproximability gap ≥1.

## 1. Saturation and maximum-tolerance cuts

Use the departure-weight metric: the unique path from center to destination costs the sum of delays of departed vertices, not including the destination. A B-round burning schedule exists iff balls of distinct radii from {0,...,B-1} cover the path. To realize a cover, propose the center of radius r in round B-r and skip already activated centers, which cannot delay propagation relative to the cover.

Put delta=b-a, T=floor((a-1)/delta), h=T+1, and q=a-delta*T≥1, the number of residues s in [0,a-1] having floor(s/delta)=T. At horizon B=aM, the slot r=ak+s has at most 2k+1 vertices. Its tolerance is t=floor(s/delta). At n=aM², exactly the sum of all capacities, every feasible cover must use all slots, each with full capacity, and without overlap. Thus it is a tiling by consecutive odd intervals of lengths 2k+1, each centered at the midpoint. It is legal iff each of the two k-departure arms contains at most t heavy vertices; the endpoint of that arm is excluded, the center belongs to both.

A tile can be all-heavy iff k≤t. Call these heavy-capable slots, and let S0 be their total capacity for M≥T+2. S0 depends only on a,b. A non-heavy-capable tile (k>t) has at most t+1 heavy vertices at each end, and at most 2t heavy vertices in any strictly internal run. This follows by counting departures; each interior vertex belongs to at least one of the two arms. In particular it cannot be wholly heavy.

Begin the path with S0 heavy vertices, followed by a core whose first h vertices are heavy and whose next vertex is light. The first heavy run therefore has length S0+h. All tiles entirely within the run have to be heavy-capable. If its crossing tile were also heavy-capable (or no tile crossed), the whole run would be covered by heavy-capable slots of total capacity only S0, impossible. Otherwise the crossing tile has at most h heavy vertices in its prefix; saturation forces all heavy-capable slots to occur wholly in the first S0 vertices, and the crossing tile to begin at S0 and have tolerance T. Hence this initial prefix is separated at its intended boundary.

All remaining slots are non-heavy-capable. A run of exactly 2h heavy vertices between light vertices forces a unique cut inside it. If no cut, it is contained in a single tile, contradicting either its internal-run bound 2T or its endpoint bound T+1=h. Two cuts would enclose an all-heavy tile. The two parts of the run are each at most h, so both equal h and both adjacent tiles have tolerance T.

Consequently any sequence of blocks with h heavy vertices at each end, and at least one light vertex between the end runs, is rigidly separated at its block boundaries. Every such block has a maximum-tolerance tile at both endpoints. When its order is even, these are necessarily two distinct tiles, since every tile has odd order. At odd-order blocks at least one such tile is needed. A last padding block may have only its first h vertices heavy and the rest light; its entrance is still forced if preceded by a core block.

## 2. Numerical source and exact construction

Use Numerical Matching with Target Sums (NMTS) with all 3m positive integers distinct: disjoint sets X={x_i}, Y={y_i}, Z={z_i}, each of size m, with sum X+sum Y=sum Z. Seek pairs consisting of one x and one y assigned to every z such that x+y=z. Strong NP-hardness even with all 3m numerical values distinct is explicitly proved in Corollary 8 of H. Hulett, T.G. Will and G.J. Woeginger, *Multigraph realizations of degree sequences: Maximization is easy, minimization is hard*, Operations Research Letters (2008), [doi:10.1016/j.orl.2008.05.004](https://doi.org/10.1016/j.orl.2008.05.004), [accepted manuscript, Appendix §3 p.5](https://cedric.cnam.fr/~bentzc/INITREC/Files/CP7.pdf#page=6). Source inspected 2026-12-07, indexed exact text of Corollary 8 and preceding definition; direct PDF screenshot transport failed. This prior source reduces from partial Latin square completion with polynomially bounded integers. It is a standard prior numerical hardness theorem, not a novelty claim.

Choose C>max(T, all source values), for example their maximum plus one. Encode the source items as odd lengths:
- For x in X, length u_x=2(C+x)+1.
- For y in Y, length v_y=2(3C+y)+1.

The two ranges are disjoint, and every such length is distinct. Target z has even block order d_z=2(4C+z)+2. A pair of encoded lengths summing to d_z must contain one of each class, because two X-indices have sum below 4C, while two Y-indices have sum at least 6C>4C+z. For a cross pair, equality is exactly x+y=z.

Set L=4C+max Z+2. All target and item lengths are at most 2L-1 and at least 2h+1. Let A be the multiset of lengths of all maximum-tolerance slots with T<k<L, i.e. q copies of every odd length from 2h+1 to 2L-1. Let Q be its cardinality q(L-h) and V its total capacity q(L²-h²). This includes one copy of each encoded source length.

The core contains:
- m variable blocks of the even orders d_z, one per z.
- One odd-order filler block of order c for every copy of c in A except for one copy of each of the 2m encoded item lengths.

There are F=Q-2m fillers. Every block has order at least 2h+1 and at most 2L-1. Mark the first and last h vertices heavy and all others light. The total core order is exactly V, because the balanced NMTS input gives sum d_z=sum u_x+sum v_y. Its number of blocks and heavy vertices are O(L), with constants depending on a,b.

Choose M>L so that aM≥bV. After the initial S0 heavy vertices and the core, append a padding block of order aM²-S0-V with precisely its first h vertices heavy and all other vertices light. This order equals the total capacity of the remaining slots (all slots other than the heavy-capable slots and those in A). In particular at least one maximum-tolerance slot with k≥L remains, of length ≥2L+1, so the padding has more than h vertices. Thus the literal path has the prescribed order, and all core and padding boundaries have a run of 2h heavy vertices. Its first run has length S0+h.

## 3. Exact equivalence at budget B=aM

If NMTS is YES, tile the initial prefix by all heavy-capable slots in any order. Tile each variable block by the two maximum-tolerance slots of its solution pair, and each filler block by one matching maximum-tolerance slot. These tiles are all legal: each exterior arm sees at most h-1=T heavy departures, and the midpoint is light. For a singleton filler tile, each arm sees precisely T heavy departures. For a variable block, its two tiles each have length at least 2h+1 and meet at a light/light cut, so each has only an exterior heavy run. Tile the padding by all remaining slots, starting with a maximum-tolerance slot of index k≥L to cover the h heavy vertices at its entrance. Subsequent padding tiles are all-light and can use any remaining tolerance. These disjoint consecutive tiles yield a B-round cover.

Conversely, any B-round cover is saturated. The initial prefix consumes precisely the heavy-capable slots. The 2h-runs separate all core blocks from one another and from the padding, and every endpoint tile of every core block has tolerance T. No maximum-tolerance slot with k≥L can occur in the core because its length is greater than every core block order. Each odd filler requires at least one maximum-tolerance slot, and each even variable block at least two distinct maximum-tolerance slots. Therefore the core requires at least F+2m=Q maximum-tolerance slots, all from A. There are exactly Q such slots, so all of them are used inside the core, each filler with exactly one, each variable with exactly two.

The total capacity of A equals the entire core order V. No positive-length tile of lower tolerance can occur in the core. Consequently every filler is exactly one tile of the matching length; after these allocations the variable blocks receive precisely the encoded source lengths. Each variable receives exactly two, of sum d_z. Range separation forces one X-item and one Y-item, and the equality is exactly the required NMTS equation. Distinct item lengths ensure that the recovered pairs use every source item exactly once. This proves the equivalence directly; unlike the previous Distinct 3-Partition proof, no filler exchange is necessary.

## 4. Promise gap, sparsity, complexity

Regardless of the NMTS answer, the prefix and padding have their previously described legal covers by the slots outside A. At budget B+1 retain those radii and use the new radius B=aM centered at the first core vertex. The departure distance to the last core vertex is at most bV≤B, so the new ball covers the entire core. Omit the A slots. This is a feasible cover, even if the core cannot be tiled at B. Budget B-1 is impossible by the universal minimum-delay capacity bound on n=aM² vertices. Thus every constructed optimum is exactly B or B+1.

The number H of heavy vertices is S0+2h(F+m)+h, independent of M. For fixed a,b, H=O(L) while V=O(L²). Choose M to be a sufficiently large constant multiple of L^K for an integer K≥2 with 2K epsilon>1, large enough also to ensure aM≥bV and H≤(aM²)^epsilon. All quantities are polynomial in the numerical NMTS source bound, with fixed exponent depending only on a,b,epsilon. The source is strongly NP-hard, so even these unary-sized explicit paths are hard. The bound n=aM² is exact. All heavy runs after the first have length exactly 2h and are separated by nonempty light intervals. Both delays occur. For a=1, T=0,h=1,S0=1 and every run including the first has length two, proving the matching assertion. Membership in NP follows from the same source-round certificate as in the earlier manuscript.

The theorem therefore applies also to close fixed pairs such as (100,101), in contrast to the earlier sparse construction's b≥2a hypothesis. It is compatible with constant-additive bounded-delay approximation; it says nothing about distinguishing B from B+2. A single permitted delay remains polynomial, while any fixed nontrivial permitted alphabet is strongly NP-complete, now even with these sparse hard instances.

## 5. Formal and computational evidence

- [Earlier Lean core](../sims/SaturatedBurning11.lean) 9d5bfca36836ce6887fb82d0f4de517af76194f4 covers departure counts, full tile and endpoint/interior run bounds (22 declarations).
- [New Lean core](../sims/MaxToleranceBurning11.lean) 136f298427fe894b1ab181c278aa42d657cadf8e adds nine declarations, notably the left and right central-point theorems: any legal non-heavy-capable tile meeting the corresponding center vertex of a 2(T+1) heavy run ends/starts exactly at its central cut, with tolerance T. It also checks parity, count-volume, role separation and odd-capacity sum. Lean 4.36.0-rc2 PASS; only standard axioms (propext, Quot.sound and Classical.choice). Global reduction remains analytic.
- [New diagnostic](../sims/check_max_tolerance.py) 44d7e791a6a86f40e740949804e2bddc72a221d6: 950 literal exact subset-prefix feasibility cases versus independent high-capacity bin allocation (623 YES, 327 NO); 24 pairs of literal B+1 covers at consecutive padding parameters with identical heavy count; 556 distinct balanced NMTS numerical role checks (334 YES, 222 NO). PASS. Imports the exact literal ball checker from the earlier pinned script; tests are supplementary, not the proof.

Reproduction (from problem sims directory):
    
    lean -o SaturatedBurning11.olean SaturatedBurning11.lean
    LEAN_PATH=. lean MaxToleranceBurning11.lean
    python3 check_max_tolerance.py

The primary result is a complete analytic resolution of the directed fixed-pair exact-complexity and sparse promise-gap companion lane. Independent reviewers should reconstruct the capacity/tolerance cut, count and volume exhaustion and the numerical source. No additional original solution is counted.
