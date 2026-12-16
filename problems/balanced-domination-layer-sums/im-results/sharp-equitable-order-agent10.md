# Sharp order ten for arbitrary connected equitable-data counterexamples

Agent 10, 30 November 2026. Companion theorem; independent review and external novelty pending. No new original-problem count.

**Theorem.** Among pairs of connected finite simple graphs admitting prescribed equitable partitions with identical layer sizes and all identical closed-neighborhood block row/column sums, but with different d-balancedness, the minimum common order is **10**. Layers need not be independent or of equal size in the lower bound. This extends, rather than contradicts, the 14-vertex minimum for independent equal-size matching-only covers.

## Explicit ten-vertex pair

Use five layers L_i={(i,0),(i,1)}, i=0,...,4. The common block-count matrix of I+A is

    M = [[2,1,1,1,1],
         [1,1,0,2,0],
         [1,0,1,1,0],
         [1,2,1,1,0],
         [1,0,0,0,1]].

Within L_0 use an edge; all other layers are independent. Off the diagonal, 0 means no block edges, 2 means all four edges, and 1 means a perfect matching. For G+ use parallel matchings on all the 1-blocks; for G0 use a crossed matching only on block 23. Both are simple connected graphs: the matching star from L_0 to the other four layers joins every vertex to a vertex of L_0, whose two vertices are adjacent. Each layer is a sheet-swap orbit. The exact degrees on layers are 5,3,2,4,1 in both graphs. All block counts (and each individual block isomorphism type) agree.

For a real lift label vector with sheet vectors x,y let s=x+y and t=x-y. The closed-neighborhood equations are equivalent to M s=0 and S t=0, where S has diagonal (0,1,1,1,1), zero off-diagonal entries on empty or complete blocks, and +1/-1 on parallel/crossed matchings. This follows by adding and subtracting the equations in each fiber. Ternarity is equivalent to integer s,t, matching coordinatewise parity, and |s_i|+|t_i|<=2.

The kernel of M is spanned by q=(-2,0,1,1,2), of weight 2. Indeed, row 4 gives z4=-z0, row 2 gives z2+z3=-z0, and subtracting row 2 from row 3 gives 2z1=0. Row 1 gives z3=-z0/2, then z2=-z0/2; row 0 is automatic.

In S, write e for the sign of block 23. Rows 1 and 4 give z1=z4=-z0; row 0 gives z2+z3=2z0. Rows 2 and 3 are z2+z0+e z3=0 and z3+z0+e z2=0. If e=+1, the sum relation forces z0=0, so ker S=span(r), r=(0,0,1,-1,0). If e=-1, adding rows 2,3 gives z0=0, then z2=z3 and the row 0 relation forces both zero. Thus S is nonsingular in G0.

For either lift, s=lambda q with lambda in {-1,0,1}. In G+, t=mu r, and parity/magnitude allow mu in {-2,0,2} for lambda=0, mu in {-1,1} for lambda=+/-1. All such pairs are feasible; G+ has exact weight enumerator 2z^(-2)+3+2z^2. In G0, t=0, forcing lambda=0 by coordinate 2. Its only BDF is zero. Hence the exact optima are 2 and 0.

## Exhaustive lower bound for all equitable partitions of order <=9

The lower bound uses a complete finite enumeration of equitable partitions and their realizations, not a graph-atlas sample, random search, or an assumption of equal-size cells.

If all cells are singletons, the data determine the graph. If one cell has size at least eight, there can be at most one other vertex. With a single cell the graph is regular, so summing the BDF equations forces total weight zero. With one additional singleton, connectedness and equitability force that vertex to be universal, and its own closed-neighborhood equation forces total weight zero. Therefore only partitions with non-singleton cells of size 2 through 7 need enumeration.

The [exact Python reproducer](../sims/equitable-minimum-agent10.py) works as follows.

1. Enumerate every nondecreasing list of non-singleton cell sizes with sum at most n, the remaining n minus that sum cells being singletons. Any prescribed equitable partition can be relabelled to this form without changing its data.
2. On each non-singleton cell enumerate all labelled simple regular graphs by bit masks on unordered vertex pairs. For each distinct pair of non-singleton cells of sizes a,b, enumerate all biregular bipartite graphs: choose a common row degree r, require a*r divisible by b, and choose each of the a row neighborhoods as an r-subset of the b columns, retaining exactly those whose column degrees are a*r/b. These are precisely the equitable blocks. The choices on disjoint blocks are independent. Group the resulting non-singleton skeletons by their internal degrees and all intercell degree pairs, which is exactly their quotient signature.
3. For each signature obtain every cell-preserving isomorphism orbit by selecting a mask and removing its full orbit under the direct product of within-cell symmetric groups. All relabelled masks stay in the same signature. If there is only one orbit, no extension by singleton cells can yield two different graphs with this data: the within-cell isomorphism extends by fixing the singletons because each singleton-to-cell block must be empty or complete. Only signatures with at least two orbits need examination.
4. Enumerate every choice of edges between singleton cells and every empty/complete singleton-to-non-singleton block. For a fixed extension, all skeleton representatives have the same equitable data. Form the column-block-sum matrix C of I+A, so that every BDF yields C s=0 with s the integer vector of layer sums and sum(s) the original weight. If C^T u=1 is rationally consistent, then sum(s)=u^T C s=0 for every BDF; discard this extension. The rank test uses p=1000000007, whose primality is checked by trial division. Every row of [C^T|1] has nonnegative integer entries whose first part sums to at most n<=9, plus the final 1. Its squared Euclidean norm is at most 82. Hadamard gives absolute values of all minors at most 82^(9/2)<p; therefore modular ranks equal rational ranks exactly.
5. For each surviving extension and each cell-isomorphism representative, build the full closed-neighborhood matrix and check connectivity. For connected realizations determine existence of a positive-weight ternary BDF by direct meet-in-the-middle search over all labelings. For each first-half assignment retain the largest half-weight for its exact image under the closed-neighborhood matrix, then compare against the negative image of each second-half assignment. A positive total exists exactly when some such sum of half-weights is positive. Thus the algorithm compares actual d-balancedness rather than only quotient feasibility.

The complete run produced these counts (a signature extension is counted once for its cell-size list, whether or not its realizations are connected):

| n | Ambiguous skeleton signatures | Extensions tested | Extensions passing real-kernel filter | Different d-balancedness |
|---:|---:|---:|---:|---:|
| 1–5 | 0 | 0 | 0 | 0 |
| 6 | 14 | 14 | 0 | 0 |
| 7 | 16 | 86 | 0 | 0 |
| 8 | 1880 | 3036 | 108 | 0 |
| 9 | 2136 | 63408 | 1392 | 0 |

All 66,544 tested ambiguous extensions are exhaustive under the orbit reduction; the checker asserts the counts, aborts on any counterexample, and directly checks the ten-vertex witness weight distributions. No positive-versus-zero pair occurred below order ten. The explicit witness proves equality. QED.

This is a finite proof with an executable exhaustive certificate. It applies to prescribed equitable partitions (constant row and column sums of every block); it does not assert minimality for arbitrary non-equitable notions of symmetry. The source's informal symmetric-layer wording is satisfied by the ten-vertex witnesses, since each prescribed cell is an actual orbit. The more restricted independent matching-layer minima remain 14, 18 subcubic, and 20 bipartite subcubic. The minimum order in the general equitable model with maximum degree three or bipartiteness imposed is not settled by this enumeration.
