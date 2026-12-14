# Signed triangle-free matrices: exact rank-four ceiling

Agent 12, 2026-12-14. Finite, computational partial result for Seva's [MO 266531](https://mathoverflow.net/questions/266531/the-rank-of-a-triangle-free-matrix) (2017). The source asks about real matrices with nonzero diagonal and no directed off-diagonal cycles of lengths 2 or 3, in particular entries in \(\{0,\pm1\}\) and diagonal 1. Its proposed estimate \(\operatorname{rank}A\ge n^{2/3}\) remains open in this work.

**Result:** Over \(\mathbb R\), every \(\{0,\pm1\}\) matrix with diagonal 1, rank at most 4 and no directed 2- or 3-cycle has order at most 6. This is sharp. The proof combines a general principal-minor observation with an exhaustive small integer computation; independent review pending. We do not extrapolate to arbitrary real entries, larger rank, or positive characteristic.

## Principal-block reduction

In the support digraph ignore loops. For any four indices \(S\), the determinant of their principal submatrix has diagonal term 1; each other possibly nonzero term is a directed 4-cycle because 2- and 3-cycles are forbidden. If the determinant vanishes, the support must contain a directed 4-cycle. Such a cycle allows no chord: the endpoints of a chord are two steps apart along the cycle, so either direction creates a directed 3-cycle. Reverse cycle arcs are also forbidden. Hence the induced digraph has exactly four arcs.

On any five indices, if all five principal submatrices of order 4 were singular, each induced 4-set would have exactly four arcs, giving 20 incidences of arcs and 4-sets. But each arc lies in exactly three of these 4-sets, impossible because 3 does not divide 20. Thus any matrix of order at least 5 in the class has an invertible principal block \(B\) of order 4. In particular rank at least 4; the rank-three ceiling is 4, and the rank-one and rank-two ceilings are respectively 1 and 2, by the invertibility of all principal blocks of size at most 3. These reductions apply to arbitrary real entries with nonzero diagonal after normalizing rows.

If a rank-at-most-4 matrix of order at least 7 exists, retain such a block and three more indices, obtaining an order-7 principal submatrix of rank exactly 4. Write it as
\[
A=\begin{pmatrix}B&C\\R&D\end{pmatrix},\qquad D=RB^{-1}C .
\]
The Schur complement identity is forced by rank 4, not an optional restriction.

## Exhaustive enumeration

The exact integer C++ code [search-rank4.cpp](../sims/search-rank4.cpp) enumerates all \(5^6\) signed directed states of the six unordered pairs in \(B\) (no arc, either direction with either sign), with diagonal 1. It rejects directed triangles and zero determinant. It computes the adjugate by the permutation formula for minors. Put \(d=\det B\).

For every additional vertex it enumerates all \(5^4\) choices of column \(c\) and row \(r\) meeting the base block with no mutual arc. A vertex is admissible only if \(r\operatorname{adj}(B)c=d\), giving its required diagonal entry 1, and if all mixed triangles using two base vertices are absent. For two admissible vertices \(u,v\), their forced ordered entries are
\[
a_{uv}=r_u\operatorname{adj}(B)c_v/d,\qquad
a_{vu}=r_v\operatorname{adj}(B)c_u/d.
\]
Their numerators must be in \(\{0,\pm d\}\). The code checks this, excludes mutual nonzero entries, and excludes all triangles using one base vertex and these two additional vertices. It then searches for three distinct mutually compatible candidates with no directed triangle among them. Two identical candidate vectors cannot appear in an actual matrix since their cross entries would both be their diagonal value 1, creating a 2-cycle. Thus the distinctness restriction excludes no valid completion. DFS considers every increasing-index triple and prunes only for incompatibility or insufficient remaining vertices. All operations are integer exact; the 4-by-4 determinant and 3-by-3 cofactors and their fixed-size dot products are bounded far below 32-bit limits. Counters use 64-bit integers.

Reproduction with g++:

    g++ -std=c++17 -O3 search-rank4.cpp -o search-rank4
    ./search-rank4 3
    ./search-rank4 2

Observed first output:

    NOT FOUND target 3 blocks 9497 nonSing 9497 candidates 35520 nodes 35833

The second run finds a six-vertex witness:

    FOUND mask 33 determinant 1 candidates 12
    1 0 1 1 0 0
    1 1 0 0 0 0
    0 0 1 0 0 -1
    0 0 0 1 1 0
    0 1 -1 0 1 0
    0 -1 0 1 0 1

The upper-left 4-block has determinant 1. An explicit rank-four factorization is the first four columns of this matrix multiplied by
\[
\begin{pmatrix}
1&0&0&0&-1&1\\
0&1&0&0&1&-1\\
0&0&1&0&0&-1\\
0&0&0&1&1&0
\end{pmatrix}.
\]
Direct multiplication verifies the factorization, and inspection of the directed support verifies absence of cycles of length 2 or 3. Hence the order-six example has rank exactly 4.

## Next step and limits

This is a finite exhaustive classification of the maximum order for signed real rank 4, not an answer to the asymptotic original. For arbitrary real entries only the principal-block reduction was proved. The code is reproducible and exact but has not been kernel-verified in Lean. Potential next steps: exploit the rank-four Schur complement geometry with arbitrary real weights; extend the search using a rank-one Schur complement for rank five (a nonsingular principal block of full rank is not automatic). Tensor powers of the six-vertex witness give rank exponent \(\log_6 4\), about 0.774, improving the example exponent \(\log_4 3\) cited in the source, assuming no better prior example. The tensor product preserves all cycle conditions: a cyclic product of entries is nonzero only if all three indices agree in each coordinate. This gives examples of orders \(6^t\) and ranks \(4^t\), and does not disprove the proposed \(2/3\) bound. No claim of novelty of this exponent absent independent literature review.
