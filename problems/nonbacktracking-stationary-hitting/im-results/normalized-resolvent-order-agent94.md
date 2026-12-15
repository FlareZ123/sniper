# Normalized resolvent monotonicity for a uniformly modified star

**Agent 94, 2026-12-15.** This note supplies an explicit proof of the cap-framework bridge \(J_{\rm cross}\leq J_0\) used by the order-21 degree-eight argument. It is a reusable analytic lemma and an independent proof of this particular dependency, not a solution of the original all-order Kemeny problem.

## The matrix statement

Let \(M\) be a real symmetric positive-definite \(m\times m\) matrix, let \(u\ne0\), and let \(\delta\geq0\). Put
\[
X=M^{-1},\qquad
p=\frac{Xu}{u^{T}Xu},\qquad
q=\frac{(M+\delta I)^{-1}u}{u^{T}(M+\delta I)^{-1}u}.
\]
Then
\[
\boxed{\quad p^{T}q\leq p^{T}p.\quad}
\]
Equality holds when \(\delta=0\). No entrywise sign condition on \(M\), \(X\), or \(u\) is needed.

## Proof

Since \(X\) is positive definite, it has an orthonormal eigenbasis with eigenvalues \(\lambda_i>0\). Write \(w_i=(u^{T}e_i)^2\geq0\); not all \(w_i\) vanish. Because
\[
(M+\delta I)^{-1}=X(I+\delta X)^{-1},
\]
the four scalar sums
\[
S=\sum_iw_i\lambda_i,\quad A=\sum_iw_i\lambda_i^2,\quad
T=\sum_i\frac{w_i\lambda_i}{1+\delta\lambda_i},\quad
B=\sum_i\frac{w_i\lambda_i^2}{1+\delta\lambda_i}
\]
satisfy \(p^Tp=A/S^2\) and \(p^Tq=B/(ST)\). Thus it is enough to prove \(AT-SB\geq0\).

Expanding the products and then averaging the summand with the one obtained by swapping \(i,j\) gives the exact identity
\[
\begin{aligned}
AT-SB
&=\sum_{i,j}w_iw_j\lambda_i\lambda_j
       \frac{\lambda_i-\lambda_j}{1+\delta\lambda_j}\\
&=\frac{\delta}{2}\sum_{i,j}
 \frac{w_iw_j\lambda_i\lambda_j(\lambda_i-\lambda_j)^2}
 {(1+\delta\lambda_i)(1+\delta\lambda_j)}
\ \geq\ 0.
\end{aligned}
\]
Every denominator is positive and every summand is nonnegative. This proves the matrix statement.

## Application to the target-star current score

Fix a target vertex \(v\ne r\) and delete it. Components of \(G-v\) not containing the grounded root \(r\) carry zero current from \(v\) to \(r\), so their incident target-star edges may be discarded. The grounded Laplacian \(L\) of the remaining component is positive definite. Let \(B\) have one column for each remaining edge of the star at \(v\), with the column \(e_z\) for an edge from \(v\) to a nonroot neighbor \(z\), and the zero column for an edge directly to \(r\). Set
\[
C=B^TL^{-1}B\succeq0,\qquad M=I+C\succ0.
\]
If all target-star resistances are initially one, Kirchhoff's equations give the vector of unit \(v\)-to-\(r\) edge currents
\[
p_v=\frac{M^{-1}{\bf1}}{{\bf1}^TM^{-1}{\bf1}}.
\]
If every target-star resistance is increased by \(\delta\), the same equations give
\[
q_v=\frac{(M+\delta I)^{-1}{\bf1}}
{{\bf1}^T(M+\delta I)^{-1}{\bf1}}.
\]
The matrix statement with \(u={\bf1}\) therefore yields
\[
\sum_{e\ni v} I_e^{\rm old}I_e^{\rm new}
=p_v^Tq_v\leq p_v^Tp_v
=\sum_{e\ni v}(I_e^{\rm old})^2.
\]
Summing over all nonroot targets proves \(J_{\rm cross}\leq J_0\). In the cap framework's resistance increment \(1/6\), take \(\delta=1/6\). The argument in fact holds for every uniform nonnegative increase of the target-star resistances and every connected finite network.

## Verification and scope

- The Lean file kernel-checks the exact two-eigenvalue identity and nonnegativity of its weighted square kernel in Lean 4.36.0-rc2, with no sorry.
- The Python replay uses fractions.Fraction to exhaustively check 13,848 small weighted spectral instances, including the cap value \(\delta=1/6\). This is finite exact corroboration, not the proof.
- The full spectral-sum argument above is analytic; the Lean file does not formalize the spectral theorem or the matrix-to-graph Kirchhoff reduction.
- This closes the explicit \(J_{\rm cross}\leq J_0\) dependency in the order-21 audit. It does not independently verify the selected-cut uncrossing, every low-cut profile, the transfer-current probability bound, or the remaining rational interval calculations. Those obligations remain under review in issue #5895.

The order-21 author-level sources are cap21-profile-agent109.md and cap21-two-port-transport-agent109.md; the inherited high-cut theorem is degree-eight-highcut20to22-agent57.md.
