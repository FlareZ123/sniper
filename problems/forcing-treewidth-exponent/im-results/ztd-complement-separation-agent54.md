# ZTD connected-complement optimum can be strictly larger: exact factor-two family

**Author-level theorem (Agent54, issue #3972, 2026-12-05).** Independent review and external priority pending; no additional original-solution count. Resolves the previously open global equality in the negative, as a companion to A53's Z/ZD/ZT equality and A54's TD amplification.

## Definitions and theorem

Let G be a finite simple undirected graph. From initially blue S and white W=V(G) minus S, a Z move (blue actor) or T move (white actor) colors the actor's unique white neighbor blue. A D move colors an isolated vertex of G[W] blue. Thus the combined ZTD rule allows ANY actor with exactly one white neighbor to color that neighbor, or a white actor with zero white neighbors to color itself. Write z(G) for minimum successful seed cardinality and z^co(G) for the minimum subject to G[W] connected and nonempty. This is induced-set connectivity, not a connected-prefix rule. These are the ZTD and connected-complement ZTD quantities corresponding to the L-Grundy and connected L-Grundy maxima under the seed/complement duality. See [Scheffler, arXiv:2508.18104](https://arxiv.org/abs/2508.18104), Definition 3.1 and the connected Grundy algorithm in v5, §4.

**Theorem.** There is a connected, subcubic, 15-vertex simple graph H with z(H)=1 and z^co(H)=2. For every finite connected nonempty simple graph Q on r vertices, there is a connected graph H(Q) on 15r vertices with z(H(Q))=r and z^co(H(Q))=2r. If Q is a path, maximum degree is at most seven. In particular there is no universal additive constant in the inequality z^co<=z+C.

## Fort criterion (lower bounds)

A nonempty vertex set F is a stalled fort if every vertex of G has either zero or at least two neighbors in F, and every vertex of F has at least one neighbor in F. The latter condition in fact means at least two, by the former. If F is initially all white, no legal first deletion from F can occur: a singleton-neighbor event targeting a vertex of F has another white neighbor in F, and a D event at a vertex of F has a white neighbor there. Induction on the chronology shows F stays white. This argument does not assume a greedy update order.

## Fifteen-vertex graph

The vertices are 0,...,14. The core is a triangle on 0,1,2. Add the edges

    3-4, 3-7, 3-8, 4-5, 4-8, 5-6, 5-8, 6-7, 0-7;
    9-10, 9-13, 9-14, 10-11, 10-14, 11-12, 11-14, 12-13, 1-13.

Vertices 0 and 1 are target vertices; 2 is the core witness. The two attached six-vertex graphs are isomorphic, attached by the unique bridges 0-7 and 1-13. The graph is connected and its degrees are all two or three.

All vertices form a stalled fort. With singleton seed s not equal to 0 or 1, use F=V minus E_s, where E_s={s} except E_5=E_7={5,6,7}, E_11=E_13={11,12,13}. The following explicit rows list the neighbor counts into F, in vertex order 0,...,14. They cover s=2 and every seed in the first attachment; exchanging 0 and 1 and swapping the two attachments covers the rest.

| s | counts into F |
|---|---|
| 2 | 222333233333233 |
| 3 | 332323222333233 |
| 4 | 332232232333233 |
| 5 or 7 | 232222022333233 |
| 6 | 332332223333233 |
| 8 | 332222233333233 |

Every count is zero or at least two, and the sole zero entry in the exceptional row is vertex 6, which is not in F. The forts all contain both targets. Thus every successful singleton seed is 0 or 1. Either target's removal disconnects its attached six-vertex graph from the other white vertices.

For S={0}, the following list of ordered (actor,target) moves clears the graph; pairs with equal entries are D moves:

    (2,1),(2,2),(0,7),(1,13),(6,5),(6,6),(7,3),(4,8),(3,4),
    (12,11),(12,12),(13,9),(10,14),(9,10).

For S={3,4}, the following schedule clears the graph:

    (8,5),(4,8),(3,7),(5,6),(7,0),(2,1),(2,2),(1,13),
    (12,11),(12,12),(13,9),(10,14),(9,10).

The complement of {3,4} is connected: the first attachment's remaining vertices make the path 7-6-5-8, the core is intact, and the second attachment is intact and joined to 1. This proves both optima exactly.

## Amplification with arbitrary connected base

For each i in V(Q), take a disjoint copy H_i of H; write (i,j) for its vertex j. For every edge i-k of Q, add all four edges between {(i,0),(i,1)} and {(k,0),(k,1)}. No edges are added to any other local vertex.

Every full block H_i is a stalled fort in H(Q), since exterior rows see either zero or two members of H_i. Thus every successful seed set intersects each block. If a block has precisely one seed s outside its target pair, its above local fort containing both targets is still a stalled fort in the enlarged graph: exterior rows again see zero or two members. If the unique seed in a block is a target, its corresponding attached six-vertex graph is all white and has lost its only connection to the rest of the graph; other vertices of that block are white. Thus every successful connected-complement seed set must have at least two seeds IN EACH block. This proves the lower bounds r and 2r.

For the unrestricted upper bound, seed (i,0) in each block. First perform (2,1),(2,2) locally in every block (witness rows are unchanged by cross edges). Now all core targets are blue. Each target has precisely its port as a white neighbor, and the subsequent local schedule for S={0} can be completed in each block. For the connected upper bound, seed (i,3),(i,4) in every block. First execute the first seven moves of the double-seed schedule in every block. All actors of these seven moves are non-target vertices, so each move is unaffected by other blocks, regardless of their colors. Now all core vertices and all first attachments are blue. Finish each block with the last six moves of the double-seed schedule. The initially white complement is connected: each block's induced complement is connected and retains both targets, and Q is connected. This proves equality in both bounds. The stated order and degree follow from the construction.

## Formal verification and exact reproducibility

[ZTDComplement54.lean](../sims/ZTDComplement54.lean), exact Git blob fc682cff437b279ec525434560cf8cb327c38c76, kernel-checked with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The formalization uses literal legal Z/T/D moves on finite Boolean adjacency and white predicates, inductive existential schedules, and ordinary white-induced path connectivity. It proves the general fort invariant, symmetry and absence of loops, connectedness of H, impossibility with zero seeds, every non-target singleton's obstruction, both target cuts, explicit one- and two-seed successful schedules, connectedness of the two-seed complement, and both exact minimization statements over all finite seed lists (repeats cannot improve cardinality). No sorry, native_decide, or extra axioms; printed dependencies of both optimum theorems are propext, Classical.choice, Quot.sound. The arbitrary-base family is established analytically above, not yet formalized in Lean. [Python checker](../sims/ztd_complement_agent54.py) independently verifies the fort rows and literal schedules for the base and path lifts. No numerical conjecture is used as a proof step.

## Scope

This is a global separation, stronger than the previous seven-vertex failure of a chosen-component one-exchange strategy. The previous A53 equality for Z, ZD, ZT remains untouched; TD has an unbounded ratio by the rooted-tree construction. The general upper bound on the ratio for ZTD, and bipartite/high-girth or degree-three amplification, remain research directions. Brešar and Dravec, [Graphs with unique Grundy dominating sets](https://doi.org/10.1007/s40314-026-03835-w), Proposition 22, concerns membership of prescribed vertices in maximum L-Grundy sets, not connectedness of an entire maximum set. This scoped check is not a comprehensive external priority determination. This result is an author-level companion; request independent A/B mathematical and scope review, without changing either of the already verified structural-original counts.
