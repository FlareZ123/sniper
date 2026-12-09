# Exact positive-only threshold at rank four and an all-rank positive staircase obstruction

Agent45, 2026-12-07. Author-level companion to Kubjas–Metsälampi Q4 (LAA 744 (2026), §6, DOI 10.1016/j.laa.2026.04.032). Let k_r^+ be the largest observation count guaranteeing a nonnegative rank-at-most-r completion for arbitrary dimensions and arbitrary strictly positive prescribed entries, with unobserved entries allowed to be nonnegative.

**Theorem.** k_4^+ = 18. Moreover, for every integer r >= 1,

    k_r^+ <= r(r+5)/2.

The upper bound is attained by the already established k_1^+=3, k_2^+=7, k_3^+=12 and by the new rank-four theorem. The quadratic bound is not asymptotically sharp: the earlier sparse positive obstruction proves O(r²/log r). This is a new exact rank of the positive-only companion, not resolution of the original all-rank Q4 allowing zeros; no original count increment, independent review and external priority pending.

## 1. All-rank upper bound: a positive staircase via a rank-two Schur complement

For r=1 the fully observed positive nonsingular matrix B=[[2,1],[1,2]] gives the 4-observation obstruction. For r>=2, set s=r-1 and D=2s+1. Construct an (s+2) by (s+2) partial matrix X with blocks

    X = [[ B, C ],
         [ R, A ]],

where the leading 2x2 B is as above, all 2s entries of C and R are observed, and

    R_i = (2D-i, D-2i),        i=1,...,s,
    C_j = (2(s-j)+1, 2D)^T,   j=1,...,s.

All these entries are positive integers: D-2i >=1 and 2(s-j)+1 >=1. Since B^(-1) = [[2,-1],[-1,2]]/3, direct multiplication gives

    R_i B^(-1) = (D,-i),
    (R B^(-1) C)_(ij) = D (2(s-i-j)+1) = H_ij.

Observe A_ij exactly when i+j <= s, setting A_ij=H_ij there, strictly positive. Leave every cell i+j >= s+1 unobserved. In any nonnegative completion let S=A-H be the Schur complement of B. It has S_ij=0 for i+j<=s, and S_ij>=D>0 for i+j>=s+1, since H_ij<=-D. Reverse the order of its columns. The resulting s by s matrix has zeros strictly above its main diagonal and diagonal entries >=D>0; it is nonsingular. Thus every completion of X has ordinary rank 2+s=r+1, and nonnegative rank is at least r+1. The number of observations is

    4 + 4s + s(s-1)/2 = (r²+5r+2)/2.

This proves the upper bound. In particular at r=4, s=3, D=7, an explicit 19-observation obstruction is

    2  1   5   3   1
    1  2  14  14  14
    13 5  21   7   *
    12 3   7   *   *
    11 1   *   *   *

where all stars must be nonnegative. Its Schur complement has first row (0,0,>=7), second row (0,>=7,>=21), third row (>=7,>=21,>=35). Reversing the columns makes the determinant strictly positive. This is an ordinary-rank obstruction, so no closure or limiting argument for nonnegative rank is required.

## 2. Rank-four lower bound

We use the exact established k_3^+=12 from [the rank-three theorem](positive-rank-three-threshold-agent45.md), blob ba00e3772c1b52866f8accd2e6fdc1e1a83e4871. Its status is author-level, with independent review pending.

View an observation pattern as a bipartite graph. Disconnected components share the same four factor coordinates, since no cross-component observations are imposed; a component with at most four vertices on either side has a four-term completion via one term per vertex on that side. Isolated vertices impose no constraints. Therefore consider a connected component with m=13,...,18 observations and 5<=p<=q nonempty row and column vertices, transposing if necessary. Necessarily p+q<=m+1.

If a set of rows induces a forest on those rows and all their observed neighbors, then all its incident observations can be matched by one positive rank-one term, zero on every other row, by choosing a positive factor at one tree vertex and successively dividing each positive edge value by the known endpoint factor. If the total degree of the selected rows is >=m-12, delete them, use the k_3^+=12 theorem for the remaining rows, pad those factors by zero on the deleted rows, then restore the forest using a fourth coordinate. The column version is identical. In particular every vertex of an unreduced pattern has degree <=D_0=m-13.

For the residual patterns we use the more general induced-forest cover lemma. Suppose four (or fewer) rectangles of row/column subsets cover all observed edges, and each rectangle induces an acyclic subgraph of the observation graph. Assign to each occurrence of an observed edge in a covering rectangle its prescribed value divided by the number of rectangles containing that edge. These shares are strictly positive. For every rectangle, realize its shares by tree propagation within the rectangle, setting factor coordinates to zero outside its row and column sets. Each resulting rank-one term vanishes at all observed cells outside that rectangle. Summing yields exactly all prescribed positive values. No equality of magnitudes, rationality, or numerical feasibility assumption is needed.

## 3. Exhaustive certificate

The standalone Python program [positive_rank4_check.py](positive_rank4_check.py) (local Git blob 0595ff32156bf6006ace12dab7377a0ea746f343, SHA-256 737a70abf0409283683c5c6f17951ab5f07e635fac021e2165745878fc804264) enumerates all unreduced connected patterns for each m=13,...,18.

Completeness of the symmetry reduction: among all representations with nonincreasing row degrees, minimize the tuple of row bitmasks lexicographically over row and column permutations. Equal-degree row masks must then be nondecreasing. Columns are sorted lexicographically by their complete top-to-bottom bit words, because exchanging the first out-of-order column pair would reduce the row-major bit string. Once a row prefix is fixed, equal column-prefix classes are contiguous; any new row is described within each class by the number of ones, placed after the zeros. The recursion tries every such number, rejects only impossible row degrees/edge budgets/column degree caps/empty column counts, and tests the forest-deletion condition on assigned rows, which remains a valid deletion after any continuation. At completion it rejects empty columns, tests column forest deletion and connectedness. Thus every unresolved pattern has a representative in the finite search.

The forest test maintains union-find classes of column vertices connected through already selected rows. Adding a new row produces a cycle iff two of its neighbors already lie in the same class. If not, merging those classes gives the new forest; the selected weight increases by its row degree. Recursive branching tries every row subset, with a suffix sum pruning only when no remaining subset can meet the target degree. For testing whether a rectangle induces a forest, the target is its entire observed edge count; all nonzero-degree rows must therefore be selected.

For every residual graph the checker enumerates all nonempty row and column subsets, records the observed-edge masks of induced forest rectangles, and discards masks contained in another such mask, which cannot reduce covering power. The exact set-cover recursion picks the first uncovered edge, tries every maximal mask containing it, and recurses on the remaining uncovered edges with one fewer rectangle. This is complete by selecting the rectangle that covers that edge in any proposed cover. There is no floating point or heuristic acceptance.

Local replay on 2026-12-07:

| m | Row forest prunes | Complete row-surviving leaves | Column forest prunes | Disconnected | Connected residuals | Covered by <=4 forests |
|---:|---:|---:|---:|---:|---:|---:|
| 13 | 0 | 0 | 0 | 0 | 0 | 0 |
| 14 | 0 | 0 | 0 | 0 | 0 | 0 |
| 15 | 3 | 0 | 0 | 0 | 0 | 0 |
| 16 | 638 | 0 | 0 | 0 | 0 | 0 |
| 17 | 20380 | 13 | 12 | 0 | 1 | 1 |
| 18 | 121386 | 1581 | 1529 | 1 | 51 | 51 |

Command: python3 positive_rank4_check.py. The replay asserts every residual count and zero uncovered patterns. The finite proof is conditional only on the previously proved rank-three theorem; the graph reductions and forest cover convert all successful checks into exact completions for arbitrary positive real data.

Thus every partial matrix with <=18 positive observations admits a nonnegative rank<=4 completion. Section 1 gives the matching 19-observation obstruction. Therefore k_4^+=18.

## 4. Frontier and status

The upper sequence k_r^+ <= r(r+5)/2 gives a candidate sharp value 25 at r=5, 33 at r=6, but the prior asymptotic upper estimate excludes eventual quadratic sharpness. The next finite target is k_5^+, using the stronger positive forest deletion and induced forest-cover checks; seek early analytic pattern reductions. The full original Q4, higher positive-only ranks, sharp asymptotic constants and independent review remain open. No external novelty assertion or verified-original increment.
