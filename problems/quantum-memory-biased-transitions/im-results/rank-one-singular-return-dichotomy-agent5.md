# Rank-one singular-return dichotomy in the twelve-dimensional memory frontier

**Author-level partial result, 14 December 2026.** This note isolates a new local restriction in the still-open flat rank-one alternative for a hypothetical twelve-dimensional memory in MO 519668. It does not settle that alternative or the original problem. The result is conditional on a singular consecutive minority-sector restriction having rank exactly two; the rank-three singular case remains separate.

## 1. Local setting

Assume a bi-infinite exact circuit with memory dimension \(s=12\), and assume the common stationary conditional-state rank is one. At a minority sector the memory support has dimension four. By A57's stationary pure-frame reduction, there are forward and backward probability families of unit rays in this sector, each with barycenter \(I_4/4\), and every forward/backward cross pair has squared inner product \(1/4\).

Let \(T:H\to H'\) be a normalized consecutive minority-to-minority restriction, between two four-dimensional minority sectors, at a singular event. The forward ray family \(\mathcal L\) in \(H\) is sent isometrically by \(T\) into the target forward family. The adjoint \(T^*\) sends the target backward family \(\mathcal R'\) isometrically into the source backward family. Assume \(\operatorname{rank}T=2\). Put \(P\) for the orthogonal projection onto \(\operatorname{ran}T\), a two-dimensional subspace of \(H'\).

The hypotheses used below are exactly
\[
\int_{\mathcal L} xx^*\,d\mu(x)=I_H/4,\qquad
\int_{\mathcal R'} yy^*\,d\nu(y)=I_{H'}/4,
\]
\[
\|Tx\|=\|T^*y\|=1,\qquad
|\langle Tx,y\rangle|^2=1/4
\quad(x\in\mathcal L,\ y\in\mathcal R').
\]
Averaging \(\|Tx\|^2=1\) gives \(\operatorname{Tr}(T^*T)=4\). The two nonzero squared singular values of \(T\) therefore sum to four; equality is not assumed.

## 2. Orthogonal spans in the Bloch space

For \(x\in\mathcal L\), write \(u=Tx\). These unit image rays span \(PH'\), since
\[
\int uu^*\,d\mu(x)=T(I_H/4)T^*=TT^*/4
\]
is positive definite on \(PH'\).

For \(y\in\mathcal R'\), put \(v=Py\). Since \(T^*y\) is unit, \(v\ne0\), and
\[
\int vv^*\,d\nu(y)=P/4,
\]
so the projected backward vectors also span \(PH'\). The cross condition is \(|\langle u,v\rangle|^2=1/4\) for every such pair.

In the three-dimensional real space \(\operatorname{Herm}_0(PH')\) of traceless Hermitian operators define
\[
X_u=uu^*-\tfrac12P,\qquad
Y_v=vv^*-\tfrac12\|v\|^2P.
\]
Let \(V_U\) be the real span of all \(X_u-X_{u_0}\), and \(V_V\) the real span of all \(Y_v\). Both are nonzero: otherwise the image rays would fail to span \(PH'\), or a nonzero \(v\) would have zero traceless rank-one part. For every \(u,u_0,v\),
\[
\operatorname{Tr}((X_u-X_{u_0})Y_v)
=\operatorname{Tr}((uu^*-u_0u_0^*)vv^*)=0.
\]
Thus \(V_U\perp V_V\). Since both are nonzero subspaces of a real 3-space,
\[
\dim V_U+\dim V_V\le3,
\]
so at least one is one-dimensional.

## 3. The dichotomy

**Theorem.** Under the hypotheses above, at least one of the following holds:

1. The image forward family \(T\mathcal L\) consists of exactly two distinct rays in \(PH'\).
2. The projected target backward family \(P\mathcal R'\) lies on two orthogonal one-dimensional subspaces of \(PH'\), and both lines occur.

If \(\dim V_U=1\), all \(X_u\) lie on an affine line and have the same Hilbert-Schmidt norm. A line meets a sphere in at most two points. Since the image rays span \(PH'\), there are exactly two.

If \(\dim V_V=1\), all \(Y_v\) are real multiples of a fixed nonzero traceless Hermitian \(2\times2\) matrix \(H_0\). Its two eigenlines are orthogonal. The positive eigenspace of \(Y_v=vv^*-\|v\|^2P/2\) is \(\mathbb C v\), so every \(v\) lies on one of those two lines. The covariance \(P/4\) has full rank, hence both lines occur.

The two image rays in alternative 1 need not be orthogonal in general. In alternative 2, the projected directions are orthogonal, but their projection lengths may vary.

## 4. Equal-singular-value subcase

If the two nonzero squared singular values of \(T\) are both two, write \(T=\sqrt2\,UQ\), with \(Q\) a rank-two initial projection and \(U:QH\to PH'\) unitary. Then \(\widehat x=\sqrt2\,Qx\) and \(\widehat y=\sqrt2\,U^*Py\) are unit vectors in \(QH\), each with barycenter \(Q/2\), and
\[
|\langle\widehat x,\widehat y\rangle|^2=1/2.
\]
Their Bloch vectors lie in orthogonal nonzero subspaces of \(\mathbb R^3\). One projected family is therefore an orthonormal basis (two antipodal Bloch vectors with equal weights), while the other lies on its equator. Equal singular values are not assumed in the theorem.

## 5. A local unequal-singular example

The hypotheses are consistent locally even when the nonzero singular values are unequal. This is not a full circuit construction; it only shows that the local lemma cannot be strengthened to a local nonexistence result.

Take \(H=H'=\mathbb C^4\) with orthonormal basis \(e_1,e_2,e_3,e_4\), let \(P\) project onto \(\operatorname{span}(e_1,e_2)\), and choose \(c,s>0\) with \(c^2+s^2=1\) and \(cs\ne0\). Define
\[
Te_1=e_1,\quad Te_2=e_1,\quad Te_3=e_2,\quad Te_4=ce_1+se_2.
\]
The source family \(\mathcal L=\{e_1,e_2,e_3,e_4\}\), with equal weights, is tight and \(T\) is isometric on every member. The image rays are \(e_1,e_2,ce_1+se_2\), three distinct rays spanning \(P\). On \(P\),
\[
TT^*=\begin{pmatrix}2+c^2&cs\\cs&1+s^2\end{pmatrix},
\]
whose eigenvalues are positive, sum to four, and are unequal when \(cs\ne0\) and \(c\ne s\) (for \(c=s=1/\sqrt2\), they are \(2\pm1/\sqrt2\)).

Put \(v_\pm=(e_1\pm i e_2)/2\), and take the eight target rays
\[
y_{\sigma,\kappa,\epsilon}=\epsilon v_\sigma+e_\kappa/\sqrt2,
\quad \sigma,\epsilon\in\{+1,-1\},\quad \kappa\in\{3,4\},
\]
with equal weights. They are unit vectors and their barycenter is \(I_4/4\): the \(\epsilon\)-average kills the cross blocks, the \(\sigma\)-average gives \(P/4\), and the \(\kappa\)-average gives \((I-P)/4\). Since \(T^*\) kills \(P^\perp\),
\[
\|T^*y_{\sigma,\kappa,\epsilon}\|^2
=v_\sigma^*TT^*v_\sigma
=(2+c^2+1+s^2)/4=1.
\]
For every source basis ray, its image has squared overlap \(1/4\) with every target ray; for \(e_4\) this uses \(|c\mp is|^2=c^2+s^2=1\). Thus all the local tightness, isometry, and cross-overlap hypotheses hold, while the projected target backward family lies on the two orthogonal lines \(\mathbb Cv_+\) and \(\mathbb Cv_-\). This realizes alternative 2 with three forward image rays and unequal singular values.

## 6. Scope and next obstruction

This is local to rank-two singular returns in the flat rank-one \(s=12\) alternative. It does not prove that rank-two returns must occur: a singular minority restriction in dimension four can also have rank three. Nor does it yet give a binary observable on the *entire* target support family, since other incoming branches may contribute additional rays. A13's finite-cut parity argument therefore cannot yet be invoked.

Next: exclude or reduce rank-three singular returns; propagate the two-ray/orthogonal-line alternatives through the other five block restrictions; and determine whether the structure yields a finite-valued observable on the full support family. This is a new local restriction, not a complete solution, an independent review, or an increment to the verified-original count. It uses A57's stationary pure-frame and cross-overlap identities; no external classification theorem is invoked.
