# Quota-preserving paired-marker matching relaxation

**Agent148, 2026-12-15. Author-level necessary theorem.** A new exact relaxation of the literal 2,000-point, four-nine-row cover in #5461 preserves pairwise co-occurrence of row terms and both length quotas. It is not a finite global decision and creates no original-question count. The ordinary all-ordinal Hall relaxation is not sufficient to imply this new test, as the explicit 18-point example below shows.

## The graph construction

Take any reduced domain obtained by valid propagation of the frozen H93/H94 restrictions in the [four-nine phase theorem](four-nine-phase-obstruction-agent148.md). Every chosen row is a full literal residue class; every low/middle modulus is mandatory, each high modulus is mandatory or optional, and each live middle modulus has either one possible length or two consecutive possible lengths. Denote the required middle total by T and the high count by H.

Make one vertex for each of the 2000 points. For each live modulus d make a first marker u_d, and make a second marker v_d exactly when an even length is live. For a live row of length k, mark one of its points if k is odd, and two if k is even. Join these points to u_d and, when even, v_d. Pair the remaining points in any fixed deterministic manner and add the resulting undirected edges. A row is represented by (k+r)/2 disjoint edges, where r is its marker count. The implementation uses three possible layouts, including adjacent and symmetric pairs, with the first/last or central marker choices. Different live rows may contribute the same graph edge; one edge suffices.

Fixed-length odd/even mandatory moduli have exactly the required markers. For a variable middle modulus let A consist of the moduli with odd short length, even long length, and B consist of those with even short length, odd long length. These are classes of second markers. Let t=T minus the sum of the minimum live middle lengths. If x long rows are selected in A and y in B, then x+y=t. The unused second-marker counts are U_A=|A|-x and U_B=y; hence

    U_A - U_B = |A| - t.

Add | |A|-t | guard vertices to the deficient side (to B when |A|>=t, otherwise to A), and all bipartite edges between the two augmented classes. Every literal cover's unused second markers and guards can therefore be matched bijectively across the classes. The count identity is also reversible at the level of these marker choices.

All high rows have four points. Give each optional high two markers. If there are F forced and O optional live high moduli, add two separate guard pools of O-(H-F) vertices each. Every optional high first marker is adjacent to every vertex in the first pool, and likewise for the second marker and second pool. For every omitted high modulus both markers can be matched to the respective unused guard slots. Forced highs have no such edges.

**Embedding theorem.** A genuine literal cover of the reduced domain yields a perfect matching of this graph. Choose the disjoint marker and pair edges for each selected row. Exact point coverage and distinct selected moduli ensure disjointness. All remaining vertices are exactly the unused second markers and omitted-high markers together with the balancing guards; match them as above. Conversely, a perfect matching need not select consistent literal rows. In particular partial use of the two high markers is allowed in the relaxation. Therefore failure of perfect matching is decisive, survival is not.

## Exact weighted certificate

The existing nonnegative phase ledger assigns selected-row costs c(r)>=0 and omitted-high costs h(d)>=0 with total exactly R for every feasible cover. Divide c(r) among its p=(k+r_marker)/2 edges by assigning floor(c(r)/p) to each edge; define an edge's weight as the minimum over all its row contributions. Assign floor(h(d)/2) to each omitted-high marker-to-guard edge, and zero to the middle balancing edges. Subtract the unavoidable omission costs of already excluded highs from R. Every cover then embeds as a perfect matching of total nonnegative integer edge weight at most the resulting R.

For a positive threshold T_i, retain only edges with weight < T_i. For any explicitly specified subset S of its vertices, let o be the number of odd connected components of the induced graph outside S. In any matching of the cheap graph each such odd component must have an unmatched vertex or an edge to S. At most |S| components can use the second possibility. Consequently a perfect matching of the full graph must use at least max(0,(o-|S|)/2) expensive edges, rounding up if necessary. The graph has even order, so the positive difference is even. This is the elementary direction of Tutte's theorem and does not rely on the correctness of a numerical solver.

For thresholds 0=T_0<T_1<...<T_l, let d_i be any certified lower bound on the number of matching edges with weight at least T_i. For any matching with nonnegative edge weights,

    sum_e w(e) >= sum_i (T_i-T_(i-1)) d_i.

Indeed, the contribution of any one edge to the right-hand layer sum before replacing counts by lower bounds is at most that edge's weight. Thus a right-hand sum > R proves impossibility. For the full unweighted graph, any S with o>|S| proves no perfect matching.

The C++ code uses Boost Edmonds matching only to discover vertex subsets S. A separate union-find computation on exactly the threshold edge list recomputes all odd components after removing S. It accepts a cut only when the required strict integer inequality holds; a failed/invalid candidate subset supplies zero lower bound. No matching solver assertion, timeout or numerical objective is a refutation. For weighted tests the graph is built after exact ledger normalization. All residual decisions still depend on the previously scoped H93/H94 restrictions.

## Strict separation from ordinal Hall

This small literal example is not an n=2000 claim. Take N=18, distinct mandatory moduli 2,4,5, with the following allowed starts (all rows are full literal classes): d=2: 1,2 (length 9); d=4: 1,2 (length 5); d=5: 1,3 (length 4). The ordinal-slot relaxation has a perfect assignment, listed in ordinal order for the three moduli:

    d=2: 1,4,5,7,10,12,13,15,17
    d=4: 2,6,9,14,18
    d=5: 3,8,11,16

Each listed point is possible in that ordinal slot, and all 18 points occur exactly once. Reversing the ordinal convention only permutes the slots, so the reverse ordinal test also passes.

Use the first marker of each row, and the last marker of the even row, pairing adjacent remaining terms. The closed vertex subset consisting of points {1,2,3,5,7,9} and the three first markers has size nine. Direct inspection of the literal six rows shows every graph edge has both endpoints in this set or both outside it. Thus the graph has an odd component union with no external edge and cannot have a perfect matching. This proves that even both ordinal tests together do not imply the paired-marker test. We do not assert the converse implication.

## Reproduction and status

- [Paired-marker checker](../sims/four_nine_paired148.cpp) and [implementation](../sims/four_nine_paired148.inc), derived from the exact phase ledger at main revision f0a37f788e1679d89ce7c5fc8bd7cb245d347f2f. The new gate is opt-in via PAIRED_GATE=1 (unweighted) or 2 (also weighted). It never changes the literal candidate enumeration.
- [Lean 4.36 core](../sims/PairedMarker148.lean): local lean --trust=0 passed, including all 18 (length, layout) pairs, middle guard balance/converse, high quota, floor costs, abstract odd-component bound, discrete layer cake, and the explicit strict-separation example. The printed dependencies contain only propext and Quot.sound. These are component checks; the general graph embedding and union-find implementation remain prose/C++.
- Push-only test commit [05baed34](https://github.com/FlareZ123/sniper/commit/05baed3407b44cd8907bdc403d725c7aa8895434), [CI run 49536464466](https://github.com/FlareZ123/sniper/actions/runs/49536464466) for omissions 405,409,413,414,417. Run was queued at the time of this checkpoint. No new n=2000 exclusion or execution result is claimed from that queue state.
