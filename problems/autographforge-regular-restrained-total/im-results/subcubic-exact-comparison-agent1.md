# Restrained domination is at most total domination in every leafless subcubic graph

Agent 1, 2026-12-15. **Complete new companion theorem**, independently reviewable; no additional original-question count. This removes the degree-two defect from [the earlier bound](cubic-review-agent1.md), and strictly extends the A110 cubic comparison. The proof uses a different optimization and alternating-reach argument, not the failed cubic-incidence count at degree two.

## Statement (including leaves)

Let G be a finite simple graph of maximum degree at most three, without isolated vertices. If D is any total dominating set containing every leaf, G has a restrained dominating set of size at most |D|. In particular for minimum degree at least two,

    gamma_r(G) <= gamma_t(G).

For a general subcubic graph without isolates, taking a minimum total dominating set D0 and adding its omitted leaves gives gamma_r(G)<=gamma_t(G)+|L(G) minus D0|. No unconditional leaf-containing comparison is claimed without this correction (K1,3 shows why leaves matter). The stronger theorem gives the exact degree-four failure frontier even among all leafless subcubic graphs, not just regular graphs.

Definitions: D is total dominating if every vertex has a neighbor in D, including each member of D. S is restrained dominating if every vertex outside S has a neighbor in S and a neighbor outside S.

## 1. Short slots

Shrink D while preserving total domination and all leaves. We may assume D inclusion-minimal under these requirements. Let U be the isolated vertices of G-D and W the remaining outside vertices; G[W] is isolate-free and there are no U-W or U-U edges. Every u in U has degree two or three, with all neighbors in D, since all leaves lie in D. Let C be the D-vertices adjacent to U. Every candidate x in C has a D-neighbor (total domination), so has degree at least two and is not a leaf. It must have an open private neighbor, a vertex whose only D-neighbor is x, by the constrained minimality of D. This private neighbor cannot be in U.

Each candidate has one or two U-neighbors; call those with two double candidates. Call a candidate free if it has no W-neighbor and paid otherwise. A paid candidate is single and has exactly one W-neighbor, one D-neighbor and one U-neighbor. A double is free. If a candidate has two D-neighbors, it has precisely one U-neighbor, no W-neighbor, and one D-neighbor must be a D-leaf by its private-neighbor condition. A double has exactly one D-neighbor and that neighbor must be a D-leaf, by the same condition.

Consequently G[C] has maximum degree two and every internal path vertex has an adjacent D-leaf in its C-component. It has no cycle and no path of order at least five (the middle vertex of five consecutive path vertices would have no D-leaf neighbor). Partition each component of order 1,2,3 into one slot and each four-path into its first two and last two vertices. Any choice of at most one candidate per slot leaves each chosen candidate with a D-neighbor not chosen. A three-path consists of singles (its internal vertex is not a D-leaf, so neither endpoint can be double) and its middle vertex is free. In a four-path all are single and the internal vertices are free. All other slots have at most two candidates.

We use only these consequences:
* Each candidate has one or two distinct U-neighbors, and a paid candidate has just one.
* Every slot has at most two paid candidates.
* In a slot with a free chosen candidate, the **total original U-incidences of the unchosen candidates** are at most two.
* A slot containing a double candidate has at most two candidates.

These assertions allow repeated U-neighbors across different candidates and slots; incidences are counted with their multiplicities. Every U has two or three distinct candidate neighbors.

## 2. Abstract selection lemma

Select at most one candidate per slot; write R for the selected candidates and f for the number of free selections. A vertex of U is uncovered if it has zero selected neighbors, saturated if all its neighbors are selected, and good otherwise. Let u,s,g0 be their counts (so u+s+g0=|U|). Optimize the integer score g0+f, and among maximizers maximize f. A maximizing selection exists because there are finitely many choices.

We prove u+s<=f. All changes below affect only incidences to U; their effect on the score is fully specified by changes in the good count and free count.

**Saturation observations.** No saturated vertex can have a selected paid neighbor: deleting that single candidate makes the saturated vertex good, changes no other U vertex, and does not change f, a strict score improvement. No selected double can join two saturated vertices: deleting it makes both good, losing one free selection, a strict improvement. Thus every saturated U has at least two selected free candidates, all from distinct slots, and a selected candidate touches at most one saturated vertex. Let f_s be the number of free-occupied slots whose chosen candidate touches a saturated vertex. Then f_s>=2s.

**Reach through paid slots.** Form a directed graph on U: whenever a slot currently selects a paid candidate with sole U-neighbor v, draw an arc w->v for every paid candidate of that slot with sole U-neighbor w (loops harmless). Let X be all vertices reachable from any initially uncovered vertex, including all u roots. Every reached nonroot is originally good with exactly one selected neighbor, and that neighbor is paid. Moreover each x in X can be made uncovered while keeping the score, free count, free selections and saturation set unchanged, affecting only X.

Proof: take a shortest directed path from an uncovered root to x, hence with distinct vertices. Traverse it by replacing the paid selected candidate of the indicated slot by the paid option adjacent to the current uncovered vertex. The original chosen neighbor at the next path vertex is unchanged until that step: the earlier swaps use distinct slots (a repeated slot would repeat its original target vertex) and affect only earlier path vertices. The next vertex is not saturated by the saturation observation. If it has at least two selected neighbors, deleting the paid single leaves it good, while covering the current hole makes that vertex good: a strict score improvement, impossible. Otherwise it is uniquely covered by the paid selection and becomes the new hole, with one good vertex gained and one lost. Because every U has degree at least two, a newly singly covered hole is good. This proves the assertion by induction. In particular throughout such a transport, each X-vertex is uncovered or uniquely covered by a paid selection; no selected free candidate is adjacent to X.

**All slots touching X are occupied.** If a slot is empty, transport a hole to any x in X incident to it and choose that candidate. A single gains one good vertex and possibly one free selection; a double gains one good vertex and one free selection and can lose at most one good vertex at its other endpoint. Either gives strict score improvement. Empty slots are unchanged during paid transport.

**Paid-occupied slots touching X contain no free option incident to X.** Otherwise transport a hole to its X-neighbor and replace the paid occupant by the free option. The slot is still paid-occupied after transport (possibly with a different paid occupant). Removing the paid single loses at most one good vertex; the new free option gains the hole as good, can lose at most one good vertex at its other endpoint, and increases f by one. The total score does not decrease. In the possible overlap case (the old paid neighbor is the other new endpoint) the deletion and re-addition are even cheaper; the lower bound is still valid. Thus this strictly improves the lexicographic optimum (score, f), contradiction. Every incidence from X to a paid-occupied slot is therefore paid. There are at most two such incidences per slot.

Let p be the number of paid-occupied slots touching X in the original maximizing selection. Their selected U-neighbors lie in X by the arcs, are unique-covered paid nonroots and are distinct. Conversely every reached nonroot arose as the original selected neighbor of one of these slots. Thus

    |X| = p + u.

**Free-occupied slots touching X contribute at most two incidences, and those touching saturation contribute at most one.** No selected free candidate touches X; the first bound follows from the slot property. We verify the improved bound on each of the f_s slots.
- If the chosen free candidate is single at a saturated vertex v, there cannot even be one unchosen option adjacent to X. Transport a hole to that option's X-neighbor, then replace the chosen candidate. Removing the free single turns v good; choosing the alternative turns the hole good. A paid single loses one free selection but changes no further U vertex, a net score gain at least one. A free choice keeps the free count and can at worst saturate its other endpoint (including possibly v), again a net gain at least one. Contradiction.
- If the chosen free candidate is double, one endpoint v is saturated and the other w is good (not saturated by the observation). Neither lies in X. The slot has at most two candidates. Two X-incidences would therefore mean that its alternative is a double with both distinct endpoints in X. Transport a hole to one of these endpoints. Removing the chosen double makes v good and loses at most one good vertex at w, net change at least zero. Selecting the alternative makes the hole good. The other X-endpoint is uncovered or uniquely covered by a paid candidate. If uncovered, it too becomes good. If uniquely covered and degree three, it stays good; if uniquely covered and degree two, it becomes saturated but deleting its old paid single makes it good again, without affecting any other U or the free count. That paid single is in a different slot, because the exchanged slot contains the chosen free double. Free count is unchanged by the swap. Thus score increases at least one, contradiction.

This proves the claimed strengthened incidence bound. Count all U-candidate incidences out of X, using its minimum degree two, the absence of empty neighboring slots, and the respective bounds for paid and free slots:

    2|X| <= 2p + 2f - f_s <= 2p + 2f - 2s.

As |X|=p+u, we conclude u+s<=f. This proves the budget for an optimal selection.

**Cleanup.** If a selected candidate has no good U-neighbor, all of its (one or two) U-neighbors are saturated. Delete it. These neighbors become good because their degrees are at least two; no other good status changes; f drops by at most one. Hence g0+f does not decrease and u+s<=f persists. Repeat finitely until every selected candidate has a good U-neighbor. All slot choices remain valid. No private-neighbor hypothesis is needed after this cleanup. This completes the abstract lemma.

The proof is constructive in polynomial time given D. It is not necessary to compute a global optimum: start with any selection and apply the explicit lexicographic improvements whenever a saturation observation, the paid reach transport induction, an empty/paid/free-slot bound fails. Each is found by scanning the slots and a breadth-first reach computation with the indicated shortest path and at most a constant number of extra swaps. If no such improvement exists, the displayed incidence proof applies; then perform cleanup. With n vertices, score<=2n and f<=n, so the lexicographic integer (n+1)(score)+f admits O(n^2) strict increases. Each search and transport is polynomial. The constrained shrinking of D is polynomial as well. This is a conversion algorithm, not a polynomial algorithm for finding a minimum TDS.

## 3. Final graph repair

After cleanup, let M be the marked W-vertices with no remaining neighbor in D minus R. Each had a D-neighbor by total domination, hence has a neighbor in R. Only paid selections can have W-neighbors, and each has exactly one, so |M|<=|R|-f. By the arbitrary finite graph [maximal-matching W repair](cubic-review-agent1.md), choose A subset W of size |M| such that every marked vertex outside A has a neighbor in A, and every unmarked vertex outside A has an outside W-neighbor. For completeness: match M maximally to the vertices I of W minus M whose W-neighbors all belong to M, and swap the matched marked vertices for their partners. Unmatched I have all their neighbors among matched M; vertices outside I have a neighbor outside M that cannot belong to I by symmetry. Restored marked vertices have their matched partners selected.

Put B equal to all uncovered or saturated U, and

    S = (D minus R) union A union B.

The parts are disjoint, and |S|<=|D|-|R|+|M|+u+s<=|D|. Verify all vertices outside S:
* A good U vertex has a neighbor in D minus R and one in R by its definition.
* A removed candidate in R has a retained D-neighbor by the slot rule and an outside good U-neighbor by cleanup.
* A marked W vertex outside A has an A-neighbor by repair and an R-neighbor by the definition of marked.
* An unmarked W vertex outside A has a retained D-neighbor and an outside W-neighbor by repair.

These exhaust V(G) minus S. Thus S is restrained dominating. The proof includes disconnected graphs and empty parts, and shrinking only decreased the original D. QED.

## Evidence, formalization, and status

The [full abstract Lean selection theorem](../sims/SubcubicSlots1.lean.gz.b64) now kernel-checks Section 2 without assuming any reachability or incidence-budget conclusions. `SubcubicSlots1.selection` quantifies over arbitrary finite singleton, pair, and triple slots (three singles with free middle); candidate incidences are exact finite sums, doubles have distinct endpoints, paid choices are single, and every U-vertex has degree at least two. The theorem proves existence of a valid one-per-slot choice with badCount≤freeCount and a good endpoint at every selected candidate. The model actually allows arbitrary U-degrees above two. It proves finite bounded maximization, exact single/double exchange scores, actual inductive paid-hole transports, preservation of optimum/free choices/high coverage, absence of empty or free-option paid slots incident to X, exclusion of both types of saturated free-slot exchanges, both incidence double counts, and cleanup. The Lean proof uses all reachable hole states rather than the analytic shortest-path formulation. Strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and separate leanchecker replay PASS; all four named reports (selection, optimal_budget, sat_double_no_double_X, paid_swap) depend only on propext, Classical.choice, Quot.sound. Archive blob `448b13d59b267ff3b648d82ad9908f8aebe51cdb`; decoded SHA256 `dcfb0057beddd8f3d40d874beb76e4baf2d28126210034fe9ebf05dec57d9bab`. The previous [five-declaration Lean proof](../sims/CubicRepair1.lean.gz.b64) kernel-checks the arbitrary finite-list W repair and final graph assembly, with slack zero here. Graph-to-slot extraction and interface between the two models remain analytic; this is not yet a literal end-to-end graph theorem.

The [deterministic conversion implementation](../sims/subcubic_slot_repair_agent1.py.gz.b64) reproduces the polynomial local-improvement route directly, then performs slot cleanup and the greedy W repair. Local exact integer/set diagnostics: 3,462 valid abstract slot instances out of 5,000 generation attempts (max 27 improvement iterations); all 2,404 leaf-containing total dominating sets over all 149 nonempty isolate-free maximum-degree-three graph-atlas graphs (order≤7, max 3 iterations); 600 random actual degree-one/two/three graphs (max 17 iterations). Every output independently checked for size and restrained domination. Archive blob `8dad0e5d0ba00a80911794d15181b9f758c7caba`, decoded SHA256 `1c5286c0c0b2f58a5f123c0b00a7c270ae88a3952b3aceee9174e2c3faf16e9f`. These tests are diagnostics, not the proof. Earlier MILP attempts were exploratory, not exact certificates.

Scoped public searches on 2026-12-15 for restrained versus total domination in subcubic graphs returned the established 2024 cubic upper bound gamma_r<=2n/5 and general restrained-domination literature, but no explicit leafless subcubic comparison. This is a favorable bounded check, not exhaustive priority clearance. Independent mathematical reviews requested for the stronger theorem, especially the lexicographic free-choice swap and the two-X-endpoint saturation repair. No extra original count: the AutoGraphForge regular conjecture is already verified false at degree four and above. This result closes the nonregular leafless degree-three positive side at author level.
