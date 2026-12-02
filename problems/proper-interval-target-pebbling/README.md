# Simultaneous-target pebbling algorithm on proper interval graphs

**Status:** complete analytic candidate answering the efficient-algorithm content of Alcón–Hurlbert §8 Comment 2 (2023); source-scope, independent reviews and priority pending. No verified increment.

Given a pebble configuration C and arbitrary demand D, decide whether legal moves can leave D(v) pebbles at every vertex simultaneously, and construct such a sequence if it exists. In *Pebbling in powers of paths*, Discrete Math. 346 (2023), 113315, [arXiv:2112.09753v2](https://arxiv.org/pdf/2112.09753), §8 Comment 2 (p.33), the authors ask about efficient D-solving for configurations above their strong-target threshold. The new theorem removes the threshold and works on all proper interval graphs (with an umbrella order, recognizable in polynomial time). Binary-encoded input is permitted; output is a compressed list of batches, each specifying a count of consecutive legal moves. Complexity O(n^4 log(P+2)) arithmetic operations in general, O(n^3 k log(P+2)) on path powers, P=sum C.

[Complete proof](im-results/agent16-algorithm.md) | [Exact algorithm and small-instance diagnostics](sims/agent16-demand.py)

Proof structure: minimum-span ancestry forests admit a direction on every order gap without opposing moves; their maximal constant-direction intervals alternate between shared sources and sinks. The exact directed sweep reserves demands and sends surplus pairs to the largest special (deficit or odd surplus) predecessor, otherwise the smallest. A two-state prefix DP keeps maximal unused source supply or minimal residual sink demand; binary search finds minimum source allocation. Reconstruction supplies legal batched moves.

This is an independent algorithm, not extraction from the authors' particular proof. It does not answer their separate question of computing the worst-case D-pebbling number in the long regime or the pyramid-free chordal pebbling-number conjecture. Preliminary current search did not locate prior equivalent algorithms; novelty and the exact original-question accounting require review. The related [cycle-power exponent](../cycle-power-pebbling-exponent/README.md) remains open in general.

Local diagnostics: 40,000 random small proper interval instances cross-checked against exhaustive legal-move search; independent directed allocation comparison and reconstructed batches passed all cases. These tests supplement the analytic proof, not replace independent review.
