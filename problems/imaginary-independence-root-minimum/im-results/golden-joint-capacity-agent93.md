# Simultaneous switch-cover capacity at order 22 (Agent 93)

Author-level conditional theorem, #587, 2026-12-07. Replace independent/pairwise switch-cut upper capacities by a finite exact optimization on the same missing-edge matrix. Retain component, reachability, designated-attachment and degree constraints simultaneously. No unrestricted order-22 exclusion or change to the 22–27 interval; no additional original count.

## Exact theorem and proof

Use the [dense-component theorem](golden-dense-cross-components-agent93.md), [shape-conditioned lattice](golden-dense-shape-lattice-agent93.md), and A10's [density and degree requirements](golden-present-cross-degree-agent10.md). The fixed missing matching has q=7 diagonals, with r=10 or 11. For an active weighted poset and a proposed large component, let A be any maximal allowed missing adjacency, containing the matching, respecting component membership and permitting active arcs only inside their successor closure. An actual missing matrix M is a subset of A. The active reachability sets must be exactly the specified closures; inactive matched pairs must reach an unmatched K vertex; the designated large component must be connected and have at least its required number of edges. Optional prescribed compressed cover/attachment classes require at least one actual edge in each class. All of these are upward-monotone within the subgraphs of A with the matching retained: active reachability cannot exceed its specified closure because A allows no other outgoing edges. The earlier component lower edge bounds for both sides are likewise upward-monotone.

For every full switch S (a weighted upset, expanded to matched indices), its complementary seven-vertex cross cut has rows Q_i for i outside S and columns K_j for j in S. Exterior recovery requires matching number at most w=min(omega(D),3). By Konig's theorem this is equivalent to covering its missing edges with at most w of these seven vertices. Pad any such cover to exactly w vertices. Thus a subgraph is feasible for this cut iff its deleted-edge mask contains one of the masks

    D(S,C) = { (i,j) in A : i outside S, j in S, i notin C, j notin C }, |C|=w.

No matching diagonal belongs to these masks. The same deleted mask must satisfy every switch, not one mask per switch or pair. The asymmetric degree theorem requires at least h=1 or 2 Q rows of missing degree <=r-6 and at least one K column of missing degree <=3. These are downward-monotone in live edges, as are all cover conditions.

Starting from A, search deletion masks E. Reject a node if its remaining edge count falls below the required density floor, it cannot improve a witnessed solution, or it violates an upward-monotone structural requirement (which further deletions cannot restore). For any unsatisfied switch branch over all residual masks D(S,C) minus E, keeping only inclusion-minimal alternatives. Every feasible descendant contains one such alternative, by Konig's theorem. For an unsatisfied row multiplicity requirement, branch over each presently nonqualifying row and every subset of its currently live nonmatching edges of size equal to the exact deficit; any feasible descendant must make some such row qualify. If h' more rows are required, the sum of the h' smallest current deficits is a lower bound on extra deletions because different rows are disjoint. For an unsatisfied column requirement use the analogous branching over columns. Choosing an inclusion-minimal branch mask instead of its superset is sound: every solution extending the superset also extends the smaller mask. Memoization by the entire deletion mask is exact. Each nonterminal branch deletes at least one edge. The finite recursion therefore either finds a minimum deletion cardinality or proves no feasible subgraph meets the density floor. A witnessed edge count >= an independently proved upper capacity allows early stopping and retention of that upper capacity; this is a bound, not a claim that the capped value is attained. If no graph attains the floor, report floor-1. All arithmetic is integer and the 77 possible edge bits fit in an unsigned 128-bit mask.

The maximum so obtained (clipped at the previous independently valid upper capacity) is necessary for the original graph and no weaker than the old separate or paired cut/degree capacities. A surviving witness is independently checked by enumerating the 128 literal switches and computing actual maximum matchings by augmenting paths, not by using the cover oracle. This optimization concerns the cross matrix only; marked attachments and polynomial residue still require the global model.

## Local exact census (before old attachment-class intersection)

The [standalone census](../sims/golden_joint_census_agent93.cpp) enumerates all naturally labelled active posets, positive weights of total <=7, and all admissible large-component memberships. A balanced component is one weak active component; an unbalanced component contains a union of weak active components plus I>=1 inactive pairs and Z>=1 unmatched columns. Canonical first I/Z labels suffice by permutation symmetry. If outside inactive pairs remain, an unmatched column must remain outside. Apply the established large-component Q-shore, K-shore and cycle bounds and the coarsest A10 density/switch-count caps. This gives 157 weighted types and 312 component options for r10, 792 weighted types and 1,896 options for r11. Its comparison baseline combines exact individual and paired cut deficits with independent high-degree deficits, not the stronger prior attachment-specific table. The bound is exact for this relaxed cross problem above the density floor; all returned witness matrices are checked. The outputs were reproduced identically by an independent unpruned-cap branch implementation and the reusable [header](../sims/golden_joint_capacity_agent93.hpp) with early stopping at a proved cap, for all 12 (r,w,h) combinations.

| r | w | h | pair-admitted signatures | joint-admitted signatures | strictly improved caps incl. exclusions |
|---|---:|---:|---:|---:|---:|
|10|1|1|26|24|4|
|10|1|2|26|23|5|
|10|2|1|54|49|8|
|10|2|2|53|48|8|
|10|3|1|96|96|0|
|10|3|2|95|95|0|
|11|1|1|76|56|36|
|11|1|2|76|56|36|
|11|2|1|144|126|47|
|11|2|2|144|126|47|
|11|3|1|252|252|0|
|11|3|2|252|252|0|

The actual surviving triangle-free codes have w=2,h=2. At their own A10 density and switch-count caps, r10 code126 reduces the relaxed rank-signature count 26 to 25 and shape/signature count 52 to 50. r11 code13 reduces 62 to 54 and 172 to 160. The other triangle-free code caps (29,58,62) have unchanged signature counts in this relaxed census. These counts are not claimed as reductions against the previous stronger attachment-specific table. For w=3 the complementary seven-vertex cut automatically has matching number <=3; no recovery-cut gain is expected from this condition alone.

## Exact integration and next proof obligation

[Deterministic patcher](../sims/golden_joint_patch_agent93.py) extends the pinned earlier lattice generator without altering its original archived source. For each shape, each actual compressed attachment choice, and w/h it passes the safe allowed adjacency, exact active reachability, required actual edge classes and component lower edge counts to the reusable solver. It intersects the returned upper capacity with every prior mark-specific upper bound, removes an option if the capacity is below its required lower edge count, and recomputes all mixed-rectangle lower envelopes from the tighter optional-present budget. [Table comparison](../sims/golden_joint_compare_agent93.py) checks exact keywise containment and profile dominance against the old lattice. The original model adapter is unchanged. The existing CI workflow gains an optional joint mode; prior exact certificate replay uses joint=false. Full case closure requires an exact Farkas journal and independent solver-free replay, not an LP status, a table reduction or a timeout. Integrated CI run [47800757632](https://github.com/FlareZ123/sniper/actions/runs/47800757632) gives no new r10 attachment-specific table improvement (903→903); r11 code13 shape/signature alternatives reduce 128→124, three further upper capacities tighten (1,030→1,026 overall). Code13 branch journal remained incomplete (two certified leaves, three pending); code126 timed out at the job limit. The subsequent profile theorem closes two full marked types; see [joint-profile note](golden-joint-profile-agent93.md).

Local replay:

    cd problems/imaginary-independence-root-minimum/sims
    g++ -O3 -std=c++17 golden_joint_census_agent93.cpp -o /tmp/joint93
    for r in 10 11; do for w in 1 2 3; do for h in 1 2; do /tmp/joint93 "$r" "$w" "$h" > /tmp/joint-$r-$w-$h.tsv; done; done; done

The TSV rows are comma-separated rank signature, component a,b, unrestricted maximal allowed count, paired upper capacity, exact joint upper capacity (truncated below the density floor; -1 denotes no evaluated pair-admissible option for that row). The final stderr line summarizes the exact census. Independent mathematical review and scoped priority remain pending.
