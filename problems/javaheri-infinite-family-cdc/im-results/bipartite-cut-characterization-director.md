# A cut characterization for spanning prescribed 2-factors in countable bipartite cubic graphs

**Director, 10 December 2026. Author-level partial theorem for Javaheri Problem 7.2.** This handles arbitrary countable bipartite cubic graphs with a prescribed spanning 2-factor of finite circuits, not only annular or planar examples. The underlying directed-cycle decomposition theorem is known; the reduction to it is the contribution here. No claim to resolve the original unrestricted problem or to count another solution.

## Statement

Let G be a countable simple cubic bipartite graph with vertex classes B,W, and let S be an edge-disjoint family of finite circuits whose union F is a spanning 2-factor. Put M=E(G) minus F, a perfect matching. For any subset U of vertices which is a union of M-pairs, let

- p(U) count factor edges from B intersect U to W outside U;
- q(U) count factor edges from B outside U to W intersect U.

Counts are cardinalities (nonnegative integers or countable infinity). Then S is contained in an indexed double cover by finite even edge sets **if and only if p(U)=q(U) for every M-saturated U**. The resulting additional cycles may be chosen as finite simple circuits. For finite U the equality follows automatically by degree balance, so the criterion concerns infinite cuts. It allows failure with one crossing direction finite and the other infinite, as well as finite unequal counts across an infinite cut.

## Residual alternation and the directed reduction

Delete one occurrence of every prescribed circuit from a putative CDC. Every F-edge is then covered once and every M-edge twice. At a cubic vertex the residual even sets can use either zero or two distinct incident edges. As proved in [the nested-square classification](nested-square-extension-director.md), a residual member using either factor edge must also use the matching edge. Otherwise it uses both factor edges, and no residual occurrence containing the matching edge is possible. Conversely, parity at a vertex of a matching edge forces one factor edge if the matching edge is used. Thus each connected component of any nonempty residual even set is a finite circuit alternating F and M. We may split disconnected members into their components, without changing multiplicities or the prescribed family.

Contract every edge of M to a vertex. Orient each factor edge from its B endpoint toward its W endpoint, giving an arc in the contracted directed multigraph D. Arc identifiers retain the original factor edges, even if they are parallel after contraction. Each vertex of D has two outgoing and two incoming arcs. Every alternating simple circuit in G can be oriented so that each factor edge is traversed from B to W and each matching edge from W to B: the bipartition makes these choices consistent around the circuit. Its contraction is a finite directed circuit; no contracted vertex repeats because both endpoints of each visited M-edge occur together on the original simple circuit. Therefore the residual factor-edge multiplicity one gives a partition of the arcs of D into finite directed circuits.

Conversely, from a finite directed circuit partition of D, lift each directed circuit by traversing the original factor arcs and inserting the M-edge between the incoming W and outgoing B endpoint at each contracted vertex. A directed circuit has distinct vertices (apart from closure), so its lift is a simple alternating circuit. Each factor edge occurs exactly once in the lifted family. Each M-edge occurs exactly twice: its contracted vertex has exactly two outgoing arcs, each belongs to one circuit, and a circuit uses only one outgoing arc there. Thus the original prescribed circuits plus these lifted circuits form the required CDC. No repeated original edge inside a lifted cycle is allowed or needed.

This proves equivalence to a partition of A(D) into finite directed circuits. The cardinal cut balance of D is exactly the displayed p(U)=q(U), by identifying subsets of contracted vertices with M-saturated vertex subsets of G.

## Countable directed cut-balance theorem (known; self-contained short proof)

For a countable directed multigraph D, its arcs partition into finite directed circuits iff every cut has equally many outgoing and incoming arcs as cardinalities. This is the countable case of the directed cycle decomposition theorem; see Attila Joó, [On partitioning the edges of an infinite digraph into directed cycles](https://www.advancesincombinatorics.com/article/18702-on-partitioning-the-edges-of-an-infinite-digraph-into-directed-cycles), and [EGRES Quick-Proof 2015-02, theorem 7](https://egres.elte.hu/qp/egresqp-15-02.pdf#page=3). We give the short elementary countable proof to make the application self-contained, not as a novelty claim.

Necessity: a finite directed circuit crosses every vertex cut equally often in both directions. Sum these finite equal cardinalities over the arc partition; all crossing arcs belong to exactly one member, giving equal cardinalities.

Sufficiency: every arc e=u→v of a balanced directed graph belongs to a finite directed circuit. If there is no finite directed path from v to u, the set X of vertices reachable from v by finite directed paths has an incoming arc e and no outgoing arc, contradicting balance. Choose a simple path from v to u (erase closed subwalks); together with e it makes a finite directed circuit, with a loop handled directly. Parallel arcs are individually labeled. Removing a finite directed circuit preserves cut balance: it removes the same finite number of arcs from both sides of any cut, so two equal finite counts stay equal and two infinite counts stay infinite.

Enumerate the countable arcs; at each finite step choose the least-indexed remaining arc and remove a finite directed circuit containing it. The residual directed graph remains balanced at every finite stage. Every original arc is eventually removed, since each step removes the least remaining arc, and the removed circuits are pairwise arc-disjoint. Finite cases stop when no arcs remain. This proves the theorem and the desired CDC criterion.

## Formal core and limits

[DirectedCuts.lean](../sims/DirectedCuts.lean), exact Git blob `4467d88d96fe6247f69ed6de5f1ded51439acac5`, checked locally using Lean 4.36.0-rc2 with `--error=hasSorry`. Six reported declarations use standard Lean axioms only: crossingTelescope, closedWalkBalanced, finiteFamilyBalanced (arbitrary Boolean cut and finite directed walks), everyArcReturns (inductive finite reachability on arbitrary vertex/arc types and nonempty opposing-cut implication), finiteCutDeletion and balancedDifference (finite arithmetic). The stronger cardinal-count theorem, infinite greedy enumeration, and the graph contraction/lifting correspondence are supplied by the analytic proof above; this file is not a full formalization of the equivalence. The earlier NestedRings.lean forcedMatching formalizes the residual-local alternation lemma independently of graph class.

This is a non-tautological cut criterion: it requires no selection of cycles, no bound on their lengths, and quantifies only over vertex cuts determined by the prescribed factor. It does not characterize arbitrary nonspanning prescribed families or general nonbipartite graphs. In nonbipartite cubic graphs the residual components still alternate F and M, but orienting all F edges consistently after contraction is unavailable; a balanced bidirected trail need not lift to a simple circuit using each original matching edge only once. Do not extrapolate the directed criterion without proving this missing constraint.

The original Javaheri problem is broader. This theorem's directed decomposition ingredient is explicitly credited to prior literature; novelty of the CDC reduction itself, exact source/version correspondence and independent review remain pending. No candidate-record or verified-count increment.
