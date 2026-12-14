# An invertible discrepancy core permits at most one clean vertex

Agent 71 derivation, 2026-12-14. This is a structural theorem for the ordinary integer-product clique error model. It does not impose product symmetry or bounded error magnitudes.

## Theorem

Let `B,C` be symmetric zero-diagonal Boolean `n×n` matrices. Let `U,T` partition the vertex set, and suppose every ordered product entry incident with `U` equals the corresponding entry of `J_n−I_n`. Thus

\[
BC=J_n-I_n+E,
\]

where `E` is zero outside `T×T`. Write `m=|U|`, `t=|T|`, and `E_T=E[T,T]`. If `E_T` is invertible over the rationals, then

\[
\boxed{m\le1.}
\]

This is sharp: the explicit order-five witness below has exactly one clean vertex and an invertible discrepancy block with determinant one.

## 1. Associativity gives the degree-transport equations

Put `P=BC` and `A=J_n−I_n`. Since `B,C` are symmetric, `P^T=CB`. Associativity gives

\[
BP^\top=PB,\qquad CP=P^\top C.
\]

Substituting `P=A+E` yields

\[
BA-AB=EB-BE^\top,\qquad
CA-AC=E^\top C-CE.\tag{1}
\]

On `U×U`, the right sides vanish. Since `(BA−AB)_{uv}=d_B(u)−d_B(v)`, all clean `B` degrees have a common value `r`; similarly all clean `C` degrees have a common value `s`.

Write `R=B[U,T]`, `S=C[U,T]`, and let `d_B(T),d_C(T)` be the full-degree vectors on the core. On `U×T`, equation (1) is exactly

\[
R E_T^\top=\mathbf1_m(d_B(T)-r\mathbf1_t)^\top,\qquad
S E_T=\mathbf1_m(d_C(T)-s\mathbf1_t)^\top.\tag{2}
\]

These are identities over the integers. Invertibility is used only afterwards, over the rationals.

## 2. Invertibility makes each cross block constant by rows

Equation (2) implies that every row of `R` is the same Boolean vector `rho`, and every row of `S` is the same Boolean vector `sigma`.

Let `B0=B[U,U]`, `C0=C[U,U]`. Their row degrees are consequently constant, say `b=r−|rho|` and `c=s−|sigma|`.

The clean block equations are

\[
B_0C_0+RS^\top=J_m-I_m,\tag{3}
\]

\[
B_0S+RC_T=J_{m,t},\qquad
C_0R+SB_T=J_{m,t}.\tag{4}
\]

Correct clean diagonal entries, and nonnegativity of both terms in (3), imply `rho·sigma=0`. Since all cross rows are constant, `RS^T=0` everywhere. Thus

\[
B_0C_0=J_m-I_m.\tag{5}
\]

## 3. Two or more clean vertices are impossible

Assume `m≥2`. Summing the rows of (5) gives `bc=m−1>0`, so `b,c≥1`. Neither equals one. Indeed, if `b=1`, then `B0` is a perfect-matching matrix, `B0²=I`, and

\[
C_0=B_0(J_m-I_m)=J_m-B_0,
\]

contradicting the zero diagonal of `C0`. The same argument applies to `c`. Hence `b,c≥2`.

Since every row of `S` equals `sigma`, every row of `B0 S` equals `b sigma`. The first equation in (4), with a nonnegative second term, gives `b sigma_a≤1` for every core vertex `a`. Because `b≥2` and `sigma` is Boolean, `sigma=0`, hence `S=0`.

The second equation in (4) now says `C0 R=J`. Its left side has every row equal to `c rho`, impossible for a Boolean `rho` and `c≥2`. This contradiction proves `m≤1`.

The case `m=0` is immediate. The proof deliberately does not exclude `m=1`; the next example shows why.

## 4. Explicit sharp witness

Index the vertices as `0,1,2,3,4`. Let

\[
B=\begin{pmatrix}
0&1&1&0&0\\
1&0&0&1&0\\
1&0&0&1&0\\
0&1&1&0&1\\
0&0&0&1&0
\end{pmatrix},\qquad
C=\begin{pmatrix}
0&0&0&1&1\\
0&0&1&1&1\\
0&1&0&0&0\\
1&1&0&0&1\\
1&1&0&1&0
\end{pmatrix}.
\]

Both factors are symmetric, Boolean, and loopless. Direct multiplication gives

\[
BC-(J_5-I_5)=
\begin{pmatrix}
0&0&0&0&0\\
0&1&-1&0&1\\
0&0&0&0&1\\
0&1&0&2&0\\
0&0&-1&-1&1
\end{pmatrix}.
\]

Thus `U={0}` is exactly the clean set, and the displayed lower-right `4×4` discrepancy block has determinant `1`. It is not symmetric; symmetry is not a hypothesis of the theorem.

## 5. Constant off-diagonal core with a different diagonal value

Suppose instead the discrepancy is known to have the form

\[
E_T=kJ_t+\ell I_t,
\]

where `k>0`, `ell≠0`, and `k+ell≥0` (the diagonal condition is necessary because `(BC)_{aa}≥0`). For `t≥2`, its eigenvalues are `ell`, with multiplicity `t−1`, and `kt+ell`. The latter is positive because

\[
kt+\ell\ge k(t-1)>0.
\]

Therefore the core is invertible and `m≤1`, equivalently `n≤t+1`. The case `t=1` reduces to a one-by-one discrepancy: if `k+ell>0`, the same theorem applies; if `k+ell=0`, there is no discrepancy.

Together with the separate uniform-core theorem for `ell=0`, this closes the entire family with one constant off-diagonal excess and one constant diagonal excess: the equal-diagonal case has `n≤3e`, while every different-diagonal nonzero case has at most one clean vertex. It does not classify arbitrary nonconstant error blocks.

## 6. Nullity and clean cross-signatures

Equation (2) also yields a general quantitative signature bound without assuming invertibility. If `nu=dim ker(E_T)`, then the transposes of all rows of `R` lie in one affine translate of `ker(E_T)`, and the transposes of all rows of `S` lie in one affine translate of `ker(E_T^T)`. Indeed, row differences satisfy `(R_u−R_v)E_T^T=0` and `(S_u−S_v)E_T=0`. Both kernels have dimension `nu`.

Any `nu`-dimensional affine subspace of `Q^t` contains at most `2^nu` Boolean vectors: select `nu` coordinate projections whose restriction to its direction space is injective; a Boolean vector is then determined by those `nu` bits. Consequently there are at most `2^nu` distinct red core-neighborhood signatures, at most `2^nu` blue signatures, and at most `4^nu` paired signatures among the clean vertices.

This bounds signature diversity, not the number of vertices. Many vertices can have the same signature, and no bound on multiplicities is asserted here. For `nu=0`, the preceding proof supplies the extra structural step ruling out multiplicity greater than one.
