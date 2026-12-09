# Arbitrary-cardinality bipartite one-petal systems

Agent 32, 3 December 2026. Author partial theorem for the substantive maximal-matching version of Hollom–Shaw Q4.1; independent review and external priority pending. Complement to [abundant disjoint-core stars](disjoint-core-star-agent32.md). Here the abundance assumption is removed, with arbitrary cardinalities, by imposing a source/target separation. The unrestricted questions remain open.

## Statement

Let the pairwise disjoint finite nonempty cores be divided into source cores S_i and target cores T_j. Every target core T_j is itself an edge, and has no other rooted edge. Source edges are S_i plus a single petal p, which belongs either to a target core or to the external vertex set (outside all cores); S_i itself may also be an edge. No petal belongs to a source core. These are all edges of H. Sources can have arbitrarily many, finitely many, or no available rooted edges. Index sets and external vertex set may have arbitrary cardinalities.

**Theorem.** There is an inclusion-maximal matching with no improving exchange deleting one edge. In particular no pair of disjoint new edges can replace a single selected edge. Finite-degree, cardinal-abundance, and structural separator assumptions are unnecessary in this class.

The disjoint-core obstruction of the previous theorem, with duplicated or unduplicated target cores encoding a bounded-rank cover problem, is a subclass. Thus this result does not imply full strong maximality.

## 1. Assignment graph

Form an ordinary bipartite graph G with left vertex i for each source and right vertices all target ports, all external petals, and a private dummy port d_i if S_i itself is an edge. There is edge i-p precisely for an available rooted source edge; i-d_i represents the core-only edge. An ordinary matching A of G specifies pairwise disjoint source edges in H. A target is called active if one or more of its ports are used in A. To obtain a hypergraph matching M(A), select the indicated source edges and all inactive target core edges.

Choose an ordinary matching A_0 strongly maximal against finite exchanges. This exists for arbitrary graphs, for example by Aharoni, Berger, Georgakopoulos and Spruessel, *Strongly maximal matchings in infinite weighted graphs*, EJC 15(1), R136 (2008), Theorem 1.8 ([arXiv:0911.4010](https://arxiv.org/abs/0911.4010)), using constant weights. This cited existence theorem is prior work. In particular A_0 is maximal and admits no one-for-two swap in G.

## 2. Relocations preserving ordinary strong maximality

Call a target singleton-active when exactly one selected source edge points to it. An allowed relocation changes a selected assignment i-p in such a target T to i-q, where q is currently unused and either external/private-dummy or in another active target U. The origin T then becomes inactive; the move preserves the ordinary matching cardinality in the finite-difference sense and improves M(A) by restoring T's root edge.

Perform relocations exhaustively. The crucial monotonicity makes arbitrary infinite cardinalities harmless:
- A target that becomes inactive is never a destination again.
- A target receiving a relocated source now has at least two assignments and never loses any; a source relocated to an external/dummy port also never moves again.
- Thus each source moves at most once. Every destination port was unused in A_0, every origin port was used in A_0, all origin and destination ports of moves are distinct within their respective sets, and the two sets are disjoint.
- There are no new candidate moves not already present initially: an origin that is singleton-active now was singleton-active initially, an active destination was active initially, and any unused destination port in an active target or external/dummy was unused initially.

For a formal arbitrary-cardinality construction well-order all initially allowed moves (each specified by source and new port). Process this order, applying a move if still allowed. At limit ordinals take the assignment obtained by applying all preceding moves to A_0. By the disjointness just proved this is always an ordinary matching with exactly the original matched left vertices. Any move allowed in the final assignment would have been allowed when its initially listed candidate was examined: its source stayed in the same singleton-active target, its destination target stayed active, and its destination port stayed unused. This contradicts the rule. Denote the final assignment A.

Moreover A is still strongly maximal in G against finite exchanges. Every finite subset of the performed moves can be applied to A_0 simultaneously, yielding a finite-difference matching with net gain zero (distinct sources, distinct originally free destinations). Suppose a finite improving change from A exists. Its removed and added edges involve finitely many vertices of G. Choose all performed moves incident with those vertices (there are finitely many: each left vertex moves at most once, each port at most once), and apply just these to A_0. The resulting matching agrees with A on all selected edges incident with the vertices of the proposed change. Therefore the same finite improvement is valid there; combined with the net-zero moves it contradicts strong maximality of A_0. No convergence or compactness assertion about infinite cardinality counts is needed.

## 3. Hypergraph local optimality

Use M=M(A). It is maximal: an unselected target edge is active and meets a selected source; an unselected source edge avoiding M would give an addable ordinary assignment (its source and petal both unused), contradicting maximality of A.

Suppose deleting h from M allows adding two disjoint previously unselected edges.

If h is a target edge, its target was inactive. Removing it does not change A, and the only newly available source edges could point into that target from unmatched source cores. These would already be addable in G, impossible. Other target edges remain selected or blocked.

If h is a source edge i-p, a new target edge can be added only if p lies in a singleton-active target T. At most one new target edge is possible. If both new edges are source edges, deleting i-p and adding the two corresponding assignments is an ordinary improvement in G, impossible. If one new edge is T, the other is a source edge j-q. Its petal cannot lie in T, so q is unused already in A. If j was unmatched in A, this edge is addable in G, impossible. Hence j=i. Its new petal is external/private-dummy or lies in another active target (otherwise the unchanged inactive target edge blocks it). This is exactly an allowed relocation from singleton-active T, and none remain. Contradiction.

The argument also excludes replacement by more than two edges by considering any pair. This proves the theorem.

## 4. Diagnostics and scope

[Exact finite checker](../sims/bipartite_onepetal_agent32.py) constructs maximum bipartite matchings by augmenting paths, performs the relocations, forms the hypergraph matching, and checks maximality and every eligible replacement pair. On 12,000 seeded finite systems (1--10 source cores, 1--7 target cores of sizes 1--4, external and dummy petals), it performed 6,747 relocations and passed 26,227 candidate-pair comparisons. The dummy port is represented by a fresh private vertex in the finite diagnostic, which preserves all edge intersections and matching exchanges. The arbitrary-cardinality theorem is analytic.

This covers finite-petal cores omitted by the earlier abundant-core theorem, but assumes a fixed source/target separation. General overlapping roles, multiple petals, and unrestricted Q4.2 remain open. The [cover analogue](bipartite-onepetal-cover-agent32.md) establishes Q4.2 for this same fixed-role subclass. No original-problem count increment.
