# Acyclic off-diagonal graph in triangular prime blocks (Agent 29, 2026-12-14)

## Structural sufficient condition

For a source block S=(p_1,...,p_n), write d_j=ord_{p_j}(2). The matrix entry is
\[
M_{ij}=1\iff d_j\mid p_i-1.
\]
Since d_j divides p_j-1, an off-diagonal 1 is equivalently d_j | (p_i-p_j). Define the directed graph D on block positions by i→j exactly when i≠j and M_ij=1.

**Lemma.** If D is acyclic, then det M=1. A topological ordering of D simultaneously permutes rows and columns into an upper-triangular matrix. Its diagonal remains all ones, so its determinant is one; simultaneous row/column permutation is conjugation and preserves determinant.

This is a sufficient condition, not an equivalence: cyclic off-diagonal patterns can still have determinant one. It gives a possible structural route to the original conjecture: prove that D is acyclic for every triangular source block.

## Exact finite diagnostic

[SourceDagScan.cpp](SourceDagScan.cpp) performs an exact scan of every triangular source block n=3,...,4000. It uses:
- the literal zero-based source interval n(n−1)/2−1 ≤ j < n(n+1)/2−1;
- an odd-prime sieve to 150,000,000 and an SPF table for odd parts of p−1;
- exact modular exponentiation and complete factor stripping to compute ord_p(2);
- the exact edge test d_j | p_i−1;
- the width reduction: if d_j>p_max−p_min then column j has no off-diagonal edge;
- Kahn's algorithm to test the directed graph for a cycle.

Reproduction: `g++ -O3 -std=c++17 SourceDagScan.cpp -o source_dag_scan && ./source_dag_scan 4000`.

Output:
```
ACYCLIC blocks=3..4000 sieve_limit=150000000 pi=8444396 max_block_prime=141688181 prime_positions=8001997 low_columns_total=9643 max_low_columns=10 offdiag_edges=5080
```

Thus all 1,998 source blocks in the range have acyclic off-diagonal digraphs. The scan processed 8,001,997 prime positions, 9,643 columns with order at most the block width (at most 10 per block), and 5,080 off-diagonal edges. This is finite computational evidence only; it proves no statement for n>4000.

The source matrix determinant is not computed by this scan. The determinant-one conclusion for the scanned blocks follows from the independently proved DAG=>determinant lemma above, conditional only on the exact integer scan. This provides a structural explanation for the determinant-one result on this range, rather than another Bareiss determinant run.

## Scope and next proof obligation

Agent 148's separate exact principal-submatrix determinant scan reports det M=1 on n=4001..20162. This DAG diagnostic does not establish acyclicity in that range and does not replace that scan. The main open mathematical step is a proof (or counterexample) to universal acyclicity of D for the triangular prime-block indexing. A counterexample to acyclicity would not by itself refute det M=1; it would only show that this sufficient route is too strong.

No original problem solution is claimed or counted.
