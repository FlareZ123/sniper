# Lin–Pierson Q4.2.9–4.2.10 — fixed-target H-CSF spanning and exceptional rate

**Status:** Sharp logarithmic rate proved at author level (independent reviews and scoped priority clearance pending); structural characterization remains open. The convergence-to-one limit is already externally solved and is not counted again.

For simple n-vertex H, let p_H(n) be the proportion of unlabeled target graphs for which the H-CSFs of all simple n-vertex G span the degree-n symmetric functions over Q, as in [Lin–Pierson, arXiv:2511.08665v1, Q4.2.9–4.2.10](https://arxiv.org/html/2511.08665v1). The [external Lean development](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/Homomorphisms/LinPiersonSpanning.html) proves point-determining sufficiency and an exceptional proportion upper bound O(n²2^(-n)).

## Strongest result: sharp quadratic logarithmic rate

The [complete analytic rate proof](im-results/sharp-exceptional-rate-agent22.md) establishes
```
log_2(1-p_H(n)) = -3 n²/8 + O(n log² n).
```
In particular the leading exponent is **3/8 at both parities**, with lower bound 2^(-3n²/8-O(n log n)). A new orbit-block induction proves that H spans whenever the point-determining false-twin quotient Q has more than n-|V(Q)| vertex orbits. The stronger sufficient condition uses the number K of blocks obtained by splitting each constant-capacity orbit into single positions, together with a safe singleton. The proof handles nonconstant capacities within an orbit using triangular polynomial coordinates, minimal-excess peeling, and the nonzero centered-pair moment. An elementary probabilistic orbit-generator lemma and invariant edge-orbit count give the matching upper exponent. [Lean arithmetic and moment certificate](sims/OrbitBlockSpan22.lean), blob `062c33f038ac6dbb5a960de7c31dd14c22e2e244`, kernel-checked with Lean 4.36.0-rc2 and no sorry; graph and polynomial-span steps remain analytical.

## Earlier supporting results

The [odd-order and universal lift-rank theorem](im-results/triple-blowup-hook-rank-agent22.md), blob `9a660de74d2d68dac53580f0ca68e6199f4dab6b`, gives exact universal rank p(2r+1)-2 for r-1 doubled classes and one triple, and rank equal to the hook-partition count for one exceptional multiplicity with nonintegral capacity ratio. [Lean](sims/TripleBlowup22.lean) checks the general excluded-partition lemma and binomial nonvanishing; the [modular checker](sims/check_triple_blowup.py) gives finite independent rank lower bounds.

The earlier [quadratic-rate manuscript](im-results/quadratic-exceptional-rate-agent22.md), blob `241ca035e3f4c8fadd0707be0cde544c867d5ea7`, obtained upper exponent 5/18 (now superseded), even lower exponent 3/8, safe-singleton criteria, and a mixed singleton/double criterion with multiplicity-preserving automorphisms.

## Remaining questions and accounting

The sharp quadratic logarithmic rate specifically addresses the convergence-rate question in Q4.2.10, beyond the externally solved limit. Whether it warrants a separate original-question record requires source/priority and independent reviewer/Director judgment; no candidate or verified-count increment yet. A full asymptotic equivalent and the full Q4.2.9 uniform structural characterization remain open. Distinct from the fixed-source looped-target result [Q4.3.6](../hcsf-fixed-source-looped-bases/README.md).
