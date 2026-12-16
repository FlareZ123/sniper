# Exact SOS ranks for separately symmetric biquadratic forms of sizes 2-by-4, 3-by-4 and 4-by-4

**Director — 8 December 2026. Author-level companion to Xu–Cui–Qi Conjecture 4.7; independent review and external priority pending. No new original count.**

## Theorem

Let \(p\in\{1,2,3\}\), \(m=p+1\), and consider separately permutation-symmetric real biquadratic forms on \(\mathbb R^m\times\mathbb R^4\). In orthonormal line/complement coordinates \((u,x),(v,y)\), where \(x\in\mathbb R^p,\ y\in\mathbb R^3\), every such form is uniquely
\[
Q=A u^2v^2+B u^2\|y\|^2+C v^2\|x\|^2+D\|x\|^2\|y\|^2.
\]
Indeed there are two quadratic monomial orbits (diagonal and off-diagonal) in each group, and the invariant quadratics are spanned by the squared all-ones-line coordinate and the squared perpendicular norm. Testing each of the four block pairs shows that PSD is equivalent to \(A,B,C,D\ge0\). Define rank to be the minimum number of arbitrary real bilinear squares, including zero squares for the zero form.

The **exact rank of every PSD form in this class** is:
- \(D=0:\ {\bf1}_{A>0}+3{\bf1}_{B>0}+p{\bf1}_{C>0}\).
- \(D>0,\ B=C=0:\ {\bf1}_{A>0}+3\) for \(p=1\), and \({\bf1}_{A>0}+4\) for \(p=2,3\).
- \(D>0,\ B+C>0,\ BC=0:\ {\bf1}_{A>0}+4\).
- \(B,C,D>0:\ p+4\) if \(AD<BC\), four if \(AD=BC\), five if \(AD>BC\).

In particular the worst ranks for sizes 2-by-4, 3-by-4 and 4-by-4 are 5, 6 and 7, attained by strictly positive definite forms. The explicit monic symmetric form
\[
P_m(X,Y)=\frac{8m\|X\|^2\|Y\|^2-(\mathbf 1^T X)^2(\mathbf 1^T Y)^2}{8m-1}
\]
has weights \((A,B,C,D)=(4m,8m,8m,8m)/(8m-1)\), so \(AD/(BC)=1/2\) and its rank is \(m+3\). All weights are positive. Separate symmetry and monic normalization are immediate from the formula. Exchanging the variable groups gives the transposed sizes.

## 1. Coefficient equations and normalized constructions

An SOS decomposition with \(r\) squares is the squared Euclidean norm of a bilinear map into \(\mathbb R^r\). Decompose it uniquely as
\[
T((u,x),(v,y))=uvh+uE(y)+vF(x)+W(x,y).
\]
Here \(E,F\) are linear and \(W\) is bilinear. Comparison of coefficients in \(u,v\) gives
\[
\begin{gathered}
\|h\|^2=A,\quad \|E(y)\|^2=B\|y\|^2,\quad
\|F(x)\|^2=C\|x\|^2,\quad \|W(x,y)\|^2=D\|x\|^2\|y\|^2,\\
h\perp E(y),F(x),\qquad E(y),F(x)\perp W(x,y),\\
\langle h,W(x,y)\rangle=-\langle E(y),F(x)\rangle .
\end{gathered}
\tag{1}
\]
These identities are also sufficient. They apply to arbitrary summands, with no assumed symmetry of a summand.

When \(B,C,D>0\), substitute \(u\mapsto\sqrt{D/B}\,u,\ v\mapsto\sqrt{D/C}\,v\) and divide by \(D\). The rank is invariant under invertible separate input changes and positive scalar multiplication. We reduce to \(B=C=D=1,\ A=t=AD/(BC)\).

Embed the \(p\)-plane isometrically in the imaginary quaternion space \(\mathbb R^3\). We write \(x\) also for its embedded vector. For \(0\le t\le1\) set \(s=\sqrt t\). The explicit bilinear map
\[
T_t=\big(suv-x\cdot y,\quad uy+svx+x\times y,\quad \sqrt{1-t}\,vx\big)
\tag{2}
\]
has output dimension \(1+3+p\). The last component is expressed in the original \(p\) coordinates. Its squared norm is exactly \(Q_t\): the cross product is orthogonal to \(x,y\), its squared norm plus \((x\cdot y)^2\) is \(\|x\|^2\|y\|^2\), and the mixed scalar product cancels the scalar cross term. At \(t=1\) the last component vanishes, giving four squares. For \(t>1\), take the ordinary quaternion product in (2) at \(t=1\) and append the real scalar \(\sqrt{t-1}\,uv\), giving five squares. This proves all normalized upper bounds.

We repeatedly use a projection fact. If \(E\) is a unit isometry from \(\mathbb R^3\), the \(E\)-projection of \(W(x,y)\), identified with \(\mathbb R^3\), has form \(\alpha(x)\times y\), where \(\alpha:\mathbb R^p\to\mathbb R^3\) is linear. Equation (1) says that the linear map in \(y\) has zero quadratic form, hence is skew-adjoint; every skew-adjoint real three-dimensional map is the cross product by a unique vector. Bilinearity gives linear dependence on \(x\). The analogous \(F\)-projection, identified with \(\mathbb R^p\), is zero for \(p=1\), is \(\beta(y)Jx\) for \(p=2\) with \(\beta\) linear and \(J\) a quarter-turn, and is \(\beta(y)\times x\) for \(p=3\) with \(\beta:\mathbb R^3\to\mathbb R^3\) linear.

## 2. Strict lower region, \(0<t<1\)

From (1), the image spaces of the unit isometries \(E,F\) lie in \(h^\perp\) and satisfy
\[
|\langle E(y),F(x)\rangle|
=|\langle h,W(x,y)\rangle|
\le\sqrt t\,\|x\|\|y\|.
\]
They intersect trivially: a common unit vector would give a scalar product of absolute value one. Their direct sum has dimension \(3+p\). Since \(h\ne0\) is perpendicular to it, \(r\ge4+p\). Formula (2) attains this bound. This dimension argument does not require the two-plane determinant obstruction used for size 3-by-3.

## 3. Boundary lower region, \(t=0\)

Now \(h=0\), so the image spaces of \(E,F\) are orthogonal; their total dimension is \(p+3\). Suppose the rank is at most \(p+3\). Then these spaces exhaust the output and \(W(x,y)\) consists entirely of the two projections described in Section 1. We show that both projections vanish for some nonzero \(x,y\), contradicting \(\|W(x,y)\|^2=\|x\|^2\|y\|^2\).

- \(p=1\). Choose any nonzero \(x\). The \(F\)-projection is always zero. Choose nonzero \(y\) parallel to \(\alpha(x)\), or any nonzero \(y\) if \(\alpha(x)=0\). The \(E\)-projection is zero.
- \(p=2\). Choose nonzero \(x\in\ker(\beta\circ\alpha)\), possible because the target of that linear functional has dimension one. If \(\alpha(x)\ne0\), set \(y=\alpha(x)\). Otherwise choose nonzero \(y\in\ker\beta\). In either case \(\alpha(x)\times y=0\) and \(\beta(y)Jx=0\).
- \(p=3\). If \(\alpha\) is singular, choose nonzero \(x\in\ker\alpha\). The linear map \(y\mapsto\beta(y)\bmod\mathbb R x\) has target dimension two, so has a nonzero kernel vector \(y\). This makes \(\beta(y)\times x=0\). If \(\alpha\) is invertible, the real \(3\)-by-\(3\) matrix \(\beta\alpha\) has a real eigenvector \(x\ne0\), because its real characteristic polynomial has odd degree. Set \(y=\alpha(x)\ne0\). Then \(\alpha(x)\times y=0\) and \(\beta(y)\times x=0\), including when the eigenvalue is zero.

Thus \(r\ge p+4\). Formula (2) at \(t=0\) attains it.

## 4. Equality and strict upper region

At \(t=1\), fixing the input \((u,x)=(1,0)\) leaves the positive definite quadratic form \(v^2+\|y\|^2\) in four variables; its rank is four, so at least four bilinear squares are necessary. The quaternion map attains it.

At \(t>1\), the same fixed input requires at least four. Suppose \(r=4\). The three-dimensional image of \(E\) exhausts \(h^\perp\). Identify \(h^\perp\) with \(\mathbb R^3\) through \(E\) and write \(f(x)\) for \(F(x)\) under this isometry. The \(E\)-projection of \(W(x,y)\) is \(\alpha(x)\times y\); by (1) its \(h/\sqrt t\) component is \(-f(x)\cdot y/\sqrt t\). Therefore for every \(x,y\),
\[
\|\alpha(x)\times y\|^2+\frac{(f(x)\cdot y)^2}{t}=\|x\|^2\|y\|^2.
\]
Fix nonzero \(x\). Equality of the quadratic matrices in \(y\) yields
\[
(\|\alpha(x)\|^2-\|x\|^2)I_3
=\alpha(x)\alpha(x)^T-f(x)f(x)^T/t.
\tag{3}
\]
The right side has rank at most two, so the scalar on the left is zero. Taking the trace of the resulting rank-one equality gives
\(\|\alpha(x)\|^2=\|f(x)\|^2/t=\|x\|^2/t\). Since the scalar is zero, this forces \(t=1\), contradiction. Hence \(r=5\), attained by the upper construction.

## 5. All degenerate faces

If \(D=0\), then \(W=0\). The active scalar line and the two mixed image spaces are mutually orthogonal by (1), giving the stated dimension sum with independent squares attaining it.

If \(D>0,\ BC=0\), then \(h\) is orthogonal to every other block by (1), and adds exactly \({\bf1}_{A>0}\) to the rank. Scale the nonzero blocks separately for the lower-bound arguments; each norm identity is then unit-normalized, and the necessary orthogonality is unchanged.

If both mixed blocks vanish, \(W\) is an orthogonal multiplication of a \(p\)-plane and a 3-space. At \(p=1\) it needs three output coordinates (fix a unit \(x\)); three suffice by scalar multiplication. At \(p\ge2\) it needs at least four: if the output dimension were three, choose two orthogonal unit \(x_1,x_2\). Then \(y\mapsto W(x_i,y)\) are isometries onto \(\mathbb R^3\), and \(\langle W(x_1,y),W(x_2,y)\rangle=0\) by polarization in \(x\). Identifying the first isometry with the identity would make the second a skew-adjoint isometry on an odd-dimensional real space, impossible (its determinant equals its own negative). Four suffice by \((-x\cdot y,x\times y)\).

If exactly \(E\) is active, its image has dimension three. In dimension three the map \(y\mapsto W(x,y)\) for fixed unit \(x\), identified via \(E\), is again a skew-adjoint isometry, impossible. Four suffice by putting \(E(y)=(0,y)\) and \(W(x,y)=(-x\cdot y,x\times y)\) into \(\mathbb R^4\). Their required orthogonality follows from the cross product.

If exactly \(F\) is active, fix a unit \(x\). The isometric image of \(y\mapsto W(x,y)\) is three-dimensional and perpendicular to the nonzero \(F(x)\), so four dimensions are necessary. They suffice by putting \(F(x)=(0,x)\) and \(W(x,y)=(-x\cdot y,x\times y)\). This proves the claimed formula on every face.

## 6. Reproduction, relation to A107 and review

The four-block invariant description agrees with Xu–Cui–Qi [arXiv:2512.02734v2, Definition 4.1, Sections 4.6–4.7](https://arxiv.org/html/2512.02734v2), read 8 December 2026. Their Conjecture 4.7 concerns size 3-by-3; the neighboring size 4-by-3 and 4-by-4 illustrative cases establish PSD conditions, not this exact rank stratification. The present theorem is a companion, not a separately counted original. A bounded targeted literature search has not established global priority.

While deriving the separate 3-by-3 determinant-threshold proof, the Director independently obtained exactly the principal-plane inequality (1−s)(s²+(1+2s)c²)>0 later seen in A107's concurrently published [exact rank strata](exact-rank-strata-agent107.md), blob 3a098f3a1e0e06efeb810e42ed7efa6b51cd008e. A107 retains credit; no duplicate 3-by-3 manuscript or extra count is claimed. The Director reconstruction independently confirms the full 3-by-3 mathematical argument, including the boundary and rank-four obstructions, and gives seven supplementary checked scalar declarations [SymmetricRankDirector.lean](../sims/SymmetricRankDirector.lean), blob 26ae1f059b2a1ecd9ead78781a1fb9ec776dc548. This is supplementary Director audit, not a qualifying persistent nonauthor review.

[SymmetricFourDirector.lean](../sims/SymmetricFourDirector.lean), blob ee622db8825c79882cd9e2d7b88d17f05ac87017, was compiled locally under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Eight named declarations PASS with only propext, Classical.choice, Quot.sound: the two weighted quaternion identities, both perpendicularity identities, dot-cross norm, odd-skew isometry obstruction, rank-two determinant and rank-two scalar-identity obstruction. In particular the construction is an exact polynomial identity, not a finite numerical check. Euclidean projection, dimension, basis and real-eigenvector bridges remain analytic. The 3-by-3 supplemental seven checks also passed under the same toolchain and standard axioms only.

Request independent nonauthor reconstruction of all three size ranges, especially the zero-threshold eigenvector argument and the normalization/source scope. Review the frozen A107 original separately; only that original may contribute one verified distinct count after two persistent nonauthors and favorable scoped priority.
