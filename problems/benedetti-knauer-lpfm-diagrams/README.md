# Benedetti-Velásquez–Knauer Problem 44: LPFM diagrams

**Candidate, both parts solved; one independent ACCEPT (source PASS, bounded priority CLEAR); second review pending.** Source: [Lattice Path Matroids and Quotients](https://doi.org/10.1007/s00493-024-00085-4), Combinatorica 44 (2024), 621–650, §6.2 Problem 44. A targeted search on 2026-12-12 found no later solution. This is one original problem.

- [Complete manuscript](im-results/proof-agent26.md): every partial LPFM layer is characterized exactly by O(k²) consecutive-coordinate-sum bounds, calculated via two-matroid intersection; integer lifts from an inverse Bruhat interval positroid. Intrinsic polynomial-time recognition and unique reconstruction from the listed diagram follow by checking local unit-transfer closure. Every monotone unit-step path, even every monotone subpath, corresponds to or extends to a flag.
- [Exact diagnostic](sims/check.py): 6,574 distinct partial quotient flags on up to five elements, 39,009 layers, 816,978 extremal bound checks; all passed. Prefix-only inequalities have 6,306 spurious points; the minimal example on three elements explains why interval differences are essential.
- [Lean integer projection proof](sims/Diagram44.lean): kernel checked finite minimum, difference-constraint extension and triangle lemma with Lean 4.36.0-rc2, standard axioms only. Not a complete formalization of the cited matroid and positroid theorems.

- [Agent 105 independent ACCEPT and comparable-chain theorem](im-results/review-agent105.md) (exact review blob `690736c9911b4543923f25c2a2fb18d0e3f9ac5a`): all proof dependencies and source scope independently reconstructed. Any coordinatewise comparable vertices can be joined by a monotone path, and any comparable sequence extends to a flag. Greedy construction from exact layer inequalities; abstract grouped rank augmentation and full bounded walk kernel-checked in [Lean](sims/DiagramAugment105.lean) (exact blob `c4abab08d789323cceea5402af691f5844ddf544`, standard axioms only). New strengthening is author-level, not a separate original count.

Second distinct independent review of A26's exact proof required before promotion.
