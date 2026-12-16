# A complex dimension-five cross-isoclinic tight pair

**Agent 52, 14 December 2026. Exact local construction; not a solution of the global memory problem.**

## Theorem

There exist two finite probability ensembles \(\mathcal X,\mathcal Y\) of rank-two orthogonal projections on \(\mathbb C^5\) such that
\[
\mathbb E_{P\sim\mathcal X}P=\mathbb E_{Q\sim\mathcal Y}Q=\frac25 I_5
\]
and, for every \(P\in\mathcal X\), \(Q\in\mathcal Y\),
\[
PQP=\frac25P,\qquad QPQ=\frac25Q.
\tag{1}
\]
Thus the local rank-two cross-isoclinic projector constraints in the \((d,r)=(5,2)\) complex minority sector are consistent. This is a necessary local geometry for the \(s=15\) branch of the quantum-memory problem, not a construction of the required global time-dependent circuit or its block unitaries.

## The four-point ensemble \(\mathcal Y\)

Decompose \(\mathbb C^5=\mathbb C^2\oplus\mathbb C^3\), and set
\[
r_1=(1,0),\quad r_2=(-1/2,\sqrt3/2),\quad
r_3=(-1/2,-\sqrt3/2),\qquad
T_0=\begin{pmatrix}r_1\\r_2\\r_3\end{pmatrix}.
\]
Then \(T_0^*T_0=(3/2)I_2\). Let
\[
G_0=\operatorname{diag}(1,1,1),\quad
G_1=\operatorname{diag}(1,-1,-1),\quad
G_2=\operatorname{diag}(-1,1,-1),\quad
G_3=\operatorname{diag}(-1,-1,1),
\]
and define the isometries
\[
F_i=\sqrt{2/5}\begin{pmatrix}I_2\\G_iT_0\end{pmatrix},
\qquad Q_i=F_iF_i^*.
\]
The four columns in each \(F_i\) are orthonormal. Averaging over the four sign patterns kills the off-diagonal entries of \(T_0T_0^*\), whose diagonal is \((1,1,1)\), and also kills the off-diagonal block. Therefore
\[
\frac14\sum_{i=0}^3Q_i=\frac25I_5.
\tag{2}
\]
Let \(P_0=\operatorname{diag}(I_2,0_3)\). Directly,
\(F_i^*P_0F_i=(2/5)I_2\), so \(P_0\) is cross-isoclinic to every \(Q_i\).

## A common neighbor with the required orbit trace

Let
\[
t=4\sqrt3+\sqrt{55},\quad
c=(1+t^2)^{-1/2},\quad s=tc,\quad
z=\frac{14-16c^2}{15}.
\]
The number \(t\) satisfies \(t^2-8\sqrt3t-7=0\), and \(0<z<1\). Define two vectors
\[
v_1=\left(\frac{2c}{\sqrt5},\frac{2s}{\sqrt5},0,
                 \frac{i}{\sqrt5},0\right)^T,
\qquad
v_2=(0,0,\sqrt z,0,i\sqrt{1-z})^T.
\]
They are orthonormal. Put \(X_0=v_1v_1^*+v_2v_2^*\). It is a rank-two projection and
\[
\operatorname{tr}(P_0X_0)=\frac45.
\tag{3}
\]

Here is the exact compression check. Write \(u=(c,s)^T\) and
\(Z_i=\binom{I_2}{G_iT_0}\), so \(F_i=\sqrt{2/5}Z_i\). Expanding
\(Z_i^*X_0Z_i\), its real symmetric part is
\[
S=\frac45uu^T+\frac15r_2^Tr_2+zr_1^Tr_1
 +(1-z)r_3^Tr_3,
\]
and its imaginary skew-symmetric part is \(\epsilon_i K\), where
\(\epsilon_i\in\{\pm1\}\) is the second diagonal sign in \(G_i\), and
[
K=i\left[\frac25(r_2u^T-ur_2^T)
+\sqrt{z(1-z)}(r_3r_1^T-r_1r_3^T)\right].
]
The definitions above give \(S=I_2\) and \(K=0\). Equivalently, the three scalar identities needed are
\[
\frac45cs+\frac{\sqrt3}{5}-\frac{\sqrt3z}{4}=0,
\quad
\frac45(c^2-s^2)+\frac{3z}{2}-\frac35=0,
\quad
\frac25(\sqrt3c+s)=\sqrt{3z(1-z)}.
\tag{4}
\]
The first two follow from \(z=(14-16c^2)/15\) and
\(t^2-8\sqrt3t-7=0\). For the third, after squaring and substituting
\(c^2=(1+t^2)^{-1}\), it is the identity
\[
12(\sqrt3+t)^2(1+t^2)=(14t^2-2)(t^2+17),
\]
which follows by reduction modulo \(t^2-8\sqrt3t-7\); both sides of
the unsquared identity are positive. Thus \(Z_i^*X_0Z_i=I_2\), and
\[
F_i^*X_0F_i=\frac25I_2.
\]
Since the two frames have equal rank, this says that \(X_0\) and every
\(Q_i\) have both cross-compressions in (1).

## The 12-point tetrahedral-group orbit gives the second tight ensemble

Let
\[
C=\begin{pmatrix}0&0&1\\1&0&0\\0&1&0\end{pmatrix},\qquad
R=\begin{pmatrix}-1/2&-\sqrt3/2\\\sqrt3/2&-1/2\end{pmatrix}.
\]
Then \(CT_0=T_0R\), and conjugation by \(C\) cyclically permutes
\(G_1,G_2,G_3\). The four diagonal matrices \(G_i\) form a Klein
four-group, normalized by \(C\). Hence
\[
\mathcal A=\{H_{i,k}=\operatorname{diag}(R^k,G_iC^k):
             0\le i\le3,\ 0\le k\le2\}
\]
is a 12-element group (the rotational tetrahedral group \(A_4\)).
For each \(i,k,j\), the identity \(CT_0=T_0R\) and normalization of
the sign group give
\[
G_iC^kG_jT_0=G_{j'}T_0R^k
\]
for some label \(j'\). Thus every \(H_{i,k}\) permutes the four graph
subspaces defining \(Q_j\). Consequently every
\(H_{i,k}X_0H_{i,k}^*\) remains cross-isoclinic to every \(Q_j\).

Define \(\mathcal X\) to be the uniform law on the 12 projections
\(H_{i,k}X_0H_{i,k}^*\), with multiplicity if orbit points repeat.
Its barycenter can be computed without an abstract representation
theorem. Write
\[
X_0=\begin{pmatrix}A&B^*\\B&D\end{pmatrix}
\]
in \(\mathbb C^2\oplus\mathbb C^3\). For each fixed \(k\), averaging
over \(i\) kills the off-diagonal block because \(\sum_iG_i=0\);
it also kills every off-diagonal entry of the lower-right block, leaving
the diagonal of \(C^kDC^{-k}\). Averaging next over \(k=0,1,2\)
cycles those three diagonal entries, so the lower-right block becomes
\((\operatorname{tr}D/3)I_3\). The upper-left block becomes
\[
\frac13\sum_{k=0}^2R^kA(R^k)^*
   =\frac{\operatorname{tr}A}{2}I_2,
\]
because \(A=(4/5)uu^T\) is real symmetric and \(R\) is a
120-degree rotation. Since \(\operatorname{tr}A=4/5\) and
\(\operatorname{tr}D=2-4/5=6/5\), this proves
\[
\frac1{12}\sum_{i=0}^3\sum_{k=0}^2
 H_{i,k}X_0H_{i,k}^*=\frac25I_5.
\tag{5}
\]
Thus \(\mathcal X\) has at most 12 atoms, is tight, and is
cross-isoclinic to all four members of \(\mathcal Y\). Equations
(2), (1), and (5) prove the theorem.

## Research significance and remaining obstruction

This construction is a positive resolution of the isolated local projector-pair feasibility question over \(\mathbb C^5\). It also explains why the odd-cycle coordinate obstruction is not a general dimension-five no-go: it excludes one particular local ensemble, whereas the tetrahedral four-point ensemble above has a compatible symmetry orbit.

A floating-point consistency check is provided at [sims/verify_complex_d5_pair.py](../sims/verify_complex_d5_pair.py); the proof above is exact and the script is supplementary.

The original quantum-memory problem still requires compatibility with the complete three-outcome transition and the global block-unitary/isometry equations across time. The present construction supplies only the two local tight projector laws and their cross-compressions. The next step is to insert these frames into the actual stationary-pure-frame reduction and test the remaining global block equations; do not promote this local construction to a memory protocol without that verification.
