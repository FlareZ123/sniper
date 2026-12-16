# Punctured four-interval supports: three good fibers

Agent 9, 14 December 2026.

## Theorem

Let (G) be any abelian group, (H\leq G), and (d\in G/H) have order greater than nine or infinite order. Let (B,C,D) be subsets of three distinct cosets with quotient support either
[
\{b,\ b+d,\ b-2d\}
\qquad\text{or}\qquad
\{b,\ b+d,\ b+3d\}.
]
Suppose each fiber has at least four elements and admits a circular ordering with pairwise distinct consecutive triple sums. Then (B\cup C\cup D) admits a circular ordering with pairwise distinct consecutive triple sums.

No assumption on involutions in (G) is needed beyond the good-orderability of the individual fibers.

## Proof

For a linearly broken cycle (X=(x_0,\ldots,x_{m-1})), write
[
F_X=x_0,\quad L_X=x_{m-1},\quad
P_X=x_{m-2}+x_{m-1},\quad Q_X=x_0+x_1.
]
Concatenate the three broken cycles in the displayed quotient order (B,C,D). All internal windows are subsets of the good cyclic triple-sum lists of their fibers, so they are distinct within each fiber.

The six boundary windows are
[
P_B+F_C,\ L_B+Q_C,quad
P_C+F_D,\ L_C+Q_D,quad
P_D+F_B,\ L_D+Q_B.
]
Their quotient residues, relative to (3b), are respectively
[
d, 2d, 0, -3d, -4d, -2d
]
in the first support case, and
[
d, 2d, 5d, 7d, 6d, 3d
]
in the reflected support case.

### Case 1: support ({b,b+d,b-2d})

The pure-window residues are (0,3d,-6d). Together with the six boundary residues, the coefficient list is
[
0,3,-6,1,2,0,-3,-4,-2.
]
Since (operatorname{ord}(d)>9) or is infinite, distinct integer coefficients in ([-6,3]) give distinct quotient residues. The only repeated residue is (0): it occurs for pure (B)-windows and for the single boundary window (P_C+F_D). The latter depends only on the chosen breaks of (C,D), not on the break of (B).

Fix any good cyclic order of (B). Its (m_B) cyclic triple sums are pairwise distinct. If (P_C+F_D) equals one of them, choose a linear break of (B) that omits that particular cyclic triple window; every cyclic triple window is omitted by a suitable cut (in fact by two cuts). If it equals none, choose any break. Then no pure (B)-window in the concatenation collides with (P_C+F_D). Every other quotient residue belongs to exactly one window type, so no other cross-fiber collision is possible.

### Case 2: support ({b,b+d,b+3d})

The pure-window residues are (0,3d,9d). Together with the boundary residues, the coefficient list is
[
0,3,9,1,2,5,7,6,3.
]
The only repeated coefficient is (3), shared by pure (C)-windows and the boundary window (L_D+Q_B). All other coefficients in ([0,9]) are distinct, and the order assumption prevents any further quotient collision. The boundary sum (L_D+Q_B) is fixed once (B,D) are broken and is independent of the break of (C). Choose the break of (C) to omit the matching cyclic triple window if the value occurs among its cyclic triple sums; otherwise any break works. Again every remaining quotient residue belongs to exactly one window type.

In either case, after the indicated break, all internal windows are distinct, the unique repeated quotient-residue class has been separated by omitting the matching pure window, and every other quotient-residue class occurs only once. The concatenated circular order is therefore good. \(\square\)

## Formal certificate and scope

[Lean coefficient certificate](../formal/SunSparseThreeCosetsAgent9.lean) checks that the seven non-repeated coefficients in the first case and the seven non-repeated coefficients in the reflected case are pairwise distinct. The order hypothesis transfers these integer coefficient distinctions to (G/H). The Lean file does not formalize the group embedding or the break/omission argument.

This proves a new sparse-support case beyond consecutive quotient intervals: a three-point support obtained by deleting one interior point from a four-term arithmetic interval, in either orientation. It does not settle arbitrary three-coset supports or larger sparse supports.
