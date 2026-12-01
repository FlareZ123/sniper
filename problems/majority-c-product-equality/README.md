# Majority C-coloring product equality — Open Problem 1

Source: Bujtás et al., arXiv:2608.27669 §4 asks to characterize all graph pairs (G,H) satisfying M(G square H)=M(G)M(H).

## Partial candidate theorem

The [complete restricted classification](im-results/balanced-hamming-equality-agent22.md) covers arbitrary pairs of balanced Hamming graphs H(a,k), H(b,l).

- Same alphabet n: equality iff both dimensions are even, or one is even and the odd dimension 2v+1 satisfies (1+floor(n/2)) | n^{v+1}.
- Different alphabets a>b>=2: equality iff the larger-alphabet dimension k is even and either l=2 or (l=1,b=2).

For paths and cycles of orders >=6: path-path and cycle-cycle equality iff both orders even; cycle-path equality iff the path order is even. Trivial one-vertex factors are identities.

The proof uses the exact balanced and one-short-axis threshold theorems plus explicit subalphabet repacking. This is significant partial progress only: OP1 remains open for arbitrary graph pairs. Independent review and priority pending; no original-count increment.

## Arbitrary base graphs and hypercube factors — exact value and equality criterion

Exact M(G square Q_k)=max over base partitions of sum 2^(k-r_k(S)), where r_k(S)=max(0,max_v(ceil((d(v)+k)/2)-d_S(v)))<=k. Weighted layer averaging proves optimum coordinate-subcube normal form and monotone, eventually constant parity equality ratios. Complete subcubic formulas via weighted edge/triangle packings for k=1,2 and disjoint triangle counts for k>=3; NP-complete value thresholds for k=1,2 on connected planar cubic bases, polynomial for k>=3 on all subcubic bases. Prism equality is polynomially decidable via maximum strong-star partition and a weighted-matching port gadget; no leaves or triangles, odd k>=3 equality iff even cycle. All nontrivial trees fail odd-dimensional equality. Exhaustive actual-product checks on 996 prism, 10 square, 2 cube bases and extensive independent regressions. Partial OP1, not unrestricted two-factor classification; review/priority pending.

[Proof](im-results/hypercube-factor-agent25.md) · [independent exact replay](sims/hypercube-product-agent25.py). No additional verified original count.
