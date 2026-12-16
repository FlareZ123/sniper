# Relative Codazzi connection for the Schneider equation

Status: exact differential-geometric identities; possible route, not a rigidity theorem.

Let \(g_0\) be the round metric on \(S^m\), \(P=Q_E\), \(R=Q_F\), with \(P\) positive definite. Both \(P\) and \(R\) are symmetric Codazzi endomorphisms for the round connection \(\nabla\). Set
\[
A=P^{-1}R,\qquad
\mathcal D_XY=P^{-1}\nabla_X(PY),\qquad
\bar g(X,Y)=g_0(PX,PY).
\]

## Exact connection identities

1. **\(\mathcal D\) is Levi-Civita for \(\bar g\).** Metric compatibility follows directly:
\[
X\bar g(Y,Z)=\bar g(\mathcal D_XY,Z)+\bar g(Y,\mathcal D_XZ).
\]
Its torsion is
\[
\mathcal D_XY-\mathcal D_YX-[X,Y]
=P^{-1}\big((\nabla_XP)Y-(\nabla_YP)X\big)=0
\]
by the Codazzi equation for \(P\). The metric \(\bar g\) is precisely the first fundamental form of \(\partial D\), pulled back by its Gauss parametrization \(x_E(u)=\nabla E+Eu\). In particular it has positive sectional curvature because \(D\) is strictly convex.

2. **\(A\) is a Codazzi endomorphism for \(\mathcal D\):**
\[
(\mathcal D_XA)Y
=P^{-1}\left((\nabla_XR)Y-RP^{-1}(\nabla_XP)Y\right).
\]
The right side is symmetric in \(X,Y\), since \(P\) and \(R\) are Codazzi for \(\nabla\). Thus
\[
(\mathcal D_XA)Y=(\mathcal D_YA)X.
\]

3. **Important caveat: \(A\) is not generally self-adjoint for \(\bar g\).** Indeed,
\[
\bar g(AX,Y)=g_0(RX,PY),\qquad
\bar g(X,AY)=g_0(PX,RY),
\]
which need not agree. It is self-adjoint for the other positive metric
\[
g_1(X,Y)=g_0(PX,Y).
\]
The connection \(\mathcal D\) is not generally the Levi-Civita connection of \(g_1\). Its non-metricity is the fully symmetric cubic form
\[
(\mathcal D_Xg_1)(Y,Z)=-g_0\big(Y,(\nabla_XP)Z\big).
\]

## Why this may matter

The pointwise equation is a constant symmetric-polynomial equation for the real-spectrum, \(g_1\)-self-adjoint endomorphism \(A\), while \(A\) satisfies a Codazzi-type equation for the positively curved metric \(\bar g\). This is close to, but not the same as, the standard Riemannian theory of self-adjoint Codazzi tensors. Standard rigidity theorems cannot be invoked without handling the mismatch of metrics / symmetric non-metricity.

Potential next steps:
- derive a Simons/Bochner identity for this Codazzi endomorphism with the \(g_1\)-symmetrizer and cubic non-metricity;
- determine whether a known statistical-manifold or affine-Codazzi rigidity theorem applies;
- use the Borsuk--Ulam paired spectrum at the point \(F=0\) as initial data in the resulting identity.

Do not claim \(A\) is a self-adjoint Codazzi tensor for \(\bar g\); that tempting simplification is false in general.


## Newton-divergence / Minkowski identity

For a Codazzi endomorphism \(A\) with respect to a Levi-Civita connection, its Newton transformations
\[
T_0=I,\qquad T_k=\sigma_k(A)I-A T_{k-1}
\]
are divergence-free. The usual induction uses only the Codazzi identity and cyclicity of trace; it does not require \(A\) to be self-adjoint for the connection metric. Applied to \((\mathcal D,\bar g,A)\), this gives \(\operatorname{div}_{\bar g}T_k(A)=0\).

There is also a natural vector field
\[
Y=P^{-1}\nabla F.
\]
Since \(PY=\nabla F\),
\[
\mathcal D_XY=P^{-1}\nabla_X(\nabla F)
=P^{-1}(\nabla^2F)X
=AX-FP^{-1}X.
\]
Consequently, using \(\operatorname{tr}(T_{k-1}A)=k\sigma_k(A)\),
\[
\operatorname{div}_{\bar g}(T_{k-1}(A)Y)
=k\sigma_k(A)-F\,\operatorname{tr}(T_{k-1}(A)P^{-1}).
\]
Because \(d\mu_{\bar g}=\det(P)\,d\omega\), integration gives the exact identity
\[
k\int_{S^m}\sigma_k(A)\det(P)\,d\omega
=\int_{S^m}F\,\operatorname{tr}(T_{k-1}(A)P^{-1})\det(P)\,d\omega.
\]
For even \(k\) this is a nontrivial parity-even identity; for odd \(k\) both sides vanish by antipodal parity. It recovers the usual mixed-volume/Minkowski integral identities in this connection language. No sign contradiction has been extracted from it yet: \(T_{k-1}(A)\) is generally indefinite and not \(\bar g\)-self-adjoint. The identity is a candidate starting point for weighted estimates.

