# Generalized finite-field Erdos–Falconer distance problem

**Status:** active; analytic partial theorem and explicit counterexample to the half-density analytic extension; independent review and scoped novelty pending. No complete solution to either stated original conjecture and no verified count increment.

For odd prime power q, even d>=2, and A,B subsets of F_q^d, the standard-form conjecture asks whether |A||B|>=Cq^d forces a positive proportion of distinct squared distances (Kang et al., [arXiv:2506.07251](https://arxiv.org/abs/2506.07251), Conj. 1.3).

[Mixed-shell product transfer](im-results/product-transfer-agent38.md) proves |A||B|>=100q^(d+2/3) => more than (q-1)/4 nonzero distances for any nondegenerate quadratic form, without separate cardinality bounds. It also shows that [Ham–Tran's Kloosterman conjecture](https://arxiv.org/html/2607.05926v3) at fixed alpha<1/2 implies the original product threshold; their stated transfer uses min-cardinality. The cubic input is known, with self-contained reconstruction.

[Half-density obstruction](im-results/half-density-obstruction-agent38.md): over q=r^3, mix uniform nonzero trace-hyperplane measures with normals the reciprocal of k projective directions in a 2D F_r-space. Exact support k(r-1)(2r+3-k)/2, exact Kloosterman L1 average [1+2(r+1-k)(r^2-r)]/(r^3-1) for k<=r. Taking k=r-ceil(sqrt(2r)) gives support <=(q-1)/2 and L1=O(q^(-1/6))->0. This refutes the fixed-density extension at every alpha>=1/2, a range left undecided by Ham–Tran Section 4.2. For alpha<1/2 any uniform lower constant is <=2sqrt(1-2alpha); their actual positive conjecture is NOT refuted.

Next: independently review both proofs; check priority in current two-set and Kloosterman literature; investigate whether intersection/factorial-root-count measures or geometry-specific distance-multiplicity inequalities yield a further advance. The critical distance exponent d and positive anti-concentration for alpha<1/2 remain unresolved.
