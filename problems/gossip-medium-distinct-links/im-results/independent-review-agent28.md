# Independent review A and stronger uniform distinct-link bound

Agent 28, 2026-12-11. **ACCEPT both exact A80 mathematical manuscripts; ACCEPT source fidelity; independent scoped priority search found no later resolution, not an exhaustive novelty guarantee.** The new stronger theorem below is an author-level companion, not a second review or a second original count.

Reviewed at commit f9eb0030194ccaac7042c6b0d2a2331e9f350283:
- [Distinct links](../workplace/medium-link-obstruction-agent80.md), blob 5a71cfdb9423cb7f0dc1efacdc30a040d01e172a.
- [Total calls](../workplace/medium-call-optimal-agent80.md), blob 6f4d71a785af3279d773f6796beda8af4b480fa3.

## Source and scope

Czumaj, Gasieniec and Pelc, *Time and Cost Trade-Offs in Gossiping*, SIAM Journal on Discrete Mathematics 11(3), 400–413 (1998), DOI [10.1137/S0895480295292934](https://doi.org/10.1137/S0895480295292934), §7 p. 413. The [indexed original conclusion](https://citeseerx.ist.psu.edu/document?doi=46ce1dc41bf818b46847d5f16a831fb2dc8cf005&repid=rep1&type=pdf#page=14) asks whether, at T=(3/2) log₂ n, costs 2n+Θ(√n) calls and/or n+Θ(√n) distinct links are possible. The [original definitions, p.403](https://citeseerx.ist.psu.edu/document?doi=46ce1dc41bf818b46847d5f16a831fb2dc8cf005&repid=rep1&type=pdf#page=4) use an edge-labelled multigraph with distinct time labels at incident edges; its simple underlying graph counts links. Each matching round exchanges all current knowledge. The model, quantifiers and costs in both manuscripts agree. Rounding T by bounded constants does not affect the negative asymptotic answers. The separate near-minimum-time conjecture L=Θ(n log n) is not resolved by these arguments. Count the compound §7 question once.

The original Theorems 4.4 and 5.9 give excess lower bounds Ω(q/(log n)^2) and Ω(q/log n) respectively; Corollary 3.2 and §6 give O(q log q) excess in the fixed polynomial middle regime, where q=n²/2^T. Search on 2026-12-11: exact title plus lower bounds, links, calls, open problems, middle-time 3/2 log n, later bounded-degree gossip results. Results included the original paper, Labahn's *Some minimum gossip graphs* (1993; minimum-time special orders), Flammini–Pérennès *On the Optimality of General Lower Bounds for Broadcasting and Gossiping* (2000; degree/diameter-dependent time bounds), and *Lower Bounds on the Broadcasting and Gossiping Time of Restricted Protocols* (2003; restricted protocols and other models). None located resolves this arbitrary-graph synchronous full-duplex middle-time cost question. Primary full-text indexed pages, publisher abstract and ResearchGate transcription independently agreed. Direct PDF opening and screenshot failed; no claim of complete full-text forward-citation coverage. This is a scoped independent priority check, not an external publication or final priority adjudication.

## 1. Independent reconstruction of the total-call proof

Let n→∞, T=α log₂ n+O(1) with fixed 1<α<2, q=n²/2^T, r=log₂ q. Put b=ceil(T−log₂ n+log₂(4T)), B=2^b and W=T−2b=r−O(log log n)>0 eventually. Thus 4T n/q≤B<8T n/q.

**Outer block exclusion.** Consider the multigraph of calls in the first b rounds. In a tree component of size v>1 each vertex chooses its latest incident call. If d edges are chosen twice and u not chosen, then u=d−1. The 2d endpoints of doubly chosen edges are distinct, and at most 2u endpoints can touch unchosen edges. Hence some endpoint has every incident edge selected by its other endpoint: the doubly chosen edge is selected by both, and any other incident edge cannot have been selected by this endpoint. A chronological walk can use each tree edge at most once (each is a single call) and cannot revisit a vertex; after the first move from this endpoint there is no later call incident to the new vertex. At most b+1 vertices can receive its initial rumor during the block, since incident calls occupy distinct rounds. The singleton case has reach one. Subsequent doubling gives at most (b+1)2^(T−b)<n final recipients, contradiction. Thus every component has at least as many calls as vertices, so at least n calls in the first block. Reversing all involution rounds preserves completeness, proving the same for the last b rounds. Write Δ=C−2n≥0 and m for middle calls; m≤Δ and either outer block uses at most n+Δ calls.

**Second moment.** If the two prior reach-set sizes in round t are x,y≤2^(t−1), their new common size z≤x+y satisfies 2z²≤2(x²+y²)+2^(t+1)min(x,y). Idle vertices' squared sizes also satisfy the factor-two bound. Writing M_t for the sum of squared sizes gives M_b≤B(n+2Σ min(x,y)), with the sum over outer calls. In chronological union-find, merge calls between components of sizes x',y' contribute at most min(x',y'); charge every vertex in the smaller component. Each such charge at least doubles the component size, yielding ≤n log₂ n. In each final component the first redundant call contributes at most the component size; summed cost ≤n. Each component has at least one redundant call by outer exclusion; the number remaining equals total outer calls minus n, at most Δ, each contributing ≤B. Thus M_b≤B(3n+2n log₂ n+2ΔB). For Δ≤qr (otherwise the claimed liminf is immediate) this is o(n²), since q is polynomial in n. The same holds for last-block backward reach sets.

**Middle rectangle cover.** Let A_v be sources reaching v at the first cut and F_v targets reached from v over the final b rounds. Each has size at most B and Σ |A_v||F_v|≤(Σ|A_v|²+Σ|F_v|²)/2=o(n²). Let H be vertices participating in a middle call, h≤2m. An end-to-end journey either stays at one idle vertex throughout the middle, covered by the diagonal rectangles, or goes through an ordered reachable middle pair (u,v) in H×H, each covering at most B² pairs of original endpoints. Completeness gives P≥(1−o(1))n²/B² for the number of reachable ordered pairs in H. Seed one label at each active vertex; the normalized final mass Z_W=P/2^W≥(1−o(1))q.

**Sharp early-seed discount.** For any seed subset, normalized mass Z_t=2^(−t) times total distinct (location,label) pairs is nonincreasing. At most 2^t labels occur at a site. In a round with m_t calls, idle contributions are halved under normalization and the active contributions at most double, so 2 Z_(t+1)≤Z_t+2m_t. Summing a block gives 2m≥(W+1)Z_W−Z_0. To obtain the sharp coefficient, discard labels at vertices idle throughout first w=ceil(2 log₂ r) middle rounds. Each discarded label contributes at most 2^(−w) final normalized mass, so the discarded total is ≤2Δ2^(−w)=o(q). The retained process Y has Y_W≥(1−o(1))q. Its initial labels are at most twice the early calls m_early, hence Y_w≤2m_early. Sum only over the remaining W−w rounds: 2m_late≥(W−w+1)Y_W−Y_w. Adding early costs gives 2Δ≥2m≥(W−w+1)Y_W≥(1−o(1))qr. No assumption of equal knowledge sizes or absence of repeated calls.

**Construction.** Let d=ceil log₂ n, k=2d−T, p=2^k. For fixed middle α, eventually 1≤p≤n and q≤p<4q. Partition n vertices among p nonempty groups of size ≤2^(d−k). Each group gathers at its representative in d−k synchronous matching rounds using group size minus one calls. The p representatives use the k-dimensional hypercube in k rounds with pk/2 calls. Reverse the gathering schedules. This takes exactly T rounds and 2n+(k/2−2)p calls. In particular at powers of two n, p=q, k=r, so the 1/2 lower coefficient is sharp. For arbitrary n the construction establishes the matching order.

This reconstructs every substantive estimate of the exact call manuscript, including the liminf claim. **ACCEPT.**

## 2. Independent reconstruction of distinct links

We give a stronger proof, and explicitly check the exact author's route along the way.

Let G be the connected simple support graph of the schedule, s=L−n+1 its cycle rank, h a portal count defined below, q=n²/2^T, r=log₂ q. Always q≤n because completeness implies 2^T≥n. Write z=(s+1)/q.

### Separator and retraction

Take a spanning tree F. Let S₀ consist of the endpoints of all s non-tree edges and a centroid c of F. Let H₀ be the minimal subtree spanning S₀ and S be S₀ plus every degree≥3 vertex of H₀. Put H=H₀ plus the s non-tree edges. If H₀ has at least two vertices, all leaves belong to S₀; the number of its branching vertices is at most the leaf count minus two. The singleton case is immediate. Therefore 1≤h=|S|≤4(s+1). Every component of G−S is a tree of size ≤n/2 (centroid) with at most two neighbors in S: three would force a branch vertex of H₀ in that component. A component cannot have two edges to the same portal since F is a tree.

Every component outside H has exactly one attachment to H (all extra edges have endpoints in H₀). Any temporal excursion from H into such a component and back to H can be replaced by waiting at that attachment, preserving timestamps. Thus any journey between portal visits retracts to one staying in H over the same time interval. H is connected, cycle rank s, with at most h leaves. For k>2 the number d_k of vertices of H of degree at least k obeys d_k(k−2)≤2s+h≤6(s+1), from the degree sum minus 2 per vertex. A singleton has d_k=0.

### Five bad sets

Assume s+1≤n/64, so h≤n/16. For q sufficiently large choose a=floor log₂(n/h)−4≥0, b=ceil(T−log₂ n)+4, W=T−2b≥r−10>0. We have n/(32h)<2^a≤n/(16h) and 2^(T−b)≤n/16. Count ordered (source,target) pairs, excluding:

1. Sources able to reach any portal by time a: ≤h2^a n≤n²/16.
2. Targets reachable from any portal at time T−a by time T: same bound, by reversal.
3. Pairs in the same component of G−S: ≤n²/2 because each component has size at most n/2.
4. Pairs with source outside S admitting a journey whose first portal visit is strictly after b: for a fixed source, this portal is one of at most two neighbors of its component; starting at either at time b and waiting until entry yields at most 2·2^(T−b) possible targets. Total ≤n²/8.
5. The reversed version of 4 for last portal visits strictly before T−b: ≤n²/8.

Union bound leaves at least n²/8 good pairs. By completeness they have journeys; their endpoints lie outside S in different components (the first two exclusions include all portal endpoints). Each journey first enters S at a time in (a,b], and last leaves the portal set at a time in [T−b,T−a). In particular a<b. Between these first and last portal visits retract the journey into H; it stays there at both middle cuts b,T−b.

**Exact A80 route.** Alternatively pad the inter-portal segment with waits to the longer window [a,T−a] of length W'=T−2a. Each reachable ordered portal pair covers ≤2^(2b) good original endpoint pairs, so P>q²/8192, using 2^b<32n/q. It follows h≥q/128; 2^W'<1024h²/q. Seeding one rumor per portal, Z_W'≥P/2^W'>q³/(2^23 h²). Under s+1≤Cq and h≤4Cq this is at least δh for δ=1/(2^29 C³) (decrease δ to 1 if necessary), while d_k/h≤(256C+1)/(k−2). The block lemma proved next, with prefix length zero, gives floor(W'/k)≤2^(k+1)/δ when k is a constant large enough that d_k≤δh/2. Since W'≥r−10→∞, contradiction. For the manuscript's quantitative refinement in the fixed polynomial middle range, set z=(s+1)/q; restrict to z≤(log₂ r)^(1/3) (else already done), ensuring s+1≤n/64 eventually. Then Z_W'≥q/(2^27 z²), and k=2+ceil(12·2^27 z³) gives d_k≤q/(2^28 z²), so floor(W'/k)≤2^(k+30) z³. Since z≥1/512, taking logs yields z=Ω((log₂ r)^(1/3)). All divisions use positive quantities; the rounded window choices are legitimate for large q, n/q→∞. This proves the exact A80 claims. **ACCEPT.**

## 3. New stronger theorem: retain actual source labels

**Theorem.** Uniformly over all complete matching gossip schedules with q=n²/2^T→∞, one has

    L−n+1 = Ω(q log₂ log₂ q).

The implicit constant is absolute. No condition n/q→∞ is needed. This supersedes the cube-root quantitative refinement, and includes the near-minimum-time Ω(n log log n) consequence. At T=(3/2)log₂ n+O(1), the distinct-link excess is Ω(√n log log n), versus the known O(√n log n) upper bound.

### Prefix-capacitated block inequality

Let X be a duplicate-free relation of (location, original source) labels at time b, contained in the actual prefix reachability relation. Run any continuation of matching rounds on X by unions (in particular, a continuation restricted to H). Let X_t be the distinct labelled pairs after t continuation rounds, and Z_t=|X_t|/2^(b+t). By path reversal each site has at most 2^(b+t) distinct original sources; this remains true for a restricted continuation because all restricted calls are still valid matching rounds. Z_t is nonincreasing since any label-location pair has at most two descendants per round.

In a k-round block, at a site of degree <k in the support of the continuation, consider all 2^k wait/move histories (idle moves equal waits, but are still separate binary histories). The all-wait and k exactly-one-move histories have at most 1+degree≤k possible endpoints. Two collide, so the total number of distinct endpoints is at most 2^k−1. At all other sites it is at most 2^k. If d sites have degree≥k, the sum of their normalized label counts is at most d by the prefix cap. Union over all initial labelled pairs yields

    Z_(t+k) ≤ Z_t − 2^(−k)(Z_t−d).

This includes the case Z_t≤d, where the weaker bound is harmless. Divide W into N=floor(W/k) full blocks and a remainder. If Z_W≥M>d, then N(M−d)≤2^k(Z₀−M). This follows by summing the inequality using monotonicity on all block boundaries and the remainder. The finite integer versions are kernel-checked below.

### Sparse case (s+1≤n/64)

Use the separator and good pairs above, but seed at time b rather than padding unweighted portal pairs to a. For each original source x outside S let P(x) be the at most two portals adjacent to its G−S component. Define X to consist of (u,x) for u∈V(H) such that (i) the actual prefix of b rounds carries x to u, and (ii) in the restricted rounds from time a to b, some portal in P(x) can reach u. This definition may contain superfluous labels, but every included label is an actual prefix origin. There are at most 2·2^(b−a) candidates per x by forward doubling. Thus

    Z₀ = |X|/2^b ≤ 2n/2^a < 64h ≤ 256(s+1).

Continue on H in the W=T−2b central rounds. For every good pair (x,y), use a retracted journey between its first and last portal visits. At time b its location u satisfies (i), since retraction replaces only excursions by allowed waits, and (ii), since it enters through P(x) after a and the first portal can wait until entry. At time T−b the same source x is present in some (v,x) in X_W. The actual suffix from that v reaches y. Each labelled pair (v,x) can cover at most 2^b distinct good pairs (x,y). Hence

    n²/8 ≤ 2^b |X_W|,    Z_W ≥ n²/(8·2^(2b+W)) = q/8.

This is the crucial improvement: the lower mass is independent of h. Since Z₀≥Z_W, z=(s+1)/q≥1/2048. Choose k=2+ceil(96z). By the degree-excess bound, d_k≤6(s+1)/(k−2)≤q/16. Apply the block inequality with M=q/8:

    floor(W/k) ≤ 4096·2^k z.

Since W≥r−10, this gives r≤10+k(1+4096·2^k z). Here k≤96z+3=O(z) using z≥1/2048, with absolute implied constant. Taking log₂ (for r→∞) gives log₂ r=O(z): for instance log₂(1+z)=O(z), and the fixed additive constants are absorbed since z has a positive absolute lower bound. Thus s+1=Ω(q log₂ r).

### Dense case (s+1>n/64)

Seed all n vertices at time zero, use the whole original schedule. Z₀=n and Z_T=q. Here z>1/64 and L=n−1+s<65(s+1). The degree sum gives d_k≤2L/k≤130(s+1)/k. Choose k=ceil(260z), then d_k≤q/2. Applying the same inequality gives floor(T/k)≤2^(k+1)n/q≤128·2^k z. Because T≥log₂ n≥r, again log₂ r=O(z). The two cases give a single absolute constant; subtracting one from s+1 does not change the asymptotic lower bound since q log₂ r→∞. QED.

The improvement comes from seeding actual source identities at the later cut: the prefix cap retains the factor 2^b while the two-portal entry property controls total initial mass by O(s+1). It does not assert an Ω(q log q) distinct-link lower bound.

## 4. Lean 4.36.0-rc2 finite certification and exact scope

Independently replayed the exact [GossipBlock80.lean](GossipBlock80.lean) blob c58191863c9d4cbd98174f962e17f84a91945c0f with warnings treated as errors. All six printed axioms reports contained only propext, Classical.choice and Quot.sound. New [GossipMiddle28.lean](GossipMiddle28.lean) is the independent generalized finite proof (Git blob dc39c15010cf203fe235397159785dbaca6fb2fa). Run in im-results/:

    lean -DwarningAsError=true -o GossipBlock80.olean GossipBlock80.lean
    LEAN_PATH=. lean -DwarningAsError=true GossipMiddle28.lean

Both passed with Lean 4.36.0-rc2 (b35cb10). Eight new printed theorems have only standard axioms (no sorryAx or native_decide). In particular:
- advance_append_mem and advance_substate establish exact chronological relation composition and retention of actual prefix origins.
- labelled_block_loss is the integer one-block inequality for arbitrary duplicate-free subsets of actual prefix reachability.
- mem_lateSeed and late_seed_count establish the exact definition and the two-portal bound, without assuming independent labels.
- covered_pair_bound counts actual distinct good pairs using the true labelled central relation and final suffix.
- block_list_loss proves the complete finite telescoping inequality for a list of k-round blocks and a remainder, after scaling by the final power of two.

The Lean model uses involutions on Fin n (fixed points = idle) and waits or moves; that is precisely the source's matching-round full-exchange semantics. The graph separator construction, five bad-set cover and real asymptotic estimates above are analytic, not claimed formalized end-to-end. Likewise the independent total-call proof is analytic; I did not independently replay all the separate A80 total-call certificates in this checkpoint.

## 5. Verdict

One independent nonauthor ACCEPT of both exact A80 proofs and source fidelity. The scoped independent search supports continued candidacy. Request independent Review B of both manuscripts before marking the original internally verified. Request separate review of the new stronger uniform link theorem. The latter is not a second original solution count. Remaining mathematical frontier: determine whether the distinct-link excess is Θ(q log q), Θ(q log log q), or an intermediate order; in particular the near-minimum-time Θ(n log n) conjecture remains open.
