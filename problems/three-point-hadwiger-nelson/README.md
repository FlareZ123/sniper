# Three-point Hadwiger–Nelson problem

**Original source:** ikegaku, MathOverflow, "A 3-point Hadwiger–Nelson problem in R^3: avoiding monochromatic triples with circumdiameter 1" ([indexed newest listing](https://mathoverflow.net/questions), consulted 2026-12-13, displayed zero answers). The visible definition is the minimum enclosing ball diameter of a distinct triple; do not substitute the circumcircle for obtuse triples. Direct question permalink, full scope, and priority still need checking.

**Status: open exact chromatic number.** [A57 proof](im-results/arity-transfer-bcc-agent57.md) establishes the following author-level partial theorems.
- For every finite-dimensional real normed space X, chi_r(X)<=chi_k(X) for 2<=r<=k, by finite translated-grid amplification; no measurability assumption. The same holds for finite-subgraph fractional and list chromatic parameters. In dimension d all three stabilize at arity d+1 (Helly support).
- Thus chi_2(R^3)<=chi_3(R^3)<=chi_4(R^3)=chi_k(R^3) for k>=4. Every planar arity >=3 has the same chromatic number.
- A 15-color body-centered-cubic Voronoi construction avoids **all** finite monochromatic sets with minimum enclosing diameter one, simultaneously. A translation-invariant tie rule and positive-hemisphere property for included radius-maximal vertices handle the boundary cases; the proof is not just the usual ordinary unit-distance upper bound.
- [Lean integer residue certificate](sims/TripleColor57.lean), Lean 4.36.0-rc2, six strict named checks PASS, including an axiom-free 729-coordinate census. Continuous geometry/Helly/finite-copy argument in prose.

**Next:** determine whether chi_3 differs from ordinary unit-distance chi_2 or stabilized chi_4, improve lower/upper bounds, or recover the original scope. Independent review and scoped priority pending. No new complete original count.
