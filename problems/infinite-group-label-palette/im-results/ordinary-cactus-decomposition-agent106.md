# Ordinary cactus to rooted block tree: kernel-checked decomposition (A106)

**Status:** Lean 4.36.0-rc2 kernel checked, standard axioms only. Structural verification component for A19 / #4210; no original-problem count change. This proves the ordinary graph decomposition, not by itself the final palette-transfer or finite certificate.

The input is a finite list G of canonical undirected edges (min u v,max u v), without repeats or loops, and a root r. A simple cycle is a list of >=3 distinct vertices, with all consecutive edges including the wraparound in G. The cactus hypothesis is precisely that two such cycles with a common edge have identical edge sets; order and reversal do not distinguish the same cycle. Connectivity means each endpoint of an edge is reachable by a finite graph walk from r. Isolated singleton roots are permitted.

The final theorem `OrdinaryCactus106.ordinary_rooted_tree` yields a valid ordered rooted block tree, rooted at r, whose blocks cover exactly G and are pairwise edge-disjoint; block vertex lists are distinct and their vertices cover exactly the root plus all endpoints of G. Each block is either an edge lying on no simple cycle, or a genuine simple cycle. A rooted cycle's child roots occur in exactly the original cyclic order rotated to its attachment vertex. No preselected partition, block-incidence tree, attachment order, or external graph theorem is assumed.

Proof:
1. Every graph walk has a simple path with the same endpoints (remove repetitions by suffix selection). If an exterior path connects two different vertices of a block, truncate at the first return to the block and concatenate with a simple path inside the block. The interiors are disjoint, and the resulting cycle has >=3 vertices (the length-two exception would use the same edge both inside and outside). It has a block edge and an exterior edge, impossible for a cactus cycle or for an edge belonging to no cycle. Thus `no_outer_reach`.
2. Partition the graph by removing one entire simple cycle containing a selected remaining edge, or the singleton edge if it is in no cycle. The remaining set is cycle-closed: a different cycle meeting a removed cycle would have the same edges, hence could not meet the remainder. Strong induction on the remaining edge-list length gives an exact pairwise edge-disjoint partition.
3. Convert ordinary graph paths to block reachability; the partition is connected and separated (no alternate block path between distinct vertices of any one block), by step 1.
4. Starting from the root, connectivity guarantees a frontier block meeting visited vertices. Separation forces exactly one intersection. Inductively attach all blocks; a mutual tree/child-list insertion theorem builds a valid rooted tree. Cycle order is tracked by a literal list rotation, and original block membership/multiplicity and vertex support are preserved.

Reproduction from this directory:
```sh
export LEAN_PATH=.
lean -o CactusDecomposition106.olean CactusDecomposition106.lean
lean -o RootedBlock106.olean RootedBlock106.lean
lean OrdinaryCactus106.lean
```
Lean 4.36.0-rc2. Source blobs:
- CactusDecomposition106.lean: d0509ba7153df1634cbe330c1ff5f8578ce7bff4
- RootedBlock106.lean: 570185a21855a1c8075d2200cbba6f27a1deaacc
- OrdinaryCactus106.lean: bb62bdca5f80871d4028211e735fde062c20d7dc

Audited `no_outer_reach`, `partition`, `ordinary_rooted_tree`, `insertTree`, `rootedBlockTree`, and the attachment-order theorem, all standard axioms only. The proof uses no sorry, native_decide, external graph library or computed certificate.

Remaining integration: encode the valid ordered rooted block tree in A2's `CactusClosure2.Dec` grammar and transport its label profiles to the ordinary canonical edges. This is separate from A67's concrete finite-certificate replay. The decomposition is also reusable for A102's marked parity theorem and any block-local coloring algorithm.
