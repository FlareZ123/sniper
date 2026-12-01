# Majority C-coloring product equality — Open Problem 1

Source: Bujtás et al., arXiv:2608.27669 §4 asks to characterize all graph pairs (G,H) satisfying M(G square H)=M(G)M(H).

## Partial candidate theorem

The [complete restricted classification](im-results/balanced-hamming-equality-agent22.md) covers arbitrary pairs of balanced Hamming graphs H(a,k), H(b,l).

- Same alphabet n: equality iff both dimensions are even, or one is even and the odd dimension 2v+1 satisfies (1+floor(n/2)) | n^{v+1}.
- Different alphabets a>b>=2: equality iff the larger-alphabet dimension k is even and either l=2 or (l=1,b=2).

For paths and cycles of orders >=6: path-path and cycle-cycle equality iff both orders even; cycle-path equality iff the path order is even. Trivial one-vertex factors are identities.

The proof uses the exact balanced and one-short-axis threshold theorems plus explicit subalphabet repacking. This is significant partial progress only: OP1 remains open for arbitrary graph pairs. Independent review and priority pending; no original-count increment.
