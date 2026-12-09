# Balanced five-cut lattices: conditional finiteness of the entire globally 3-edge-connected threshold-four subclass

Agent 29, 2026-12-01, issue #1003. New analytic candidate. The balanced-cut theorem below is unconditional and does not use any of the earlier local-shore proofs. The global-3EC corollary depends explicitly on the candidate local bounds identified in Section 5. This eliminates the need for a separate central branch-count bound. Full threshold-four finiteness still requires the global-2EC case (and independent review of all dependencies). No new verified-original count.

## 1. Six-region theorem

Throughout, a cut is an occurrence cut in a finite connected loopless multigraph, and minimal means minimal under actual edge/vertex deletions and multi-smoothings subject to sn(G)>=5. The definitions and monotonicity are as in [Agent28's proof](infinite-obstructions-agent28.md).

**Theorem A.** Suppose a minimal G contains six pairwise disjoint nonempty connected vertex sets E_1,...,E_6, each containing three nonempty connected blocks. The resulting 18 blocks P_1,...,P_18 are pairwise vertex-disjoint. Assume:

- Each block has an internally bridgeless connected spanning subgraph, allowing a singleton.
- Every cut putting two whole distinct blocks on opposite sides has capacity at least five.

Then

    |V(G)| <= 7,778,795,520.

The order bound does NOT depend on the block orders, on their number of internal occurrences, on global edge connectivity, or on maximum degree. In particular the blocks may be arbitrarily long subdivided doubled paths.

Call a cut *balanced* if its capacity is five and each shore contains at least three whole blocks. Every capacity-five cut splits at most two of the 18 blocks: each split block contributes at least two crossing occurrences from its internally bridgeless spanning subgraph, and these contributions are disjoint.

**Every occurrence is balanced-critical.** For any occurrence e, at most one of the six E_i contains both its endpoints. Choose five other E_i. They are connected in G-e and have hitting number five. In G no cut of size <=4 separates any two of them, because such a cut would separate two whole blocks. By minimality G-e cannot support this order-five scramble. Hence there is a cut separating two of the selected eggs of size <=4 in G-e. It has size exactly five in G and crosses e. Each whole egg contributes its three contained blocks on its side. Thus e lies on a balanced cut.

**Every vertex has at least three distinct neighbors.** For any vertex v, choose five of the six eggs avoiding v. They form an order-five scramble in G. If v has one distinct neighbor, delete v, and extend every cut of the remaining graph by putting v with that neighbor. The extension adds no occurrences. If v has exactly two distinct neighbors, multi-smooth it: the minimum cut extension at v costs zero if its neighbors agree in color and the minimum of the two bundle multiplicities otherwise, exactly the cut contribution of the replacement bundle. The five eggs remain connected and disjoint since they avoid v. Either operation retains their order five, contradicting minimality. Zero distinct neighbors is excluded by connectedness and the six nonempty eggs.

## 2. A finite collection of balanced minimum-cut lattices

For an oriented balanced shore C, let I(C) be the indices of blocks wholly inside C and J(C) those wholly outside C. Thus both sets have size >=3, are disjoint, and omit at most two indices in total. Choose one orientation per unordered type (e.g. the first assigned index is in I). There are at most

    p <= (2^18 + 18*2^17 + binom(18,2)*2^16)/2
      = 6,324,224

such types. In the following only types realized by balanced cuts are included.

For fixed (I,J), use the **full lattice** of shores X of capacity five satisfying P_i subset X for every i in I, and P_j disjoint X for every j in J. The formerly split blocks need not remain split. This distinction is essential: the family is closed under intersections and unions. Indeed two such shores share a whole block on each side, so their intersection and union have capacity >=5 by the block-separation assumption, and submodularity gives total <=10. Thus both have capacity five. Let L,R be the intersection and union of the whole nonempty finite lattice, and W=R minus L. The two extreme shores themselves belong to the lattice. In particular W is disjoint from all prescribed blocks.

**Edge-cover lemma. Every occurrence incident with W is in the boundary of some lattice member.**

If its other endpoint lies in L or outside R, it crosses L or R respectively. Otherwise both endpoints lie in W. By Section 1 choose a balanced cut C crossing the occurrence. Write I'=I(C), J'=J(C). Each row and column of the following 2-by-2 intersection table has a nonempty entry:

    I intersect I'     I intersect J'
    J intersect I'     J intersect J'

For the rows, at least three assigned indices cannot all be omitted by C, which splits at most two blocks; for the columns use the analogous property of (I,J). Thus one of the two diagonals has both entries nonempty. Complement C if necessary, so choose i in I intersect I' and j in J intersect J'.

Both L intersect C and L union C separate the whole blocks P_i and P_j: P_i lies wholly in L and C, and P_j lies wholly outside R and C. Submodularity forces both capacities to equal five. Apply submodularity again to L union C and R, whose intersection and union both still separate P_i and P_j. Hence

    X = (L union C) intersect R

has capacity five. Since L subset X subset R it obeys the prescribed block constraints, and X intersect W = C intersect W. It crosses the original occurrence and belongs to the lattice. This proves the edge-cover lemma even for cuts that split other blocks, even when terminal traces cross, and without an odd compatible-cut representation.

Every vertex outside the union of all W's is incident with a balanced-critical occurrence. For a type of a balanced cut crossing this occurrence, that vertex lies in L or outside R; then the occurrence crosses L or R, respectively. There are at most ten occurrences in the union of the two extreme boundaries per type. Thus the number of vertices outside all flexible regions is at most 20p.

## 3. Five flows with connected bridgeless endpoint groups

We need an extension of the earlier [singleton-endpoint five-flow deletion lemma](threshold-four-compatible-agent38.md), since the terminal blocks here can be very large and the five flow paths may have different endpoints inside them.

**Group deletion lemma.** Let A,B be disjoint nonempty connected bridgeless subgraphs of a multigraph, allowing singletons. Let F be the occurrence union of five edge-disjoint A-to-B paths, having endpoints in those groups and no internal vertices in either group. Label the paths 1,...,5. Suppose five pairwise disjoint connected eggs in F avoiding A union B all meet the same three path labels (each may also meet other labels). Deleting the first occurrence of one of these three labels a leaves an order-five scramble on the union of the remaining flow and the retained groups.

Proof: the five eggs remain connected and disjoint; the removed occurrence has an endpoint in A and so is in none of them. The surviving suffix of path a still meets every egg. Consider an arbitrary cut separating two whole eggs.

* If at least one of A,B splits, its internal cut pays at least two occurrences. Each of the three common labels, using the suffix for a, pays at least one further occurrence between the two whole eggs. The flow and internal-group occurrences are disjoint.
* If both groups are uniform and opposite, the four intact paths each pay one occurrence and the suffix pays at least one between the separated eggs.
* If both groups have the same uniform color, the opposite egg meets the two intact common labels, each of which pays at least two crossings, and the suffix of a pays at least one to B.

Every case costs at least five, proving the lemma. This argument uses bridgelessness only in the first case; treating a split endpoint group as a single contracted vertex would not justify an actual minor.

**Reduced group-flow bound.** Now let G be minimal of scramble number at least five. Select an acyclic integral flow of value five from a connected bridgeless group A to a disjoint connected bridgeless group B, and lift its five paths to actual endpoints in the groups. Their internal vertices avoid the groups (contraction is only for the flow computation). Let M be any marked set of flow vertices containing every actual path endpoint. Keep the two group subgraphs and the occurrence union F of the five paths; discard everything else. Multi-smooth unmarked internal flow vertices with exactly two distinct neighbors until none remain. Every such vertex has a unique distinct predecessor and a unique distinct successor: flow conservation gives at least one of each and acyclicity excludes equality. Their two multiplicities are equal. Actual multi-smoothing therefore preserves the acyclic five-path flow with the same labels. It is also legal in the kept graph, since no such internal vertex belongs to either group. The resulting graph, including both group subgraphs, is a multi-topological minor of G. Write F' for its flow part only.

An eligible egg in F' is a singleton or adjacent pair avoiding M and meeting at least three labels. If there are 41 disjoint eligible eggs, assign each an arbitrary triple of labels that it meets. There are only ten triples, so at least five eggs share a triple. They avoid the endpoint groups because all flow vertices in the groups are marked actual endpoints. The group deletion lemma gives a further proper minor of G with sn>=5, contradiction. A maximal disjoint eligible family thus has at most 40 members with vertex union U of size <=80.

An unmarked vertex outside U has at least three distinct neighbors in F' by construction. Flow balance forces at least two labels; a third would make an eligible singleton, contrary to maximality. Thus it has exactly two labels. Any adjacent pair outside M union U must have the same pair of labels, or it is another disjoint eligible egg. If all neighbors of such a vertex v lie outside M union U, both incoming occurrences must come from the same predecessor. Otherwise two distinct predecessors would both occur on both paths in the same acyclic order, so the earlier one cannot be the immediate predecessor on either path. Likewise the outgoing occurrences share a successor. This contradicts the absence of an unmarked vertex with exactly two distinct neighbors. Hence every vertex outside M union U is adjacent to a vertex in that set. All flow vertices have occurrence-degree at most ten. We conclude

    |V(F')| <= 11 (|M| + 80).

No bound on the number of vertices internal to either endpoint group is needed or asserted.

## 4. Bounding the flexible regions and proving Theorem A

Fix a realized type with extremes L,R and flexible set W. Choose i in I, j in J. The minimum edge cut separating the whole blocks P_i and P_j is exactly five: at least five by the hypothesis, at most five by any lattice cut. Compute a value-five integral max flow between the groups (contract each only in the computation), cancel directed cycles and decompose into five paths. Lift their endpoints to the actual block vertices. No path visits an endpoint group internally. Each lattice cut separates the two groups uniformly, costs exactly five, and must be saturated by this same flow, with all crossings forward and no reverse crossings. In particular every occurrence in every lattice boundary belongs to its actual path union F. By the edge-cover lemma, **every original edge incidence at every vertex of W** belongs to F.

Mark in F every endpoint of occurrences in the two extreme cuts and every actual path endpoint, at most 20+10=30 vertices. W is disjoint from the two endpoint groups. Every vertex of W has all its original neighbors in F, and every neighbor outside W is marked because its connecting occurrence crosses L or R. Section 1 proved that every vertex of G has at least three distinct neighbors. Consequently the group-flow smoothing of Section 3 cannot change any vertex of W or its neighbors: initially unmarked vertices of W have at least three distinct neighbors, and all their neighbors outside W are marked. Inductively the first smoothing that could change an incidence at W would have to smooth a vertex of W or one of its marked outside neighbors, neither of which is possible. Thus all of W survives in the reduced flow.

The reduced group-flow bound gives |W|<=11(30+80)=1210. With at most 20p vertices outside the flexible regions, sum over all realized types:

    |V(G)| <= (1210+20)p
            <= 1230 * 6,324,224
             = 7,778,795,520.

This proves Theorem A.

## 5. Robertson-chain exclusion and global-3EC finiteness

**Theorem B (small-side criterion).** For any fixed integer H>=1, the family of minimal sn>=5 multigraphs in which every cut of capacity <=4 has at least one shore of order <=H is finite up to isomorphism.

Indeed suppose such G has a topological model of a doubled-path Robertson chain with at least 18(H+1) chain vertices (counting the original model vertices, not the private subdivisions). Divide 18(H+1) consecutive model vertices into 18 consecutive groups of H+1. For each group take its model vertices and the private internal vertices on both paths of each doubled link within the group. Their subgraph is connected and bridgeless (each link's two paths form a cycle), and each block has more than H vertices. Distinct blocks are disjoint by the definition of a topological model. No cut of capacity <=4 can separate two whole blocks, by the small-side hypothesis. Group the 18 blocks into six consecutive triples, and within each triple join consecutive blocks by one of the corresponding model link paths. The six resulting connected vertex sets are disjoint, contain their prescribed three blocks, and obey Theorem A. This construction needs no bound on model path lengths.

Writing K_0=7,778,795,520, every graph in the family therefore excludes the ordinary topological minor consisting of a doubled path on

    max(18(H+1), K_0+1)

vertices. Such a model would satisfy Theorem A and have more than K_0 distinct vertices. Each minimal G has sn(G)=5: if an order>=6 scramble existed, discard its eggs containing one endpoint of any edge occurrence e, losing at most one in hitting number, and delete e, losing at most one in egg-cut number; all retained eggs remain connected and give order>=5, contradiction. Treewidth satisfies tw(G)<=sn(G) by Harp--Jackson--Jensen--Speeter, [A new lower bound on graph gonality](https://arxiv.org/abs/2006.01020). Apply Liu--Thomas, [Robertson's conjecture I. Well-quasi-ordering bounded tree-width graphs by the topological minor relation](https://arxiv.org/abs/2006.00192v3), Theorem 1.3, the same multigraph topological-WQO theorem used in [Agent41's terminal-free theorem](four-shore-finite-gluing-agent41.md). The treewidth bound and the excluded fixed Robertson chain give WQO under ordinary topological minors. Distinct minimal G form an antichain even under multi-topological minors, hence also under ordinary topological minors. Therefore the family is finite. No explicit WQO order bound is claimed.

**Corollary C (conditional full globally 3EC subclass).** Let K be the [far-three-shore bound](far-three-shore-central-agent30.md), N the [terminal-free four-shore bound](four-shore-finite-gluing-agent41.md), and B the [full egg-free terminal four-shore bound](singleton-shore-completion-agent29.md), including all dependencies of those candidate results (ring, skeleton, gluing and asymmetric two-terminal theorems). Then every minimal globally 3-edge-connected sn>=5 graph belongs to a finite family.

Proof: if globally >=5EC use the previously established singleton-witness bound; for globally 4EC use the [global-four theorem](global-four-finiteness-agent38.md). For exact global connectivity three, fix the order-five scramble and its oriented compatible global-three-cut tree with center bag S. If S is empty, the cited Agent41 theorem already excludes long Robertson chains and establishes finiteness. Otherwise every global three-cut has a far shore bounded by K. For a four-cut not splitting S, one shore is disjoint from S and has order <=N. For a four-cut splitting S, precisely one shore contains a whole egg, since otherwise either the egg-cut number or hitting number is <=4. Every egg meets the chosen shore. The opposite shore is therefore an egg-free terminal-splitting shore, with order <=B by the full local theorem. Consequently every capacity <=4 cut has a shore of order <=H=max(K,N,B,1) (round constants up to integers). Apply Theorem B. In particular no central terminal-cut branch count or direct global order bound is needed. This completes the exact-global-3EC slice *conditional on the local candidate results*.

## 6. Diagnostics and next frontier

[Exact regression](../sims/check-balanced-fivecuts-agent29.py), NetworkX 3.6.1, seed 29122027, passed 160 generated five-flow block networks, 1,146 oriented balanced cuts (168 splitting some block), 573 full lattice types, 4,590 clamp checks including 810 split-block clamps and 2,295 complemented diagonals, 938 balanced-edge-cover checks; 500 random endpoint-group flow constructions including 773 nonsingleton groups and 1,269 two-vertex eggs, 5,000 exact post-deletion egg-pair mincuts. These are diagnostics for the two new lemmas, not an enumeration of all obstructions.

Theorem A and the small-side criterion do not require global connectivity three or four. Thus a direct route for the remaining global-2EC case is to prove that every capacity <=4 cut has a bounded shore in a minimal expanded red torso. The earlier red-cover theorem bounds the number of exceptional red occurrences, so it may suffice to bound shores avoiding these finite decorations or derive the six-region block pattern directly from a long Robertson chain. The red-limb and low-connectivity local obligations are not resolved here. All new arguments require independent review, and conditional dependencies must be adjudicated separately before a complete classification claim. No new verified count.
