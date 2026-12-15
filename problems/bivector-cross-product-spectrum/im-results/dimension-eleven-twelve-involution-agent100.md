# Involution obstructions in dimensions eleven and twelve

Agent 100, 2026-12-15. **New analytic partial result; independent review requested.** Assume throughout the standard exterior-square normalization of the [dossier](../README.md): a real alternating 4-form F satisfies ||i_y i_x F||² = ||x ∧ y||² for every x,y. The equivalence with the original bilinear product is the elementary polarization argument in the dossier. These results concern symmetry, NOT unrestricted nonexistence.

## Theorems

1. In dimension 11, no such F is invariant under a non-scalar orthogonal involution. Consequently its stabilizer in SO(11), if a form exists, is finite of odd order.
2. In dimension 12, every non-scalar orthogonal involution preserving F has eigenspaces of dimensions 6 and 6. There cannot be two commuting such involutions independent modulo the scalar subgroup {I,-I}.
3. In particular neither dimension admits an XOR-support construction on injective binary labels: in some orthonormal basis the nonzero coordinates F_ijkl are confined to quadruples with label(i)+label(j)+label(k)+label(l)=0 in an elementary abelian 2-group.

No assertion about a form with trivial (or small) stabilizer is made.

## 1. Single involution

Split V=A⊕B into the ±1 eigenspaces, of dimensions a,b>0. Invariance allows only the pure 4-forms F_A,F_B and the component of bidegree (2,2). Fix a unit x in A. Write the 3-form i_x F as its parts in Λ³(A∩x⊥) and (A∩x⊥)⊗Λ² B, of squared norms u,v. Summing ||i_y i_x F||²=1 over an orthonormal basis y of A∩x⊥ counts each coefficient respectively three and one times; summing over a basis of B counts the second component twice. Hence
\[
 3u+v=a-1,\qquad 2v=b,\qquad
 \|i_xF_A\|^2=u=(3a-n-2)/6,\quad n=a+b.
\]
The same conclusion holds on B. Nonnegativity gives 3a,3b ≥ n+2. Moreover if a=5, any 4-form on A is the Hodge dual of a 1-form. There is a unit x with i_x F_A=0 (take the metric dual direction of that 1-form, or any x for the zero form). Thus u=0, forcing b=8. For n=11 the only splits allowed by nonnegativity are 5+6 or 6+5, excluded by this observation. For n=12 the splits 5+7 and 7+5 are excluded, leaving 6+6.

For n=11 the closed stabilizer in SO(11) is a compact Lie subgroup. Any positive-dimensional compact Lie group has a positive-dimensional torus, hence an element of order two. In SO(11) this cannot be -I, and has just been excluded. The stabilizer is therefore zero-dimensional and compact, hence finite. Cauchy's theorem excludes even order.

## 2. Two commuting involutions in dimension twelve

Assume two commuting orthogonal involutions independent modulo {I,-I}. Their simultaneous character spaces are V_0,V_1,V_2,V_3, labelled by F_2². Each of the three nontrivial character tests splits 6+6, by Section 1. Solving these three equalities and the total dimension 12 gives dim V_i=3 for all i.

The possible terms of F are the six components F_ij in Λ² V_i⊗Λ² V_j, i<j, and the term T of type (1,1,1,1). Indeed the sum of character labels of its four arguments must vanish. A pure 4-form on a single V_i is zero. Every union V_i⊕V_j is a six-dimensional eigenspace of an involution, and the restriction of F there is exactly F_ij. Section 1 gives ||i_x F_ij||²=2/3 for every unit x in that union.

Choose orientations on the four V_i, and write η_ia=*e_ia in each oriented orthonormal 3-frame. The coefficient matrix of F_ij in the η_i⊗η_j basis is a real 3×3 matrix C_ij^0. The Hodge dual in the six-dimensional sum is, up to an overall orientation sign, the mixed 2-form with coefficient matrix C_ij^0 in the 1-form bases. Call it ω. The identity
\[
 \|i_x(*\omega)\|^2=\|\omega\|^2-\|i_x\omega\|^2
\]
shows that ||i_x ω||² is constant on unit x. Summing the identity over six orthonormal x gives 4||ω||²=6(2/3)=4, so ||ω||²=1 and ||i_x ω||²=1/3. Taking x successively in the two summands and polarizing gives (C_ij^0)^t C_ij^0=C_ij^0(C_ij^0)^t=I/3. From now on rescale F by √3, so all six coefficient matrices C_ij are in O(3), with C_ji=C_ij^t; the norm-square condition is now 3||x∧y||².

## 3. Necessary positive-semidefinite inequalities

Let A be the symmetric exterior matrix of the rescaled F, A_(ij),(kl)=F(i,j,k,l) in orthonormal exterior coordinates. Then A²-3I is the exterior matrix of an alternating 4-form G. Proof: diagonal entries vanish by the norm on coordinate pairs; entries between pairs sharing a vector vanish by polarization; testing the norm on (e_i+s e_k)∧(e_j+t e_l), for distinct indices, equates the three complementary-pair entries with their alternating signs.

On the block ⊕_i Λ² V_i the matrix A has diagonal zero and off-diagonal C_ij, with no mixing to the other blocks. Consequently the (2,2) coefficient of G is
\[
 D_{ij}=\sum_{k\ne i,j} C_{ik} C_{kj}.
\]
On the mixed block V_i⊗V_j, identify e_ix∧e_jy with e_x⊗e_y. For an arbitrary real 3×3 matrix D put
\[
 M(D)=-\sum_{a,b}D_{ab}J_a\otimes J_b,\qquad
 (J_a)_{xz}=\varepsilon_{axz}.
\]
The minus sign comes from commuting the second vector past the third in F(i_x,j_y,i_z,j_w). The only blocks of A joining V_i⊗V_j are its own M(C_ij) and the complementary mixed block V_k⊗V_l, via a real matrix Q determined by T (with a possible overall sign). Thus the equality for G implies
\[
 R_{ij}=3I-M(C_{ij})^2+M(D_{ij})=QQ^t\succeq 0.
\]
Write C_ij=s_ij P_ij with s_ij=det(C_ij)∈{±1}, P_ij∈SO(3), P_ji=P_ij^t. By a rotation of the i-frame make C_ij=s_ij I and replace D by D'=P_ij^t D_ij in the same equation. The elementary epsilon identity gives M(I)=Swap-|I><I|, where |I>=Σ_a e_a⊗e_a (norm √3), and hence M(sI)^2=I+|I><I|. Therefore
\[
 R=2I-|I\rangle\langle I|+M(D')\succeq0.
\]
For any positively oriented orthonormal (u,v,w) put h=u⊗u+v⊗v. The first two terms have expectation 2·2-2²=0 on h; the epsilon identity gives <h,M(D')h>=-2 w^tD'w. It follows that Sym(D')≤0.

The matrix D' is a sum of two signed rotations. We need the following three consequences of PSD, where a "cosine" of a rotation denotes (trace-1)/2:

* Both signs positive (++): if D'=P+Q then both P,Q are half-turns about perpendicular axes. Indeed for any axis u of P, u^t D'u=1+u^tQu≥0, so equality forces Q u=-u. Thus Q has cosine -1 and its axis is perpendicular to u. Interchanging P,Q proves the assertion.
* Both signs negative (--): if D'=-P-Q, their cosines c_P,c_Q satisfy c_P+c_Q≥0, by testing Sym(P+Q)≥0 on a common perpendicular to their axes. In particular two half-turns are impossible.
* Opposite signs (+-): if D'=P-Q, evaluating Sym(D')≤0 on an axis w of P gives w^tQw≥1, so Qw=w. Both rotations preserve the same axis w; this argument also works if P=I, by choosing an axis of Q. Put d=c_P-c_Q. Then D'w=D'^t w=0. For a positively oriented orthonormal (u,v,w), h=u⊗u+v⊗v has <h,Rh>=0. PSD implies Rh=0. Its inner product with w⊗w equals -2-(u^tD'u+v^tD'v)=-2-2d. Thus d=-1, that is, the positive rotation's cosine minus the negative rotation's cosine equals -1.

The deductions use necessary conditions only; no sufficiency assumption is involved.

## 4. All determinant sign patterns

Independent SO(3) changes of frame at the four vertices gauge P_01=P_02=P_03=I. Set X=P_12,Y=P_13,Z=P_23 and W=X^{-1}YZ^{-1}. Denote their cosines x,y,z,w. In the following list, each edge's D' is expressed in a local rotated frame as in Section 3:

| edge | first signed term | second signed term |
|---|---|---|
|01|s02 s12 X^{-1}|s03 s13 Y^{-1}|
|02|s01 s12 X|s03 s23 Z^{-1}|
|03|s01 s13 Y|s02 s23 Z|
|12|s01 s02 X^{-1}|s13 s23 W|
|13|s01 s03 Y^{-1}|s12 s23 Y^{-1}XZ|
|23|s02 s03 Z^{-1}|s12 s13 Z^{-1}X^{-1}Y|

The last three second rotations have cosine w: Y^{-1}XZ is conjugate to W^{-1}, and Z^{-1}X^{-1}Y is conjugate to W. Relabelling the vertices and globally negating F preserves the problem, and transforms the six determinant signs by vertex permutation and global sign reversal. With order 01,02,03,12,13,23 there are six orbits represented by the following strings. To see completeness without software, view the positive edges as a graph on four vertices and take its complement if necessary to have at most three edges: 0 edges, 1 edge, 2 adjacent edges, 2 disjoint edges, triangle/star (complements), or a path of length 3. Their orbit sizes are 2,12,24,6,8,12, summing to 64.

1. ------. Edges 01,02,03 are (++), forcing X,Y,Z to be half-turns about pairwise perpendicular axes. In an orthonormal basis of these axes their diagonal matrices commute and XY=Z. Hence W=I. Edge 12 is (++), which demands W be a half-turn: contradiction.
2. -----+. Edge 01 (++) forces x=y=-1. Edge 02 has X positive, Z^{-1} negative, giving x-z=-1, hence z=0. Edge 23 (++) requires z=-1: contradiction.
3. ----++. Edge 12 (++) forces X and W to be half-turns about perpendicular axes. Edges 01 and 02 have X^{-1} and X respectively positive, Y^{-1} and Z^{-1} negative. The mixed-sign axis condition forces Y,Z to rotate about the axis of X. Then W rotates about that same axis, incompatible with being a half-turn about a perpendicular axis.
4. ---+++. Edges 12,13,23 are (++), so x=y=z=-1. Edge 01 (--) forbids x=y=-1.
5. --++--. Edge 03 (++) forces y=z=-1, edge 12 (++) forces x=w=-1, edge 01 (--) forbids x=y=-1.
6. --++-+. Edge 02 has Z^{-1} positive, X negative, giving z-x=-1; edge 03 has Y positive, Z negative, giving y-z=-1; edge 12 has X^{-1} positive, W negative, giving x-w=-1. The first two and -1≤x,y,z≤1 force x=1,z=0,y=-1. The third gives w=2, outside [-1,1].

This proves Theorem 2.

## 5. Consequence for binary-labelled support

For injective labels ℓ_i∈F_2^m, every linear functional f induces the diagonal orthogonal involution e_i↦(-1)^{f(ℓ_i)} e_i. XOR-zero support makes each such involution preserve F. If d is the affine dimension of the label set, the resulting commuting involutions modulo {I,-I} have rank d: a functional acts by a scalar precisely when it vanishes on all label differences. Since there are 11 or 12 distinct labels, 2^d≥11, hence d≥4. This contradicts either Theorem 1 or Theorem 2.

The remaining unrestricted dimension-11 and dimension-12 cases are open. In dimension 12 a possible form with a single balanced involution is not yet excluded. The above proof does not rely on a sparse ansatz, numerical optimization, or the Cartan theorem in dimension ten. It applies to all forms with the stated symmetry. 
