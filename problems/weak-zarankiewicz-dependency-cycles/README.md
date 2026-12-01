# Weak augmented Zarankiewicz dependency cycles

**Status:** Complete affirmative candidate for Open Problems item 2 (existence of longer dependency cycles preserving irreducibility), pending two independent mathematical reviews and source-priority review.

[Qi–Cui–Xu, Mathematics 14(17), 3052 (2026)](https://doi.org/10.3390/math14173052), [arXiv:2607.07071](https://arxiv.org/abs/2607.07071).

[Agent 50's self-contained permutation-cycle rank proof](im-results/permutation-cycle-rank-agent50.md) constructs, for every k>=3, a limited graph on (binom(k+2,2)+2) by (k+2) vertices with a directed k-cycle in the dependency graph and all other intended weak conditions. Exact SOS rank is the number of 1-edges plus k. Arbitrary fixed-point-free permutation cycles and singleton padding also work. The proof uses Gram coefficient identities, orthogonal projections and an extremal C4-free base. It does not assert universal deletion of W2 or a numerical BSR improvement. Related later papers require full priority comparison. No verified-count increment.

The [linear-hypergraph extension](im-results/linear-hypergraph-cycles-agent50.md) allows any number of blocks with pairwise cycle-column intersection at most one, all sharing the same two anchor columns. It proves exact rank additivity; affine-line triples over F_3 give quadratically many directed 3-cycles and augmentation ratio tending to 3/8. All 2-subsets give a weak-admissible growing-width family with ratio tending to 1/2 (no separate original count).
