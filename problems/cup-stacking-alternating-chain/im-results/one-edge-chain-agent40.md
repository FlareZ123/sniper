# Arbitrarily long one-edge alternating chains of cup-stackable and non-stackable graphs

Agent 40, 10 December 2026. **Complete candidate for the weak non-stackability formulation; the stronger all-bad-stages strongly non-stackable formulation remains open here.**

## Statement and source

Gregor, Merino, Mütze and Verciani, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Mathematics 348 (2025), 114375, DOI 10.1016/j.disc.2024.114375, [arXiv v3 §6](https://arxiv.org/html/2401.06189v3#S6), ask whether one can obtain an arbitrarily long increasing sequence of graphs on one vertex set alternating between stackable and (strongly) non-stackable. Their Theorem 21 and Figure 8 give nonmonotonicity and a particular finite alternating sequence. The theorem below answers the weak formulation, with a stronger restriction on every successive edge addition. It does not answer the strong variant or the separate one-edge transition to *strong* non-stackability.

**Theorem.** For every integer r≥3, there are finite connected simple graphs G₁⊊G₂⊊⋯⊊Gᵣ on the same vertex set, with |E(Gⱼ₊₁) minus E(Gⱼ)|=1, such that Gⱼ is stackable when j is odd and not stackable when j is even. They may be chosen on at most 25⌈(r−1)/2⌉+9 vertices.

Here each vertex initially holds one cup. A move of s cups takes the whole nonempty source stack to an occupied vertex at original-graph shortest distance exactly s. A graph is stackable if this succeeds for every possible target.

## Construction

Set k=⌈(r−1)/2⌉. Choose m to be the least integer ≥k+6 with m≡3 or 5 (mod 6); then m≤k+9, m is odd and m−1 is not divisible by three. Make a core clique C on m vertices, designating distinct c₁,…,cₖ. At every cᵢ attach two disjoint cliques: an anchor Aᵢ of size 15, every vertex adjacent to cᵢ; and a trigger Uᵢ of size 9, eight vertices adjacent to cᵢ and one distinguished vertex bᵢ not adjacent to cᵢ. There are no other edges outside C and these prescribed cliques. Fix xᵢ in Aᵢ and yᵢ in Uᵢ minus {bᵢ}.

Initially all indices are unrepaired. At stage i, add only cᵢbᵢ (the bad step), then add only xᵢyᵢ (the repair step). After repair, Aᵢ and Uᵢ are cliques joined by one edge, and every label in both is adjacent to cᵢ. Other stages do not modify this pair. Let Hⱼ be the graph after j additions, j=0,…,2k, with H₀ the initial graph. There are m+24k≤25k+9 vertices. All graphs are connected, and each strict inclusion adds exactly one previously absent edge. We prove that H₂ⱼ is stackable and H₂ᵢ₋₁ is not; truncate to r graphs.

## Final-group observation

In a successful play to t, the target cannot be emptied because emptied vertices cannot be reoccupied. The arriving stacks partition the original labels other than t into final groups. A group has size equal to the original graph distance of its final source from t, and all its internal moves use only its own labels as endpoints. A clique group of size s can be gathered onto any chosen label by s−1 unit moves, then sent to t if that label is at distance s. Groups with disjoint label sets may be played independently; intervening vertices on shortest paths need not be occupied.

If ecc(t)≤3, every final group has size at most three. The complete possibilities are a singleton at distance one, an adjacent pair rooted at distance two, or a triple rooted at distance three whose internal moves are either two unit moves to the root (star) or a unit move followed by a distance-two move (chain). These possibilities follow by counting the two internal merges of a triple.

## Every bad state is non-stackable

Fix H₂ᵢ₋₁ and a dummy core vertex t₀ not among c₁,…,cₖ. All vertices are within distance three of t₀. Both Aᵢ and Uᵢ are odd cliques, all their labels at distance two from t₀; their sole external neighbor is cᵢ. Consider either such clique M. A final group that meets M but omits cᵢ must be an internal pair. Indeed a singleton is impossible. A pair's edge, or either edge of a star, cannot cross M's boundary without cᵢ; a star rooted in M is impossible since its root has distance two. In a chain, the last label cannot lie in M (distance two). If either of the first two labels is in M, both are, since the first merge is an edge. A distance-two jump from M to an external vertex w must go through cᵢ, which means w is adjacent to cᵢ and therefore has distance at most two from t₀. It cannot be the distance-three final root. This exhausts the possibilities.

Each odd clique must thus meet the unique final group containing cᵢ. That group cannot meet both cliques: it would have exactly the three labels cᵢ and one from each, but all three have distance one or two to t₀, whereas a triple needs a distance-three root. Contradiction. Consequently t₀ is not stackable. Notice that this argument requires only target eccentricity three, not global diameter three.

## Every good state is stackable

Fix H₂ⱼ (indices 1,…,j repaired, others unrepaired) and any target t. We describe a disjoint partition of every non-target label into groups with explicit valid gathering moves.

### Repaired pair, external target

For a repaired pair at cᵢ, every label has distance d+1 from external target t, where d=d(cᵢ,t)∈{0,1,2,3}; cᵢ is the sole external neighbor. If d=0 use singletons. If d=1 use the cross-edge pair {xᵢ,yᵢ}, then pair the remaining 14 and 8 labels within their cliques. If d=2 use triples entirely within each clique (15 and 9 are multiples of three). If d=3, make a size-four group by sending yᵢ to xᵢ along the bridge and two further anchor labels singly to xᵢ. Partition the remaining 12 anchor and 8 trigger labels into fours. Each group root has the required distance. No core label is used.

For target t inside a repaired pair, let P be its own clique and Q the other. The bridge endpoints are p∈P and q∈Q. If t=p, send q singly and pair all other labels of Q (distance two via cᵢ). If t≠p, send p to q along the bridge and then the size-two stack at q to t (distance two); pair all other Q labels. Send the remaining P labels singly to t. In both cases the core label cᵢ is untouched.

### Unrepaired trigger, external target

For a trigger Uᵢ with external target t and d=d(cᵢ,t)∈{0,1,2,3}, the eight near labels have distance d+1, the deep label bᵢ has distance d+2. The following internal clique groups exhaust the nine labels.

* d=0: a pair rooted at bᵢ, and seven near singletons.
* d=1: a triple rooted at bᵢ (two near donors), and three near pairs.
* d=2: three triples rooted at distinct near labels, distributing all labels including bᵢ.
* d=3: one near-rooted group of four near labels and a group of five rooted at bᵢ (four near donors).

For a target inside Uᵢ, all other Uᵢ labels are neighbors and are sent singly.

### Unrepaired anchor, external target

For Aᵢ and external t with d=d(cᵢ,t), every anchor label has distance d+1. If d=0 send singletons. If d=1, pair cᵢ with one anchor label, rooted at that anchor label, then pair the remaining 14 anchor labels. If d=2, use five internal triples. If d=3, use a group of four containing cᵢ and three anchor labels rooted at one of the latter, then three internal fours. The only core label used is cᵢ when d=1 or 3. If t is inside Aᵢ, send all other anchor labels singly, leaving cᵢ free.

There is an optional modification of the d=3 anchor plan, using four additional free core labels. After the group with cᵢ and three anchor labels, make two size-four groups, each consisting of two of those free core labels and two anchor labels. In each, merge the two core labels onto one (a unit move), then move that size-two stack to an anchor label (distance exactly two through cᵢ, because its only external neighbor is cᵢ), then move the other anchor label onto it singly. The result is a size-four stack at distance four from t. Eight anchor labels remain and are partitioned into two internal fours. This uses exactly four extra core labels and is valid for any four distinct free core labels other than cᵢ.

### Core completion and all target cases

If t lies in C, its distance to any cᵢ is zero or one. Apply the repaired/trigger/anchor plans above. Each unrepaired anchor at distance one uses its own cᵢ, no conflicts. Every remaining core label is adjacent to t and moves singly.

If t belongs to a module at cᵢ and is adjacent to cᵢ (a near trigger label, an anchor label, or any repaired-pair label), d(t,cᵢ)=1 and d(t,c_h)=2 for h≠i. Handle its own module and all others as above. The only possibly consumed core label is cᵢ (when t is in the unrepaired trigger and its anchor uses cᵢ). If cᵢ is free, send it singly. All m−1 other core labels are at distance two and form pairs within the core, since m is odd. This covers all such targets.

Finally suppose t=bᵢ is the unique deep label in an unrepaired trigger. Then d(t,cᵢ)=2 and d(t,c_h)=3 for h≠i. Its own trigger sends its other labels singly, and its own anchor uses internal triples. All other trigger and repaired-pair plans work at d=3. Every other unrepaired anchor at c_h uses c_h in a size-four group. The residual core consists of cᵢ at distance two and f free core vertices at distance three: these are precisely the m−k dummy core vertices and j repaired centers. Thus f≥6.

* If f≡2 mod 3, partition the f+1 residual core labels into triples, choosing a distance-three root in each.
* If f≡1 mod 3, pair one free core vertex with cᵢ, rooted at cᵢ, and partition the remaining f−1 into triples.
* If f≡0 mod 3, there is some other unrepaired anchor: otherwise the only unrepaired index is i and f=m−1, contrary to our choice of m. Use its optional modification with four of the free core labels. Then f−4≡2 mod 3 and the first case applies to the residual core. The inequality f≥6 guarantees sufficient distinct labels.

All roots in the residual triple partitions can be chosen among the distance-three core vertices because at most one label (cᵢ) is not such a vertex. The groups are disjoint, cover all non-target labels, and have explicitly legal internal moves and final transfers. No intermediate move uses an already emptied endpoint. This proves stackability of every H₂ⱼ, completing the theorem.

## Scope, evidence, and priority

This is an unbounded analytic construction, not an extrapolation from small enumerations. It proves the literal non-stackable variant of the source's alternating-sequence question with the extra single-edge restriction on every transition; it does not prove strong non-stackability at the even stages. We do not count the one-edge refinement as another original problem. The separate strong one-edge and strong alternating variants remain unresolved in this dossier.

[Lean structural proof](../sims/Alternation40.lean) checks the general isolated-pair argument, two-odd-module counting contradiction, and deep-core residue cases. [Executable construction](../sims/alternating_chain.py) constructs and replays explicit moves with BFS distances, checks every bad witness's metric hypotheses, and verifies strict single-edge inclusions. For k=1,…,6, the local run checked 2,995 all-target successful plays and 21 bad metric witnesses. The graph-to-group bridge and all-k construction are proved analytically here; not claimed fully formalized.

Original source checked on 10 December 2026 using the author paper and arXiv v3 text, §6, after Theorems 21–22. Targeted searches for cup stacking, alternating chains, non-stackability, arbitrary sequences, and exact paper/authors found the original paper and its fixed Figure 8 example, no earlier explicit arbitrary-length construction. This is bounded favorable priority evidence, not exhaustive clearance. Two independent nonauthor mathematical reviews and source/priority confirmation are required.
