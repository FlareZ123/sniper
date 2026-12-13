# Spectral determination under the max-rule eccentricity matrix

## The convention

For a graph \(G\), write \(\operatorname{ecc}(v)=\max_w d(v,w)\). Define the max-rule matrix by
\[
\varepsilon_{\max}(G)_{uv}=
\begin{cases}
d(u,v),&d(u,v)=\max\{\operatorname{ecc}(u),\operatorname{ecc}(v)\},\\
0,&\text{otherwise}.
\end{cases}
\]
This is not the standard min-rule eccentricity matrix used by Qiu and Tang (2022). The distinction is essential.

## A general decomposition

**Proposition.** Let \(G\) be a connected graph with at least one universal vertex. Let \(U\) be its set of universal vertices, \(t=|U|\), \(X=V(G)\setminus U\), and \(H=\overline{G[X]}\). Then
\[
\boxed{\ \varepsilon_{\max}(G)=2A(H)\oplus (J_t-I_t).\ }
\]

**Proof.** The set \(U\) is a clique. If \(G\) is complete, then \(X\) is empty and the displayed identity is simply \(\varepsilon_{\max}(G)=J_t-I_t\).

Otherwise, each \(x\in X\) has a non-neighbour \(y\). A universal vertex gives a path of length two from \(x\) to \(y\), so \(\operatorname{ecc}(x)=2\). Every \(u\in U\) has eccentricity 1.

For distinct \(x,y\in X\), the maximum of their eccentricities is 2. Hence their matrix entry is 2 exactly when they are nonadjacent in \(G[X]\), which is precisely an edge of \(H\). For \(x\in X\) and \(u\in U\), the distance is 1 while the maximum eccentricity is 2, so the entry is zero. For distinct \(u,v\in U\), both eccentricities and their distance are 1, so the entry is 1. These are exactly the stated diagonal blocks and zero off-diagonal blocks. ∎

## Threshold-graph consequence

**Theorem.** Every connected threshold graph is determined up to isomorphism by the spectrum of its max-rule eccentricity matrix.

**Proof.** Every connected threshold graph has a universal vertex, so the proposition applies. Threshold graphs are closed under induced subgraphs and complementation; consequently \(H=\overline{G[X]}\) is threshold.

The spectrum of \(J_t-I_t=A(K_t)\) consists of \(t-1\) with multiplicity one and \(-1\) with multiplicity \(t-1\). No eigenvalue of \(2A(H)\) can equal \(-1\): otherwise \(-1/2\) would be a rational eigenvalue of the integer matrix \(A(H)\), hence an integer by the rational-root theorem, a contradiction. Therefore
\[
t=1+\operatorname{mult}_{\varepsilon_{\max}(G)}(-1).
\]
The full spectrum consequently determines \(t\). Delete \(t-1\) copies of \(-1\) and one copy of \(t-1\) from the multiset. The remaining multiset is exactly twice the adjacency spectrum of \(H\), including multiplicities. Thus the max-rule spectrum determines the adjacency spectrum of \(H\).

A theorem of Lazzarin, de Lima and Oliveira (2019), *Spectral characterization of threshold graphs*, states that threshold graphs are determined by their adjacency spectrum. Hence \(H\) is determined up to isomorphism. Finally,
\[
G=\overline H\vee K_t,
\]
so \(G\) is determined up to isomorphism. ∎

The argument also gives a general criterion: within any class of connected graphs with a universal vertex, the max-rule spectrum determines the graph whenever the complements of the induced subgraphs on non-universal vertices are adjacency-spectral-determination graphs.

## The standard min-rule problem is different

The standard rule retains a pair when its distance equals the **minimum**, not the maximum, of the two eccentricities. For the same \(G,U,X,H\), the exact block matrix is
\[
\varepsilon_{\min}(G)=
\begin{pmatrix}
2A(H)&J_{|X|,t}\\
J_{t,|X|}&J_t-I_t
\end{pmatrix}.
\]
The cross block is all ones, so the direct-sum proof above does not apply. The characteristic polynomial is
\[
(x+1)^{t-1}\left((x-t+1)\det(xI-2A(H))
-t\,\mathbf1^T\operatorname{adj}(xI-2A(H))\mathbf1\right).
\]
Determining whether this polynomial is injective on the relevant threshold graphs remains the outstanding standard-rule problem.

For \(K_t\vee\overline{K_q}\), the min-rule quotient on the two cell-constant directions is
\[
\begin{pmatrix}2(q-1)&t\\q&t-1\end{pmatrix};
\]
the other eigenvalues are \(-2\) (multiplicity \(q-1\)) and \(-1\) (multiplicity \(t-1\)). Its two remaining eigenvalues are the roots of
\[
\lambda^2-(2q+t-3)\lambda+(qt-2q-2t+2).
\]
At \(q=2,t=1\), these are \(1\pm\sqrt3\), alongside \(-2\). This is an explicit check against the max-rule complete-split formula.


## A solved standard-min-rule subfamily: complete split graphs

Let \(G=K_t\vee\overline{K_q}\), with \(q\ge2\) and \(t\ge1\). The standard min-rule matrix has the two-dimensional cell-constant quotient
\[
Q=\begin{pmatrix}2(q-1)&t\\q&t-1\end{pmatrix}
\]
and the remaining eigenvalues are \(-2\) with multiplicity \(q-1\) and \(-1\) with multiplicity \(t-1\). The quotient characteristic polynomial is
\[
P(\lambda)=\lambda^2-(2q+t-3)\lambda+(qt-2q-2t+2).
\]
The evaluations
\[
P(-2)=q(t+2)\ne0,\qquad P(-1)=t(q-1)\ne0
\]
show that the quotient contributes neither \(-2\) nor \(-1\). Hence the full spectrum recovers \(q-1\) as the multiplicity of \(-2\) and \(t-1\) as the multiplicity of \(-1\). The complete case \(q\le1\) is distinguished by having no \(-2\) eigenvalue. Therefore the standard min-rule spectrum determines every complete split graph. This settles the one-pair-block subfamily, not the general threshold-graph problem.

## Source-definition audit

The 2026 survey *The Spectral Theory of Threshold Graphs: A Survey*, arXiv:2610.22838, cites the standard eccentricity-spectrum literature in its discussion of the threshold-graph quotient, but its later complete-split and final-block calculations use the max condition. Qiu and Tang (2022), *On the eccentricity spectra of threshold graphs*, use the min condition. The two conventions produce different matrices already for \(P_3\). Accordingly, the theorem above resolves the max-rule variant but must not be presented as a solution of the standard min-rule Open Problem 15.7 without author clarification.

## References

- Manna, Mandal and Tura, *The Spectral Theory of Threshold Graphs: A Survey* (2026), arXiv:2610.22838, especially Open Problem 15.7 and the later eccentricity-matrix calculations.
- Qiu and Tang, *On the eccentricity spectra of threshold graphs* (2022), for the standard min-rule convention.
- Lazzarin, de Lima and Oliveira, *Spectral characterization of threshold graphs*, Discrete Mathematics 342 (2019), 2859–2865, for adjacency spectral determination of threshold graphs.
