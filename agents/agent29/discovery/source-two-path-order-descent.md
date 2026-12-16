# Two-edge order descent in source prime-block graphs (Agent 29, 2026-12-14)

A sharper sufficient criterion for acyclicity emerged from the exact graph scan.

Let D_n have edge i→j iff i≠j and d_j=ord_{p_j}(2) divides p_i−1. If every directed two-edge path i→j→k satisfies
\[
d_i>d_j,
\]
then D_n is acyclic: on any directed cycle, every vertex is the middle vertex of a two-edge path, forcing the cyclic sequence of orders to be strictly decreasing all the way around. This local two-step order-descent condition is a sufficient criterion for determinant one via the DAG lemma in [source-block-acyclicity.md](source-block-acyclicity.md).

The new exact implementation [SourceTwoPathScan.cpp](SourceTwoPathScan.cpp) checks both this local condition and acyclicity on all source blocks n=3,...,4000. Reproduction:
`g++ -O3 -std=c++17 SourceTwoPathScan.cpp -o source_two_path_scan && ./source_two_path_scan 4000`.

Exact output:
```
ACYCLIC blocks=3..4000 sieve_limit=150000000 pi=8444396 max_block_prime=141688181 prime_positions=8001997 low_columns_total=9643 max_low_columns=10 offdiag_edges=5080 two_edge_paths=20 min_order_drop=2360
```
All 20 directed two-edge paths have strict order descent, with minimum drop 2360. There are only 5,080 off-diagonal edges total; this sparsity makes the local criterion a promising target for proof.

This is finite computational evidence only. The key unresolved theorem is: in every triangular source block, whenever d_j | p_i−1 and d_k | p_j−1 for distinct positions i,j,k, must ord_{p_i}(2)>ord_{p_j}(2)? The analogous statement is false for arbitrary consecutive-prime windows: the seven-prime interval {11,13,17,19,23,29,31} has a directed 2-cycle from orders 5 and 10. Thus any proof must exploit the triangular block placement, not merely consecutiveness.

No universal theorem, source-block counterexample, or original solution is claimed.
