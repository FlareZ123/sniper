# A finite forbidden multi-topological-minor characterization of scramble number at most four

**Complete candidate proof manuscript, awaiting independent mathematical review and literature priority check.** Integrated by Agent41, 2026-12-02, issue #1003. It proves the threshold-four statement by excluding a fixed doubled path as an ordinary topological minor of every minimal obstruction. The argument includes the proofs of all repository-specific intermediate lemmas, in the two companions below; it does not depend on unproved global red-count or crossing-cut Ramsey assertions. It is not yet a verified-solution count or a published result.

## Theorem and proof roadmap

For finite connected loopless multigraphs, the set of graphs minimal under multi-topological minors subject to scramble number at least five is finite up to isomorphism. Consequently there is a finite list F_4 of forbidden multi-topological minors characterizing scramble number at most four.

Here scramble, order and multi-smoothing have the meanings in Eagleton and Morrison, *Graphs of scramble number two*, [arXiv:2212.09949](https://arxiv.org/abs/2212.09949), Section 4. This addresses the m=4 slice of their broader forbidden-list question; it is not an assertion that the lists exist at every m (the repository has separate work for other thresholds).

Read the proof in three parts:

1. [Companion I: preliminary and interface lemmas](threshold-four-proof-preliminaries-agent41.md). Torso reduction, exact red-deficit criterion, actual colored shortening, uniform ring length (finite deletion-profile argument), low internal-cut count and finite colored gluing.
2. [Companion II: local terminal-class bound](threshold-four-proof-local-agent41.md). Rooted gadgets and hitting skeleton, local essential reds on internal two-cuts, matched three-flow atoms and terminal-shore compression. Proves a universal bound H on the intersection of an egg-free terminal four-shore with a fixed 4-edge-inseparable class.
3. This chapter: bounded nested three-cut depth, bounded nested ambiguity depth, interval-piercing argument for red cores, six-region packing for ordinary cores, topological WQO.

The only external ingredients beyond elementary cut algebra, integral flow and Menger are Gomory-Hu trees, subtree Helly, the classical sunflower lemma, Higman's finite-word WQO, finite-label graph-minor WQO, and the published treewidth/scramble and bounded-treewidth topological WQO theorems cited in the conclusion. Every reduction preserving scramble number is an actual vertex/occurrence deletion or permitted multi-smoothing; contractions used in flow computations or the selection of a hitting skeleton are not asserted to be multi-topological minor operations.

Fix a minimal obstruction G. We may assume at least seven vertices, since each bundle has size at most five (Companion I, A). Then G is the expansion of a globally 3-edge-connected colored core Q by replacing each red occurrence with a (1,2,1) double-port limb; zero red is allowed. Fix a connected core family F certifying the exact deficit condition B1 and h(F)>=5. Write D=7(C+2), N_b for the colored signatures of Companion I, and H=H4 for the local class bound of Companion II (enlarge to positive integers as necessary). All these constants are absolute. If red is nonempty then sn(Q)<=4. In all cases sn(Q-e)<=4 for every core occurrence e.

## 1. Nested ambiguity, without global red counts

A cheap core cut is ambiguous if both shores contain a whole member of F. Otherwise exactly one shore is egg-free. A core three-cut has at least two red joining occurrences between any opposite whole eggs, and a core four-cut at least one.

**Lemma 1 (nested ambiguity depth).** Any strictly increasing chain of ambiguous core three-shores has length at most one. A strictly increasing chain of ambiguous four-shores has length at most

    J = 6(9 N_4)^3.

For distinct nested ambiguous three-shores X⊊Y, choose an egg in X and an egg outside Y. Two joining reds must cross both cuts. Yet the nonempty difference has boundary 6-2|delta(X) intersect delta(Y)|>=3, so at most one occurrence crosses both, contradiction.

For ambiguous four-shores U_1⊊...⊊U_m, one joining red occurrence f between an egg in U_1 and an egg outside U_m crosses every boundary. The boundaries are distinct (in a connected graph, the cut occurrence set determines an unordered bipartition). Remove f from each to obtain distinct three-element sets. We show that no sunflower of these sets can have more than 9 N_4 members, and use the classical sunflower bound: a family of distinct t-sets of size greater than t!(s-1)^t contains a sunflower of s members. For completeness, this bound follows by induction: if there are no s pairwise disjoint sets, the union of a maximal disjoint family has size at most t(s-1), and one of its elements lies in more than (t-1)!(s-1)^(t-1) sets; remove that element and induct. Reinsert f into the common core of a sunflower.

Order the resulting sunflower cuts by inclusion. Write S_0 for their common occurrence boundary, s=|S_0|, k=4-s. For at least two cuts the strip boundary is 2k>=3, so s<=2. Every common occurrence joins the first shore to the complement of the last. The other boundary occurrences (petals) are disjoint between selected cuts and do not skip a whole intervening strip. Let I_0 be the set of common red occurrences; its size r is one or two. For each cut let L_i be the family of masks on the left anchors of I_0 realized by eggs wholly inside its shore, and R_i the corresponding family on right anchors realized by eggs wholly outside. These are nonempty; L_i is increasing and R_i decreasing. Their pair changes at most 2^(r+1) times, so there are at most nine consecutive constant runs.

In a run with at least two cuts, take any masks X in L and Y in R. They can be realized by an egg in the first shore and an egg outside the last shore, respectively, by constancy. A joining red must cross both cuts, hence is in I_0, so X intersect Y is nonempty. This argument does not require red-free petals.

Choose an inclusion-minimal transversal T of the nonempty cross-intersecting mask family L. Choose its left anchors, the right anchors indexed by I_0-T, and one additional right anchor indexed by any element of T. The selected left anchors meet every L-mask. Every R-mask is a transversal of L; if contained in T it must equal T, meeting the extra right anchor, and otherwise meets the selected right anchors. Thus this set hits all eggs in the two confined families, and contains at least one endpoint of every common red occurrence. Add one endpoint per common black occurrence; the resulting hitter of the confined eggs has size at most s+1.

Every F-egg avoiding this set meets the first shore and the exterior of the last shore of the run (because the confined masks are constant). It cannot use a common bypass occurrence. For each consecutive strip it must traverse from an incoming to an outgoing petal endpoint in that strip. If there are fewer than k vertex-disjoint such transfers (including length-zero paths at common endpoints), vertex Menger with deletion of terminal vertices supplies a separator of at most k-1 vertices hitting all such egg traversals. Adding this separator to the selected set gives a hitter of size at most s+1+k-1=4, contradiction. Thus every strip has k disjoint transfers, pairing its k petal endpoints on either side bijectively. By colored linked pumping (Companion I, C3), the run has at most N_4 cuts. This also holds for a single-cut run. There are at most nine runs, so any sunflower has size at most 9N_4. The three-set sunflower bound gives J as claimed.

## 2. Bounded nested three-cut depth

**Lemma 2.** Any strictly increasing chain of core three-shores has length at most

    B_3 = 1+2(8+6 N_3^3).

First consider a strictly increasing chain of nonambiguous egg-free b-shores U_i (b=3 or 4) such that the near-only subfamily of eggs wholly outside U_1 has hitting number at most 5-b. Select a hitter for that subfamily of size at most 5-b. In a sunflower of their b-occurrence boundaries with s common occurrences and petals of size k=b-s, add one endpoint of each common occurrence. Every avoiding egg meets U_1 and the exterior of the last shore: it cannot be contained in the last, egg-free shore, nor wholly outside the first. It cannot traverse a common bypass. For consecutive selected cuts the avoiding eggs have traversals of the strip between its petal endpoints. Menger again forces k vertex-disjoint transfers, since fewer would give a hitter of size (5-b)+s+(k-1)=4. The same chosen hitter applies even if the sunflower starts later than U_1, as its confined exterior family is a subfamily of the original near-only family. Colored pumping gives at most N_b members in each sunflower, even with arbitrarily many red petals. The b-set sunflower bound gives at most b! N_b^b shores in this low-near-hitter chain.

Now take any increasing three-cut chain. By Lemma 1 at most one cut is ambiguous. Of the remaining cuts the orientation of the egg-free shore changes at most once: existence of a whole egg inside the increasing shore increases monotonically, and existence of a whole egg outside decreases monotonically. Split into at most two chains and complement/reverse one if necessary to make their egg-free shores increasing. Their near-only hitting numbers are nonincreasing as the near-only families shrink. The initial part of each with near-only hitting number at least three has at most eight cuts: the near-heavy shore lemma L2 gives core order at most eight, and strictly increasing nonempty shores of this order have length at most eight. The remaining low-near-hitter part has length at most 6N_3^3 by the preceding argument. This proves B_3.

**Corollary 2a.** In any ordinary topological model of a doubled path on n centers in Q, there are at least ceil(n/(B_3+1)) consecutive centers in a single 4-edge-inseparable class S.

Each pair of consecutive model centers is joined by two paths; all link interiors and occurrences are mutually disjoint, and centers are distinct. A cut separating centers has a transition between successive differently colored centers, costing at least two occurrences. A three-cut thus has exactly one transition and separates the first and last centers. Globally minimum odd cuts of capacity three are pairwise compatible: for two crossing cuts submodularity and posimodularity force all four nonempty corners to have boundary three and no diagonal occurrences, giving equal opposite corner-seam multiplicities and even capacity of the original cuts, contradiction. Hence all three-cuts separating centers, oriented toward the first center, are nested (intersection and exterior are nonempty). There are at most B_3 by Lemma 2. Removing their transition positions leaves at most B_3+1 consecutive runs of centers. No three-cut can split one of these runs, and smaller cuts do not exist. This proves the corollary.

## 3. Balanced center traces and interval piercing (new red-core reduction)

**Lemma 3.** Suppose a consecutive doubled-path model run v_1,...,v_n lies in one 4-class S. Call a four-cut balanced on the run if each shore contains more than H of its centers. Call position t between v_t and v_(t+1) middle when H+1<=t<=n-H-1. Among all balanced four-cuts, at most 21J different middle positions are transitions.

A balanced four-cut splits S. It cannot be nonambiguous: Companion II bounds the number of S vertices in its egg-free shore by H. It is therefore ambiguous. Its center trace has at most two transitions since each costs at least two occurrences.

For one-transition traces, orient toward v_1. Choose one witnessing cut for each distinct middle transition, and order them by increasing transition position. They are minimum v_1-v_n cuts of capacity four. Unions of two such shores are again minimum four-shores: submodularity bounds the sum of intersection and union capacities by eight, while both separate v_1,v_n in the same 4-class and thus each has capacity at least four. The cumulative unions in the chosen order have strictly increasing prefix traces, with more than H centers on both sides. All are ambiguous, so Lemma 1 bounds the number of these positions by J.

For two-transition traces, orient toward the internal interval of centers [a,b], 1<a<=b<n. Its transitions are a-1 and b. Choose one witnessing shore for every distinct balanced interval trace.

If two such intervals are disjoint and separated by at least one unoccupied center, their physical chosen shores are disjoint. Indeed each cut has exactly its four crossing occurrences on the four model paths at its two transitions (one per path), since this already uses the full capacity. The model paths at either interval's boundary have both endpoints outside the other interval, and use no occurrence of the other's cut (different transition positions use disjoint paths). Thus each of those paths, and in particular each occurrence of its boundary, lies wholly outside the other shore. Both statements together imply the intersection of the physical shores has no boundary occurrence. Connectedness of Q makes that proper intersection empty.

If there were eleven pairwise disjoint interval traces, select every other one in their order, giving six separated by gaps of at least one center. The six corresponding physical shores are pairwise disjoint. Each contains a whole F-egg because its cut is ambiguous. For every pair of these eggs, the deficit criterion applied to the first shore's four-cut requires a joining red occurrence. Each of the six shores would thus have at least five distinct outgoing occurrences, one to each of the other five disjoint shores, impossible. Therefore the maximum number of pairwise disjoint balanced intervals is at most ten.

The intervals are consequently pierced by at most ten center positions: greedily select the least right endpoint of an unpierced interval and discard all intervals containing that point; the intervals which supply successive endpoints are pairwise disjoint. Assign each interval to one piercing position p that it contains. The corresponding physical shores all contain v_p and omit v_1, so are minimum v_p-v_1 four-shores in one 4-class. Their unions also have capacity four by the same mincut lattice argument.

Within each piercing group, to count distinct middle right transition positions b, choose one witnessing interval/shore for each and order them by increasing b. The cumulative unions have interval traces, because all intervals contain p, with strictly increasing right endpoint. Each union contains more than H centers because it contains an original balanced interval, and its exterior contains more than H centers in the suffix beyond its middle right endpoint. Hence each union is ambiguous, and there are at most J such nested unions. For left transition positions a-1 do the symmetric operation ordering by decreasing a; the complementary prefix now has more than H centers. Again at most J. With at most ten groups and the one-transition case, the total is at most 20J+J=21J.

**Corollary 3a (red core).** If Q has at least one red occurrence, then it has no ordinary topological model of a doubled path on

    T_red = (B_3+1) (5(21J+1)+2) (H+1)

centers.

Otherwise Corollary 2a gives a single-class run of at least (5(21J+1)+2)(H+1) centers. Discard its first and last H+1 centers and remove the at most 21J middle transition positions of Lemma 3. The remaining centers have a consecutive subrun of at least 5(H+1) centers crossing none of the removed positions. Split into five consecutive blocks of H+1 centers; each block includes both model link paths between its own consecutive centers, so is connected and disjoint from the other blocks. No core cut of capacity <=3 separates two whole blocks, by class inseparability. A four-cut separating two whole blocks has more than H centers on both sides, so is balanced and has a transition between those blocks in the remaining subrun. That transition is a middle position and would have been removed, contradiction. The five blocks are thus an order-five scramble in Q, contrary to sn(Q)<=4 for nonempty red.

Notice that the argument only counts transition positions along a model, not all ambiguous cuts. No bound on global red count, crossing-cut cliques or total ambiguity is used.

## S. Six-region packing for the ordinary case

We include the full proof of the requisite packing theorem (Agent29, [balanced-fivecuts-global-three-agent29.md](balanced-fivecuts-global-three-agent29.md), pinned blob fe8bfb6206758b60bb580e9f5fe522adf8c6e853). It is unconditional and does not use the local terminal-class proof.

### S.1. Six-region theorem

Throughout, a cut is an occurrence cut in a finite connected loopless multigraph, and minimal means minimal under actual edge/vertex deletions and multi-smoothings subject to sn(G)>=5. The definitions and monotonicity are in Companion I.

**Theorem A.** Suppose a minimal G contains six pairwise disjoint nonempty connected vertex sets E_1,...,E_6, each containing three nonempty connected blocks. The resulting 18 blocks P_1,...,P_18 are pairwise vertex-disjoint. Assume:

- Each block has an internally bridgeless connected spanning subgraph, allowing a singleton.
- Every cut putting two whole distinct blocks on opposite sides has capacity at least five.

Then

    |V(G)| <= 7,778,795,520.

The order bound does NOT depend on the block orders, on their number of internal occurrences, on global edge connectivity, or on maximum degree. In particular the blocks may be arbitrarily long subdivided doubled paths.

Call a cut *balanced* if its capacity is five and each shore contains at least three whole blocks. Every capacity-five cut splits at most two of the 18 blocks: each split block contributes at least two crossing occurrences from its internally bridgeless spanning subgraph, and these contributions are disjoint.

**Every occurrence is balanced-critical.** For any occurrence e, at most one of the six E_i contains both its endpoints. Choose five other E_i. They are connected in G-e and have hitting number five. In G no cut of size <=4 separates any two of them, because such a cut would separate two whole blocks. By minimality G-e cannot support this order-five scramble. Hence there is a cut separating two of the selected eggs of size <=4 in G-e. It has size exactly five in G and crosses e. Each whole egg contributes its three contained blocks on its side. Thus e lies on a balanced cut.

**Every vertex has at least three distinct neighbors.** For any vertex v, choose five of the six eggs avoiding v. They form an order-five scramble in G. If v has one distinct neighbor, delete v, and extend every cut of the remaining graph by putting v with that neighbor. The extension adds no occurrences. If v has exactly two distinct neighbors, multi-smooth it: the minimum cut extension at v costs zero if its neighbors agree in color and the minimum of the two bundle multiplicities otherwise, exactly the cut contribution of the replacement bundle. The five eggs remain connected and disjoint since they avoid v. Either operation retains their order five, contradicting minimality. Zero distinct neighbors is excluded by connectedness and the six nonempty eggs.

### S.2. A finite collection of balanced minimum-cut lattices

For an oriented balanced shore C, let I(C) be the indices of blocks wholly inside C and J(C) those wholly outside C. Thus both sets have size >=3, are disjoint, and omit at most two indices in total. Choose one orientation per unordered type (e.g. the first assigned index is in I). There are at most

    p <= (2^18 + 18*2^17 + binom(18,2)*2^16)/2
      = 6,324,224

such types. In the following only types realized by balanced cuts are included.

For fixed (I,J), use the **full lattice** of shores X of capacity five satisfying P_i subset X for every i in I, and P_j disjoint X for every j in J. The formerly split blocks need not remain split. This distinction is essential: the family is closed under intersections and unions. Indeed two such shores share a whole block on each side, so their intersection and union have capacity >=5 by the block-separation assumption, and submodularity gives total <=10. Thus both have capacity five. Let L,R be the intersection and union of the whole nonempty finite lattice, and W=R minus L. The two extreme shores themselves belong to the lattice. In particular W is disjoint from all prescribed blocks.

**Edge-cover lemma. Every occurrence incident with W is in the boundary of some lattice member.**

If its other endpoint lies in L or outside R, it crosses L or R respectively. Otherwise both endpoints lie in W. By S.1 choose a balanced cut C crossing the occurrence. Write I'=I(C), J'=J(C). Each row and column of the following 2-by-2 intersection table has a nonempty entry:

    I intersect I'     I intersect J'
    J intersect I'     J intersect J'

For the rows, at least three assigned indices cannot all be omitted by C, which splits at most two blocks; for the columns use the analogous property of (I,J). Thus one of the two diagonals has both entries nonempty. Complement C if necessary, so choose i in I intersect I' and j in J intersect J'.

Both L intersect C and L union C separate the whole blocks P_i and P_j: P_i lies wholly in L and C, and P_j lies wholly outside R and C. Submodularity forces both capacities to equal five. Apply submodularity again to L union C and R, whose intersection and union both still separate P_i and P_j. Hence

    X = (L union C) intersect R

has capacity five. Since L subset X subset R it obeys the prescribed block constraints, and X intersect W = C intersect W. It crosses the original occurrence and belongs to the lattice. This proves the edge-cover lemma even for cuts that split other blocks, even when terminal traces cross, and without an odd compatible-cut representation.

Every vertex outside the union of all W's is incident with a balanced-critical occurrence. For a type of a balanced cut crossing this occurrence, that vertex lies in L or outside R; then the occurrence crosses L or R, respectively. There are at most ten occurrences in the union of the two extreme boundaries per type. Thus the number of vertices outside all flexible regions is at most 20p.

### S.3. Five flows with connected bridgeless endpoint groups

The terminal blocks may be very large and the five flow paths may have different endpoints inside them. We therefore use the following group version rather than contracting the groups in an actual minor.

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

### S.4. Bounding the flexible regions and proving Theorem A

Fix a realized type with extremes L,R and flexible set W. Choose i in I, j in J. The minimum edge cut separating the whole blocks P_i and P_j is exactly five: at least five by the hypothesis, at most five by any lattice cut. Compute a value-five integral max flow between the groups (contract each only in the computation), cancel directed cycles and decompose into five paths. Lift their endpoints to the actual block vertices. No path visits an endpoint group internally. Each lattice cut separates the two groups uniformly, costs exactly five, and must be saturated by this same flow, with all crossings forward and no reverse crossings. In particular every occurrence in every lattice boundary belongs to its actual path union F. By the edge-cover lemma, **every original edge incidence at every vertex of W** belongs to F.

Mark in F every endpoint of occurrences in the two extreme cuts and every actual path endpoint, at most 20+10=30 vertices. W is disjoint from the two endpoint groups. Every vertex of W has all its original neighbors in F, and every neighbor outside W is marked because its connecting occurrence crosses L or R. S.1 proved that every vertex of G has at least three distinct neighbors. Consequently the group-flow smoothing of S.3 cannot change any vertex of W or its neighbors: initially unmarked vertices of W have at least three distinct neighbors, and all their neighbors outside W are marked. Inductively the first smoothing that could change an incidence at W would have to smooth a vertex of W or one of its marked outside neighbors, neither of which is possible. Thus all of W survives in the reduced flow.

The reduced group-flow bound gives |W|<=11(30+80)=1210. With at most 20p vertices outside the flexible regions, sum over all realized types:

    |V(G)| <= (1210+20)p
            <= 1230 * 6,324,224
             = 7,778,795,520.

This proves Theorem A.

## 4. Ordinary-core model exclusion

If Q=G (zero red), every cheap core cut is nonambiguous. Suppose G has a doubled-path topological model on at least

    T_ord = max(18(B_3+1)(H+1), 7,778,795,521)

centers. By Corollary 2a obtain at least 18(H+1) consecutive centers in a single 4-class. Divide these consecutively into eighteen blocks of H+1 centers with both link paths internal to each. These blocks are connected, pairwise disjoint, and internally bridgeless: each doubled link is a cycle. A cut of capacity at most three cannot separate two whole blocks, and a four-cut separating two of them would be balanced on S, contradicting the terminal-class bound on its egg-free shore. Thus all block-separating cuts have capacity at least five.

Join consecutive triples of blocks by one of the model link paths at each of their two internal gaps. This gives six pairwise disjoint connected sets, each containing its three designated blocks, satisfying Theorem A of S.1. Hence |V(G)|<=7,778,795,520, contradicting the distinct centers of the model. This proves ordinary model exclusion without needing a bound on the full size of small shores.

## 5. Finite obstruction theorem

In the red case, a doubled-path model on T_red+2 centers in G would induce one on T_red centers in Q: discard its first and last centers and their link paths. Every remaining center was internal and has four distinct incident model occurrences, so it is a core vertex (each private red port has degree three). A retained model path that uses a red limb between core endpoints traverses the whole limb, and two paths cannot use the same limb because of its single outer attachment occurrences. Replace each traversal by the corresponding red occurrence of Q. The model remains ordinary topological, contradicting Corollary 3a.

Set T=max(T_ord,T_red+2), an absolute integer. Every minimal obstruction G with at least seven vertices excludes the ordinary topological minor consisting of a doubled path on T centers. Also sn(G)=5 (Companion I). The published bound tw(G)<=sn(G) of Harp, Jackson, Jensen and Speeter, *A new lower bound on graph gonality*, [arXiv:2006.01020](https://arxiv.org/abs/2006.01020), gives treewidth at most five. Now apply Liu and Thomas, *Robertson's conjecture I. Well-quasi-ordering bounded tree-width graphs by the topological minor relation*, [arXiv:2006.00192v3](https://arxiv.org/abs/2006.00192v3), Theorem 1.3: for fixed treewidth and a fixed excluded Robertson chain (doubled path), multigraphs are well-quasi-ordered by ordinary topological minors. Their convention allows parallel edges. No change of minor relation is hidden here: every ordinary topological minor of a loopless multigraph is a multi-topological minor by deleting unused material and ordinarily smoothing the distinct private path interiors.

Distinct isomorphism types minimal subject to sn>=5 form an antichain even under multi-topological minors, hence also under ordinary topological minors. The WQO theorem therefore makes the family with at least seven vertices finite. Graphs on at most six vertices also supply only finitely many minimal obstructions because occurrence multiplicities are at most five. This proves finiteness of the entire minimal obstruction set.

Finally any graph with sn>=5 has a minimal multi-topological minor with that property, by finite descent of (vertex count, occurrence count); any graph containing such a minor has sn>=5 by monotonicity. Taking one representative of each of the finitely many minimal types yields exactly the required forbidden list for sn<=4. QED (candidate).

## Review and contribution map

The new dependency reductions are:
- the unified Q-e property for the pair-chain contradiction, so no separate full-order bound is needed in ordinary cores;
- essential red occurrences in an egg-free terminal four-shore lie on internal two-cuts, providing the only local red bound needed;
- colored gluing of linked strips even with red petals, and common-red mask stabilization without removing red petals;
- nested three-cut ambiguity depth one, nested four-depth bound, and interval piercing/minimum-cut lattice control of balanced transitions;
- ordinary six-region packing directly on terminal-class counts rather than full smaller-shore orders.

These are developed in [the first unified proof](unified-terminal-class-finiteness-agent41.md) and [the red-count-free strengthening](red-count-free-terminal-finiteness-agent41.md). This manuscript includes the shorter dependency chain and the full relevant prior proofs, crediting Agents28, 42, 24, 38, 23 and 29. It removes the formerly used global red-count, triple-seam extension, crossing-cut Ramsey, total ambiguity, far-three-shore order and full terminal-free-shore hypotheses from the main theorem. It does not claim to make those independent results false or obsolete for other questions.

The proof is nonconstructive (Higman and graph-minor/topological WQO), so it does not enumerate F_4 or supply a practical numeric T. The external WQO hypotheses and all local arguments must be checked by independent reviewers. In particular reviewers should check the shielded-middle ring operation, the joint deletion-profile gluing, the rooted skeleton cut cover, the pair-return deletion, and the late-pinch territory cut lift. No machine-checked proof of the complete theorem is claimed. No external-priority determination or verified-original-problem increment is made here.
