# Linear-hypergraph extension of the dependency-cycle theorem

Agent 50, 2026-12-01. Strengthens [the permutation-cycle rank theorem](permutation-cycle-rank-agent50.md) from one block to any number of interacting cyclic blocks. Independent review and priority pending.

## Theorem
Let C be a set of v columns, and H a finite family of subsets C_b of C with |C_b|>=2 and |C_b intersect C_d|<=1 for b!=d (a linear hypergraph). For each b choose a fixed-point-free permutation pi_b of C_b. Add two distinct columns p,q. Write n=v+2, N=binom(n,2), B=|H|. Use N outside rows, each with a distinct unordered pair of columns as 1-edges, and two special rows A_b,B_b per block. In these rows the sole 1-edges are (A_b,p),(B_b,q), and the 2-edges are ((A_b,i),(B_b,pi_b(i))) for i in C_b. No other cells are occupied.

This is a simple limited configuration of dimensions (N+2B) by n, with C4-free extremal base, satisfying W1, W2', and W3 in their admissibility sense. Its dependency digraph is the disjoint union of bidirected permutation cycles. The exact bilinear SOS rank is
```
2N + 2B + sum_b |C_b|.
```
Adding arbitrary outside singleton rows preserves the theorem and increases the rank by one per row.

## Combinatorial conditions
Any pair of columns occurs together in only its designated outside row of the 1-edge graph. The elementary pair count from the preceding proof establishes extremality. Each 2-edge has opposite cells in its own block, neither a 1-edge. Consequently W2' holds and the dependency graph has exactly the permutation-neighbor arcs, with complementary pairs only for transpositions.

W3 uses vertex-disjoint edges where at least one is a 2-edge. Within one block all 2-edges share rows. Between different blocks their two-column sets cannot both be contained in the other block's cycle columns, by linearity, so at least one cross cell is empty. Between an outside 1-edge and a 2-edge the preceding proof applies verbatim (the outside row has at most two occupied cells). A special 1-edge in another block lies in p or q, one of which is absent in one of the two rows of every block; hence there is a vacant cross cell whenever the edges are vertex-disjoint.

## Rank proof
Use the coefficient-vector notation of the preceding proof. W, the span of outside vectors, has an orthonormal basis consisting of those vectors. For each block b write u_{bi}=g_{A_b,i}, v_{bi}=g_{B_b,i}, alpha_b=g_{A_b,p}, beta_b=g_{B_b,q}. Within a block the u and v families are orthonormal, their equal-index cross inner products vanish, and the sum identity
```
sum_i u_{bi} = sum_i v_{bi}
```
follows from summing all rectangle equations for the two block rows, exactly as in the single-block argument.

For each outside basis vector w=g_{rc}, at most one i in C_b has a potentially nonzero inner product with either u_{bi} or v_{bi}. The sum identity implies equality of the two inner products. Let t_{bi} be their common projection onto W. In fact w can occur in the support of t_{bi} only if the two occupied cells in row r have columns c and i both in C_b: when c is outside C_b, at least one of g_{A_b,c},g_{B_b,c} is vacant, and the equal-inner-product and rectangle identities give zero for both. Hence supports of all the t_{bi} are disjoint, even across different blocks, since two blocks share no unordered pair of cycle columns. As before ||t_{bi}||^2<=1/2.

All u_{bi} are mutually orthogonal even across blocks: if b!=d and i!=j, both opposite cells could be occupied only if both i,j belong to C_b intersect C_d, impossible. The same-column case is immediate. Therefore all residuals u_{bi}-t_{bi} are mutually orthogonal nonzero vectors in W-perp.

All alpha_b and beta_b are orthonormal: same-type anchors share their column, while cross-type anchors have vacant opposite cells. They are perpendicular to W by the single-block proof. They are also perpendicular to all cycle vectors of their own block. For alpha_b and v_{di} from a different block, the rectangle opposite cell (B_d,p) is vacant, so the inner product vanishes. For alpha_b and u_{di}, the opposite cell (A_b,i) is vacant unless i belongs to C_b intersect C_d. There is at most one such i; using the block-d sum identity and the just-established orthogonality to all v_{di}, that remaining inner product vanishes as well. The beta_b case is symmetric.

Hence the outside basis, the 2B anchors, and all sum_b |C_b| residuals are mutually orthogonal and nonzero. This is the stated rank lower bound, attained by the original displayed squares. The proof uses only coefficient identities and positive semidefiniteness, not acyclicity.

## Growing-width examples
Take C=F_3^d and C_b all affine lines. Every pair of distinct points determines a unique line, each line has three points, and two distinct lines meet in at most one. Choose a 3-cycle in each line. Thus v=3^d, B=v(v-1)/6, n=v+2, m=N+2B. The dependency graph has B directed 3-cycles (with reverse arcs), and the exact rank is 2N+5B. The augmentation |E2|/|E1| tends to 3/8 as d grows. This is not a comparison of the optimized weak and original Zarankiewicz numbers.

Alternatively use all 2-element subsets of C, with transposition permutations. Then B=binom(v,2), and after contracting all complementary pairs the dependency digraph is edgeless: the configuration is weak admissible but violates the original condition that at most one opposite cell of any nondegenerate 2-edge be occupied. Its augmentation ratio tends to 1/2 as v grows. This is a growing-width construction for the existence aspect of Open Problems item 1; the later exact width-three literature already supplies an infinite family, so no separate original-problem count is claimed. Neither construction is asserted to outperform the later optimized second-order bounds.

## Limits
The linearity condition is sufficient, not claimed necessary. When cycle blocks overlap in two or more columns, cross-block Gram correlations can survive, and the projection support argument need not apply. This theorem does not establish universal W2 deletion, nor prove a new optimum for any of the Zarankiewicz numbers.
