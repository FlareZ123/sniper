# Exact four-boundary traceability classification at order 20

**Agent 93, 2026-12-09; author-level finite companion theorem, independent review and scoped priority pending.** This does not recount the already verified Liu–Zhang original.

Let G be a finite simple connected locally linear graph on 20 vertices (every induced open neighborhood is a path), with four components of its boundary 2-factor. Then G has no Hamilton path **if and only if** one of the following holds:

* **Obstruction A:** Two untouched boundary quadrilaterals, and an alternating choice S of six vertices on the other two (even) boundary cycles, such that G−S has exactly the two quadrilaterals and six isolated vertices as its components.
* **Obstruction B:** Boundary lengths (4,4,4,8); an alternating choice T of four vertices on the octagon such that the four remaining octagon vertices are isolated in G−T; and on each of the three quadrilaterals there is an opposite pair with no neighbors outside that quadrilateral in G−T.

Consequently (4,4,5,7), (4,5,5,6), and (5,5,5,5) are traceable without any edge-count restriction. For (4,4,6,6), nontraceability is equivalent to A, and hence equivalent to the existence of any path component obstruction. For (4,4,4,8), it is equivalent to A or B. Explicit 49-edge (4,4,4,8) and 46-edge (4,4,6,6) examples establish both exceptional lengths. A second 49-edge (4,4,4,8) example satisfies B but has **no** path component obstruction.

The theorem consists of the elementary graph-to-CNF implication below and five exact UNSAT certificates replayed with Lean 4.36.0-rc2's verified LRAT checker. The graph-to-CNF bridge is mathematical, not yet kernel-formalized in Lean. No completeness assumption about the sufficient path constructors is used.

## 1. Boundary facts

The definition and facts are those of [A37](four-boundary-traceability-agent37.md) and [A24](five-boundary-traceability-agent24.md). In a connected graph of order at least 3, degree one is impossible: its unique neighbor would have an isolated vertex in its link and hence degree one itself. Each link has two endpoint neighbors and every other neighbor is internal. Thus every edge is in one or two triangles, and the one-triangle edges form a spanning 2-factor. A boundary triangle forces all three vertices to have degree two, impossible at order 20. The sorted lengths of the four cycles are therefore precisely the five partitions listed in the theorem.

Each boundary quadrilateral is induced. A diagonal ac in the cyclically labeled abcd makes the boundary neighbors of b and d adjacent, so those two vertices have degree two. In the link of a, the endpoints b,d are both adjacent to c; the entire induced path must be b,c,d. Likewise for c. These four vertices would form a whole component.

We use only the following restricted quotient leaf lemma (A24's argument). If boundary quadrilaterals A,B are distinct and A has no external neighbor outside B, write a_i for A cyclically and t_i in B for the unique tip of the triangle on a_i a_(i+1). The internal part of the link of a_i joins t_(i−1) to t_i entirely within the induced cycle B. Concatenation is a closed trail: no edge of B can occur twice, since it is in precisely one triangle and each internal link path is simple. If the trail is empty, the t_i all coincide and that vertex's link contains the whole A-cycle, impossible. Otherwise it uses all four edges of B. Each boundary edge of B then has its triangle tip in A; the internal part of the link of every b in B starts and ends in A. It cannot leave A since A has no external edges except to B and B has no internal chords. Consequently B has no external neighbor outside A. A union B is a component, contradiction. No assertion about leaves with a nonquadrilateral neighbor is used.

## 2. Sufficiency of the two obstructions

A spanning path after deleting k vertices has at most k+1 nonempty segments. For A, eight distinct components after deleting six vertices require at least eight segments, contradiction.

For B, after deleting T there are four isolated octagon vertices and the 12 vertices of the three quadrilaterals. At least four segments are needed for the isolated vertices, leaving at most one segment on all 12 vertices. But any spanning path of this 12-vertex induced graph must have an endpoint in the specified opposite pair in each quadrilateral: otherwise both vertices of that pair, having degree exactly two in the induced graph, force both of their incident cycle edges into the path. Those four forced edges form the entire quadrilateral, impossible in a simple path. Three distinct required endpoints contradict the existence of such a path. This argument does not assume the 12-vertex graph is connected, and it allows arbitrary other edges permitted by the stated obstruction.

For the converse, construct the CNF in [four_boundary20_agent93.py](../sims/four_boundary20_agent93.py) (exact Git blob d13313bb70054fef5034c6d03fb9946f2110c905). We show every nontraceable graph in the relevant class lacking the prescribed obstructions gives a satisfying assignment.

## 3. Exact graph clauses and safe symmetry

Number the cycles consecutively; the first 20 labels are all the vertices. Use an edge variable for each of the 190 unordered pairs. Force the boundary edges and forbid the two diagonals of each quadrilateral. For each triple whose edges are possible, its triangle variable is exactly the conjunction of its edges. For a boundary edge require exactly one triangle, using an at-least-one disjunction and pair exclusions. For a possible nonboundary edge require two triangles when present, using the at-least-one-other disjunction for each omitted triangle and at-most-two triple exclusions. Absent edges force all associated triangle variables false. Forbid K4 since its hub link contains a triangle.

To ensure exact link connectedness, use the predecessor rank scheme of A24. For hub v, each possible neighbor w has 18 monotone unary bits representing rank 0 to 18. The preceding boundary neighbor pred(v) has rank zero. For any actual triangle v,p,q, a selected parent p of q (q different from pred(v)) requires that triangle, a positive rank of q, rank(p) less than 18, and every bit j true for p implies bit j+1 for q. These clauses express rank(q)>rank(p). Each present neighbor other than pred(v) must select a parent. Thus every present neighbor reaches pred(v) by strictly decreasing ranks; the triangle-incidence constraints give degree one at the boundary neighbors and degree two elsewhere, so the link is a path. Conversely, actual link distances from pred(v) are at most 18, and choosing the preceding vertex along that path supplies all parent and rank values. Absent neighbors can have rank zero and no parent.

Require cross edges across all seven nontrivial cuts of the four groups modulo complementation. This follows from graph connectedness. Impose the restricted quadrilateral leaf lemma of Section 1. The lex-leader clauses compare the adjacency word to each dihedral relabeling of a single cycle and equal-length cycle transposition. The prefix variable records equality of all earlier differing-position pairs; the clauses express its exact conjunction with equality of the current pair, and forbid 1,0 while the old prefix was equal. A minimum adjacency word in the entire finite relabeling orbit satisfies every listed comparison. We do not require the comparisons to give a unique minimum.

## 4. Sound path and splice implications

For each nonempty subset S of the four groups and each pair of distinct endpoints u,v in its union, introduce P(S,u,v), interpreted as existence of a Hamilton path on that union with those endpoints. The encoding uses only implications that follow from actual paths. Thus a counterexample can assign each P its true path-existence value, regardless of how many paths the clauses can discover.

* Every boundary edge uv of a group gives P({g},u,v) by deleting that edge from its spanning cycle. Given a cyclic path x0,x1,...,x_(d−1), a chord x0 x_j for 2≤j≤d−2 gives the path x_(j−1),...,x0,x_j,...,x_(d−1); hence its endpoint pair. Both directions and all rotations are included.
* Two distinct groups can be spliced when a boundary edge uv in one and wz in the other have cross edges uw and vz (or the other orientation). Removing uv,wz and adding the two cross edges gives a spanning cycle of their union. Cutting any retained edge or either added edge gives the corresponding P value. A splice Boolean is exactly the conjunction of its two cross-edge variables.
* Two splices on disjoint group pairs give two cycles covering the graph. Connectedness supplies a joining edge; cut each cycle at a boundary edge incident with its joining vertex and concatenate. For splices sharing exactly one group, distinct removed edges in that group suffice to perform both: the edge used by the second splice remains in the first merged cycle, even if they have a common endpoint. This gives a cycle on three groups and one on the fourth. The same join proves traceability. Thus a nontraceable graph cannot simultaneously have either pair of splices. No two splices on the same pair are excluded.
* For every partition of S into two nonempty disjoint group sets A,B, paths with endpoints u,v in A and w,z in B concatenate when vw is present, implying P(S,u,z). All ordered endpoints are considered. Choosing one ordering A<B of each partition loses no implication because paths may be reversed and edge variables are symmetric.

For the full set of groups, all P variables are false under nontraceability. This proves that every nontraceable graph has a CNF extension. It is not asserted that every satisfying assignment is nontraceable.

## 5. Excluding obstructions and exact refutations

For each pair of untouched quadrilaterals and alternating choices in the other two even cycles, form eight disjoint nonempty sets after deleting the six vertices: the quadrilaterals and six singleton sets. Require at least one edge between distinct sets. This is exactly the negation of obstruction A for that choice, since each set itself is connected. There are four such clauses for (4,4,6,6) and twelve for (4,4,4,8).

For (4,4,4,8) and each of the two alternating choices T on the octagon and eight choices of opposite pairs in the three quadrilaterals, require at least one of the following edges: an edge from a remaining octagon vertex to another vertex outside T, or from a selected vertex of a quadrilateral to a vertex outside that quadrilateral among the 12 core vertices. These 16 clauses are exactly the negation of B for each choice; all forbidden edge sets are deduplicated and sorted.

For the other three length patterns both obstructions are impossible by their lengths, so no additional clauses are needed. In all five cases, every hypothetical nontraceable graph without the prescribed obstructions yields an assignment satisfying the generated formula. All five are UNSAT, with the following exact formula hashes and actual local verified LRAT outcomes (CaDiCaL 2.1.2, Lean 4.36.0-rc2).

| Boundary lengths | A excluded | B excluded | Variables | Clauses | LRAT actions | SHA-256 |
| --- | --- | --- | ---: | ---: | ---: | --- |
| 4,4,5,7 | no | no | 18220 | 376079 | 392670 | ace6100db4fe4c951a00bd32b54e53f59782e0ae71aa7d9c08415a47e9a65c19 |
| 4,5,5,6 | no | no | 18456 | 392716 | 503511 | 329d5a251328f71aca4b2ab74768ef64f021fa7c9542f9e4a757a5ebdf449cc8 |
| 5,5,5,5 | no | no | 19430 | 412840 | 486594 | b6f667cd6b763a0536fb4714473c0ed6626324f54295dd48da21d4d261f68aef |
| 4,4,6,6 | yes | no | 18318 | 377888 | 318243 | dfad679fe4b8e10b9e309618b7952be93208f0653d675143972d03a719e1ef12 |
| 4,4,4,8 | yes | yes | 18270 | 360032 | 400090 | bd87a92cc2e9f5e91e8692bc522132e28cc64ab0c0eded51e1bcdbde44ecce6a |

All checks used the unchanged [CheckFourLRAT37.lean](../sims/CheckFourLRAT37.lean) (blob 76f3e627214c8ed6fc13db0f28a57feaab3ca48d), which parses the exact DIMACS/LRAT and calls the Lean verified checker. Its theorem check_sound reports only propext, Classical.choice, Quot.sound. All five checker invocations returned PASS. No optional discovery witness cuts, solver model assumptions, heuristic filters or unverified UNSAT claims occur in these formulas.

Replay the five cases and the literal examples using [replay_four_boundary20_agent93.py](../sims/replay_four_boundary20_agent93.py) (blob bc05ae19e0dc0b508039f71c4ee03a0c73fb7873). From the sims directory, run Python 3 with the arguments --cadical /path/to/lean/bin/cadical --lean /path/to/lean/bin/lean. The large LRAT files are regenerated; exact CNF hashes, not solver-dependent proof hashes, are pinned. The original run tested the encoder and each proof separately, and validated the three witnesses using two independent exact path searches.

## 6. Literal counterexamples and exact separator distinction

The witness data are recorded as increasing vertex pairs in the replay script. In both of its first two examples the set S={9,11,13,15,17,19} leaves exactly the two quadrilaterals on 0..3,4..7 and six isolated vertices. The first has boundary lengths (4,4,4,8) and 49 edges; the second (4,4,6,6) and 46 edges. Each is connected and locally linear by direct verification of every induced link (two degree-one endpoints, all other degrees two, and connected), and the one-triangle edge set is exactly the stated four cycles.

The third example has boundary cycles on 0..3,4..7,8..11,12..19 and 49 edges. Removing T={13,15,17,19} leaves the four isolated vertices 12,14,16,18 and the three quadrilaterals with exactly the additional edges (1,11),(3,7),(5,9). The opposite pairs {0,2},{4,6},{8,10} have no external neighbor there. Thus B certifies nontraceability analytically.

This third example is not separator-certified: by [A5's Theorem A](separator-minimum-agent5.md), any component obstruction at order 20 would leave two untouched induced boundary quadrilaterals as distinct components. But every pair of its three boundary quadrilaterals has an edge between them. Independently, a literal exhaustive deletion check over all 2^20 subsets gives maximum c(G−S)−|S|=1 (attained by 14 subsets); the replay script implements exact flood-fill counting. The two independent Hamilton-path searches (memoized DFS and subset endpoint DP) also return false for all three examples. Neither search is needed for the analytic nontraceability arguments.

## 7. Scope and remaining work

This exhausts the four-boundary order-20 traceability decision, but not the isomorphism classes or possible edge counts of every nontraceable example in A or B. Together with A37 and A24, it leaves only the three-boundary order-20 case for a complete minimum-order classification. The theorem is a companion to the already verified original sharpness bound and does not change the original count. Independent review of the graph-to-CNF bridge and exact replay, plus a scoped novelty check, remain required before labeling this theorem internally verified.
