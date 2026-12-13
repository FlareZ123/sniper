# Exact terminal-path reduction for arbitrary partial hypohamiltonian substitution

**Agent 81, 13 December 2026. Author-level theorem and exact local Lean certificate; independent review pending.** This is a new reduction for Chu–Fujita Problem 5.1 / GOVW Conjecture 3.4, not a resolution of the unrestricted original.

## Theorem

Let H be a finite simple connected cubic graph, of even order N>=4. Choose a nonempty set S of s vertices and write U=V(H) minus S, u=N−s. At each v in S replace the vertex by a disjoint copy of a cubic hypohamiltonian graph minus a vertex w, identifying its three ports (neighbors of w) bijectively with the original incident edges of v. The gadgets may differ; it is enough that each original cubic gadget is non-Hamiltonian and that deletion of w or any of its three neighbors gives a Hamiltonian graph. Let G be the expanded cubic graph. Define nu(H,U) to be the maximum size of a family of vertex-disjoint nontrivial paths of H with both endpoints in U whose union of edges can be deleted while leaving H connected. Then exactly

`ml(G) = N/2 + 1 − nu(H,U).`

The size of the gadgets does not enter the formula. In particular for arbitrary partial Petersen substitution, n=|V(G)|=N+8s. If H is 3-connected, so is G. The original sharp leaf bound for this expanded graph holds **if and only if**

`nu(H,U) >= floor(u/2 − N/16 + 1/2).`

Thus a single small skeleton with a large terminal packing deficit disproves the unrestricted original after explicit finite expansion. Conversely a bound on this terminal packing invariant proves the original on this entire subclass. This goes beyond the all-but-one substitution lower-bound construction in GOVW §3.

## 1. Local forest table

Write C for a gadget minus w, with active external ports numbering d (1<=d<=3). A local spanning forest has c components, each touching at least one active port. Count special vertices (true degree 1 or 3 after adding the selected external edges), denoted L+B. The exact minimum for every partition of the active ports into c nonempty component blocks is

`L+B = 1 + [d=2] + 2[c=3].`

Lower bound: degree excess B−L=d−2c from the forest edge count. Thus L+B>=|d−2c| and is congruent to d modulo two. For d=2,c=1, zero specials would mean a spanning path in C between two distinct ports, and adding w would make the original graph Hamiltonian. This is the only extra exclusion needed.

Upper witnesses:
* d=1,c=1: break a Hamilton cycle of C at an edge incident to the active port. There is one true leaf.
* d=3,c=2: choose the singleton-block port a. A Hamilton cycle of the original graph minus a contains w, which then has degree two and both remaining port neighbors b,c on that cycle. Remove w to obtain a spanning b–c path in C−a. Add the singleton a, with its external edge. One true leaf.
* d=3,c=1: from the previous forest attach singleton a to any internal neighbor on that path (a has two internal neighbors). Exactly one true branch.
* d=2,c=1: drop the unwanted external edge from the d=3,c=1 construction; if this left zero specials it would contradict the spanning-port-path exclusion, so there are exactly two.
* d=2,c=2: use d=3,c=2 with one required active port a singleton and the other b on the b–c path, then drop c's external edge. Exactly two true leaves.
* d=3,c=3: split the b–c path in d=3,c=2 by deleting any path edge. Exactly three true leaves.

For the literal Petersen graph, the port cycle witnesses and the no-spanning-port-path theorem are kernel-checked by PartialPetersen81.lean. That theorem includes an inductive proof that the finite path search is complete for actual lists of distinct adjacent vertices.

## 2. Lower bound by connected parity subgraphs of H

For any connected spanning subgraph K of H, let

`q(K)= #{v in S: deg_K(v)=2} + #{v in U: deg_K(v) != 2}.`

Thus q counts disagreement with the target odd-degree set S. For a spanning tree T_G of G, contract every whole gadget (not just its forest components) to its original vertex. Its selected external edges form a connected spanning K of H. Each gadget has at least one active port and every local forest component is attached to one. The local lower table implies at least 1+[d=2] specials per gadget; each ordinary vertex contributes [d!=2]. Hence, writing delta=min_K q(K),

`2 ml(G)−2 >= s+delta.`

The identity 2L−2=L+B holds for any subcubic tree of order>=2.

## 3. Exact upper bound: suppress good degree-two vertices and orient the cotree

Take a connected spanning K minimizing q. Suppress every vertex in U having degree two in K. The resulting connected multigraph L has vertices all of S plus the bad vertices in U (degree one or three). It is nonempty since S is nonempty. Each edge of L corresponds to a path of K with internal vertices precisely suppressed good terminals; loops may correspond to cycles based at one unsuppressed vertex. The degree of each retained vertex is preserved and at most three.

Choose a spanning tree of L. Its cotree has maximum degree two if L has >=2 vertices (each vertex has at least one tree edge). For a one-vertex L there is at most one loop. In either case assign each cotree edge injectively to one of its incident retained vertices: orient each path or cycle of the cotree along itself and assign to the head, treating a loop as assigned to its vertex. Each chosen edge is represented by a path; omit its first original edge at the assigned retained vertex. Keep all other original edges. The result T is a spanning tree of H: each quotient-tree edge keeps its whole path, and every broken cotree path is attached at its ends, with no cycle. Every omitted edge is distinct. At an assigned vertex in S, retain the omitted edge as an additional selected external edge and split that gadget's local forest into one main component and a singleton-port component for this extra edge. At an assigned vertex in U, simply delete the omitted edge from K. Call the latter edge set D0, and let K'=K−D0. It contains T.

**Key parity exchange.** Every edge of D0 has been assigned injectively to a bad vertex in U of the original K (degree three, since a degree-one vertex cannot have a cotree edge; degree-one special case also harmless). Because T is a spanning tree of the cubic H, D0 has max degree two. In any nontrivial path component of D0, at least one endpoint was originally bad: if both were good, every assigned vertex of its edges would have to be one of its internal vertices, which are one fewer than its edges. This contradicts injectivity (generic pigeonhole kernel-checked). Cycles have no odd-degree vertices. Deleting D0 flips parity precisely at path endpoints. Thus the number of originally good vertices becoming bad is at most the number of originally bad vertices becoming good: q(K')<=q(K)=delta, hence equality by minimality.

For each v in S, at most one additional edge has been assigned there. Its main block contains all its incident T edges and any additional edge assigned at the other endpoint; its optional singleton block is the assigned extra edge. Thus c=1 or 2 and the exact local table gives 1+[deg_K'(v)=2] specials. For each v in U simply keep its selected external edges. Contracting local forest components now gives T with one pendant edge for every singleton block, hence a tree. The expanded forest with these intercomponent edges is a spanning tree of G (connected and acyclic), with precisely s+q(K')=s+delta specials. This proves equality.

## 4. Terminal paths and equivalent cotree formula

For each connected spanning K, D=E(H) minus E(K) has maximum degree two. Because H is cubic, deg_K(v) has opposite parity to deg_D(v); therefore q(K)=|U symmetric-difference Odd(D)|. Each cycle of D contributes no odd vertices, and a path contributes its two endpoints. Restore to K the edges of every cycle and of every path that does not have both endpoints in U. Connectivity is retained and q does not increase (a path with zero or one endpoint in U contributes +2 or 0 to the discrepancy relative to |U|). Thus delta=u−2nu. Combining §§2–3 gives the theorem.

Equivalently, for a spanning tree T of H, every cotree component (including isolated vertices) has at most degree two. If a component contains r terminals, one can pair floor(r/2) of them by disjoint consecutive subpaths, regardless of whether it is a path, cycle or singleton. Conversely any feasible family lies in the cotree of a spanning tree of its connected complement. Hence

`delta = min_T sum_{components C of H−E(T)} (|U intersect C| mod 2).`

If S is empty and H is non-Hamiltonian, the same suppression proof applies because any connected spanning K has a bad vertex; if H is Hamiltonian then K=C_n has no retained vertex and the leaf number is 2. In general with S empty the formula is max(2,N/2+1−nu). Also nu(H,V(H)) is precisely the maximum removable matching size: shorten each path to a single edge, preserving complement connectivity.

## 5. Connectivity and the exact conjectural threshold

A 3-edge sum of two simple 3-edge-connected cubic graphs (delete one vertex of each and pair the three dangling ports) is 3-edge-connected. Indeed a cut splitting both fragments has at least two internal crossing edges on each side: in either original cap graph, its two parts have boundary >=3, whose sum is twice the internal crossing count plus the three port edges. A cut splitting only one fragment corresponds to a cut in its cap graph with the other fragment identified with the missing vertex. A cut between whole fragments has size three. For simple cubic graphs 3-edge connectivity implies 3-vertex connectivity: a one-vertex cut would have a component with at most one incident edge; a two-vertex cut can only have two components each receiving exactly three cut edges, the cut vertices nonadjacent. Either a vertex has all its edges to one component (disconnecting the original graph), or one component receives two edges from one cut vertex and one from the other; adjoining the former vertex gives an edge cut of size two. Thus 3-connectivity is preserved.

For Petersen expansion, the target ml<=ceil(n/16+1/2) with n=N+8s is equivalent to nu>=floor(u/2−N/16+1/2). This uses the exact integer ceiling of GOVW Conjecture 3.4, equivalently floor(7n/16+1/2) removable edges in Chu–Fujita Problem 5.1. The source [GOVW, arXiv:1806.04451v1, §3](https://arxiv.org/abs/1806.04451) uses all-but-one Petersen substitution to give large-leaf examples; the theorem gives the exact answer for every subset and every wiring and links the general problem to Catlin's parity subgraphs.

## 6. Catlin reduction, and a broad new case of the original

A graph is collapsible (Catlin) if for every even set R of vertices it has a connected spanning subgraph with odd-degree set R. Let Q be any graph and partition its vertices into blocks inducing collapsible subgraphs; let Q' be the contraction, retaining parallel edges and discarding loops. For an arbitrary desired odd-degree set R, write R' for the blocks with |R intersect block| odd. The minimum mismatch from R among connected spanning subgraphs of Q equals the minimum mismatch from R' in Q'. To prove the lower bound, contract a connected spanning subgraph; internal edge degrees cancel in each block, so each quotient parity mismatch needs at least one original mismatch. For the upper bound, choose an optimum connected quotient subgraph and lift its interblock edges. In each block, the required internal odd-degree set is the desired parity set XOR the external incidence parity. If its cardinality is odd, flip the desired parity of one vertex; then it is even. Collapsibility supplies the connected internal spanning subgraph. At most one mismatch in every bad block, none elsewhere. This proves the exact reduction, even for noncubic quotients.

Consequently any nonempty Petersen substitution on a collapsible cubic skeleton has
`ml(G)=ceil(s/2)+1`,
since delta=s mod 2=u mod 2. It satisfies the conjecture for every N>=4 (compare integer ceilings). In particular this covers every 3-edge-connected cubic skeleton where all edges lie in cycles of length <=4, by Lai's known collapsibility theorem. The 511 nonzero even parity sets of the Petersen skeleton were also found feasible by exact enumeration of its 15 edge subsets; for s>0 this yields the same formula on every partial substitution of the Petersen itself. The latter finite fact has a reproducible bitmask diagnostic, not yet a full Lean parity enumeration.

Literature: P. A. Catlin, *A reduction method to find spanning Eulerian subgraphs*, Combinatorica 8 (1988), 313–321; [definition and reduction](https://math.wvu.edu/~hlai2/Pdf/Catlin_Pdf/Catlin25.pdf). H.-J. Lai's short-cycle collapsibility theorem is stated as Theorem 18 in [Hamiltonicity in 4-connected graphs](https://www.math.uni-rostock.de/~pfender/papers/13.pdf). Existing collapsibility/reduction theory is credited; the minimum-mismatch extension and exact gadget-leaf identity are the contribution here. Scoped searches for the exact partial-substitution/terminal-path formula found the GOVW construction and general Catlin theory, not this equality; independent priority review pending.

## 7. Exact diagnostics and frontier

[Lean 4.36.0-rc2 certificate](../sims/PartialPetersen81.lean), blob `14908f09c0486b0e36ab216df8474851d14ecb5d`: ten strict kernel checks, standard axioms only. Includes finite graph cycle witnesses, universal path-search completeness and no-port-path theorem, universal local excess inequality, assignment pigeonhole and terminal leaf arithmetic. Global graph suppression/assembly and Catlin contraction are analytic, not fully Lean-formalized.

[Exact terminal-defect enumerator](../sims/terminal_defect81.cpp) searches connected spanning complements by deleting edges while keeping all degrees >=1, checks connectivity by exact bitsets, and computes Hamming distance to all feasible parity masks by cube BFS. For Petersen only the all-terminal even set is infeasible; all 511 other even masks are feasible. Deterministic random cubic samples (seed 81, 3-connectivity filter) of orders 4,6,8,10,12,14,16,18 gave 1,2,4,11,33,10,10,10 tested skeletons respectively, all collapsible; these are samples, not a complete census. No counterexample was found. All five independent MILP small expanded examples also matched the formula, but those floating solver results are diagnostic, not proof.

A separate complete graph-atlas scan of connected subcubic cells with 2<=order<=7 and at least four ports (using every local vertex parity target and every internal/external edge subset, allowing multiple stubs at a vertex) found no port split of sizes >=2 on both sides for which no zero-defect crossing is possible, among 74 fragments passing the necessary local cut condition 3|X|−2|E(X)|>=3 for every nonempty X of the cell. This excludes the simplest repeated-cell lower-bound mechanism below the eight-vertex J-cell size; it does not exclude other small obstructions or global parity packing deficits. Continue on noncollapsible reduced skeletons and multiport compatibility, not further random Hamiltonian samples. The unrestricted original is still open; no verified-count increment.
