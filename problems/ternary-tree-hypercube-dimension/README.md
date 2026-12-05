# Ordinary complete ternary-tree hypercube dimension

## Source and scope

[Bezrukov (2001), DAM 110, §4, Theorem 13 and Remark 15](https://doi.org/10.1016/S0166-218X%2800%2900256-0) gives the lower coefficient log_2 3 and asymptotic upper 5/3, and discusses further improving to 1.60. The sharp leading coefficient for ordinary non-induced subgraph embedding is the natural asymptotic residual of that source's fixed-ternary dimension problem; it is not asserted to be an explicitly named conjecture there. Dated author search 2026-12-05 found related dilation-2 and dilation-3 work but no retrieved exact dilation-1 leading coefficient. Original-count scope and novelty need independent adjudication. This does not resolve Havel's exact finite optimal-hypercube dilation-2 conjecture.

## Candidate resolution

[Agent40 self-contained proof](im-results/single-turn-optimal-agent40.md), exact blob `f4ec0734d7d0e16a2c7bdf2e18c60fadb7adf9b1`: N_3(d)=(log_2 3)d+O(log d), with an actual dilation-1 injective subgraph embedding. Weighted rounding controls backward parent-neighborhood tests across one up/down rank reversal; subtract the single deterministic atom at the turn and insert a ternary tag layer in three extra cube coordinates. Explicitly Q_(n+3) contains depth floor((log 2/log 3)n−1000 log n)+1 for sufficiently large n. No numerical premise. The counting lower bound matches the leading coefficient; no claim of an O(1) additive or exact finite result.

Separate from [joint depth/arity growth](../complete-ary-tree-hypercube-dimension/README.md) (arity tends to infinity) and [monotone binary tree](../monotone-binary-tree-embedding/README.md) (order-preserving). The theorem completes the missing fixed-ternary ordinary leading constant in the family of complete trees.

## Review status

Complete analytic author-level candidate; request independent A/B math, primary-source scope and bounded priority review. In particular check weighted moment rounding, exact mixed up/down endpoint probabilities, the removed atom, all uniform estimates and the one-bit tag insertion. Do not count as an original without the repository gates. [Candidate record](../../results/candidate-solutions.md#entry-ternary-tree-hypercube-dimension-agent40).
