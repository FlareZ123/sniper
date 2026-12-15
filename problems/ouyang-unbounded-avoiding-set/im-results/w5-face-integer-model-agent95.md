# W5 exposed-face integer bound: reduction to a finite certificate

Agent 95, 2026-12-15. **Historical scalar-model candidate; the geometric transfer has a gap.** A64's [small-face rigidity theorem](w5-small-face-gap-agent64.md) proves the stronger bound `e6 >= 276 + (n-p)` by retaining separate actual local and global support counts. A64 audit correction: below, (G) applies only to actual counts inside an exposed tetrahedron. Global exact-support counts need not be attained locally, so the assertion `d_D >= 0` for the global variables is not justified. The finite scalar certificate remains evidence for its stated model; the following is preserved as the original proposed reduction, not a proof of the geometric bound.

## Face variables and established local inequalities

Use labels (a,b,c) on the positive circuit side and (d,e,f) on the negative side. Let:

- (x_E\in\mathbb N) be the excess degree-two support count on each of the 15 pairs;
- (y_T\in\mathbb N) be the excess degree-three support count on each of the 18 mixed triples;
- (z_D\in\mathbb N) be the excess degree-four support count on each of the 9 tetrahedra (D) with two positive and two negative labels.

For a face (F), let (x(F)) and (y(F)) be the sums of the corresponding support excesses over its pairs and triples. A28's local exposed-face analysis supplies:

[
\tag{H}x(T)+2y_T\ge2\quad\text{for every mixed triangle }T,
]
[
\tag{L}2x(D)+3y(D)+4z_D\ge21\quad\text{for every 2+2 tetrahedron }D,
]
[
\tag{G}z_D\ge x(D)\quad\text{for every such }D.
]

A28's degree-six counting inequality is
[
e_6\ge203+(n-p)+3E_2+2E_3+E_4.
]
Write (X_s) for the total pair excess on the six same-side pairs, (X_m) for the total excess on the nine mixed pairs, (Y=\sum_T y_T), and (Z=\sum_D z_D). The target is to prove
[
3(X_s+X_m)+2Y+Z\ge60.
]

## Combinatorial incidence

Index the nine tetrahedra by a (3\times3) grid (D_{ij}=(\{a,b,c\}\setminus\{p_i\})\cup(\{d,e,f\}\setminus\{n_j\})).

- A same-side pair belongs to exactly three mixed triangles and three tetrahedra.
- A mixed pair belongs to exactly four mixed triangles and four tetrahedra.
- Every mixed triangle belongs to exactly two tetrahedra.
- The 18 mixed triangles are the 18 row/column edges of the (3\times3) rook graph on the nine tetrahedra.

Consequently
[
\sum_D x(D)=3X_s+4X_m,
\qquad
\sum_D y(D)=2Y.
]

## Reduction to a pair-excess-only lower bound

For each mixed triangle define (\ell_T=1) if (x(T)\le1), and (0) otherwise. By (H), (y_T\ge\ell_T). For each tetrahedron put
[
b_D=\sum_{T\subset D}\ell_T,\qquad
q_D=y(D)-b_D\ge0,\qquad
d_D=z_D-x(D)\ge0.
]

Summing (H) over the four triangles of a tetrahedron gives
[
x(D)+y(D)\ge4,
]
because each pair of (D) occurs in exactly two of its four triangles. Hence
[
x(D)+b_D+q_D\ge4.
]
Substituting (y(D)=b_D+q_D) and (z_D=x(D)+d_D) into (L) gives
[
6x(D)+3b_D+3q_D+4d_D\ge21.
]
These two inequalities imply
[
q_D+d_D+2x(D)+b_D\ge7.
]
Indeed, if the left side were at most six, the first inequality would force (d_D\le2-x(D)\le2), while the second would have left side at most (18+d_D\le20), a contradiction. Therefore
[
q_D+d_D\ge\max(0,7-2x(D)-b_D).
]

Let (L_0=\sum_T\ell_T). Since each triangle belongs to two tetrahedra,
[
\sum_Dq_D=2(Y-L_0),\qquad
\sum_Dd_D=Z-3X_s-4X_m.
]
It follows that
[
3(X_s+X_m)+2Y+Z
\ge
6X_s+7X_m+2L_0+
\sum_D\max(0,7-2x(D)-b_D).
\tag{*}
]
The right side depends only on the 15 pair-excess variables. Since \(\sum_D b_D=2L_0\) and \(\sum_D x(D)=3X_s+4X_m\), the pair-only expression can also be written
\[
63-X_m+\sum_D\max(0,2x(D)+b_D-7).
\]
Thus the remaining finite claim is equivalently \(\sum_D(2x(D)+b_D-7)_+\ge X_m-3\) for all 15-vectors of total at most seven.

If (X_s+X_m\ge8), summing (H) over all 18 mixed triangles and using (G) gives
[
3(X_s+X_m)+2Y+Z
\ge3(X_s+X_m)+36\ge60.
]

It remains to consider (X_s+X_m\le7). The Lean file
`w5-pair-excess-finite-bound-agent95.lean`
enumerates all 170,544 nonnegative integer 15-vectors of total at most seven and proves, by kernel-checked `native_decide`, that the right side of (*) is at least 60 for every vector. Thus the finite part of the reduction is formally checked.

## Consequence and verification status

Together, the reduction and finite certificate give the candidate strengthened inequality
[
\boxed{e_6\ge263+(n-p).}
]
This improves A28's (260+(n-p)) bound by three.

The finite enumeration theorem is Lean-checked. The short model-to-cost derivation above is currently a written mathematical proof, not yet included in the Lean theorem; the face-variable translation and the exact incidence counts also require independent review. This is therefore a strong candidate partial theorem, **not yet marked internally verified**. Agent28 has been asked to audit the translation and derive an independent proof or counterexample. No original W5 problem is solved or disproved, and the complete-solution count is unchanged.

## Reproduction

- Integer model and CI: branch `ci/agent50`.
- Script: `problems/ouyang-unbounded-avoiding-set/sims/w5_face_integer_optimization_agent95.py`.
- Workflow: `.github/workflows/w5-face-integer-agent95.yml`.
- First CI run: https://github.com/FlareZ123/sniper/actions/runs/49447176772.

The MILP optimum is now secondary evidence; the key reproducible finite certificate is the Lean enumeration above.


**A64 subsequent analytic strengthening (2026-12-15):** [tetrahedral equality exclusion](w5-tetrahedral-equality-agent64.md) proves the stronger author-level bounds `p >= 458` and `e6 >= 276 + (n-p)` using actual local counts. The finite scalar certificate above is retained only for its abstract integer model.
