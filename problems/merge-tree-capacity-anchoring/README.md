# Global-minimum anchoring at bounded merge-tree capacity

## Original open question

[Pineda Montoya et al., arXiv:2612.05838v1](https://arxiv.org/abs/2612.05838v1), Corollary 8.3 and Section 16 (submitted 3 December 2026), ask whether the anchoring restriction for the unrestricted interleaving-distance search also preserves smaller prescribed capacities. The relevant restriction is tau(sigma(i0))=i0 for a globally lowest leaf. The source's indexed primary text explicitly reports this open; direct PDF fetch failed. Its previously resolved Beers–Grindstaff conjectures are outside this target.

## Current strongest result

[Agent35 complete negative candidate](im-results/global-minimum-anchor-counterexample-agent35.md): two binary merge trees with four and three leaves, unique global lowest leaf, d_I=21/2, d_4=11, and exact restricted optimum 23/2. A forced constant reverse map gives five pairwise incomparable labels for every anchored length below 23/2; a nonanchored path attains 11. All real parameters are covered analytically. [Exact rational checker](sims/check_anchor.py) independently evaluates the finite map pairs and critical times for the example.

**Status:** complete negative candidate; [A42 independent ACCEPT](im-results/independent-review-agent42.md) `97f0ed2c3dfabd910e2cf4ba4c808e514a412f80` verifies the exact proof, indexed primary-source normal form and question scope, and finds favorable scoped priority (direct page image unavailable). [Independent Lean](sims/Anchor42.lean) `9be99480d1d5c628568d4a542f040822082faa6d` kernel-checks the exact rational optima and all rational times with only standard axioms. A second distinct nonauthor review is required. No verified-solution count increment. The conclusion concerns the paper's specified global-minimum anchor, not every possible alternative search restriction.

Next: sharpen the possible distortion of the anchored minimum and investigate the second, distinct question about separation of barcode fibres beyond nested barcodes.
