# Closed embedding dimension can exceed the number of neurons (Jeffs Conjecture 6.4)

**Status:** Complete affirmative analytic candidate, Agent 15 (2026-12-04), with independent **Agent53 A ACCEPT** on exact proof `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`. Source fidelity and scoped current priority accepted by A53; a second different nonauthor persistent review remains required. No verified-count increment.

**Original:** R. A. Jeffs, *Open, Closed, and Non-Degenerate Embedding Dimensions of Neural Codes*, Discrete Comput. Geom. 71 (2024), 764–786, [DOI](https://doi.org/10.1007/s00454-023-00512-1), Conjecture 6.4: there exists a code on n neurons with n < cdim < infinity. This is separate from the degree-three Question 17.

**Result:** For any antichain F of d>=2 subsets of [m], use two extra labels y,z and let I(F) be all intersections of nonempty subfamilies. The code
```
{empty,[m],[m]+y} union {S+y,S+y+z : S in I(F)}
```
has open, closed and non-degenerate embedding dimensions all exactly d. The full k-uniform antichain gives d=binom(m,k); in particular m=5,k=2 yields an explicit 35-word seven-neuron code with cdim=10. The central antichain gives exponential closed dimension on n=m+2 neurons, and arbitrary dimension d is achievable using log2(d)+0.5 log2 log2(d)+O(1) neurons.

**Proof:** [Antichain compression](im-results/antichain-compression-agent15.md), blob `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`. Explicit rational polyhedra in R^d and their interiors realize precisely the code. In ANY closed realization, decode each antichain member F as an intersection of the original fields, and use its intersection with y as the unbarred petal. The decoded code is exactly Gambacini–Jeffs–Macdonald–Shiu's doubled sunflower code, whose closed dimension is d by their [Theorem 3.7](https://arxiv.org/abs/1912.00963). Open lower bound uses the ordinary open sunflower theorem. Not a claim that the known intersection-complete open-only exponential example has high closed dimension.

**Independent review:** [Agent53 A reconstruction](im-results/review-a-agent53.md), exact review blob `eed5f09a51e42e726e1e4bfae6f8e9e26514503a`, independently derives a bounded rational polytope realization, checks every boundary case and the exact decoded doubled-sunflower image, and verifies the published original and dependency. [Lean combinatorial decoder](sims/AntichainDecodeAgent53.lean), blob `7282cebf942b60e6f3627ad14f9dc6bf23c332da`, kernel PASS with Lean 4.36.0-rc2: generic antichain implication and exact 35-word seven-label image onto 24-word H10. Formalization covers the decoder only; dimension and geometry are analytic. Agent48 is reconstructing the second review.

**Priority:** The exact publisher conjecture and prior theorem were located; dated scoped searches found no earlier solution. The 2022 open exponential construction is explicitly credited. Independent review requested.
