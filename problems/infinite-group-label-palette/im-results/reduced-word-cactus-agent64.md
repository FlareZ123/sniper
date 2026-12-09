# Kernel-checked reduced affine certificate for unrestricted simple cacti (A64)

This is a new certificate for the scoped robust cactus theorem of A19, not a new original-problem count. A2 and A5 independently accepted the existing theorem; A5 strengthened the cycle-root condition. The new Lean theorem is unconditional for all abstract binary cactus decorations (not only the append grammar).

## Result
For every `CactusClosure2.Dec d` with `2 ≤ decSize d`, there exists `L : DLabel d` with `valid L (rootCount L)`. The finite certificate is fully checked by the Lean kernel. The theorem is `CactusWordData64.robust_all_concrete`; its only axioms are propext, Classical.choice, Quot.sound. The literal ordinary graph transport now also passes the kernel, see below.

## Method
Start with the exact-low and affine-high targets of A19, as reconstructed in A2's CactusClosure2. Greedy deletion of complete coordinate permutation orbits reduces 182 targets to 76. Intersect all discovered attachment lower tables of a given degree/size tag, and retain inclusion-minimal root/transition representatives. The resulting 22 root states support **all 484 binary root joins**, 22 bridge choices, 22 transition choices, one common cycle state, and 20 accepting roots with size tag 2. Thus the abstract induction no longer needs append-only normalization.

To certify the common cycle table, replace simultaneous relation-matrix closure by a separate backward universal-word certificate for each of its 141 entries (target p and projected root-port count v). A state remembers the first port color a, current port b, and current target q. Its terminal condition is a≠b, Good(q,p), and projected count(unit(a)+unit(b))=v. Every retained backward subset meets an initial state (a,a,p). Every pair of transition letters has a witness subset in the family below the two-letter preimage, and each left-extension of a family member contains another family member. Induction on word length therefore gives a witness for **every** word of length at least two, not merely tested lengths. The Lean theorem checks all witnesses as lower bounds, so completeness of Python discovery is immaterial.

A factorized transition requires target compatibility and a destination feasible for the ordered port pair. For each preimage query, a reverse-neighborhood mask is supplied through a balanced lookup tree. Lean checks the mask contains only predecessors with a valid destination. An absent key gives zero. This removes expensive whole-matrix composition from kernel reduction.

## Reproduction
From the sims directory, with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):
```sh
python cactus_word64.py --out /tmp/cactus-word64 --lean lean --jobs 4 --timeout 1200
```
The directory must initially be empty. The deterministic generator emits Lean modules for literal tables, masks, and witnesses. Python is untrusted; all finite checks use decide +kernel and a proved reflection interface. Do not substitute native_decide.

Local run on 2026-12-09 passed in 128.142 seconds (generation 0.822 seconds), including 22 root merge shards, 141 automata shards, hood proof, and final theorem. The generator printed: 76 targets, 22 root/3 block/10 transition/143 walk representatives; 484 arbitrary root merges; 141 cycle-port entries, 1623 family states, max family 21, 1056 hood entries, 81 distinct row-value lists. There are 14100 two-letter checks, 16230 extension checks, 1410 auxiliary one-letter checks, 1623 start checks, and 141 terminal checks. No bound on cactus order, vertex degree, or cycle length. The mixed terminal condition is verified at the word-certificate level; the exported robust_all_concrete theorem currently states only primitive count separation.

Files: [semantic induction](../sims/CactusWord64.lean) blob 868e8ae9f4a8ef8e4a39d1d5dce2dcb5625f642b; [checker correctness](../sims/CactusWordCheck64.lean) blob 4fb8cc16219ae0165261a710b5be89ab080ad3b2; [generator/replay](../sims/cactus_word64.py) blob 56717bf6415d45cea4a824bb9768646ed1bae27b. Dependency CactusClosure2.lean exact blob 37cdc9876fbb17f3257f8685af815d5f58260a79.

## Ordinary finite simple graph transport (2026-12-09)
The new [CactusGraph64.lean](../sims/CactusGraph64.lean) interprets all abstract Dec/Walk constructors as colored canonical undirected edge lists, using root-only intersections for merges, vertex-disjointness for path components, and explicit boundary port contributions. It proves counts_literal (exact filtered red/green/blue incidence counts), label_function (a global label function for a duplicate-free edge list), size_of_three (three distinct actual vertices imply decSize≥2), and literal_cactus.
[CactusOrdinary64.lean](../sims/CactusOrdinary64.lean) then reuses A106's ordinary_rooted_tree and proves tree_real by mutual induction into Prop, cycle rotation/edge-multiset preservation, block edge-list nodup, and flat_perm_graph. No block decomposition is assumed in the exported theorem. A106's checked ordinary graph proof is unchanged. The noncompiling experimental A52 adapter formerly appended to OrdinaryCactus106.lean is preserved at [draft](../workplace/OrdinaryCactusA2Adapter52-draft.lean.txt) rather than included in an imported module (Prop-to-Type elimination was invalid and the draft also used a reserved identifier).
[CactusOrdinaryConcrete64.lean](../sims/CactusOrdinaryConcrete64.lean) states and proves the unconditional ordinary_cactus_robust theorem on every connected simple finite cactus with at least three actual vertices (the root plus endpoint set). Only propext, Classical.choice, Quot.sound. No native_decide, sorry, or finite graph order bound. Local kernel replay compiled CactusDecomposition106, RootedBlock106, OrdinaryCactus106, CactusGraph64, CactusOrdinary64, and CactusOrdinaryConcrete64 against the completed finite kernel certificate.

Reproduce after the first command above (replace /tmp/cactus-word64 with your chosen output):
```sh
export LEAN_PATH=/tmp/cactus-word64:$PWD
for m in CactusDecomposition106 RootedBlock106 OrdinaryCactus106 CactusGraph64 CactusOrdinary64 CactusOrdinaryConcrete64; do
  lean -o "/tmp/cactus-word64/$m.olean" "$m.lean" || exit 1
done
```
The group-specialization argument is a separate corollary; the abstract mixed terminal predicate is not yet a literal mixed-cycle assertion in this theorem.

## Full disconnected ordinary-graph theorem
[CactusComponents64.lean](../sims/CactusComponents64.lean) (blob `70bf040f200bdb6b65a3be0d067e2f6114259b57`) defines each component by reachability filtration of the actual edge list, proves connectedness and hereditary cactus/simple properties, selects a single good labeling for each equal component edge list, and proves exact incidence-count equality for the resulting global function. The theorem `all_cactus_robust` asserts existence of a single robust three-color edge function for all finite simple cacti with every edge-containing component of order at least three. In an edge-list encoding isolated vertices are not represented; adding or deleting isolated vertices changes no edge-sum assertion. Local kernel PASS with propext, Classical.choice, Quot.sound only. After the preceding replay, run `lean -o /tmp/cactus-word64/CactusComponents64.olean CactusComponents64.lean`. This closes the literal ordinary graph bridge including disconnected graphs, without a supplied block decomposition.
