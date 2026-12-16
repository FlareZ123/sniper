# Antipodal eigenvalue collision for odd symmetric fields on S^3

**Status:** established topological lemma; application to the Schneider–Blaschke problem is a partial reduction, not a solution.

## Setup from the four-dimensional projection problem

Write the support functions of a body and its central symmetral as
\[
h_K=E+F,\qquad h_D=E,
\]
where (E) is even and (F) is odd on (S^3). Put
\[
A=\nabla^2E+Eg,\qquad B=\nabla^2F+Fg.
\]
Strict positive curvature gives (A>0), and the two convexity conditions give (A\pm B>0). The hyperplane-projection identity in ambient dimension four is
\[
\det(A+B)+\det(A-B)=2\lambda\det A.
\]
For (M=A^{-1/2}BA^{-1/2}), this is exactly
\[
\sigma_2(M)=\lambda-1=-\delta<0,\qquad -I<M<I.
\]
Under the antipodal identification (T_uS^3=T_{-u}S^3), (A(-u)=A(u)), (B(-u)=-B(u)), hence (M(-u)=-M(u)).

## Theorem (antipodal eigenvalue collision)

Let (M_u:T_uS^3\to T_uS^3) be a continuous field of self-adjoint endomorphisms satisfying (M_{-u}=-M_u). Then (M_u) has a repeated eigenvalue at some (u\in S^3).

### Proof

Assume instead that the three eigenvalues are distinct everywhere, and write them continuously as
\[
\mu_1(u)<\mu_2(u)<\mu_3(u).
\]
The three eigenspaces are real line bundles over (S^3). Since (H^1(S^3;\mathbb Z/2)=0), each is trivial. Choose continuous unit eigenvectors (e_1,e_2,e_3) forming a positively oriented orthonormal frame.

The identity (M_{-u}=-M_u) reverses the ordered eigenvalues. Thus there are constant signs (a,b,c\in\{\pm1\}) such that
\[
e_1(-u)=a e_3(u),\quad e_2(-u)=c e_2(u),\quad e_3(-u)=b e_1(u).
\]
Applying the antipodal map twice gives (ab=1), hence (a=b).

The antipodal map on (S^3) has degree (+1), so its differential carries a positive tangent frame to a positive tangent frame. Since its differential is (-I), the frame ((-e_1(u),-e_2(u),-e_3(u))) is positive at (-u). Comparing orientations with ((e_1(-u),e_2(-u),e_3(-u))) gives (abc=1). Together with (ab=1), this forces (c=1). Therefore
\[
e_2(-u)=e_2(u).
\]

This even unit tangent field descends to a nowhere-zero section of the rank-three bundle
\[
\xi=\gamma^\perp\longrightarrow\mathbb{RP}^3,
\]
where (gamma) is the tautological line bundle. But (\gamma\oplus\xi\cong\varepsilon^4), so
\[
w(\xi)=w(\gamma)^{-1}=(1+a)^{-1}=1+a+a^2+a^3
\]
in (H^*(\mathbb{RP}^3;\mathbb Z/2)=\mathbb Z/2[a]/(a^4)). In particular (w_3(\xi)=a^3\ne0). A nowhere-zero section would split (\xi\cong\varepsilon^1\oplus\eta) with (operatorname{rank}\eta=2), forcing (w_3(\xi)=w_3(\eta)=0), a contradiction. \(\square\)

## Consequence for the target equation

Apply the theorem to (M=A^{-1/2}BA^{-1/2}). At some point its ordered eigenvalues satisfy either (x=y=a<z=b) or (x<y=z=b). Since
\[
xy+yz+zx=-\delta<0,
\]
the repeated eigenvalue and the simple eigenvalue have opposite signs. More precisely:
- if (x=y=a), then (a<0<b) and (b>|a|/2);
- if (y=z=b), then (a<0<b) and (|a|>b/2).

Thus the relative-curvature spectrum cannot be simple everywhere. This is a genuine extra degeneracy beyond the previously used antipodal zero of selected odd invariants.

## Why the topological lemma alone cannot close the problem

The pointwise oddness, constant-\(\sigma_2\) equation, and spectral bound do not force the positive-cofactor branch. To realize a counterexample to that *pointwise implication* as a field on \(TS^3\), identify \(S^3\) with unit quaternions and use the orthonormal tangent frame
\[
e_1(u)=ui,\quad e_2(u)=uj,\quad e_3(u)=uk,
\]
which satisfies \(e_j(-u)=-e_j(u)\). Let \(V\subset\operatorname{Sym}^2_0(\mathbb R^3)\) be any four-dimensional subspace and choose a Frobenius-orthonormal linear isometric embedding \(L:\mathbb R^4\to V\). Express the endomorphism in this frame by the matrix
\[
M(u)=\sqrt{2\delta}\,L(u).
\]
Then \(M(-u)=-M(u)\) under the natural tangent-space identification, \(\operatorname{tr}M=0\), and \(|M|^2=2\delta\), hence
\[
\sigma_2(M)=\tfrac12((\operatorname{tr}M)^2-|M|^2)=-\delta.
\]
If \(0<\delta<1/2\), the Frobenius bound also gives \(-I<M<I\). But with ordered eigenvalues \(x\le y\le z\), trace zero gives \(x+z=-y\), so
\[
y(x+z)=-y^2\le0
\]
everywhere. This is an odd self-adjoint field satisfying all the pointwise spectral constraints while staying on the nonpositive-cofactor branch. It is not asserted to be Codazzi or to arise from a support function. Consequently, any proof for the geometric problem must use the Hessian/Codazzi integrability of \(M\), not only the pointwise matrix constraints and antipodal topology.

## Limitation / next obligation

This does **not** by itself imply (y(x+z)>0), nor does it contradict the possible global branch (y(x+z)\le0). At a repeated-eigenvalue point the sign of (y(x+z)) still depends on whether the simple eigenvalue's magnitude is smaller or larger than the repeated eigenvalue's magnitude. The next useful step is to understand the topology and local Codazzi structure of the repeated-eigenvalue locus, and whether it forces a collision on the (y(x+z)>0) branch.

The proof uses standard characteristic-class facts about (\mathbb{RP}^3). It is not a formal Lean proof; the available Lean distribution here is core Lean without Mathlib's vector-bundle/Stiefel–Whitney development.
