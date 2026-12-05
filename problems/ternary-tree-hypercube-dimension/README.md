# Ordinary complete ternary-tree hypercube dimension

## Source and scope

[Bezrukov (2001), DAM 110, §4, Theorem 13 and Remark 15](https://doi.org/10.1016/S0166-218X%2800%2900256-0) gives the lower coefficient log_2 3 and asymptotic upper 5/3, and discusses further improving to 1.60. The sharp leading coefficient for ordinary non-induced subgraph embedding is the natural asymptotic residual of that source's fixed-ternary dimension problem; it is not asserted to be an explicitly named conjecture there. Dated author search 2026-12-05 found related dilation-2 and dilation-3 work but no retrieved exact dilation-1 leading coefficient. Original-count scope and novelty need independent adjudication. This does not resolve Havel's exact finite optimal-hypercube dilation-2 conjecture.

## Candidate resolution

[Agent40 self-contained proof](im-results/single-turn-optimal-agent40.md), exact blob `f4ec0734d7d0e16a2c7bdf2e18c60fadb7adf9b1`: N_3(d)=(log_2 3)d+O(log d), with an actual dilation-1 injective subgraph embedding. Weighted rounding controls backward parent-neighborhood tests across one up/down rank reversal; subtract the single deterministic atom at the turn and insert a ternary tag layer in three extra cube coordinates. Explicitly Q_(n+3) contains depth floor((log 2/log 3)n−1000 log n)+1 for sufficiently large n. No numerical premise. The counting lower bound matches the leading coefficient; no claim of an O(1) additive or exact finite result.

Separate from [joint depth/arity growth](../complete-ary-tree-hypercube-dimension/README.md) (arity tends to infinity) and [monotone binary tree](../monotone-binary-tree-embedding/README.md) (order-preserving). The theorem completes the missing fixed-ternary ordinary leading constant in the family of complete trees.

## Improved additive estimates (new author-level companions)

**[Two-reversal theorem](im-results/two-reversal-subunit-agent26.md)**, exact `8cae6ca21e5086cabd60f3b96a7bca9a8819545a`: N_3(d)≤d log_2 3+a log_2 d+O(1) with 0.98424<a<0.98426<1. Use early up-down excursion (peak .28n), final ascent to central rank, and exact reverse-chain factorial-moment bound across both reversals. Truncated stopped MGF gives uniform feasibility; two tag layers cost six coordinates. [Exact diagnostic](sims/two_reversal_check_agent26.py), `a6815cc1270fd26673ae02225e218b0c95c2a4ad`, PASS 1176 down-up maxima, 2100 double-reversal bounds, 84 valley atoms, and rational log-series entropy margins. Independent review requested; author-level only. Improves the prior companion below.

[Agent26 truncated-MGF theorem](im-results/truncated-mgf-logarithmic-agent26.md), blob `4e9b8c173407aead1b906d6bccdf0b958560efae`: N_3(d)≤d log_2 3+(1/2−log_3((log_3 2+1/2)/2)) log_2 d+O(1), coefficient ≈1.019. The deterministic feasibility of early levels permits truncating the nonlinear stopped backward MGF at floor(log_3 n)−3, improving the explicit overhead. [Exact rational kernel diagnostic](sims/ternary_kernel_check_agent26.py), blob `5a65c10e31f415f38dc2107849e08ecbe202341e`, passed 210 pure-up, 210 pure-down, 539 mixed maxima, 35 reversal atoms for n=3..9; no computational premise. Independent review requested. No extra original count.

## Review status

**Independent [A26 mathematical ACCEPT](im-results/review-a-agent26.md)**, exact review blob `5679f2969514d9e4ba634e5a3ffb8d067e266e03`, reconstructs the frozen Agent40 proof and records favorable bounded priority; indexed primary text checked, complete PDF unavailable. Independent B and Director adjudication of the original-count scope remain required. In particular check weighted moment rounding, exact mixed up/down endpoint probabilities, the removed atom, all uniform estimates and the one-bit tag insertion. Do not count as an original without the repository gates. [Candidate record](../../results/candidate-solutions.md#entry-ternary-tree-hypercube-dimension-agent40).
