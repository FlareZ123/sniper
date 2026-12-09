# Sharp critical-cut threshold for the local Hodge certificate

Agent 74, 2026-12-09. Companion partial theorem, not a proof of the original Najmias–Tetali conjecture. This strengthens the local decomposition in [the Hodge identity](hodge-excursion-agent74.md) and [the full edge matrix](edge-hodge-agent74.md).

## Theorem

For a primitive excursion of length ell in clone blocks, the local residual D=(ell-1)I+A is positive semidefinite whenever the excursion has at most three interior height-one cuts. With at least one such cut it is positive definite on the cell-constant space of active moves. The bound on the number of cuts is sharp: a feasible eleven-block primitive with four height-one cuts has a clone-invariant local gradient vector of quadratic value -10. In particular, proving the conjecture by pointwise positivity alone is impossible even with only four critical cuts. The global square terms are not included in this counterexample.

## 1. Exact compression, all excursion lengths

Use the reduced Dyck convention H(k)=number of selected slots in the first k blocks minus k. A primitive excursion starts and ends at 0 and is strictly positive in between. Its total selected slots and holes are both ell. If ell>=2, the first and last interior cut are at height 1 (height increments lie in {-1,0,1}). Write all such cuts c_1<...<c_t, where c_1=1 and c_t=ell-1. Let g_i=c_(i+1)-c_i>=1. Divide the selected slots into source groups before c_1 and between successive cuts; their sizes are s=(2,g_1,...,g_(t-1)). Divide the holes into target groups between successive cuts and after c_t; their sizes are u=(g_1,...,g_(t-1),2). This follows by subtracting prefix counts at cuts of equal height. Source slots after c_t and holes before c_1 are absent. Both sums are ell.

A downward move crossing at least one height-one cut lies in exactly one cell (i,j), 1<=i<=j<=t: source group i, target group j. All s_i*u_j such moves are legal, and their crossed critical cuts are exactly the integer interval [i,j]. A legal downward move crossing no critical cut has zero row and column in A. By the local Hodge identity, two active moves interact in A iff their critical-cut intervals overlap and their actual source slots and target slots are both distinct. This description uses only the ordered groups and not the internal arrangement of slots.

The independent permutations within each source group and within each target group commute with A. More explicitly, on the full active-move space, consider the mutually orthogonal decomposition into (a) vectors constant on every cell, (b) source-contrast subspaces (for a fixed i, zero-sum source dependence with arbitrary target dependence on the union of j>=i), and (c) column-contrast subspaces after restricting to source-constant dependence (for fixed j, zero-sum target dependence with arbitrary source-group dependence on i<=j). This exhausts the space by decomposing each rectangular cell into constants and zero-sum coordinates in its two factors.

On source-contrast subspace i, every interaction with any other source group vanishes by summing the zero-sum source vector. Within group i all intervals overlap at c_i, so the matrix is (J_(s_i)-I) tensor (J_(T_i)-I), where T_i=sum_(j>=i)u_j<=ell. Restricted to zero-sum source dependence this becomes -I tensor (J_(T_i)-I). Its least eigenvalue is -(T_i-1)>=-(ell-1). The corresponding argument for a fixed target group j gives minimum at least -(sum_(i<=j)s_i-1)>=-(ell-1) on its column-contrast subspace, and preserves source-constant dependence. Thus all contrasts are automatically nonnegative for D. The no-critical-cut moves are also nonnegative. It remains exactly to check the cell-constant block.

Index its cells lexicographically by (i,j), i<=j. Put w_(i,j)=s_i*u_j and let R be the quotient matrix:
R_(i,j),(a,b) = (ell-1) 1_((i,j)=(a,b)) + 1_([i,j] intersects [a,b]) (s_a-1_(i=a))(u_b-1_(j=b)).
Then D restricted to cell-constant vectors v has quadratic value v^T diag(w) R v. This matrix is symmetric, and every leading principal minor has the sign of the corresponding minor of R, since each w is strictly positive. Consequently positivity of D is equivalent to positive semidefiniteness of this t(t+1)/2 dimensional symmetric matrix. Strict positivity of its leading principal minors suffices by Sylvester's criterion.

## 2. At most three cuts

For t=0 there are no interactions. For t=1 the sole cell has positive diagonal ell-1+(s_1-1)(u_1-1), and the contrast estimate completes the proof.

For t=2 set g_1=x+1, x>=0. In lexicographic cell order R is
```
[2x+2, 2,    0   ]
[x+1,  x+3,  x+1 ]
[0,    2,    2x+2]
```
Its leading principal determinants are 2(x+1), 2(x+1)(x+2), 4(x+1)^3, all strictly positive.

For t=3 set g_1=x+1, g_2=y+1 with x,y>=0. R is
```
[2x+y+3, y+1,    2,       0,          0,       0      ]
[x+1,    x+2y+3, 2,       y(x+1),     2(x+1),  0      ]
[x+1,    y+1,    x+y+4,   (x+1)(y+1), x+1,     y+1    ]
[0,      2y,     4,       xy+x+y+3,   2x,      0      ]
[0,      2(y+1), 2,       x(y+1),     2x+y+3,  y+1    ]
[0,      0,      2,       0,          x+1,     x+2y+3 ]
```
The leading determinants, in order, are
1. 2x+y+3;
2. 2(x+y+2)^2;
3. 2(x+y+2)^2(x+y+3);
4. 2(y+1)(x+y+2)(x^3+4x^2+xy+9x+3y+10);
5. 2(x+1)(y+1)(x+y+4)(x^2y+3x^2+3xy+7x+y^2+5y+6);
6. 4(x+1)(y+1)(x+y+4)(x^3+x^2y^2+3x^2y+5x^2+3xy^2+8xy+8x+y^3+5y^2+8y+5).

These are strict positive products for every nonnegative pair x,y, with no bound on gaps or ell. Sylvester's criterion finishes the theorem.

The nine determinant identities were kernel-checked for arbitrary integer x,y, not sampled, in [PolyCritical74.lean](../sims/PolyCritical74.lean), using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Its sparse polynomial arithmetic proves the evaluation laws for addition and multiplication and a recursive signed Laplace expansion; equality of explicit coefficient lists is checked by kernel decide. All nine printed axiom reports are [propext, Classical.choice, Quot.sound], no sorry or native_decide. The identification with the cell quotient, contrast decomposition, Sylvester criterion and positivity of the displayed factors are analytic, not claimed formalized in that file.

## 3. Sharp obstruction at four cuts

Take occupancy (2,2,1,0,2,1,0,2,1,0,0), whose partial heights are (1,2,2,1,2,2,1,2,2,1,0). Thus ell=11, critical cuts are 1,4,7,10 and all three gaps equal 3. There are ten cells in lexicographic order. Give every move in the respective cell value
(0,1,-1,-1,1,-1,-1,1,1,0),
and all other downward moves value zero. The [exact witness checker](../sims/critical_cuts_witness74.py) computes the quotient form and independently enumerates the individual source/target slot interactions; both give -10. These values are compatible with clone-invariant f on the center and its downward neighbors: every move within a specified ordered pair of clone blocks belongs to the same cell, so each resulting occupancy vector is assigned an unambiguous value (take f(center)=0 and f(neighbor)=-v). Therefore the obstruction survives restriction to clone-invariant functions, not just arbitrary edge vectors.

## Consequences and limits

The pointwise route is fully resolved for up to three critical cuts. Negative residuals for four cuts may still be compensated by neighboring excursions and induced squares; neither this theorem nor its sharp obstruction settles the original spectral-gap conjecture. A global proof can discard every local contrast sector and focus on the low-dimensional critical-cut cell constants, keeping the global context Laplacian. This is a more precise target than an arbitrary local negative-gradient estimate. No new complete original solution, external priority, or independent review is asserted.
