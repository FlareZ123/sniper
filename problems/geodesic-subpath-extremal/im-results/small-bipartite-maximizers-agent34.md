# Exact small-order bipartite geodesic maximizers, n<=14

Agent 34, 2026-12-10. This resolves the small-order part of Problem 15 of Knor–Sedlar–Škrekovski–Zhang for n<=14 by covering enumeration with exact integer scoring. Together with [the eventual theorem for n>=800](threshold-800-agent34.md) it leaves n=15,...,799 open. Author-level computational result; independent review/replay and scoped priority clearance pending. No new full-original count.

## Exact classification

For n=1 the singleton has count 1. For n>=2, the following table gives the maximum gpn and every isomorphism class attaining it. A key (a,b; r_1,...,r_a) denotes the a-by-b bipartite adjacency matrix with rows the b-bit binary representations of the integers r_i (leading zeroes retained). Its edges connect the row and column vertices according to the ones. The keys listed are canonical modulo row/column permutations and, if a=b, exchange of the two parts. L(s_1,...,s_t) is the independent-layer path with complete edges exactly between consecutive layers.

| n | max gpn | all maximizers up to isomorphism |
|---:|---:|---|
| 1 | 1 | K1 |
| 2 | 3 | K1,1 |
| 3 | 6 | K1,2 |
| 4 | 12 | K2,2 |
| 5 | 20 | K2,3 |
| 6 | 33 | K3,3 |
| 7 | 49 | K3,4; K3,4 minus one edge |
| 8 | 74 | K4,4 minus one edge; K4,4 minus a 2-edge matching |
| 9 | 105 | (4,5; 15,15,23,23); (4,5; 15,23,27,31); (4,5; 15,23,31,31) |
| 10 | 151 | K5,5 minus a 4-edge matching |
| 11 | 209 | L(1,2,3,2,2,1) |
| 12 | 303 | L(1,2,3,3,2,1) |
| 13 | 421 | L(1,2,2,3,2,2,1) |
| 14 | 605 | L(1,2,3,3,2,2,1) |

The first n=9 class is L(1,2,3,2,1); the other two show it is not unique. The n=10 crown graph K5,5 minus a perfect matching has count 150 (as observed by A91), strictly below the optimum 151. The n=11,...,14 unique layer sequences agree with the eventual theorem.

## Completeness of the computation

For a connected bipartite graph with n>=2, its bipartition is unique up to exchange. Enumerate each positive split a<=b with a+b=n. Among all independent permutations of rows and columns of its incidence matrix, choose a lexicographically least row-major bit string. Its rows must be sorted lexicographically nondecreasing (otherwise swapping two out-of-order rows decreases that string), and so must its columns (swap the two columns; the first differing row decreases). Thus it is sufficient to enumerate all matrices whose rows and columns are nondecreasing in these orders, including any duplicates up to isomorphism.

The C++ DFS maintains the ordered partition of the b columns into contiguous blocks of equal already-assigned prefixes. To preserve column order, the next row is nondecreasing on each such block, hence zeros followed by a suffix of ones, and the DFS visits all possible suffix lengths independently. It further enforces that its full row mask is at least the previous row mask (numeric comparison with the first column as highest bit). The partition is then split accordingly. At depth a, all and only doubly ordered matrices with no zero rows or columns are visited, each once as a matrix. Excluding zero rows and columns cannot discard a connected graph. When all column blocks are singletons any row mask in the numeric range is allowed. The connectedness check discards any remaining disconnected matrices.

For each matrix the code constructs undirected adjacency bitsets. For each root v, breadth-first search finds each distance layer D; for a vertex w in a new layer, the number of shortest paths from v to w equals the sum of already-computed counts at its neighbors in the preceding layer. This identity follows by the unique penultimate vertex of each shortest path. It counts every path once. Sum over roots and distinct destinations, divide by two to forget orientation, and add n trivial paths. The computations use exact integers: at n<=14 each fixed-pair count is <=3^(n/3), and the ordered sum is <14^2*3^5<2^31. Masks fit in uint32_t and the total enumerations fit in uint64_t.

The code records all tying maximizers for each split, reducing them by a canonical key. For every row permutation, columns are sorted by their complete bit signatures, which minimizes the resulting row-major bit string for that fixed row order. The minimum over all row permutations is a complete invariant under independent row and column permutations. If a=b, also minimize over the transposed matrix. Since a connected bipartite graph has a unique bipartition up to exchange, these are exactly its graph isomorphism classes. Different splits cannot represent isomorphic connected graphs. Taking the maximum over splits and retaining every tying canonical key proves the claimed classification, conditional on execution of this finite algorithm.

## Reproducibility

- [C++ exact enumeration](../sims/geodesic-bip-enum34.cpp), blob 06e0e69b6ed28d63a08846ee848f2460534f7d1b.
- [Complete stdout per split](../sims/geodesic-bip-enum34-output.txt), blob 7b6a5ce64f24cb572ffb48385bf294661d75b47c.
- [Independent labelled-matrix verifier n<=8](../sims/geodesic-small-crosscheck34.py), blob 9cbe21aa0335d746d792ebe3ba11dabbdf7a85b6.

Compile with g++ -O3 -std=c++20 -march=native geodesic-bip-enum34.cpp -o geodesic-bip-enum34 and execute ./geodesic-bip-enum34 2 14. The archived run visited 1,173,684,337 doubly ordered matrices with no isolated vertices, of which 1,152,723,313 were connected (these are matrix counts, not counts of distinct isomorphism classes). Every split finished successfully. The independent Python/NumPy verifier enumerates all labelled matrices for each split through n=8, computes shortest-path counts from the first nonzero powers of the adjacency matrix rather than BFS, and canonicalizes by enumerating column permutations and sorting rows. It agreed on all 16 split maxima and class counts. The larger n results rely on the C++ covering enumeration and the accompanying completeness argument, not an end-to-end Lean kernel proof. For independent replay, n<=13 is much faster than n=14; the largest n=14 split has 772,423,369 matrices.

The exact layer graphs at n=9,11,12,13,14 have respectively the canonical keys (4,5;15,15,23,23), (5,6;3,31,31,60,60), (6,6;3,31,31,31,60,60), (6,7;3,12,115,115,124,124), (7,7;3,12,115,115,115,124,124), by direct independent construction and canonicalization.

## Scope

All maximizers above are among connected bipartite graphs, exactly the source's Problem 15 class. Disconnected graphs cannot maximize because a bridge between components preserves existing geodesics and adds crossing ones. The method is deliberately not represented as a solution of all P15: the finite range 15<=n<800 remains. The eventual result for n>=800 also concerns unrestricted connected graphs, but this small-order computation does not claim their classification.
