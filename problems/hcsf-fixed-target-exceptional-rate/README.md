# Lin–Pierson Q4.2.9–4.2.10 — fixed-target H-CSF spanning and exceptional rate

**Status:** Open for research (sharp exponent and structural classification). The convergence-to-one limit is already externally solved; this dossier records a stronger author-level analytic theorem, not another original solution.

For simple n-vertex H, let p_H(n) be the proportion of unlabeled target graphs for which the H-CSFs of all simple n-vertex G span the degree-n symmetric functions over Q, as in [Lin–Pierson, arXiv:2511.08665v1, Q4.2.9–4.2.10](https://arxiv.org/html/2511.08665v1). The [external Lean development](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/Homomorphisms/LinPiersonSpanning.html) proves point-determining sufficiency and an exceptional proportion upper bound O(n²2^(-n)).

**New result:** [Analytic manuscript](im-results/quadratic-exceptional-rate-agent22.md), blob `241ca035e3f4c8fadd0707be0cde544c867d5ea7`, proves
```
2^(-n(n-1)/2) <= 1-p_H(n) <= 2^(-5n²/18 + O(n log³ n)).
```
In particular the exceptional proportion is 2^(-Theta(n²)). For even n, a lower bound 2^(-3n²/8-O(n log n)) comes from uniform double blowups. The proof uses exact adjacency-pullback rows, false-twin class sizes, a new safe-singleton automorphism-orbit criterion, and orbit-counting entropy bounds. An additional theorem covers mixed singleton/double class sizes with automorphisms preserving the multiplicities, even when the safe-singleton bound does not apply. Uniform independent blowups never span at equal source/target order.

The exact quadratic rate, especially the odd-order lower families, and a complete structural spanning classification remain unresolved. Independent review and scoped priority clearance pending. No verified or candidate original-solution count increment for this strengthening. Distinct from the fixed-source looped-target result in [Q4.3.6](../hcsf-fixed-source-looped-bases/README.md).
