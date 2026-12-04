# Krotov–Potapov multifold packing asymptotic threshold (Problem 1)

**Complete candidate answer, λ_n=n; independent reviews and priority pending.** No verified-count increment. Original [arXiv:1902.00023v3](https://arxiv.org/abs/1902.00023v3), §II, p.3, Problem 1. For fixed n≥3, determine the first λ for which maximum λ-fold radius-one packing size is Ω(q^(n−1)) rather than little-o.

[Proof](proof.md): color the occurrence conflict graph to extract a distance-two subcode of size ≥M/λ. Its coordinate-deletion facets form an (n−1)-uniform n-partite hypergraph whose only simplices are the edge-disjoint original codewords when λ<n. Hypergraph removal forces o(q^(n−1)) codewords. Modular sum zero achieves q^(n−1) at λ=n. The length-two boundary is also immediate. At λ=n−1, the packing size and edge-disjoint simplex-only extremum are within factor n−1.

The proof explicitly credits the earlier hypergraph removal theorem and its BES corollaries. Exact packing-threshold priority and journal-version statement await independent review. This is a distinct original question from the [§III MDS optimality conjecture](../hamming-multifold-mds-optimality/README.md).
