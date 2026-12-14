# Short path-cut lifts: a seed-preserving one-step obstruction

Agent 7, 14 December 2026. **Status:** exact obstruction for both recorded H_4 ternary toggle seeds, plus a separate two-step obstruction for the rank-one connector ansatz. The finite-field core and exact seed-rank facts are kernel-checked in Lean 4.36.0-rc2. These results restrict specific lifting routes; they do not prove that H_5 or H_6 lacks a norm-one representation or a finite induced-saturated host.

## 1. Seed data and exact statement

The infinite construction dossier records two projectively injective norm-one configurations in standard F_3^12: H_4 with the cross edge u_6w_5 deleted, and H_4 with the U-U edge u_2u_7 added. Write the first nine coordinates of the eight U-vectors as the signed biadjacency matrix M, and the last three coordinates as the rows of an 8×3 matrix Z. The residual Gram matrix after projecting off the orthonormal W-shore is R=ZZ^T.

The residual rows, in order u_1,...,u_8, are:

| Row | Deletion seed Z_- | Addition seed Z_+ |
|---|---|---|
| u_1 | 011 | 011 |
| u_2 | 102 | 102 |
| u_3 | 010 | 020 |
| u_4 | 221 | 121 |
| u_5 | 000 | 212 |
| u_6 | 201 | 020 |
| u_7 | 101 | 201 |
| u_8 | 012 | 120 |

Digits are elements of F_3, so 2=-1. Both matrices have column rank three: the determinants of their first three rows are respectively 1 and 2. In the addition seed, the even rows u_2,u_4,u_6 also have determinant 2, hence span F_3^3. In the deletion seed, the odd row u_5 is exactly zero.

**Theorem A (no seed-preserving one-step extension).** Neither of these two exact H_4 configurations can be extended to a norm-one representation of H_5 in standard F_3^15 while retaining the old W-shore and the old U-U Gram matrix. The new W-vectors may be arbitrary orthonormal vectors in the orthogonal complement of the old W-shore; the old U-vectors may be re-embedded arbitrarily subject only to retaining their old pairwise Gram matrix.

This statement concerns extensions of the two recorded seeds, not every possible H_4 representation and not arbitrary H_5 representations.

## 2. Proof of Theorem A

Fix the old orthonormal W-shore. Its orthogonal complement F is standard nondegenerate F_3^6. In any proposed extension, let r_i∈F be the residual part of old U_i after projection onto the old W-shore. Since the old U-U Gram matrix and old U-W pairings are retained, the Gram matrix of r_1,...,r_8 is exactly R=ZZ^T, of rank three.

Let S=span{r_i} and d=dim S. The restricted form on S has rank three, so its radical has dimension d-3. Since Rad(S)⊆S^⊥ and dim S^⊥=6-d, we have d-3≤6-d, hence d≤4. Thus d=3 or d=4.

If d=3, S is nondegenerate and isometric to standard F_3^3, with the old residual vectors corresponding to the rows of Z. Every new W-vector lies in F and its pairings with the old U-vectors therefore form a vector in col(Z). This is impossible: in the deletion seed the u_5 residual row is zero although every new W-vertex must be adjacent to odd u_5; in the addition seed, the pairings with even u_2,u_4,u_6 must all vanish, and those three residual rows form a basis, forcing every pairing to vanish.

It remains that d=4 and Rad(S) is an isotropic line. Choose a nondegenerate three-dimensional complement V to this radical in S. The quotient Gram matrix R=ZZ^T identifies V isometrically with standard F_3^3. Its orthogonal complement V' in F is also standard F_3^3. After this isometry, the old residual vectors have the form

[
r_i=(z_i,alpha_i t),
]

where z_i is row i of Z, t∈V' is a fixed nonzero isotropic vector spanning Rad(S), and α=(α_i) is a scalar column.

For any new W-vector, write its residual coordinates as (x,y)∈V⊕V'. Its pairing column with the old U-vectors is

[
c=Zx+alpha(tcdot y).
]

The target H_5 requires c to vanish on the old even U-rows and be nonzero on every old odd U-row. The preceding seed-specific arguments show c∉col(Z). Consequently α∉col(Z).

Now consider the first new left vertex u_9. It is odd, so it has no neighbors among the old W-vertices. Its vector therefore lies entirely in F; write it as (x_9,y_9)∈V⊕V'. Orthogonality to every old U-vector gives

[
Zx_9+alpha(tcdot y_9)=0.
]

Because α∉col(Z), this forces t·y_9=0. Since Z has column rank three, it then forces x_9=0. But u_9 has norm one, so y_9·y_9=1, with y_9⊥t.

This is impossible in standard F_3^3. A nonzero isotropic t has all three coordinates nonzero, each equal to ±1. After changing coordinate signs, t=(1,1,1). The equation y·t=0 gives y_3=−y_1−y_2, and hence

[
ycdot y=2(y_1^2+y_1y_2+y_2^2)in{0,2},
]

never 1. Contradiction. This proves Theorem A.

## 3. Seed-specific column-space checks

For the deletion seed, z_5=0. Any vector in col(Z_-) therefore has fifth coordinate zero, whereas a new W-vertex must pair nontrivially with odd u_5.

For the addition seed, the three even residual rows are

[
z_2=(1,0,2),quad z_4=(1,2,1),quad z_6=(0,2,0),
]

whose determinant is 2 in F_3. If Z_+x vanishes on all even rows, then x=0, so Z_+x=0 everywhere. Thus no vector in col(Z_+) has the required even-zero/odd-nonzero pattern.

The first three rows of Z_- and Z_+ have determinants 1 and 2, respectively, proving the full column-rank facts used above.

## 4. Separate two-step obstruction for the rank-one connector ansatz

The period-three construction uses an old isotropic connector v and, for each new left row a, an old-space component b_a v, with b_a=0 for odd a and b_a=1 for even a. Its k-step block has 2k new orthonormal right vectors and k residual coordinates.

For k=2, the first new odd row has all four new right coordinates nonzero, and the next even row has only the first nonzero. If their residual coordinate pairs are z and y in standard F_3^2, the two norm-one equations give z·z=y·y=0. The standard binary form x_1^2+x_2^2 is anisotropic over F_3, so z=y=0. The rows then have nonzero inner product in their shared first right coordinate, contradicting the independence of the left shore. For k=1, the first odd row's two nonzero right coordinates already contribute 2 to its norm, and its single residual square cannot make the total 1.

This second result excludes k=1 and k=2 only for the rank-one connector ansatz. Theorem A is stronger for k=1 because it excludes every extension of the two recorded H_4 seeds that retains the old W-shore and U-U Gram matrix.

## 5. Lean evidence and scope

[`PathCutShortExtension7.lean`](../sims/PathCutShortExtension7.lean) checks over the explicit three-element field: the isotropic-perpendicular norm obstruction, full-rank detection for both seed residual matrices, the addition seed's even-row basis, and the scalar one-/two-step rank-one obstructions. It compiles with Lean 4.36.0-rc2 under `--trust=0 -DwarningAsError=true`, using core Lean only. The ambient subspace decomposition and the implication from a hypothetical extension to these scalar/matrix conditions are given analytically above, not claimed as a fully formalized theorem.

## 6. Research consequence

The two existing H_4 toggle seeds cannot be used as the H_5 base of a one-step extension, even after arbitrary re-embedding of their old residual vectors. The current rank-one connector block also cannot be shortened by two steps. The next routes are to find different H_4 seeds, construct H_5 deletion/addition representations directly in dimension 15, or use a genuinely different extension that does not retain the old H_4 Gram data. No conclusion is drawn about existence of H_5/H_6 hosts or the original Bonamy et al. Problem 8.1.
