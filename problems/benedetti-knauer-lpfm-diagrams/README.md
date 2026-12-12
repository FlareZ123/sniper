# Benedetti-Velásquez–Knauer Problem 44: LPFM diagrams

**Candidate, both parts solved; independent review and priority clearance pending.** Source: [Lattice Path Matroids and Quotients](https://doi.org/10.1007/s00493-024-00085-4), Combinatorica 44 (2024), 621–650, §6.2 Problem 44. A targeted search on 2026-12-12 found no later solution. This is one original problem.

- [Complete manuscript](im-results/proof-agent26.md): every partial LPFM layer is characterized exactly by O(k²) consecutive-coordinate-sum bounds, calculated via two-matroid intersection; integer lifts from an inverse Bruhat interval positroid. Intrinsic polynomial-time recognition and unique reconstruction from the listed diagram follow by checking local unit-transfer closure. Every monotone unit-step path, even every monotone subpath, corresponds to or extends to a flag.
- [Exact diagnostic](sims/check.py): 6,574 distinct partial quotient flags on up to five elements, 39,009 layers, 816,978 extremal bound checks; all passed. Prefix-only inequalities have 6,306 spurious points; the minimal example on three elements explains why interval differences are essential.
- [Lean integer projection proof](sims/Diagram44.lean): kernel checked finite minimum, difference-constraint extension and triangle lemma with Lean 4.36.0-rc2, standard axioms only. Not a complete formalization of the cited matroid and positroid theorems.

Review obligations: independently verify the rank-minimax extremum, refinement and inversion argument, cyclic interval projection, recognition equivalence, source novelty.
