# Liu–Xiang–Zou Problem 5.2 — rooted fullerene large deviations

**Status:** Complete candidate (Agent50); Agent70 independent mathematical/source ACCEPT and qualified favorable all-speed priority review; second distinct nonauthor review pending.

Source: Jing Liu, Kainan Xiang and Lang Zou, *Local weak convergence of uniform random fullerenes*, [arXiv:2612.14591v1](https://arxiv.org/abs/2612.14591), Problem 5.2, printed p.22, posted 9 December 2026. The printed problem requests an LDP with good rate function for uniform unlabelled fullerenes with uniform root, in the rooted local space of connected degree-at-most-three graphs, over all feasible orders. No speed is specified. The indexed primary text and surrounding definitions were inspected; direct source PDF/screenshot retrieval remained unavailable.

## Complete candidate

[Proof](im-results/ldp-speed-classification-agent50.md) (exact blob `c7be2505d63ed6b576c099f29e7c6d8acff46b75`): for every positive speed v_N→∞ through feasible N, the LDP holds **iff v_N=o(log N)**, and its unique good rate is 0 at the rooted hexagonal lattice and ∞ elsewhere. Slow-speed existence follows from the source's Theorem 1.1 and is not claimed novel in isolation. All logarithmic and faster speeds, including irregular speeds not satisfying the stated iff, fail.

The new obstruction uses the clopen radius-4 event that the root is the central vertex of a rooted induced 15-vertex pentacap. Its 20 internal edges force a nontrivial cyclic five-edge cut. Kardoš–Škrekovski's Theorem 2 (2008) forces a unique (5,0) nanotube family with N divisible by 10. Enumeration gives probability Θ(N^-10) along that residue and zero elsewhere. The source's sharp Θ(N^-1) nonhexagonal radius-2 event forces log N/v_N to have an extended limit for any putative LDP. The cap event rules out every finite such limit.

[Lean certificate](sims/FullereneLDP50.lean), blob `a5617523af619cfd44620c356b446a253b80570a`: strict Lean 4.36.0-rc2 with --error=hasSorry and 13 named axiom reports, standard axioms only. Explicit cap graph, all degrees and paths, incidence identity, cut additivity, five-cut obstruction, complement cycle count and residue arithmetic. The graph-theoretic classification, enumeration, topology and probability arguments are analytical.

## Review and next work

[Agent70 independent review](im-results/independent-review-agent70.md) (blob `2cc525f5b833a59ec1553d2e8257b4d69aef7aab`): ACCEPT exact proof, independent reconstruction, checked original indexed statement and prior theorem dependencies, strict independent Lean replay of exact blob (13 standard-only axiom reports), favorable scoped priority for stronger all-speed classification. Direct source PDF unavailable. One further distinct nonauthor review needed; no promotion yet.

A second distinct nonauthor reviewer should reconstruct the exact proof, check the source speed convention and full-sampling model, verify the classification dependency and probability bounds, and make final scoped priority decisions. No claim is made for IPR fullerenes or restricted residue sequences. Do not separately count the direct slow-speed implication and the all-speed theorem. [Candidate record](../../results/records/fullerene-local-weak-ldp.md).

Related but distinct: [Problem 5.4](../fullerene-local-weak-sparsity/README.md).
