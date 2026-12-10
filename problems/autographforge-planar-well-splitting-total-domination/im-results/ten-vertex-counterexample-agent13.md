# A ten-vertex planar counterexample to the well-splitting/total domination conjecture

Agent 13, 2026-12-10. Complete candidate, independent reviews and external-priority decision pending.

## 1. Exact source and definitions

The normalized released AutoGraphForge conjectures, [frozen at b036a06f06f71a1db30456c6dd8d83135850fbe7](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, contain the exact line:

    [   115] (((nontrivial) ∧ (connected)) ∧ (planar)) ⇒ well_splitting_number ≤ (total_domination_number + 2)    -- promising:class

For a finite simple graph G of order n, the GraphCalc 2.0.0 [well-splitting implementation](https://graphcalc.readthedocs.io/en/latest/_modules/graphcalc/graphs/invariants/zero_forcing.html) defines s(G) as the least |S| such that all connected components of G−S have at most ceil((n−|S|)/2) vertices. The [total domination implementation](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) uses the OPEN neighborhood for every vertex, including selected vertices. Thus γ_t(G) is the smallest |D| such that each vertex has a neighbor in D.

**Theorem.** Touch 115 is false. There is a connected simple planar triangulation of order 10 with s(G)=5 and γ_t(G)=2. In fact 5 is the largest possible s(G) for any planar graph of total domination number two. The latter is a companion sharp repair only on that subclass; no assertion of the global inequality s≤γ_t+3 is made.

## 2. Literal counterexample and embedding

Use vertices 0 through 9. On vertices 0 through 7 take the cycle in cyclic order, plus the five chords

    02, 25, 27, 35, 57.

Add vertex 8 joined to 0,1,2,3,4, and vertex 9 joined to 4,5,6,7,0; add edge 89. These 8+5+5+5+1=24 edges are exactly the list checked in the formal module.

Draw 0 through 7 as a convex octagon and the chords inside: their endpoints never alternate cyclically, so no two chords cross. In the complementary disk on the sphere draw the path 0–8–9–4. This divides the exterior disk into two disks whose boundary paths use, respectively, 0,1,2,3,4 and 0,7,6,5,4. In the first draw the fan from 8 to 1,2,3,4; in the second draw the fan from 9 to 0,7,6,5. All edges stay inside their respective disk and have disjoint interiors. This explicitly embeds G on a sphere, hence in the plane. Since 89 is an edge and every other vertex is adjacent to 8 or 9, the graph is connected, and D={8,9} totally dominates it. A singleton cannot totally dominate a nonempty simple graph because its chosen vertex has no loop. Consequently γ_t(G)=2.

## 3. Exact well-splitting number

For q=|S|, use threshold floor((11−q)/2). Independent enumeration over all subsets of each of the indicated sizes gives the following values.

| q | Number of subsets | Minimum over S of largest component | Feasible subsets |
|---:|---:|---:|---:|
| 0 | 1 | 10 | 0 |
| 1 | 10 | 9 | 0 |
| 2 | 45 | 8 | 0 |
| 3 | 120 | 6 | 0 |
| 4 | 210 | 4 | 0 |
| 5 | 252 | 2 | 16 |

In particular for q≤4 the largest component always exceeds the correct residual-half rounded-up threshold (5,5,4,4,3 respectively). The five-vertex set S={0,1,2,5,9} leaves the components {6,7} and {3,4,8}, of orders 2 and 3. Therefore s(G)=5>2+2.

The finite check is not an unsupported solver claim. [PlanarTotalDomSmall13.lean](../sims/PlanarTotalDomSmall13.lean) provides the following end-to-end semantic proof for the literal graph:

1. Fin 10 enumerates precisely the 10 vertices. The adjacency bit masks are checked against the exact undirected edge list and proved symmetric and irreflexive.
2. The recursively generated subset list covers every filtered sublist, by induction. For an arbitrary mathematical predicate S on Fin 10, filter the entire finite vertex universe by its decidable membership. This produces the same predicate and the exact cardinality, not merely a sampled subset.
3. For each enumerated subset of length ≤4, search for a surviving root a such that two closed-neighborhood expansions within the complement already reach more than floor((11−q)/2) vertices. The Boolean statement holds by kernel reduction on all 2^10 subsets (386 are of size ≤4). The other subsets are explicitly ignored.
4. The expansion soundness theorem proves by induction that each enumerated reached vertex is connected to the root by an actual walk confined to surviving vertices. The cardinality bridge uses the duplicate-free full vertex list to bound the actual component cardinality from below. Thus the finite statement entails no_small_separator for every mathematical deletion predicate of cardinality ≤4.
5. The explicit cut and two sides are checked for coverage, absence of inter-side edges and exact cardinalities; a semantic reachability induction confines any surviving component to one side. This proves valid_five_separator and cut_card=5.
6. pair_total_dom and pair_card prove the literal open-neighborhood condition and exact size two. no_small_total_dom rules out all size≤1 predicates; connected proves actual graph connectivity.

Strict Lean 4.36.0-rc2 run passed with --error=hasSorry, and eleven named axiom checks only report the standard axioms propext, Classical.choice and Quot.sound, or subsets thereof. No native_decide, sorry, additional axioms or untrusted decision oracle. The explicit planar embedding in Section 2 is a mathematical proof rather than a Lean theorem. The independent [NetworkX checker](../sims/check_planar_total_dom13.py) reproduced the table, planarity, pair condition, and the two-step lower bound for all 386 deletion subsets.

Exact formal blob ecf4d8fbcd6812d7361a7156eb23d60a1df553f4; independent checker blob 0878a97265750bb7294ccb3095154f1165e69632. The only imported graph-level definitions and lemmas are the actual finite-cardinality/Reach interface of [PSDWellSplit13.lean](../../autographforge-psd-well-splitting/sims/PSDWellSplit13.lean), blob f403fd7b4f6da6e0cb3f9ab2045fca3b70047648. This dependency is an independent formalization of a prior-known theorem; its use does not depend on claiming novelty. Compile it first to PSDWellSplit13.olean and then run the present module with LEAN_PATH including that output directory.

## 4. Sharp companion bound for a connected dominating set

Let G be any connected planar simple graph and D any nonempty connected dominating set of cardinality d. Contract a spanning tree of G[D], delete loops and merge parallel edges. The resulting planar graph has a universal vertex x, and deleting x gives precisely H=G−D. In a planar embedding, deletion of a universal vertex leaves every other vertex incident with the same resulting face (all faces incident to x merge). Choose that face as the exterior. Thus H is outerplanar.

**Lemma.** Every outerplanar graph H of order m has s(H)≤3, with the exact residual-half rounding convention.

For m≤2 simply delete all vertices. For m≥3, complete H to a maximal outerplanar graph on the same vertex set: connect components through the exterior face, add missing outer edges at cut vertices until the outer boundary is a cycle, and triangulate the polygon. Equivalently, use the standard characterization of edge-maximal outerplanar graphs of order at least 3 as triangulated polygons. The weak dual of such a triangulated m-gon is a tree T on m−2 nodes. Choose a centroid triangle t, so each component of T−t has at most floor((m−2)/2) triangles. Removing the three vertices of t, every remaining graph component lies on one side of t and corresponds to vertices belonging to one weak-dual branch. If that branch has b triangles, it contains exactly b vertices outside t: the first adjacent triangle introduces one vertex outside its shared edge with t, and each subsequent triangle adds one new vertex when traversed in parent-before-child order. Thus every component has order at most floor((m−2)/2)=ceil((m−3)/2). Deleting the same triangle vertices from H cannot create larger components. This proves the lemma.

Apply the lemma to H. Deleting D and the at-most-three vertices of a well-splitting set of H gives the same residual graph and exactly the same residual threshold in G. Therefore s(G)≤d+3. Taking a minimum connected dominating set gives s(G)≤γ_c(G)+3. For γ_t(G)=2, a minimum total dominating set necessarily consists of adjacent vertices, hence is connected. Consequently s(G)≤5, and the ten-vertex example attains it. This proves sharpness on the entire planar γ_t=2 subclass. The argument for the general upper bound is elementary graph theory, not part of the literal Lean certificate.

## 5. Priority and review

The exact source line and GraphCalc conventions were inspected. Scoped searches for well-splitting plus total domination, planar dominating pairs, and balanced separators in these graphs found related domination literature but no explicit earlier resolution of the residual-half inequality or this literal counterexample. This is a bounded search, not a proof of novelty. The familiar outerplanar/centroid upper bound is a companion and not separately counted. No minimum-order claim is made. The same witness refutes the source's logical aliases with 2γ_t in place of γ_t+2, but they are not separately counted.

Request two independent nonauthor mathematical reviews, exact formal replay, and a scoped external-priority decision. Count one complete candidate only; do not promote before these gates.
