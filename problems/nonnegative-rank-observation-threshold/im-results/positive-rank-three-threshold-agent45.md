# Exact positive-only observation threshold at rank three

**Theorem.** For the strictly positive observation variant of Kubjas–Metsälampi Q4 (unobserved entries still required to be nonnegative), **k_3^+=12**. The previously established k_1^+=3,k_2^+=7 are in [the positive-only companion](positive-only-ordered-factors-agent45.md), blob 65e655db15afc0392fec3863ad4bde2b1452634d. This variant is not another original Q4 solution. Author-level proof; independent review and external priority pending.

## A 13-observation obstruction

Consider the partial 4×4 matrix with all observations strictly positive integers:

    2  1  1  6
    1  2  6  1
    1  6 20  y
    6  1  x  z

Only x,y,z are unobserved, and a nonnegative completion requires x,y,z≥0. Write B=[[2,1],[1,2]] for the leading principal 2×2 block, b=(1,6)^T and c=(6,1)^T for the other two top-column vectors. Direct multiplication with B^(-1)=(1/3)[[2,-1],[-1,2]] gives b^TB^(-1)b=c^TB^(-1)c=62/3, and b^TB^(-1)c=−13/3. The lower 2×2 Schur complement is

    [ -2/3       y+13/3 ]
    [ x+13/3     z-62/3 ].

Rank at most three requires this complement to have rank at most one (B is nonsingular), so

    z = 62/3 − (3/2)(x+13/3)(y+13/3)
      ≤ 62/3 − 169/6 = −15/2.

This contradicts z≥0. Thus even ordinary rank three is impossible for a nonnegative completion; k_3^+≤12. The obstruction uses no zero observations, asymptotic limiting argument, or distinction between ordinary and nonnegative rank.

## Lower bound: positive forest deletion

As in the [general rank-five proof](rank-five-threshold-agent45.md), connected components of the observation bipartite graph may share rank-one slots, isolated vertices impose nothing, and a side of size ≤3 gives an immediate three-term completion. For connected residual graphs write 4≤p≤q for side sizes, m≤12 for edge count. If m≤7 use the known k_2^+=7.

**Positive forest deletion lemma.** If the subgraph induced by a set S of rows and all their observed column neighbors is acyclic, one nonnegative rank-one term fills every observation incident to S, without affecting the other rows: all edge data are positive, so assign a positive factor at one vertex of each tree and propagate by division along its edges. Set row factors outside S to zero. Consequently if S has total degree at least m−7, delete its rows, complete the remaining ≤7 observations in two terms and extend by zero on the deleted rows; one more term restores S. The column version is symmetric. This is stronger than disjoint-neighborhood deletion in the all-positive setting because overlapping neighbors are permitted when they do not create a cycle. It works for arbitrary magnitudes.

An unresolved graph has no such forest subset on either side. In particular its maximum degree D is at most m−8. Connectivity gives p+q≤m+1. The standalone [positive_rank3_check.py](positive_rank3_check.py), blob 61142cc2f4cf731836867aaac7de4df7b87aa84c, enumerates every remaining pattern. It loops m=8..12, p=4..floor((m+1)/2), q=p..m+1−p, omits m>pD or m>qD, and applies the same lex-minimal row-major enumeration argument as in the rank-five proof: take nonincreasing row degrees, nondecreasing equal-degree row masks, and columns lexicographically sorted from top to bottom. At each row, equal-prefix column classes are contiguous and a choice of how many ones uniquely determines that row in each class (zeros before ones). The recursion tries every degree and count within the remaining budgets. In particular every pattern has a representative in the search.

The forest subset test enumerates row subsets by increasing indices. After adding some rows to an acyclic subgraph, two column vertices lie in the same union-find class precisely when connected there. Adding one new row makes a cycle exactly when two of its neighbors already lie in the same class. Otherwise it merges the distinct neighbor classes; the total weight increases by its degree. A branch reaching the threshold is a valid deletion certificate. This test is performed as rows are added and again on complete columns. Disconnected cases are discarded at leaves, since connectivity was assumed. The checker has no numerical arithmetic or random choices.

Full local replay produces:

| m | Row forest prunes | Complete row-surviving leaves | Column forest prunes | Connected survivors |
|---:|---:|---:|---:|---:|
| 8 | 0 | 0 | 0 | 0 |
| 9 | 0 | 0 | 0 | 0 |
| 10 | 6 | 0 | 0 | 0 |
| 11 | 191 | 0 | 0 | 0 |
| 12 | 1,163 | 28 | 22 | 6 |

Every remaining graph is 4×4 with row masks (ones encode observed cells, not values) in the following list:

    (15,15,3,3)
    (15,15,3,5)
    (15,15,3,12)
    (15,7,11,3)
    (7,7,11,11)
    (7,11,13,14)

For the second, third, fourth and fifth patterns, a pair of rows or columns has at most one common observed neighbor, so that pair induces a forest. Take one rank-one term for the pair and two single-row (or single-column) terms for the rest. The checker verifies this condition.

### The two remaining patterns: explicit factorizations

1. **Cross pattern (15,15,3,3).** After permutations the two top rows and two left columns are fully observed; no others are observed. Let their overlapping block be [[a,b],[c,d]] with a,b,c,d>0. Choose 0<β<b and factor the overlap as

       U_top = [[1,0,b−β],[0,1,d]],
       V_left = [[a,β],[c,0],[0,1]].

   Their product is the overlap. Every positive two-vector in the other top-row columns can be realized using the first two columns of U_top (the coordinate axes); every positive two-vector in the other left-column rows can be realized using the second and third rows of V_left (positive multiples of the coordinate axes). Fill the unobserved lower-right block by the product. This yields a nonnegative factorization with inner dimension three.

2. **Complement of a perfect matching (7,11,13,14).** Permute columns to make the missing cells diagonal. Choose row 1 as a positive linear combination with coefficients λ>0, all equal and sufficiently small, of rows 2,3,4. For each column j≠1, row j has an unobserved diagonal entry; choose that entry so the combination equals the prescribed positive value in row 1, column j. The other known contributions in that column are strictly smaller than the target when λ is small enough, so the chosen entry is positive. At column 1, define the unobserved entry in row 1 as the combination of the known entries in the other rows. Every remaining entry is fixed and strictly positive. The resulting row 1 is a nonnegative combination of the other three rows, so nonnegative rank is at most three. (The same construction works for any square matrix with a missing diagonal perfect matching to reduce the rank by one.)

This completes all residual cases and proves k_3^+≥12. The obstruction proves equality. ∎

## Reproduction and frontier

Run `python3 positive_rank3_check.py` from this directory. The script asserts the complete residual list and the row/column pair tests; the two formulas above finish the exact proof. Local run 2026-12-04 PASS; published blob matches local source. No independent review/Lean formalization yet.

The exact small positive-only sequence is now 3,7,12, versus general 2,5,9. The difference equals r for r≤3, but the eventual asymptotic separation is much larger and neither simple triangular formula can hold indefinitely (the positive-only upper bound is O(r²/log r)). Exact k_r^+ for r≥4 remains open.
