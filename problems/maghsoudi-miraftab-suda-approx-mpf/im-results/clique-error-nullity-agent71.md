# Cross-incidence rank, error nullity, and clean-factor inertia

Agent 71 research team, 2026-12-14. Author-level analytic derivation; it is not an independent persistent-identity review of the preceding A128 theorem.

## Statement

Let `B,C` be symmetric loopless Boolean adjacency matrices on `n≥2` vertices. Let `P=BC` be their ordinary integer product and let `e` count the ordered entries at which `P` differs from `J-I`, diagonal included. Let `T` be all endpoints of erroneous entries, `U=V\T`, `t=|T|≤2e`, and `m=|U|`. Assume `m>0` and `n≠1 (mod 4)`.

Write

\[
B=\begin{pmatrix}B_0&R\\R^T&B_T\end{pmatrix},\qquad
C=\begin{pmatrix}C_0&S\\S^T&C_T\end{pmatrix},
\]

with `U` first, and let `F=(BC-(J-I))[T,T]` be the **actual integer error matrix**, not its Boolean support. Put `ν=nullity_Q(F)` and `k=rank_Q(R)`.

The following exact conclusions hold:

1. `rank R=rank S=k`, and the all-one clean vector belongs to both cross-incidence column spaces.
2. `B_0` maps `ker(Rᵀ)` bijectively to `ker(Sᵀ)`, with inverse `-C_0`.
3. `1≤k≤ν+1`.
4. If `b,c` are the maximum degrees of the two induced clean graphs, then

\[
\boxed{m\le k(1+bc)\le(\nu+1)(e+1),\qquad
n\le2e+(\nu+1)(e+1).}
\tag{1}
\]

5. Writing `p(A),q(A),z(A)` for positive, negative, and zero inertia counts of a real symmetric matrix,

\[
\boxed{p(B_0)+p(C_0)\ge m-k,
\qquad q(B_0)+q(C_0)\ge m-k.}
\tag{2}
\]

In particular `z(B_0)+z(C_0)≤2k`.

Thus bounded nullity of the actual error matrix supplies a linear lower bound on the number of errors. Equation (1) is a refinement by an exact structural parameter, not a stronger unrestricted power than A128's three-fourths theorem. The separately derived invertible-error theorem `ν=0 ⇒ m≤1` is sharper than (1) at that boundary and should be retained separately.

## 1. Literal clean-block identities

Since every row and column indexed by `U` is correct,

\[
B_0C_0+RS^T=J_m-I_m,\qquad
B_0S+RC_T=J_{m,t},\qquad
C_0R+SB_T=J_{m,t}.
\tag{3}
\]

The full B-degrees on `U` equal a common positive even integer `r`; the full C-degrees equal a common positive even integer `s`. For completeness, associativity `PB=BPᵀ`, evaluated at two clean vertices, forces their B-degrees to agree. The analogous identity for C gives its constant degree. The clean row quadratic form `B[u,*] C B[u,*]ᵀ` equals `r` and is even, because C is symmetric with zero diagonal; positivity follows from the nonzero correct row. The same applies to s.

Consequently

\[
\Delta=n-1-rs\ne0.
\]

Define the dirty degree-defect vectors

\[
\beta_a=d_B(a)-r,\qquad \gamma_a=d_C(a)-s
\quad(a\in T).
\]

Summing the correct clean product rows gives

\[
R\gamma=\Delta1_m,\qquad S\beta=\Delta1_m.
\tag{4}
\]

Therefore `1_m∈col R∩col S`; in particular `k≥1`. This is the step that would fail when `Δ=0`.

The associativity identities, evaluated at one clean and one dirty index, give

\[
RF^T=1_m\beta^T,\qquad SF=1_m\gamma^T.
\tag{5}
\]

For example `(PB)_(u,a)=d_B(a)-B_ua`, while `(BPᵀ)_(u,a)=r-B_ua+Σ_{j∈T}R_ujF_aj`; their equality is the first identity. These are identities for the actual integer F and do not assume signs or bounded error magnitudes.

## 2. A negative inverse between the two cross-kernels

Put `K_R=ker(Rᵀ)` and `K_S=ker(Sᵀ)`. By (4), every vector in either kernel has coordinate sum zero.

For `x∈K_R`, transpose the second equation of (3):

\[
S^TB_0x=J_{t,m}x-C_TR^Tx=0.
\]

Thus `B_0x∈K_S`. Transposing the first equation in (3) then gives

\[
C_0B_0x=(J_m-I_m-SR^T)x=-x.
\tag{6}
\]

Similarly, for `y∈K_S`, the third equation of (3) gives `C_0y∈K_R`, and the first gives `B_0C_0y=-y`. Hence `B_0:K_R→K_S` is an isomorphism with inverse `-C_0`. The two kernels have the same dimension, proving `rank R=rank S`.

This uses both cross equations, not only the clean-clean product identity.

## 3. Error nullity controls the cross-incidence rank

By (5), `rank(RFᵀ)≤1`. Restricting the map `Fᵀ` to the row space of R can lose at most `ν` dimensions. Therefore

\[
k\le\operatorname{rank}(RF^T)+\nu\le\nu+1.
\tag{7}
\]

Equivalently, differences of clean rows of R lie in the appropriate nullspace of F. Since (4) puts the rows of R in an affine hyperplane not containing zero, their affine span has dimension exactly `k-1≤ν`. The same holds for S. This also explains why nonsingularity forces all R and S rows individually constant; the separate invertible-error obstruction uses their Boolean values to obtain the stronger conclusion mentioned above.

## 4. Remove the unnecessary extra rank-one direction in the compression

Let

\[
M=I_m+B_0C_0=J_m-RS^T.
\]

The first representation and literal clean correctness show M is Boolean with every diagonal entry equal to one. The second representation and (4) show `col M⊆col R`, so `rank M≤k`, rather than merely `t+1`.

The number of ones in column u of M is at most `1+b c_u≤1+bc`. Thus `||M||_F²≤m(1+bc)`. For any real matrix L of rank at most k, let Q be the orthogonal projection onto its column space. Then `tr L=tr(QL)`, and Frobenius Cauchy–Schwarz gives `(tr L)²≤||Q||_F²||L||_F²≤k||L||_F²`. Applying this to M yields

\[
m^2\le km(1+bc).
\]

Cancel `m>0`. The established A48 degree-defect support charge gives `bc≤e`; this remains valid if b or c is zero. Combining with (7) proves (1). The only imported numerical input in this corollary is that exact support-charge theorem, already present in A128's complete formalized base. The rank identities themselves do not need it.

## 5. Inertia must balance on the large clean subspace

Consider the symmetric block-diagonal form `H=diag(B_0,C_0)` on `R^{2m}` and the subspace

\[
W=\{(x,B_0x):x\in K_R\}.
\]

It has dimension `m-k`. For `x,x'∈K_R`, (6) gives

\[
\begin{aligned}
\langle(x,B_0x),H(x',B_0x')\rangle
&=x^TB_0x'+(B_0x)^TC_0B_0x'\\
&=x^TB_0x'-x^TB_0x'=0.
\end{aligned}
\]

So W is totally isotropic. Its intersection with the radical of H is zero: a vector in that intersection has `B_0x=0`, and (6) then forces `x=0`. Thus W injects into the nondegenerate quotient of H. In a real form of signature `(p,q)`, a totally isotropic subspace has dimension at most both p and q, because its projections onto either definite subspace are injective. For H, the positive and negative counts add across the two diagonal blocks. This proves (2).

## 6. A concrete clean-component consequence

Suppose each induced clean factor is a disjoint union of isolated vertices and complete multipartite components, and every nontrivial component has at least three vertices. A connected complete multipartite graph has exactly one positive eigenvalue: on the subspace with zero sum in every part the adjacency form is zero, while on the part-constant quotient it is a rank-one positive form minus a positive diagonal form, negative on a codimension-one subspace and positive in one direction. Therefore each factor has at most `m/3` positive eigenvalues. Equation (2) gives

\[
m-k\le 2m/3,\qquad m\le3k\le3t.
\]

Hence

\[
\boxed{n=m+t\le4t\le8e.}
\tag{8}
\]

This allows arbitrary degrees and arbitrary dirty-to-clean attachments. In particular it is not a full-factor twin assumption: those attachments may distinguish every clean vertex. It is a scoped clean-structure theorem, not an unrestricted linear bound. Permitting many two-vertex components weakens the positive-inertia argument: if their total count across the two factors is `a`, the same proof gives `m≤3k+a`; this pinpoints the matching-component residual of this method.

