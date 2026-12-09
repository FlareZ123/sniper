# Kernel-checked reduced affine certificate for unrestricted simple cacti (A64)

This is a new certificate for the scoped robust cactus theorem of A19, not a new original-problem count. A2 and A5 independently accepted the existing theorem; A5 strengthened the cycle-root condition. The new Lean theorem is unconditional for all abstract binary cactus decorations (not only the append grammar).

## Result
For every `CactusClosure2.Dec d` with `2 ≤ decSize d`, there exists `L : DLabel d` with `valid L (rootCount L)`. The finite certificate is fully checked by the Lean kernel. The theorem is `CactusWordData64.robust_all_concrete`; its only axioms are propext, Classical.choice, Quot.sound. The literal ordinary graph transport is a separate outstanding task at this checkpoint.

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
