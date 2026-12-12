# Schmidt–Tura–Lazzarin: synthesis and enumeration of integer-index threshold graphs

**Status:** Complete candidate (enumeration formulation); awaiting two independent mathematical reviews and source/literature decision.

**Original:** D. R. Schmidt, F. C. Tura and J. R. Lazzarin, *On the inverse problem for integer indices in threshold graphs*, Comput. Appl. Math. 46:8, DOI [10.1007/s40314-026-03872-5](https://doi.org/10.1007/s40314-026-03872-5), §6 future-work item (2), Synthesis and Enumeration Problem. The article asks for characterization or enumeration of all threshold graphs of prescribed integer adjacency index and for generating functions or bounds. We address connected graphs of positive integer adjacency index k, not the full-spectrum integrality problem or sharp asymptotic counts.

**Candidate:** Exact canonical-word recurrence with no duplicates, depth at most k, and square-weighted inequality sum i²a_i <= k(k+1)(k-c) for nonterminal blocks. At most k exp(4k+1) nodes; singly exponential bit-time generation of the full fiber and generating polynomial by order, number of dominating vertices and size. An independent forward Schur-complement recurrence gives the same set. A divisibility lower family contains at least 2^(d-2) graphs whenever 2<=d<=k and lcm(1,...,d) divides k(k+1).

- [Proof](im-results/fiber-enumeration-agent62.md), exact blob `68c86288216044ec633ca9be81cdafba627bfeb2`.
- [Exact replay](sims/integer_fiber.py), blob `937a5d2157adde3b4b49915cfac3508320760b98`; default through k=10, independent forward and reverse generators and direct rational LDL enumeration through k=3.
- [Lean kernel check](sims/ThresholdFiber.lean), blob `350d3115b37cdf26673206f6e8ba0fcb49fc5d45`; first six counts, no axioms. General proof in manuscript, not fully Lean-formalized.
- [Result record](../../results/records/schmidt-tura-lazzarin-integer-threshold-fibers.md).

Scoped source/literature search found no matching all-fiber complexity result; independent review and priority clearance pending. Acknowledgment: source already gives integer-index recognition/synthesis tests and examples; our claim is the full-fiber construction and the complexity/generating-function theorem.
