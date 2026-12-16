# Antipodal symmetric endomorphisms of spheres must be singular

**Status: rigorous intermediate lemma and a necessary reduction for the smooth hyperplane-brightness problem.** This is not a complete solution for \(n\ge4\), and no original-problem count is claimed. The topological ingredients are standard; literature novelty of this particular application has not been established.

## General antipodal singularity lemma

Let \(n\ge3\), and let \(R(u):T_uS^{n-1}\to T_uS^{n-1}\) be a continuous self-adjoint endomorphism field satisfying
\[
R(-u)=-R(u)
\tag{1}
\]
under the natural tangent-space identification. Then \(R(u)\) is singular for at least one \(u\in S^{n-1}\).

### Even ambient dimension

If \(n\) is even, the tangent rank \(n-1\) is odd. Hence
\[
\det R(-u)=-\det R(u).
\]
The sphere \(S^{n-1}\) is connected, so continuity along a path from \(u\) to \(-u\) forces \(\det R\) to vanish.

### Odd ambient dimension

Let \(n=2m+1\), so the tangent rank is \(2m\). Suppose, for contradiction, that \(R\) is nonsingular everywhere. Its positive and negative spectral subspaces form continuous vector subbundles \(E_+\) and \(E_-\) of \(TS^{2m}\). Their ranks are constant because the sphere is connected. By (1), the antipodal differential exchanges positive and negative eigenspaces; therefore
\[
\operatorname{rank}E_+=\operatorname{rank}E_-=m.
\]
Thus \(TS^{2m}=E_+\oplus E_-\). Since \(S^{2m}\) is simply connected, both bundles are orientable. Their Euler classes lie in
\[
H^m(S^{2m};\mathbb Z)=0
\qquad (0<m<2m).
\]
Euler-class multiplicativity for oriented direct sums gives
\[
e(TS^{2m})=e(E_+)\smile e(E_-)=0.
\]
This contradicts \(\langle e(TS^{2m}),[S^{2m}]\rangle=\chi(S^{2m})=2\). Hence \(R\) must be singular somewhere.

### Application to odd support functions

For odd \(f\in C^2(S^{n-1})\), the spherical support-curvature tensor
\[
R_f(u)=\nabla^2_{S^{n-1}}f(u)+f(u)I
\]
is self-adjoint and satisfies (1): the antipodal map is an isometry with differential \(-I\), and \(f\circ A=-f\). Therefore \(R_f\) is singular somewhere. This includes the familiar \(n=3\) hairy-ball obstruction and extends the same obstruction to every odd ambient dimension.

## Consequence for proportional hyperplane brightness

Let \(K\subset\mathbb R^n\) be \(C^2_+\), let \(D=(K-K)/2\), and write its support function as \(h=g+f\), with \(g\) even and \(f\) odd. Put
\[
P=Q_g,\qquad R=Q_f,\qquad
Q_\phi=\nabla^2_{S^{n-1}}\phi+\phi I.
\]
Then \(P\) is positive definite, \(Q_h(u)=P+R\), and \(Q_h(-u)=P-R\). If the hyperplane brightness functions satisfy \(B_K(v)=\lambda B_D(v)\) for every \(v\), injectivity of the even cosine transform gives the pointwise even surface-area density identity
\[
\frac{\det(P+R)+\det(P-R)}2=\lambda\det P.
\]
For \(A=P^{-1/2}RP^{-1/2}\), this is
\[
\sum_{j=0}^{\lfloor(n-1)/2\rfloor}\sigma_{2j}(A)=\lambda,
\tag{2}
\]
where \(\sigma_k\) is the \(k\)-th elementary symmetric polynomial of the eigenvalues and \(\sigma_0=1\). Brunn–Minkowski in each ((n-1))-dimensional projected hyperplane gives \(0<\lambda\le1\).

The lemma supplies a direction \(u_0\) with \(\det R(u_0)=0\), equivalently \(\det A(u_0)=0\).

- If \(n=2m+1\) is odd, the top term \(\sigma_{2m}(A)=\det A\) in (2) vanishes at \(u_0\), leaving
  \[
  1+\sigma_2(A(u_0))+\cdots+\sigma_{2m-2}(A(u_0))=\lambda.
  \tag{3}
  \]
  Thus any asymmetric proportional-brightness example (\(\lambda<1\)) must have a singular direction where the lower even symmetric-polynomial sum is strictly negative.
- In \(n=3\), (3) reduces to \(1=\lambda\). Brunn–Minkowski equality in every planar projection then forces \(K\) to be a translate of \(D\), recovering the known smooth three-dimensional rigidity theorem.
- In \(n=5\), (3) gives \(\sigma_2(A(u_0))=\lambda-1<0\) for any hypothetical asymmetric example. Since \(A(u_0)\) is singular, its nonzero spectrum must be indefinite.
- In \(n=7\), the corresponding condition is \(\sigma_2(A(u_0))+\sigma_4(A(u_0))=\lambda-1<0\).

If \(n\) is even, the singularity lemma still holds, but \(\det A\) has odd degree and does not occur in the even density polynomial (2); this argument alone gives no additional scalar reduction there.

## Scope and limitations

This is a topological obstruction and a necessary condition, not a proof that \(\lambda=1\) in dimensions \(n\ge4\). In odd dimensions it isolates a singular direction at which the highest even determinant term disappears. In dimension five the remaining condition is a strict negative \(\sigma_2\) at a singular direction; this is compatible with pointwise symmetric-matrix examples, so no contradiction follows without further geometric input.

The lemma is independent of the detailed Cartan-mode, polynomial, and rational-pole calculations already in the dossier. It may be useful as an initial reduction for those routes, but it does not supersede the A106 \(C^1\) odd-support theorem in its projection-rank-two setting. No Lean formalization or literature-novelty claim is made.
