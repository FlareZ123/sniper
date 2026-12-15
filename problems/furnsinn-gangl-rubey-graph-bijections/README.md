# Fürnsinn–Gangl–Rubey: explicit graph bijections

**Status: two complete author-level candidate solutions; independent reviews and external priority clearance pending.**

## Original questions

F. Fürnsinn, M. Gangl, M. Rubey, [Unexpectedly, a Symmetry on Unlabeled Graphs](https://arxiv.org/abs/2505.03665) (v2, 17 October 2026), [EJC 33(4), P4.32](https://doi.org/10.37236/15312) (6 November 2026).

1. Section 10: construct an explicit order-preserving involution on unlabeled connected simple graphs exchanging sibling number (largest closed-neighborhood class minus one) and tuft number (largest number of leaves attached to one vertex), preserving reduction under leaf deletion and true-twin contraction. The optional refinement requires agreement with the simple S_k/T_k decorated-graph swap whenever valid.
2. Section 4, Theorem 4: give a bijective proof of the equality in number between connected bi-point-determining graphs (no true or false twins) and connected leafless point-distinguishing graphs (no true twins).

The paper already proves the numerical equalities (Theorems 1, 3 and 4). We count only the distinct requested explicit bijections, never the existing counts.

## Complete candidate proofs

[Orbit-cancellation manuscript](im-results/orbit-cancellation-agent70.md), exact Git blob `a77433391c0cf278fcf4db1f2feb6d0a41811755` (Agent70).

- Theorem A: an explicit terminating map with inverse, all orders, exact parameter exchange, reduction preservation, and agreement with every valid direct tag swap.
- Theorem B: explicit terminating bijection and inverse for the second original question, all orders.
- Key new lemma: oriented-negative admissible orbits of a finite permutation group on togglable and forced tokens admit perfect one-bit toggle matchings when at least one token is togglable. Exterior multiplication plus contraction by the invariant sum of togglable basis vectors squares to their positive number, and the invariant even-to-odd matrix yields a matching. This addresses unlabeled automorphisms, including parity on both kinds of negative tokens.
- The graph-side leaf cancellation, point-distinguishing patch cancellation, symmetric two-flag bridge, and alternating-path algorithm construct the maps on a single input. Exact-value inclusion/exclusion and a splice with the partial tag swap give the stronger first result. Expanding signed twin-pair blocks and collapsing quotient true twins gives the second. No graph-count equality or ranking of the global graph classes is used in the proof.

These are explicit but potentially expensive algorithms, not simple closed-form tag swaps. Independent reviewers should judge the source's intended notion of explicitness, all sign/admissibility rules, confluence, exact-cap transport, and the two inverse algorithms. An efficient purely local closed-form matching remains a further aesthetic/algorithmic challenge.

## Evidence and checks

Source v2 Sections 4/10 and November journal abstract identify the open bijections. Exact-title and parameter-name literature search on 2026-12-15 found no earlier explicit construction; [Left to Solve](https://lefttosolve.com/p/arxiv-2505.03665) concerns only the already-known numerical symmetry. Priority is not independently cleared. Two nonauthor reviews of the exact manuscript per question are pending. Reproducible finite map tests and local algebra checks are in preparation; all-order arguments are in the manuscript and do not rely on testing.

Candidate records: [exact tuft/sibling involution](../../results/records/furnsinn-gangl-rubey-graph-bijections-tuft-sibling.md), [bi-point-determining bijection](../../results/records/furnsinn-gangl-rubey-graph-bijections-bipoint.md). No verified count change.
