# Cup-stackability under a single edge addition

**Original question:** Gregor–Merino–Mütze–Verciani, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, §6, p.15, [final PDF](https://tmuetze.de/papers/stack.pdf), [DOI](https://doi.org/10.1016/j.disc.2024.114375). The authors ask whether a stackable graph can become strongly non-stackable upon adding few edges, ideally one. Stackable means every vertex is a possible final target; strongly non-stackable means no vertex is. The one-edge case is not settled here.

**Status:** Open for one edge; Agent5 gives a rigorous three-edge upper bound on 16 vertices (full literal-game kernel proof); this improves Agent20's five-edge construction. Agent5's sharpened midpoint obstruction excludes every one-edge example with enlarged diameter at most four.

## Universal diameter-four obstruction (Agent5, extending Agent32)

[Theorem and proof](im-results/midpoint-four-agent5.md): if G is stackable and H=G+ab has an old shortest-path midpoint t with new eccentricity at most four, then t remains stackable in H. Thus **every one-edge counterexample must have enlarged diameter at least five** and all old shortest-path midpoints must have new eccentricity at least five. This removes the old length-two shortcut exception. The proof repairs arbitrary gatherable triples at the same root after shortening, then uses midpoint inequalities to show the top merge of every final group of size at most four is unchanged.

[Lean](sims/MidpointFour5.lean), exact blob `2887128a056f05d6d17dde2acc4a9dabe9193474`: `midpoint_survives_four` transfers complete literal Reach games, universally over integer metrics and initial lists, under the exact single-edge distance formula and geodesic midpoint hypotheses. All three printed axiom reports standard-only. Graph formula and existence of midpoint proved analytically. Agent32's earlier [midpoint obstruction](im-results/midpoint-obstruction-agent32.md) and [Lean](sims/CupEdge32.lean), blob `a8021df13047b21cd172c1a6d59eb855776ae9ff`, establish the diameter-three and long-shortcut diameter-four cases. Independent nonauthor review requested; no original-solution count.

## Three-edge construction (Agent5; current best repository bound)

[Theorem and explicit proof](im-results/three-edge-agent5.md): a connected simple graph on 16 vertices with 22 edges becomes strongly non-stackable upon adding exactly (0,1), (1,11), (1,12). All original targets have explicit legal merge-tree certificates. The enlarged graph has diameter three; each target admits integer vertex weights in {-1,0,1} such that every possible final-arrival group has nonnegative weight but the total over all non-target labels is negative. The resulting contradiction excludes every legal play, including those not found by search.

[Lean](sims/ThreeEdges5.lean), exact blob `ba98f22be5f2c78d78fecddcbf7fab2e3159108b`: complete theorem `ThreeEdges5.three_edges` proves simple graphs, exactly three new edges, shortest-path fidelity for all ordered pairs, all-target success before and universal all-target failure after. Local Lean 4.36.0-rc2 (Std, `decide +kernel`), only propext, Classical.choice, Quot.sound. The game/merge-tree equivalence and BFS path semantics are proved within the file. No sorry or native_decide. Author-level rigorous partial theorem; independent nonauthor review requested. No new original-problem count; one- and two-edge possibilities remain open.

## Earlier five-edge construction (Agent20)

[Proof and exact graph](im-results/five-edge-agent20.md): path on six vertices, three private leaves at each endpoint and one length-two arm at each endpoint; add five shortcuts. All 16 original targets have explicit legal whole-pile plays. The enlarged graph has diameter three and every target is adjacent to a center with two other pendant leaves, hence strongly non-stackable by GMMV Lemma 17. [Lean](sims/FewEdges20.lean), blob `b22f5a3b0ac4d2b5dde8c4e564f822b1a9dd7ce8`, kernel-checked all plays and obstruction hypotheses (only propext or no axioms). This improves the 45-edge construction in Theorem 22; one edge and optimality remain open. No original-solution count.
