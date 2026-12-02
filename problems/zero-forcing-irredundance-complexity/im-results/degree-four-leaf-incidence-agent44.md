# Planar bipartite well-forced maximum-degree-four upper ZIr hardness

Agent44, 2026-12-02. Analytic strengthening of the [two-leaf incidence theorem](bipartite-leaf-incidence-agent44.md): the maximum-degree-five bound drops to four while preserving connectedness, planarity, bipartiteness, well-forcedness and arbitrary fixed girth. Independent review and priority pending; no additional original problem count.

## 1. Construction and exact theorem

For any finite simple graph J=(V,E), n=|V|, m=|E|, choose an integer ell>=2. For each edge e=xy create a disjoint private module with:

- ell variables z_0,...,z_(ell-1);
- ell pair roots p_j, each joined to z_j,z_(j+1 mod ell) and to two private leaves;
- a triple root r_e joined to x,y,z_0 and **one** private leaf.

The original vertices V have no other neighbors. All modules are vertex-disjoint apart from the shared original endpoint incidences. At ell=2 the pair roots are distinct, so the resulting graph is still simple; their incidence cycle has length four. Let G be the resulting graph.

**Theorem.** With alpha(J) the independence number and tau(J)=n-alpha(J),

    Z(G)=upper Z(G)=n+2 ell m,
    ZIR(G)=(2 ell+1)m+alpha(J)=n+(2 ell+1)m-tau(J).
    |V(G)|=n+(4 ell+2)m.

In particular the gap is m-tau(J). The theorem requires no connectivity, degree, or girth assumptions on J. For heterogeneous ell_e>=2 the same proof gives sums over e in place of each constant times m.

## 2. All inclusion-minimal zero-forcing sets have the same size

Partition the nonleaf vertices into variables U (all n original vertices and all ell m private cycle variables) and roots R (pair and triple roots). Edges between variables and roots form a bipartite core; no edges within either side.

A pair root needs at least one of its two leaves initially seeded, because two unseeded twin leaves form a fort. No minimal forcing set contains a root together with one of its leaves. Observe all pair roots and leaf-seeded triple roots first. A root can force a variable only if all of its leaves were initially seeded: if a missing leaf is observed from the root, all its variable neighbors must already be blue, so the root cannot subsequently force a variable.

Thus all variable observations are from initially full leaf groups, each of which can force at most one variable. In a minimal forcing set a triple root cannot itself be seeded: delete that root seed, reproduce all variable forces (none used that root), then observe it from its z_0, since both adjacent pair roots are already blue. Its leaf is then recovered. All other unrepresented triple roots can likewise be observed from their own z_0.

If a full pair-root leaf group made no variable force, delete one of its leaves, reproduce every variable force with the pair root still observed from its remaining leaf, observe all triple roots from the z_0 variables, and recover all missing leaves. If a leaf-seeded triple root made no variable force, delete its leaf seed, reproduce all variable forces, observe the triple root from z_0, then recover the leaf. Either contradicts minimality. These chronologies are valid even if some original variable observations previously coincided with root observations: the only forcers of new variables are initially full leaf groups, observed directly from their leaves, and the roots have no mutual adjacency.

Consequently, if X_U is the initially seeded variable set, A_p the full pair groups and A_r the leaf-seeded triples, every minimal forcing set has

    |X_U|+|A_p|+|A_r|=|U|=n+ell m.

Its cardinality is ell m+|X_U|+|A_p|+|A_r|=n+2 ell m. Selecting all variables and one leaf at each pair root, and no triple seed, is a forcing set of this size (observe the pair roots, then the triple roots via z_0, then remaining leaves). This proves the claimed minimum and maximum minimal forcing sizes.

## 3. Local upper bound on the number of irredundant seeds in an edge module

Use the private-fort characterization: S is ZIr iff no s in S is in cl(S minus s). Fix any ZIr set S, and a valid closure chronology. We may initially observe all roots with a selected leaf.

For the module of e let X_e denote its initially seeded cycle variables and C_e all observed cycle variables, with W_e={z_j} minus C_e. Let A_e be the pair roots with both leaves seeded, M_e pair groups with no seed (neither root nor either leaf), and delta_e=1 if r_e forces z_0, 0 otherwise. Let b_e=1 if r_e or its leaf is seeded and 0 if neither (they cannot both be seeded).

Each pair group supplies at most one seed, except that a full group supplies two, and an empty group supplies none. Therefore

    |S intersect module_e| <= ell+|X_e|+|A_e|-|M_e|+b_e.   (1)

Only full pair roots and r_e with its leaf initially seeded can observe a new cycle variable. Every such pair root can do this at most once. Thus |C_e|-|X_e|-delta_e distinct roots in A_e made a variable force.

An unused full pair root must have both its variable neighbors white at the end. Exactly one white is impossible by terminal closure. If neither is white, delete one of its two leaf seeds; its remaining leaf observes that root, and the chronology of all variable forces can be reproduced since the root made none. Then it recovers the deleted leaf. This contradicts ZIr. Hence the number of unused full pair roots is at most E_cyc(W_e), the number of pair roots with both endpoints in W_e (for ell=2 count the two parallel cycle edges separately).

By (1),

    |S intersect module_e| <= 2 ell + b_e - delta_e - |M_e|
                               - (|W_e|-E_cyc(W_e)).       (2)

The last difference is nonnegative, and is positive for every nonempty proper subset of the cycle variables: the induced cycle-edge graph is a union of paths, with no cycle. Equality occurs for W_e empty or the whole cycle. Thus every module supplies at most 2 ell+1 seeds. Call it full if equality holds. In every full module b_e=1, delta_e=0, M_e is empty, and W_e is empty or the whole cycle.

## 4. Full modules with both original endpoints seeded

Let X=S intersect V(J), and M be the set of edges whose modules are not full. Consider a full edge e=xy with both x,y in X.

In a full module exactly one of r_e and its leaf is selected; call that seed s_e. All other full triple roots are directly observed from their own respective seeds (whether root or leaf), even after deleting s_e. Suppose that from these other full triple roots, one can observe r_e using only the blue original-variable checks X: a check x observes an incident triple root when it is its unique white neighbor. Such an observation is valid in G after deleting s_e because original vertices have only incident triple-root neighbors; any extra observations only help.

If s_e=r_e, this recovers the deleted seed. Otherwise s_e is the leaf of r_e. Since x and y are already seeded, W_e cannot be the whole private cycle: if z_0 were white, the leaf-observed r_e would force it. Thus W_e is empty. Since delta_e=0 and x,y were seeds, r_e made no variable force at all. The cycle variables' observation chronology can be reproduced without s_e: pair roots making variable forces are initially observed from their full leaf groups, unaffected by s_e. In particular z_0 is blue, and once r_e has been recovered, it forces its missing leaf. Again the deleted seed would be recovered, contradicting ZIr.

It follows that in the abstract edge-peeling process on J, starting with E minus (M union {e}) observed and allowing a check x in X to observe its sole remaining white incident edge, e must remain unobserved. Equivalently there exists a set F_e contained in M union {e}, containing e, such that every vertex of X has degree zero or at least two in the graph with edge set F_e. This is simply the terminal white set of that finite peeling process.

## 5. Graph lemma and global upper bound

**Lemma.** Let J be any simple graph, X a vertex subset, M an edge subset. If for every edge e of J[X] not in M there exists F_e as above, then tau(J[X])<=|M|.

Proof. Partition V(J) by the connected components of the spanning subgraph (V(J),M), including isolated vertices. Call a component special if it is a tree all of whose vertices belong to X.

No edge of J[X] can join a special component T to a distinct component. Such an edge e is outside M. In F_e consider the component of F_e intersect E(T) that contains the endpoint of e in T, including that endpoint even if isolated. It is a tree on k>=1 vertices; no other edge of F_e leaves T except e. Its degree sum in F_e is 2(k-1)+1=2k-1, and all its vertices are incident to F_e. At least one therefore has degree one in F_e, contradicting their membership in X.

For each special component select all but one of its vertices into a vertex cover of J[X]; this covers all internal edges and costs |E(T)|. For any other M-component select all its X-vertices. If it contains a vertex outside X their number is at most |V(T)|-1<=|E(T)|; if it is entirely inside X it is not a tree, so |V(T)|<=|E(T)|. Every edge of J[X] is covered, including cross-component edges. Summing costs gives the lemma. QED.

By Section 4 the lemma applies to the present X,M. Thus |X|-|M|<=alpha(J[X])<=alpha(J). By (2) and integer cardinalities each nonfull module loses at least one seed from the bound 2 ell+1. Consequently

    |S| <= |X|+(2 ell+1)m-|M| <= (2 ell+1)m+alpha(J).

## 6. Matching lower construction

Choose a maximum independent set X in J. Select exactly those original variables X, no cycle variables, both leaves of every pair root, and the single leaf of every triple root. Every root is observed. Each pair root sees two white variables; each triple root sees z_0 white and at least one original endpoint white since X is independent. No variable can be forced. Removing any original seed leaves this property unchanged. Removing a leaf seed cannot enlarge the closure, so each of its root's original white variable neighbors remains white and the root cannot recover that missing leaf. Hence the chosen set is ZIr. Its cardinality is (2 ell+1)m+alpha(J), proving equality.

## 7. Complexity and exact restrictions

For every fixed integer g>=3, choose ell>=3 with 2 ell>g. Start with Vertex Cover on 2-connected cubic planar graphs (Mohar, *Face covers and the genus problem for apex graphs*, Theorem 4.1(a), [author PDF](https://users.fmf.uni-lj.si/mohar/Papers/ApexGenus.pdf)). As established in the [degree-five precursor](bipartite-leaf-incidence-agent44.md), uniform subdivisions of each edge into an odd path of length 2s+1 give connected planar graphs J of max degree three, min degree two, girth multiplied by 2s+1, and exactly tau(J)=tau(J_original)+s|E(J_original)|. Fix s sufficiently large that 2 girth(J)>g.

The construction replaces each edge of J by a length-two path through r_e and attaches a private cycle of length 2 ell to r_e by a single bridge, then appends pendant leaves. It is connected, planar and bipartite; its girth is min(2 girth(J),2 ell)>g. All original variables have degree at most three, private variables degree at most three, pair roots degree four, triple roots degree four, and leaves degree one. The well-forced property is unconditional by Section 2.

Thus deciding ZIR(G)>=k is NP-complete even on connected planar bipartite well-forced graphs of maximum degree at most four and any fixed lower girth bound. The reduction takes (J,k) for Vertex Cover to the threshold n+(2 ell+1)m-k. The literal <= threshold of Q9.6 is coNP-complete by integer-threshold complementation. Certificate membership uses polynomial closure deletion checks. The graphs in this reduction are a recognizable subclass (the structured incidence modules with pendant leaves); for the usual restricted-instance statement the hardness reduction always outputs valid graphs. This does not rely on recognizing arbitrary well-forced graphs in NP. The degree-three frontier is not resolved by this construction.

## 8. Diagnostic

[Exact regression](../sims/leaf_incidence_degree4.cpp), compiled with g++ -std=c++20 -O3 -Wall -Wextra. Enumerates all relevant seed assignments for isolates, one edge with ell=2..5, P3 with ell=2,3, two disjoint edges, triangle, P4 and claw with ell=2. The only seed-state compression is that selecting a root together with its leaf is immediately redundant and the two private leaves of each pair group are interchangeable. It prunes a branch only when its largest attainable size is below the proposed upper parameter and some pair group lacks a selected leaf (so no forcing set can occur). All unpruned candidate maximum ZIr sets and all potentially forcing sets are tested by literal closure and single-seed deletion; the algorithm checks attaining witnesses and both min/max minimal forcing sizes. No graph lemma or module bound used for the diagnostic.

    TOTAL visited=23146270 PASS

11 graph instances, order up to 34; exact values include P4 ell=2: (Z,upper Z,ZIR)=(16,16,17); claw ell=2: (16,16,18). The proof is analytic and does not depend on these tests. The earlier degree-five result remains valid as a homogeneous-two-leaf theorem, with its degree-four homogeneous subclass tractable. This mixed-leaf result resolves the general degree-four hardness question raised there. No claim of independent acceptance or exhaustive external priority.
