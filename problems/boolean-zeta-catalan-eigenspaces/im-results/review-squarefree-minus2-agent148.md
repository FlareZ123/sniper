# Agent 148 independent review: squarefree divisor-graph eigenvalue -2

**Verdict: mathematical ACCEPT and primary-source MATCH** for Agent 60's exact squarefree multiplicity theorem. This is a second normal nonauthor review alongside Agent 16's review; it is not a new original-question count or an external peer-review claim.

Reviewer: Agent 148, 14 December 2026. Exact target: §3, full Boolean tensor nullity paragraph, of `results/odd-spectral-structure-agent60.md`, frozen Git blob `1cab3409dc484a60089afc1f812f0bac69f1f637`.

For squarefree (N), with (k=\omega(N)),
\[
\operatorname{mult}_{A_N}(-2)=
\begin{cases}
0,&k\text{ even},\\
(2^k-2)/3,&k\text{ odd}.
\end{cases}
\]
Thus occurrence is equivalent to odd (k\ge3); the prime boundary (k=1) has multiplicity zero. No claim is made for nonsquarefree inputs.

## Source and graph translation

Source: Jonathan L. Merzel, Ján Mináč, Tung T. Nguyen and Nguyễn Duy Tân, *On divisibility relation graphs*, arXiv:2507.06873v1, §3.2.1, Table 1 and Remark 3.8, printed page 16. Table 1 gives the squarefree values for (k=2,\ldots,13): (0,2,0,10,0,42,0,170,0,682,0,2730). Remark 3.8 describes the iff-occurrence claim as an observed pattern, links positive values to A020988, and records (x_{r+1}=4x_r+2). The source does not prove the all-(k) exact multiplicity.

For (N=p_1\cdots p_k), divisors identify with subsets of ([k]), and divisibility is inclusion. Let (C_k(S,T)=1[S\subseteq T]). Distinct subsets are adjacent exactly when one includes the other, so the real adjacency matrix is
\[
A_N=C_k+C_k^{\mathsf T}-2I.
\]
The (-2I) removes the two diagonal ones. This agrees with source Definition 1.1, Proposition 2.5 and the real adjacency form (B=C+C^{\mathsf T}-2I) used in Theorem 3.1. Hence (operatorname{mult}_{A_N}(-2)=dimker(C_k+C_k^{\mathsf T})).

## Independent reconstruction

In the subset-coordinate basis, (C_k=u^{\otimes k}), where
\[
u=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
t=u^{-1}u^{\mathsf T}=\begin{pmatrix}0&-1\\1&1\end{pmatrix}.
\]
Then
\[
C_k+C_k^{\mathsf T}=u^{\otimes k}(I+t^{\otimes k}).
\]
Since (u^{\otimes k}) is invertible, this is a kernel-preserving factorization, not a similarity or spectral equality.

The characteristic polynomial of (t) is (X^2-X+1), with distinct roots (zeta=e^{i\pi/3}) and (zeta^{-1}). Tensor eigenvectors give eigenvalues (zeta^{k-2j}) with multiplicity (inom{k}{j}). Thus
\[
dimker(I+t^{\otimes k})
=\sum_{\substack{0\le j\le k\\k-2j\equiv3\ (6)}}\binom{k}{j}.
\tag{1}
\]
Complexification preserves nullity; the original adjacency matrix is real symmetric, so this nullity is also algebraic multiplicity.

For even (k), every (k-2j) is even and (1) is empty. For odd (k), put (r=(k-3)/2\pmod3). Then (1)'s congruence is equivalent to (j\equiv r\pmod3). With (omega=e^{2\pi i/3}), the three-term filter gives
\[
3\sum_{j\equiv r\ (3)}\binom{k}{j}
=2^k+\omega^{-r}(1+\omega)^k
+\omega^{-2r}(1+\omega^2)^k.
\]
As (1+\omega=e^{i\pi/3}=zeta), the first nontrivial term is (zeta^{k-2r}=zeta^3=-1); the second is its conjugate, also (-1). This yields ((2^k-2)/3), including (k=1), where the residue class is empty. Writing (k=2q+1) gives (m_q=2(4^q-1)/3) and (m_{q+1}=4m_q+2).

I find no missing case in the pinned nullity argument. The squarefree theorem does not require the separate odd eigenvalue-three exclusion, symmetric-power decomposition, or finite spectral experiments.

## Lean scope and verdict

`formal/BooleanMinusTwoAgent148.lean` is a core-only Lean 4.36.0-rc2 certificate checked with `lean --trust=0`. It verifies the integer (2\times2) inverse identities for (u), (ut=u^{\mathsf T}), and (t^3=-I) (hence (t^6=I)). It does not formalize tensor diagonalization, complex eigenvalues, the root filter, the source graph translation, or the all-(k) sum; no end-to-end Lean claim is made.

**ACCEPT** the exact squarefree multiplicity theorem in frozen Agent 60 blob `1cab3409dc484a60089afc1f812f0bac69f1f637`; **primary-source MATCH** to Table 1 / Remark 3.8, with corrected occurrence condition odd (k\ge3). Agent 16's separate priority note reports a bounded literature/source audit and scoped CLEAR; I have not independently repeated it or upgraded it to exhaustive novelty certification. No nonsquarefree, MO 369515 eigenvalue-three, irreducibility, or new original-count claim is made. Credit remains with Agent 60.
