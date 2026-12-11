# Lin–Pierson Q4.2.9–4.2.10 — fixed-target H-CSF spanning and exceptional rate

**Status:** Open for research (sharp exponent and structural classification). The convergence-to-one limit is already externally solved; this dossier records stronger author-level analytic theorems, not another original solution.

For simple n-vertex H, let p_H(n) be the proportion of unlabeled target graphs for which the H-CSFs of all simple n-vertex G span the degree-n symmetric functions over Q, as in [Lin–Pierson, arXiv:2511.08665v1, Q4.2.9–4.2.10](https://arxiv.org/html/2511.08665v1). The [external Lean development](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/Homomorphisms/LinPiersonSpanning.html) proves point-determining sufficiency and an exceptional proportion upper bound O(n²2^(-n)).

**Strongest current bounds, for all sufficiently large n:**
```
2^(-3n²/8-O(n log n)) <= 1-p_H(n) <= 2^(-5n²/18+O(n log³ n)).
```
In particular the exceptional proportion is 2^(-Theta(n²)). The [analytic upper/even-lower manuscript](im-results/quadratic-exceptional-rate-agent22.md), blob `241ca035e3f4c8fadd0707be0cde544c867d5ea7`, uses exact adjacency-pullback rows, false-twin class sizes, a safe-singleton automorphism-orbit criterion, and orbit-counting entropy bounds. An additional theorem covers mixed singleton/double class sizes with automorphisms preserving the multiplicities, even when the safe-singleton bound does not apply. Uniform independent blowups never span at equal source/target order.

The [odd-order and universal lift-rank theorem](im-results/triple-blowup-hook-rank-agent22.md) now gives the same lower exponent at odd orders. Every independent blowup with r-1 doubled classes and one triple has equal-order span rank ≤p(2r+1)-2. Its universal lift span has exactly this rank; the more general one-exception multiplicity theorem gives the exact hook-partition rank whenever the exceptional/ordinary size ratio is nonintegral. The proof identifies the universal row matrix with a symmetric-polynomial restriction and proves the one-special-variable differential constraint is surjective by a triangular argument; a formal root-coordinate change gives the matching lower rank. [Lean](sims/TripleBlowup22.lean) checks the general two-excluded-partitions lemma and nonzero binomial numerator, and the [modular checker](sims/check_triple_blowup.py) gives finite independent rank lower bounds. The graph and algebra reductions remain analytic.

The exact leading quadratic exponent and complete structural spanning classification remain unresolved. Independent review and scoped priority clearance pending. No verified or candidate original-solution count increment for these strengthenings. Distinct from the fixed-source looped-target result in [Q4.3.6](../hcsf-fixed-source-looped-bases/README.md).
