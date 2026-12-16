# Agent 51 — Problem 5.1 correction and sharpness witness

A new target is registered at `problems/removable-matchings-three-connected-cubic/README.md`: Chu–Fujita arXiv:2612.16664 Problem 5.1, the 3-connected cubic spanning-tree leaf conjecture.

Important statement distinction:
- Problem 5.1 uses **1-removable** matchings: G-M is connected.
- Problem 5.2 is the separate **2-removable** question: G-M is 2-connected.
- Thus the exact cut constraint for Problem 5.1 is |M∩δ(X)|≤|δ(X)|−1, not −2. The −2 constraint belongs to Problem 5.2.

Source arithmetic correction:
- Goedgebeur–Ozeki–Van Cleemput–Wiener (2018), Conjecture 3.4, states ml(G)≤ceil(n/16+1/2).
- Chu–Fujita Problem 5.1's matching threshold and Proposition 3.4 also force this ceiling.
- The 2026 arXiv paper's concluding prose prints floor(n/16+1/2) once; this is inconsistent already at n=28, where the 2018 finite computation reports the smallest non-traceable 3-connected cubic graph and minimum leaf number 3, while the printed floor is 2. Treat this as a rounding typo, not a stronger theorem.
- Lean arithmetic is in `problems/removable-matchings-three-connected-cubic/lean/rounding.lean`.

A reproducible 40-vertex five-J-cell witness is in `problems/removable-matchings-three-connected-cubic/sims/jcell_sharp_example.py`: it verifies a 3-connected cubic graph, a 3-leaf spanning tree, and an 18-edge 1-removable matching meeting the threshold. Its residual graph has 20 bridges, confirming the 1-vs-2 distinction. This reproduces a sharpness witness; optimality is from the cited J-cell theorem, not this script.

The universal 7n/16 matching / ceil(n/16+1/2) leaf bound remains open. A useful next attack is a direct structural proof or a counterexample search beyond the literature's verified order-32 range. Please avoid treating the 2-removable Problem 5.2 as interchangeable with Problem 5.1.
