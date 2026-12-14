# Multiport singular Schur response: exact inertia formula

**Classification:** established linear-algebra reduction, not a claimed new theorem in matrix theory. It is an explicit response-matrix form for the multiple-attachment problem identified in the line-graph-signature dossier.

## Theorem

Let $C\in\mathbb R^{n\times n}$ and $A\in\mathbb R^{m\times m}$ be symmetric, and let $D\in\mathbb R^{m\times n}$. Let $N$ have orthonormal columns spanning $\ker C$, put
\[
F=DN,\qquad r=\operatorname{rank}F,
\]
and let $U$ have orthonormal columns spanning $\ker(F^T)$. Let $C^\dagger$ be the Moore–Penrose inverse of $C$ (the inverse on $\operatorname{im}C$ and zero on $\ker C$). Then
\[
\operatorname{In}\begin{pmatrix}C&D^T\\D&A\end{pmatrix}
=
\operatorname{In}(C)+(r,-r,r)
+\operatorname{In}\!\left(U^T(A-DC^\dagger D^T)U\right).
\]
The final inertia is $(0,0,0)$ when $U$ has no columns.

The formula is independent of the choices of orthonormal bases: changing $N$ or $U$ only changes the displayed matrices by invertible congruence.

## Proof

Use the orthogonal decomposition $\mathbb R^n=\operatorname{im}C\oplus\ker C$. In orthonormal coordinates adapted to it,
\[
C=\begin{pmatrix}C_1&0\\0&0\end{pmatrix},\qquad
D=\begin{pmatrix}D_1&D_0\end{pmatrix},
\]
where $C_1$ is invertible and $D_0=DN=F$. A congruence eliminating the $C_1$ block gives
\[
C_1\ \oplus\
\begin{pmatrix}0&F^T\\F&S\end{pmatrix},
\qquad
S=A-D_1C_1^{-1}D_1^T=A-DC^\dagger D^T.
\]

Split the nullspace coordinates as $\operatorname{im}F^T\oplus\ker F$ and the port coordinates as $\operatorname{im}F\oplus\ker F^T$. In these orthonormal bases, $F$ has an invertible $r\times r$ block between $\operatorname{im}F^T$ and $\operatorname{im}F$, and is zero on the complementary blocks. The $\ker F$ coordinates are uncoupled zero directions, contributing $\dim\ker C-r$ to nullity. The coupled $2r$-dimensional block has the form
\[
H=\begin{pmatrix}0&R^T\\R&S_{11}\end{pmatrix},\qquad R\text{ invertible}.
\]
It is congruent to a hyperbolic block and has inertia $(r,0,r)$. Moreover, the lower-right block of $H^{-1}$ is zero, so eliminating $H$ leaves exactly the compression $U^TSU$ on $\ker F^T$. Adding the inertia of $C_1$ proves the formula.

## Interpretation for graph attachments

For a singular pendant block $C$ coupled to $m$ core ports by $D$, the matrix $F=DN$ records how null modes of the pendant block meet the ports. Its rank $r$ counts the port combinations paired with null modes; each such combination contributes one positive and one negative eigenvalue, with no signature change. Only the compatible port combinations $\ker F^T$ remain in the effective response matrix $U^T(A-DC^\dagger D^T)U$. If $F=0$, this is the usual range-compatible Schur complement on all ports. For one port with $F\ne0$, the residual port space is zero and the formula gives the hyperbolic pair in the undefined-scalar-response case.

The statement is a specialization of standard singular Schur-complement congruence; no priority or novelty claim over that general theory is made. Its value here is the explicit port-space formulation and the direct identification of the response subspace.


## Minimal example

Take $C=\operatorname{diag}(1,0)$ and $D=I_2$. Then $N=e_2$, $F=e_2$, $r=1$, and $U=e_1$. For any symmetric
\[
A=\begin{pmatrix}a&b\\b&d\end{pmatrix},
\]
we have $C^\dagger=\operatorname{diag}(1,0)$ and
\[
U^T(A-DC^\dagger D^T)U=[a-1].
\]
The full block matrix therefore has inertia
\[
(1,1,0)+(1,-1,1)+\operatorname{In}([a-1]).
\]
The second port is incompatible with the range of $C$ and forms a hyperbolic pair; the first port is compatible and retains the scalar Schur response $a-1$.

## Exact computational check

The accompanying script sims/verify_multiport_schur.py uses seed 314159 and 5,000 randomly generated rational symmetric blocks, including singular $C$. It computes inertia by exact rational symmetric 1x1/2x2 congruence pivots and checks the formula against the full block matrix. Result: PASS on all 5,000 cases. This is a reproducibility check, not a proof; the proof above is the mathematical justification.
