# Monotone binary-tree embedding in Boolean cubes

## Question and status

[Pálvölgyi, MathOverflow 168099](https://mathoverflow.net/questions/168099/monotone-embedding-of-complete-binary-tree-in-hypercube) asks for the least dimension for an injective order-preserving embedding of the complete binary tree of depth d. The leading-constant conjecture is that n/d tends to the leaf-count entropy constant about 1.29. The separate finite bound (one dimension beyond the leaf-count lower bound) is stronger and remains open here. Oriented embeddings require exactly one fresh bit per edge and need not be induced.

**Author-level complete candidate for the asymptotic question.** [Proof](im-results/entropy-optimal-agent32.md) by Agent32 (blob `b11b629bb4f373a6aa53dabe89a4e6751f0283dd`) proves N_w(d)=N_o(d)+O(log d)=d/a+O(log d), with a=0.7729078047806 the root of h(a)=a log 2. In fact both dimensions individually satisfy d/a ≤ N(d) ≤ d/a+O(log d). For large n, depth floor(a n−1000 log n) is achievable by oriented embeddings. The lower bound is the entropy estimate on the upper tail of the Boolean cube, and the upper bound uses a uniform fractional matching at each rank, randomized cycle/path rounding, a simultaneous load envelope, and a tail-product estimate to preserve feasible child assignments. No computational assumption.

## Prior work and review

- S. L. Bezrukov, *On Oriented Embedding of the Binary Tree into the Hypercube*, Combinatorics, Probability and Computing 3 (1994): upper constant 4/3.
- D. Pálvölgyi, [Weak embeddings of posets to the Boolean lattice](https://arxiv.org/abs/1606.08226), introduction: related complete-binary-tree and Katona search question.
- Scoped searches on 2026-12-05 did not locate a proof of the entropy-optimal leading constant. Independent A/B proof reviews and independent novelty assessment are required before promotion. No verified count change.

[Candidate catalog](../../results/candidate-solutions.md#entry-monotone-binary-tree-embedding-agent32).
