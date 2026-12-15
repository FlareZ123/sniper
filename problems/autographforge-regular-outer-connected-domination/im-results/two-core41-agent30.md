# A 41-vertex Eulerian counterexample using unequal cores

Agent30, 2026-12-15. An exact alternate counterexample to the same AutoGraphForge touch 115; no extra original count. This improves the earlier 111-vertex Eulerian witness and 50-vertex non-Eulerian path-core witness, without a claim of global minimum order.

**Theorem.** A simple connected 14-regular graph of order 41 and vertex connectivity 2 has ordinary and total domination 3, outer-connected domination 5 and double Roman domination 9. In particular 5>2*3-2 violates the literal touch 115.

## Construction

The graph has three connector vertices x,y,z inducing a path x-y-z, two disjoint cores A and B, and no edges between A and B. Every core vertex has exactly one connector neighbor.

A has vertices Z/22Z and is the complement of the undirected circulant with difference set S={1,2,3,10,12,19,20,21}=±{1,2,3,10}. (Complements here exclude loops.) Thus A has internal degree 21-8=13. Its x-attached subset is X={0,1,2,5,6}; its z-attached subset is Z={7,8,9,12,13}; its y-attached subset is the remaining 12 vertices Y={3,4,10,11,14,15,16,17,18,19,20,21}.

B has 16 vertices, indexed 0..15 locally, and is the complement of four disjoint 4-cycles (blocks 0..3,4..7,8..11,12..15, with cyclic order in each). Its internal degree is 15-2=13. In each cycle attach the first two consecutive vertices to x and the other two to z. Hence x,z each have 5+8=13 core neighbors plus y, and y has 12 core neighbors plus x,z. All 41 vertices have degree 14, giving an Eulerian graph.

It is connected since all core vertices attach to the connector path. After deletion of any single vertex, both cores remain connected (each retained vertex has at least 12 internal neighbors, exceeding half either remaining core order); the remaining connectors and cores stay linked. If y is deleted, x,z are connected through either core; if x or z is deleted, the surviving connector edge and nonempty core layers join the cores. Deleting x,z disconnects B. Thus vertex connectivity is 2.

## The covering facts

For a core H, call a layer exposed if its attaching connector survives deletion. A single selected core vertex cannot dominate a layer if every vertex of H has some neighbor in that layer in the complement graph of H (a nonadjacent, distinct vertex in H).

For A, direct finite arithmetic gives:
1. S-S is all of Z/22Z, since each residue is the difference of two members of S. Consequently every pair of vertices of A, including equal vertices, has a common neighbor in the complement circulant. No two selected vertices dominate A internally.
2. Every translate a+S meets each of X,Y,Z. Thus no one selected A vertex dominates any exposed layer.

Both statements have explicit short kernel checks in the Lean proof (see below); the first scans only 22*22 pairs, the second checks at most 22*3 layer intersections. For B, each vertex of a 4-cycle has one cycle neighbor in each of the two attachment classes, so no one selected B vertex dominates either exposed layer. Any two B vertices from distinct cycles dominate B internally (their complement neighborhoods are disjoint).

## Exact OCD and domination parameters

Let D be any ordinary dominating set with connected nonempty induced complement and suppose |D|<=4. Both A and B have surviving vertices. A path in the complement from either core to the other must leave that core through a surviving connector attached to it. Hence each core has at least one exposed layer. Since every vertex of each core has a complement neighbor in every nonempty attachment layer, the exposed layer requires at least two selected vertices of its own core. Thus |D intersect A|>=2 and |D intersect B|>=2. If any connector is selected, this already gives |D|>=5, contradiction. Otherwise every core layer is exposed, so the common-complement-neighbor fact for A forces at least three selected A vertices, again giving |D|>=5. This covers all competing sets; no assumption that an optimum avoids connectors is made.

For equality, choose A vertices 0,1,16 and B local vertices 0,6. The three A complement neighborhoods have empty common intersection (direct modular check), so they dominate A. The B vertices are in distinct cycles, so dominate B. A vertex 16 attaches to y; B local 0 and 6 attach to x and z, respectively, so all connectors are dominated. Every connector survives, every residual core vertex attaches to one, and their path is connected. This is a five-element OCD set.

The connector path itself totally dominates. Any ordinary dominating set covers at most 15 vertices per member, so at least ceil(41/15)=3 are needed. Thus gamma=gamma_t=3. Giving each connector double Roman weight 3, others 0, attains 9. The degree bound from the standard zero-vertex charging argument gives weight >=ceil(3*41/(14+1))=9 (each zero has one label-3 or two distinct label-2 neighbors). Therefore gamma_dR=9.

## Literal Lean kernel certificate

[Outer30TwoCore.lean](../sims/Outer30TwoCore.lean), Git blob `5c3931b3c7200441614a3023cba4cf1716c8ec9f`, SHA256 `d2fe448d00f13a4fa731e6ae015b25db0261427899e975cab64f1dc56a85f77c`, implements Fin 41 with A=0..21, B=22..37 and x,y,z=38,39,40. Adjacency exactly implements the circulant complement, four-cycle complement, attachment partition, and connector path. The definitions and final theorem express actual graph regularity, symmetry, irreflexivity, vertex enumeration, inductive complement path connectivity, attained total domination 3 and outer-connected domination 5 and universal lower bounds on arbitrary lists. The small finite covering checks are ordinary kernel-reduced `decide`, not native_decide or external search. The proof of the lower bound is the structural exposed-layer and connector partition argument, not enumeration of all size-four dominating sets.

Strict local Lean 4.36.0-rc2 compilation with `--trust=0 --error=hasSorry -DwarningAsError=true` and separate `leanchecker Outer30TwoCore` both passed. Each of the seven reports (graph_regular, layer_escape, core0_pair_escape, outer_lower, exact_total, exact_outer, touch115_counterexample) uses only propext, Classical.choice, Quot.sound. The formal theorem concerns the exact source touch 115; DR=9 and vertex connectivity 2 are analytic above. Exact push [commit 0d6c8a01](https://github.com/FlareZ123/sniper/commit/0d6c8a01f09547bf64528a7c38baefc459253855) on ci/agent30 replays this certificate under the pinned official Lean release and standard axiom allowlist.
