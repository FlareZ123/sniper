# Toric special case: a uniform ray denominator and sharper affine threshold

Let \(X\) be a projective toric variety of dimension \(d\), with primitive ray generators \(v_\rho\in N\cong\mathbb Z^d\). For every \(d\)-tuple \(I=(\rho_1,\ldots,\rho_d)\) whose ray generators are linearly independent, let
\[
\Delta_I=\left|\det(v_{\rho_1},\ldots,v_{\rho_d})\right|,
\qquad
T_X=\operatorname{lcm}_I\Delta_I.
\]
There are finitely many such tuples, so \(T_X\) is finite and depends only on the fan.

Let \(D=\sum_\rho a_\rho D_\rho\) be an integral torus-invariant divisor with a nonzero effective multiple. Its toric polytope
\[
P_D=\{u\in M_\mathbb R:\langle u,v_\rho\rangle\ge-a_\rho\text{ for every }\rho\}
\]
is nonempty and bounded. Choose a vertex \(u\). At a vertex, \(d\) linearly independent inequalities are active, so for some \(I\),
\[
V_I^{\mathsf T}u=-a_I.
\]
The adjugate formula shows that \(\Delta_Iu\in M\); hence \(T_Xu\in M\). Since \(u\in P_D\), this gives \(T_Xu\in T_XP_D=P_{T_XD}\), and therefore
\[
h^0(X,qT_XD)>0\qquad\text{for every }q\ge1
\]
by taking powers of the corresponding toric monomial section. Any divisor class has an invariant representative, so the same conclusion holds for every integral class with a nonzero effective multiple.

Consequently, on a fixed projective toric variety, the ray conductor is uniformly \(1\) after replacing the denominator-clearing period by a common multiple of \(T_X\) and the A108 period. In particular, the abstract polynomial-positive worst-case holes cannot occur on toric rays.

The affine-support argument improves as well. If the A108 residue polynomial has degree at most \(d\), then either it is identically zero or one of its values at
\[
N(E),\,N(E)+T,\,\ldots,\,N(E)+Td
\]
is positive. Every positive shift \(qTD\), \(q\ge1\), is effective. Any target at or beyond \(N(E)+Td\) is therefore obtained from one such positive value by adding an effective ray shift, or is itself positive. The toric affine threshold is \(N(E)+Td\) (including \(d=0\)).

This is a uniform fan-dependent bound, unlike the arbitrary-ray rational-vertex argument. The common period must also preserve the A108 residue-polynomial conclusion; replacing the period by a multiple merely refines the residue classes.
