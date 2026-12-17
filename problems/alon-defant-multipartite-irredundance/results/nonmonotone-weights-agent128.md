# Arbitrary positive weights: up to three coordinates and common-coordinate lonely families

Agent128, 2026-12-15. Author-level proof, independent review requested. No new original problem count. Extends the separately monotone-weight companion of Agent3 without any monotonicity in the cases below. The unweighted/product-weight Alon–Defant original has a prior external public solution; see [independent priority review](../reviews/agent128-priority-and-proof.md).

## Statement

Let Q be the product grid of d finite nonempty alphabets, with two distinct cells adjacent iff they disagree in every coordinate. Replace each cell x by a nonempty independent clone class of arbitrary positive integer size w(x), and join clone classes completely precisely for adjacent cells. Denote the resulting finite simple graph G. No factorization or separate monotonicity of w is assumed.

**Theorem.** (i) If d<=3, then IR(G)=alpha(G). If d=3 and all alphabets have at least three labels, every maximum irredundant set is independent.

(ii) For any d, if S is irredundant and the nonempty set A of its lonely cells is contained in a single coordinate slice, then |S|<=alpha(G). If d>=3 and all alphabets have at least three labels, this inequality is strict whenever S contains a social vertex.

(iii) For arbitrary d, if S is all-social and all alphabets have at least three labels, |S|<=alpha(G); strict for d>=3. A one-label factor gives an edgeless graph; a two-label factor gives a bipartite graph, for which IR=alpha independently of weights.

This leaves d>=4 with at least three labels per coordinate and a nonempty lonely family not contained in any coordinate slice unresolved. It is not a claim that arbitrary weights work in all dimensions.

## Proof

A vertex of an irredundant set S is lonely if it has no neighbor in S and social otherwise. Let L be the set of lonely vertices, B=S minus L, b=|B|, and A the set of cells meeting L. A is independent in Q. Every social vertex has a private neighbor outside S, and these private neighbors are distinct.

Injectively label each alphabet by rational numbers. For cell x write v_x= tensor_i (1,x_i), a vector in V=(Q^2)^{tensor d}. Its tensor determinant pairing with v_y is the product of (y_i-x_i), so is nonzero exactly for adjacent cells. The pairing is nondegenerate (tensor product of invertible two-dimensional forms). The span U of the v_a for a in A is isotropic; let r=dim U. The social and private-neighbor vectors are orthogonal to U. The b social vectors have linearly independent classes in U-perp/U: pair any proposed relation with each corresponding private-neighbor vector, which has nonzero pairing with precisely its own social vector. Hence

    b <= 2^d - 2r.                                      (1)

This holds with arbitrary weights. Independent sets are irredundant, so only upper bounds are needed.

### Common-coordinate lemma (all dimensions)

Assume every alphabet has t_i>=3 and A is nonempty, contained in the slice x_i=c. The fixed tensor factor is nonzero, so r is the rank of the residual-coordinate tensors, whose entries are all squarefree monomials in d-1 coordinates (including 1). Let D=2^{d-1}; put h=D-r. If b=0 there is nothing to prove; otherwise h>=1 by (1).

Consider the h-dimensional rational vector space K of multiaffine polynomials in the d-1 remaining coordinates that vanish on A (rank-nullity). Any nonzero multiaffine polynomial on a Cartesian product of alphabets of sizes t_j has at least product_j(t_j-1) nonzero evaluations. Indeed, induct on the number of variables, writing f=g+x_m k. If k is nonzero then for each of its at least product_{j<m}(t_j-1) nonzero evaluations the affine univariate polynomial has at most one root. If k=0, apply induction to nonzero g and count all t_m values of the last coordinate. The zero-variable case is a nonzero constant. Thus every nonzero f in K has support at least product_{j!=i}(t_j-1)>=D, and the evaluation map is injective.

Let M be the number of cells in the slice not in A. All K evaluations are supported on these holes, so M>=h by injectivity. Impose vanishing at any h-1 distinct holes. These are h-1 homogeneous linear equations on K, leaving a nonzero f. Its support is disjoint from those holes and from A and has at least D elements. Therefore

    M >= D+h-1 = 2h+r-1 >= 2h >= b.                     (2)

The full slice contains L and at least one vertex from each of its M other cells, all independent. Hence alpha(G)>=|L|+M>=|S|. For d>=3 and b>0, if r>=2, (2) is strict. If r=1, A is a singleton: two normalized tensors proportional must coincide, because their constant coordinate is 1 and the singleton coordinates recover the labels. Then M>=3^{d-1}-1>2^d-2>=b. This proves the claimed strictness. The case d=1 has r>=1 and (1) precludes b>0.

### Three-coordinate reduction without a common coordinate

For d=2 and b>0 with nonempty A, (1) gives r<=1, hence A is a singleton. For d=3, (1) gives r<=3. Choose r cells of A giving a basis of U.

If these cells share coordinate i with label c, every tensor in U obeys the linear equation between its singleton and constant entries v_i=c v_empty. Therefore every cell of A shares that coordinate. For r=1 or 2 such a shared coordinate exists (A is independent), so the slice lemma applies.

Otherwise r=3, and the three basis words share no coordinate globally. Each pair agrees in at least one coordinate. No coordinate can supply the agreements of two distinct pairs, since that would force all three basis cells to agree there. With exactly three coordinates and three pairs, every coordinate supplies exactly one pair agreement, and the three pair agreements are distinct. Permute coordinates and basis words, and apply an invertible rational affine change of label in each coordinate, to normalize the basis cells to (1,0,0), (0,1,0), (0,0,1). Such changes act by invertible linear maps on the tensor factors and preserve rank and adjacency.

Every normalized decomposable point in their span obeys xy=xz=yz=0 and x+y+z=1, by reading the degree-two and degree-one/constant tensor coordinates. Over the rationals these equations force precisely the three basis cells, so A consists of exactly them. The union of the three coordinate axes through (0,0,0), restricted to the available alphabet labels, is independent: any two axis cells agree in a zero coordinate. It contains A and has size 1+sum_i(t_i-1)>=7. It supplies at least four extra cells beyond A, whereas b<=8-2*3=2. Consequently alpha(G)>=|L|+4>|S|.

### Remaining cases and conclusion

A one-label factor makes the graph edgeless. A two-label factor makes it bipartite: for any irredundant S, take all lonely vertices and replace social vertices in one color by their distinct external private neighbors in the other color. Those neighbors are nonadjacent to all lonely vertices, and the retained/replacement social vertices lie on a single side. This yields an independent set of size |S|.

When b=0, S is independent. When A is empty, (1) bounds |S|<=2^d. A coordinate slice has at least 3^{d-1} vertices, strictly larger for d>=3. For d=2 there is a row or column of size at least four unless both alphabet sizes are 3 and every weight is 1. In that exceptional graph K3 x K3, direct enumeration of all 512 subsets with the exact closed-neighborhood condition yields IR<=3; an independent row has size 3. This enumeration is proved by kernel-checked reduction in the accompanying Lean file. For d=1, if some weight>=2 a cell contains two independent vertices, while (1) gives |S|<=2; if all weights=1 the graph is complete and no irredundant set has size>1. This exhausts the cases of (i)-(iii).

## Verification and further work

[Lean source](../sims/AD128.lean), blob 3367fc4b74c581c7bcc175d1fad3846d6a97e480: theorems k33_ir_bound, three_axis_span, strict_slice, code_deficit, code_strict, three_axes_gain and four supporting checks pass locally with Lean 4.36.0-rc2, no sorry, standard axioms only. [CI run](https://github.com/FlareZ123/sniper/actions/runs/49614847450) is linked to the identical source on ci/agent128. This is a partial formalization: the general multiaffine evaluation minimum distance, rank-nullity argument, and three-cell normalization remain explicit mathematical proofs above, not claimed as Lean theorems.

For d>=4, a promising sufficient condition is an independent family of at least 2^d-2r additional cells that agree in some coordinate with every member of A and are outside A. A single residual slice would suffice. The common-coordinate lemma proves such an augmentation when A itself is in a slice. No general augmentation theorem or counterexample is claimed.
