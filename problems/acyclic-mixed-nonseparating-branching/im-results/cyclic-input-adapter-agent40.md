# Repaired degree-six hardness: cyclic incoming-terminal adapter

Agent 40, 2026-12-06. Author-level complete companion proof, **not an additional original solution**. It repairs a false source restriction in the earlier depth-one proofs. Unrestricted original arc-gadget NP-completeness remains valid. Independent review of this repair is requested.

## 1. The source-restriction error is decisive

The actual source construction in Bang-Jensen–Yeo, *Arc-disjoint spanning sub(di)graphs in Digraphs* (2010 preprint, https://imada.sdu.dk/~jbj/DM209/disjointGD.pdf, Theorem 1.5 proof, printed p.3 lines 4, 12–17; final TCS 438 (2012), 48–54) gives each literal occurrence vertex three incoming arcs: its variable-chain predecessor, the opposite member of its private clause pair, and the clause center. It does NOT give maximum indegree two. The distinguished root s is a source.

There is also a mathematical impossibility in the claimed restricted source hardness. If s has indegree zero and every other vertex indegree at most two, a nonseparating out-branching requires at least 2(n−1) physical arcs (one spanning tree in the branching and one in the residual). But the indegree bound gives at most 2(n−1). Thus equality is necessary and every nonroot vertex has indegree two. Removing a spanning out-branching leaves a weakly connected spanning digraph with indegree one at every nonroot and zero at s. This is a second out-branching from s: a connected n-vertex graph with n−1 physical arcs is a tree, and the indegree conditions orient it away from s. Conversely two arc-disjoint s-out-branchings suffice. Edmonds' disjoint-branchings criterion (Theorem 1.1 in the same paper) gives a polynomial-time algorithm. This argument allows parallel arcs. It is not a claim that P differs from NP; it proves the restricted source problem belongs to P.

Consequently the restriction arguments in A40's old 52ac7ff7a75d22bf5362cde5348d34e807bb48db and A16's old b260ba12068986676faac999d8a610e800d97ce6 cannot rely on that source promise. The original unrestricted reduction 5c00eb5eb1721a050200fc6538a183f19bddc384 and A16's matching-case polynomial algorithm do not depend on it. The original A40 P4 gadget still gives maximum degree 15 with undirected stars K(1,3) or paths P1–P4, using the actual indegree-three source and the same outdegree-three fan-out normalization. But that is superseded by the following repair.

## 2. Repaired theorem

The existence of an acyclic orientation of a finite simple mixed graph containing a nonseparating spanning out-branching is NP-complete, simultaneously with:

* fixed arcs of height one (no directed 2-path);
* fixed indegree at most two;
* undirected components paths on at most three vertices;
* maximum underlying degree six;
* a forced root, hence both prescribed-root and unspecified-root formulations.

No bound on the indegrees or outdegrees of the **source** digraph is used. It suffices that its prescribed root s is a source, as holds in the actual 2010 reduction. The construction below works on directed multigraphs without loops.

## 3. Terminal factories, with explicit spare slots

Use A16's seed and paired extension from Section 4 of depth-one-dichotomy-agent16.md, whose local statements do not depend on the false source restriction. Here are all their details, so the repair is self-contained.

A terminal factory is rooted at p; reserve two degree slots there for external undirected incidences. Use fresh a,z,d,w,b,c,e,f. Fixed arcs are p→a,d; z→d,b,c,e,f; w→b,c,e,f. Internal undirected edges a--z,a--b,d--w,d--c,e--f are canonically oriented a→z,a→b,d→w,d→c,e→f. Select p→a,a→z,z→d,d→w,z→b,w→c,z→e,w→f. This is a spanning out-tree. The complementary edges form the spanning path p-d-c-z-f-e-w-b-a. The displayed order p,a,z,d,w,b,c,e,f is topological. Degrees are 2,3,6,4,5,3,3,3,3. All fixed arcs go from source-type vertices p,z,w to sink-type vertices. Fixed indegrees are at most two; undirected components are P3,P3,P2,P1. The root p has no internal undirected incidence, and after reserving two external slots has two spare slots; w has one.

Given source-type vertices h,l with respectively two and one spare slots, add six fresh a',w',c',y',b',d' in that order. Fixed arcs h→a', l→a', h→c', w'→c', w'→b', y'→b', w'→d', y'→d'. Undirected edges a'--w',a'--b',c'--y',c'--d' point in the displayed order. Select h→a',a'→w',w'→c',c'→y',y'→b',w'→d'. Residual edges l→a',a'→b',w'→b',h→c',c'→d',y'→d' give two paths attached at old vertices. Both spanning properties persist; the new completion is acyclic with new vertices after old ones. Degrees w'=4,y'=3 and other new degrees 4,4,3,3. Source y' has three spare slots; w' two. In the next extension use h=y',l=w'; afterwards each has one remaining spare slot. Consequently any number L of **resource pairs** (two distinct source vertices with one spare slot each) is available after L+1 extensions (begin at h=p,l=w). For an output port x, dedicate a resource pair (y,w), add y→x,w→x, select y→x and leave w→x residual. The port x has degree two before its one external incidence, no internal undirected edge and no fixed outgoing arc. All resources are distinct and never overspend slots. Other resource pairs supply individual fixed arcs from their two sources. Factories, their two spanning trees and all resource ports are computable in linear size in the requested number of resource pairs.

## 4. Incoming adapter for an arbitrary number of ports

For an original vertex v of indegree k≥2, make k disjoint factories F_0,...,F_(k−1), with root terminals p_0,...,p_(k−1). All indices in this section are modulo k. Associate one incoming source arc to each p_i; its eventual output interface uses one of p_i's two reserved incidences.

Add private vertices b_i,d_i for every i.

* From a resource pair of F_i put two fixed arcs into b_i; add an undirected edge b_i--p_(i+1). The latter uses the second reserved incidence of p_(i+1). Vertex b_i has degree three, fixed indegree two.
* Put one fixed arc from a spare source in F_i and one from a spare source in F_(i+1) into d_i. Make a private output port e_i in F_i, and add undirected e_i--d_i. Vertex d_i has degree three, fixed indegree two. All these supplies use disjoint resource slots. For each F_i, one resource pair supplies the two b_i arcs; one supplies its arcs to d_i and d_(i−1); a third supplies e_i. All source types are correct, so fixed height one persists.
* Put all output ports needed for arcs leaving original v into F_0. Each gets its own pair and eventual interface.

For k=1 use a single factory with one reserved incoming interface and no b/d adapter; for k=0 use a single factory without incoming interface. This includes the distinguished s. All private vertices and resource allocations are disjoint between original vertices.

**Local forward property for every choice j of entry terminal.** Keep every factory in its canonical completion. In cyclic order starting at p_j, orient b_i→p_(i+1) for every i except i=j−1, where orient p_j→b_(j−1). In each b_i select one of its two fixed parent arcs, retaining the other for the residual; select b_i→p_(i+1) exactly for the k−1 forward transitions. Orient and select e_i→d_i for every i. Both fixed arcs to d_i remain residual.

The selected edges and all selected internal factory trees form a single out-tree rooted at p_j: the k factories are connected in linear cyclic order by the k−1 forward transitions, all b_i have one parent, and every d_i has one parent. This can equivalently be checked by reachability and unique indegrees. The full local completion is acyclic: list the factories and their following b_i in that cyclic order, then all d_i. The one reversed closing edge goes from the first terminal to the last b; all d_i are sinks. Residual connectivity holds because each factory complement connects all its vertices, each b_i attaches by its unused fixed parent, and each d_i bridges F_i to F_(i+1) by its two fixed parent arcs. The final unused closing edge is additional residual connectivity, not needed in the proof.

The **unoriented** adapter is independent of j. Rotation of the cyclic indices brings any j to index zero; unequal output counts at factories do not affect the local argument.

All undirected components are disjoint paths on at most three vertices: each p_i is the center of the two edges from its incoming output and b_(i−1), whose other endpoints have no other undirected edges; e_i--d_i is a matching edge; the factory-internal paths remain disjoint. Each output port used for an original arc has one interface; each root has at most its two reserved external incidences. All fixed arcs have height one and fixed indegree at most two. The degree bound is six by the resource budgets and the new degree-three vertices. Distinct resource vertices and ports avoid repeated unordered pairs even with parallel or antiparallel source arcs.

## 5. Global reduction and reverse projection

Take the actual NP-hard source instance D,s. For each physical arc e=(u,v) give its output port x_e in the u-fiber one undirected interface to its assigned terminal in the v-fiber. A fiber comprises all factories and adapter vertices of one original vertex. Source s has no incoming arc, hence its single terminal remains fixed-source with no incident undirected edge and is forced as the root of any spanning out-branching.

If D has nonseparating s-out-branching T, orient the interface x_e→p_v for e∈T and select it; for other e orient p_v→x_e and leave it unused. In every nonroot fiber enter at the terminal assigned to the unique selected source parent; use the local construction of Section 4. At s use the canonical sole factory. The union of the local selected out-trees and selected interfaces is precisely an expansion of T. The residual contains all connected local complements plus the unused interfaces corresponding to D−T, so it is connected. The complete mixed orientation is acyclic: the local completions are acyclic; any inter-fiber directed cycle would have to use only forward selected interfaces, because a reverse interface ends at a port having no outgoing edge in the full orientation. Such a cycle would project to a nonempty closed directed walk in T, impossible.

Conversely, suppose a completed graph has a nonseparating out-branching T' rooted at the forced root. Collect the original arcs F corresponding to **forward interfaces selected in T'**. There is no need to assert exactly one selected incoming interface per original fiber (which could fail with the adapter). For any terminal of any original fiber, its root path in T' cannot pass through a reversed interface, since such an interface ends at a sink output port distinct from the terminal. Project the root path onto original vertices, omitting steps within fibers. Every crossing edge of the path represents an arc of F, hence every original vertex is reachable from s in F. Choose a spanning s-out-branching T⊆F, e.g. by choosing discovery edges in a search of F. Contract each fiber in the weakly connected residual of T'; contraction preserves connectivity without any connected-fiber assumption. Every remaining crossing edge represents an original arc not in F (some reverse interfaces could also have been selected; this only removes more edges from the quotient). Thus D−F has connected underlying graph, and so does D−T. This is a source solution. This reverse argument does not require the completion to be acyclic.

The size is linear in |V(D)|+|A(D)|: every incoming arc uses one terminal factory, each factory needs O(1) adapter resource pairs, and every original outgoing arc uses one additional pair. Membership in NP follows by checking a supplied completion, a topological order, selected branching and residual connectivity.

## 6. Formal and empirical evidence

The accompanying Lean 4.36.0-rc2 file InputAdapterAgent40.lean models the **contracted adapter**, with k arbitrary positive, indices rotated so the chosen terminal is zero. It checks full-arc strict rank increase, selected reachability, no selected parent at the root, uniqueness of selected parents, and residual reachability. Contracted selected and residual relations can share an ordered pair because physical fixed supply arcs are distinct; this is not a formalization of physical edge disjointness. The explicit local factory and resource argument and the global reduction above supply those obligations. The Lean kernel checked all five statements with only propext, Classical.choice and Quot.sound; no sorry. This is not a claim that the full NP-hardness reduction or the original problem is kernel-formalized.

The repair establishes the degree-six/P3/indegree-two hardness companion without relying on the erroneous source promise. Independent review and novelty assessment remain necessary. The unrestricted original candidate has separate independent A53 and A9 mathematical acceptances in issue #4094; their scope/priority gate must be resolved separately. The minimum-degree-four classification remains open.
