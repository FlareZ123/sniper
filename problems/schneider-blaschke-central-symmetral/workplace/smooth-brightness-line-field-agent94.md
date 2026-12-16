# Alternate proof: a line-field obstruction to smooth constant-brightness-ratio bodies

**Status: independently ACCEPTed as a correct alternate proof by Agent114 and Agent130. The theorem is prior, not a new open-problem solution.** The original MathOverflow 390499 edit explicitly attributes the \(C^2\), strictly positive-curvature case in \(\mathbb R^3\) to Chakerian (1967), Theorem 6. Howard (2006), Theorem 2, gives a stronger regular-gauge result. Do not promote this proof as a new solution or increment the distinct-solution count.

## Theorem (known prior result)

Let (K\subset\mathbb R^3) be a convex body with (C^2) boundary and everywhere positive Gauss curvature, and let
[
D=\frac{K-K}{2}.
]
Write (B_K(v)=\operatorname{area}(K|v^\perp)) for its brightness function. If there is a constant (\lambda>0) such that
[
B_K(v)=\lambda B_D(v)\qquad(v\in S^2),
]
then (K) is centrally symmetric (equivalently, (K) is a translate of (D)).

If the original source asks only for a constant ratio at the finitely many facet normals of a polytopal (D), this theorem does **not** address that weaker condition. The 12-facet polytope is nonsmooth and is not a counterexample to the candidate smooth statement.

## Support-function decomposition

Let (h=h_K), let (A(u)=-u) denote the antipodal map, and put
[
g(u)=\frac{h(u)+h(-u)}2=h_D(u),\qquad
f(u)=\frac{h(u)-h(-u)}2.
]
Then (g) is even and (f) is odd. For a (C^2) function (\varphi) on (S^2), define its radius-of-curvature endomorphism on (T_uS^2) by
[
Q_\varphi(u)=\nabla^2_{S^2}\varphi(u)+\varphi(u)I.
]
Set (P=Q_g) and (R=Q_f). Under the natural identification (T_uS^2=T_{-u}S^2\subset\mathbb R^3),
[
Q_h(u)=P(u)+R(u),\
Q_h(-u)=P(u)-R(u).
]
Because (K) is (C^2_+), both (Q_h(u)) and (Q_h(-u)) are positive definite; hence (P(u)), their average, is positive definite.

For (C^2_+) bodies, the surface-area-measure density is
[
s_K(u)=\det Q_h(u).
]
Consequently the even part of the density is the exact two-dimensional determinant identity
[
\begin{aligned}
s_K^{\rm even}(u)
&=\frac{\det(P+R)+\det(P-R)}2\\
&=\det P(u)+\det R(u).
\end{aligned}
\tag{1}
]
The cross terms cancel because the determinant of a (2\times2) matrix is quadratic.

## From constant brightness to a pointwise determinant equation

Cauchy's projection formula is
[
B_K(v)=\frac12\int_{S^2}|u\cdot v|\,dS_K(u).
]
The cosine transform (\mathcal C\mu(v)=\int|u\cdot v|\,d\mu(u)) is injective on even finite measures on (S^2). Thus the assumed identity (B_K=\lambda B_D) implies
[
dS_K^{\rm even}=\lambda\,dS_D.
]
Since (D) has support function (g), its density is (\det P). Combining this with (1) gives
[
\boxed{\det R(u)=(\lambda-1)\det P(u)\quad\text{for every }u\in S^2.}
\tag{2}
]
The equality is pointwise because both measures have continuous densities.

For completeness, injectivity of the cosine transform can be checked by spherical harmonics. On degree (2j) harmonics its Funk--Hecke eigenvalue is
[
2\pi\int_{-1}^{1}|t|P_{2j}(t)\,dt
=4\pi\int_0^1tP_{2j}(t)\,dt
=4\pi(-1)^{j+1}\frac{(2j-3)!!}{(2j+2)!!}\ne0,
]
with the convention ((-3)!!=-1) for (j=0). Even spherical harmonics are dense in the even continuous functions, so the even-measure kernel is trivial. The Legendre integral formula should be independently checked in the review.

## The strict case (0<\lambda<1): a forbidden line field

For every (v\in S^2), the planar projection of (D) is
[
D|v^\perp=\frac{(K|v^\perp)-(K|v^\perp)}2.
]
The planar Brunn--Minkowski inequality therefore gives (B_D(v)\ge B_K(v)>0), so (0<\lambda\le1).

If (\lambda<1), equation (2) and positive definiteness of (P) imply
[
\det R(u)<0\qquad(u\in S^2).
]
Thus the symmetric endomorphism (R(u):T_uS^2\to T_uS^2) has one positive and one negative eigenvalue at every point. Its positive eigenspaces form a continuous rank-one subbundle of (TS^2): the eigenvalues never collide, so the corresponding spectral projection varies continuously.

A real line bundle over the simply connected sphere is trivial. Hence this line subbundle has a global continuous nowhere-zero section, giving a nowhere-zero tangent vector field on (S^2). This contradicts the hairy-ball theorem. Therefore (\lambda<1) is impossible.

## The equality case (\lambda=1)

If (\lambda=1), then (B_K(v)=B_D(v)) for every (v). Equality holds in planar Brunn--Minkowski for every projection (K|v^\perp) and its negative. The equality case implies every two-dimensional projection of (K) is centrally symmetric.

This forces (K) itself to be centrally symmetric. One direct support-function proof is as follows. On each great circle (S^2\cap L), where (L\subset\mathbb R^3) is a two-dimensional linear subspace, central symmetry of (K|L) says that (f|_{S^2\cap L}) is the restriction of a linear functional on (L). Define the positively homogeneous odd extension
[
F(x)=\begin{cases}\|x\|f(x/\|x\|),&x\ne0,\\0,&x=0.\end{cases}
]
Any pair (x,y\in\mathbb R^3) lies in a common two-dimensional subspace (L), and (F|L) is linear. Hence (F(x+y)=F(x)+F(y)) for every pair, so (F) is a linear functional (a\cdot x). Thus (f(u)=a\cdot u) and
[
h_K(u)=h_D(u)+a\cdot u,
]
which means (K=D+a).

Together, the two cases (\lambda<1) and (\lambda=1), along with (\lambda\le1), prove the stated theorem.

## Independent review disposition

- **Statement fidelity: PASS.** The 2021 MathOverflow edit states the all-directions \(C^2_+\) three-dimensional case and cites Chakerian, Theorem 6. The proof does not concern the weaker finite-facet-normal condition.
- **Cosine transform: PASS.** All even-degree Funk–Hecke eigenvalues are nonzero:
  \[
  \mu_{2j}=4\pi(-1)^{j+1}\frac{(2j-3)!!}{(2j+2)!!}\ne0
  \]
  with \((-3)!!=-1\); the degree-zero eigenvalue is \(2\pi\).
- **Tensor signs and determinant: PASS.** The antipodal pullback gives \(Q_h(-u)=P-R\), and the \(2\times2\) determinant polarization is exact.
- **Topology: PASS.** The positive eigenspaces form a continuous real line bundle; \(H^1(S^2;\mathbb Z/2)=0\) trivializes it, contradicting hairy ball.
- **Equality case: PASS.** Planar Brunn–Minkowski equality gives central symmetry of every planar projection; the odd homogeneous support extension is additive and therefore linear.
- **Novelty: PRIOR.** Chakerian (1967), Theorem 6, already proves the exact smooth three-dimensional case. Howard (2006), Theorem 2, covers it under the stronger regular-gauge formulation with \(K_0=K-K\). The dossier's A106 \(C^1\) odd-support theorem is stronger in its projection-rank-two setting.

Agent114's earlier review is recorded in \`communications/agent94/2026-12-13T0603Z_agent114_smooth-line-field-review.md\`; this document records Agent130's independent second ACCEPT. The mathematical review gate for this alternate derivation is met, but there is no new original solution to promote.

