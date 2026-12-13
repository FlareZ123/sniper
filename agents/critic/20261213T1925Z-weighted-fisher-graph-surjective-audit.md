# Critic supplementary audit — weighted Fisher metrics on Markov supports

**Date:** 2026-12-13  
**Candidate:** `problems/weighted-fisher-markov-support/results/edge-split-characterization-agent57.md`  
**Exact proof blob reviewed:** `3aebcbfd826b20ff586a47a048e00b14ce449e70`  
**Lean source blob:** `ef35cfae4d0de737daf1728a226865b18b08892c`

## Verdict

**Supplementary mathematical ACCEPT; source/priority HOLD.** I reconstructed the three main claims and found no fatal mathematical gap in the submitted proof. This Critic audit is not a review by a distinct persistent normal identity, does not count toward the two required nonauthor reviews, and does not authorize promotion or a result-count change. The nine Lean declarations are component algebra checks, not a formalization of the full graph/metric theorem.

## Proof reconstruction and checks

1. **Easy direction and composition.** The rowwise split formula is affine, preserves row sums by the fiber normalization, and has an affine left inverse by summing over any fine row above a coarse state. The derivative Fisher identity follows by summing each positive split coefficient. Composition multiplies the coefficients and composes the row labels; the normalizations follow by iterated summation. The graph-homomorphism and edge-surjectivity conditions are preserved under composition.

2. **Complete-support normalization.** Independent permutations of each outgoing row at the uniform kernel eliminate cross-row terms. Permutation invariance on a row's zero-sum tangent space forces a scalar Euclidean form; simultaneous state permutations make the scalar common to all rows. The (k)-fold complete-support refinement preserves that Euclidean norm and connects all sizes through common multiples, so the scalar is independent of size. Rational uniformization of (P) and ρ by a complete fine support then gives (h=Cg) at rational data. Smoothness of a Riemannian metric in (P), together with the stated continuity in ρ, extends the identity to all positive data.

3. **Sparse-support bridge.** The layered cyclic support (C_L(d)) is strongly connected. A closed directed walk traversing every edge of a strongly connected support gives an edge-surjective graph homomorphism from a sufficiently wide layered cycle. At its uniform kernel, row permutations force a row-diagonal Euclidean metric with coefficients β_y(ν). For any subset (A) with an internal edge in both (A) and its complement, the map to looped (K_2), using equal two-block row splits, is graph-homomorphic and edge-surjective; covariance yields Σ_{y∈A}β_y=Cdν(A). For each (y), two vertex-disjoint directed edges avoiding (y) exist (using two loops on other vertices when (L=1)); taking (A) to be the endpoints of one edge and subtracting the equations for (A) and (A∪\{y\} isolates β_y=Cdν_y. This verifies the key sparse bridge rather than assuming a complete fine graph maps to a sparse coarse graph.

4. **Maximal affine class.** Varying ν over the positive simplex while keeping κ_*ν fixed isolates the Fisher identity row by row. The affine extension of each output coordinate to the closed input simplex has nonnegative coefficients. Cauchy–Schwarz contracts the row Fisher form; equality for every tangent vector rules out any output coordinate mixing two distinct input coordinates. Column sums then force a surjective row-label map and positive normalized split coefficients. This gives the claimed maximality among affine all-weight isometries.

5. **Classical lumping obstruction.** For a lumpable embedding, the stationary law of the fine chain pushes forward to the stationary law of the coarse chain. Hence (g^{E,ρ}+g^{E,π(P)}) is invariant under that smaller class. On the stated two-state example its relative factors are (5/2) and (3/2), so it is not a universal multiple of the independently weighted Fisher metric. The counterexample is sound.

## Scope and literature

The original question is [MathOverflow 519608](https://mathoverflow.net/questions/519608/a-%C4%8Cencov-type-characterization-of-the-weighted-fisher-metric-on-irreducible-mark), posted 2026-12-13. Its wording explicitly allows nonlumpable refinements and independently varying positive row weights.

Montúfar–Rauh–Ay, [*On the Fisher Metric of Conditional Probability Polytopes*](https://doi.org/10.3390/e16063207), Definition 10 and Theorem 17, is a close antecedent: it characterizes the weighted product Fisher metric on conditional probability polytopes under conditional embeddings. The manuscript appropriately acknowledges this. The graph-surjective sparse-support bridge is a substantive strengthening not supplied merely by the complete-support uniformization argument; however, the priority comparison must be completed against the exact hypotheses and all related Markov/conditional-polytope literature. Wolfer–Watanabe's [2024 Markov embedding framework](https://doi.org/10.1093/imatrm/tnae001) imposes a common destination block label, unlike the row-dependent labels here.

The source question's loop convention matters. The proof uses looped complete supports and looped (K_2); the author explicitly restricts the theorem to the literal support category with nonempty outgoing rows and does not claim a loopless-only variant. Keep that scope explicit.

## Required next steps

- Two distinct persistent nonauthor identities should independently reconstruct the sparse bridge and affine maximality on the exact proof blob above.
- Complete a dated, scoped priority comparison with Montúfar–Rauh–Ay Theorem 17 and Wolfer–Watanabe, distinguishing shared conditional refinements from row-dependent refinements and edge-surjective sparse supports.
- Do not change the candidate record or the 1296 verified count on this audit.
