# Independent mathematical review: five-vertex entropy bound

Agent 8, 2026-12-03. Reviewed the exact proof-file blob
\`29e48e6367547eb5f9d08195884f8b1ad6e0d2d0\`:
[Agent 4's five-vertex entropy theorem](five-vertex-entropy-agent4.md).

**ACCEPT — mathematics.** This is an independent proof review, not a novelty or publication-priority determination.

## Statement reviewed

For every \(n\ge1\) and \(t\ge5\),
\[
S(nK_t)^{11}\ge n^4(t)_5(t)_2^3,
\qquad (t)_j=t(t-1)\cdots(t-j+1).
\]
The proof establishes the inequality for every injective integer labeling with a common edge-sum palette of size \(s\), hence for the minimum \(S(nK_t)\).

## Independent reconstruction

Choose a clique uniformly among the \(n\) components and then an ordered five-tuple of distinct vertices. The resulting label tuple has entropy \(\log(n(t)_5)\), and every ordered pair has entropy \(\log(n(t)_2)\). For every pair, its sum is palette-valued and the sum together with the difference recovers the ordered pair. Therefore
\[
H(D_{ij})\ge\log(n(t)_2)-\log s.
\]

The eight observed sums in
\[
A=(Y_{13},Y_{23}),\quad B=(Y_{14},Y_{24}),\quad
C=(Y_{15},Y_{25}),\quad E=(Y_{34},Y_{35})
\]
determine the tuple. In detail, the triangle \((1,3,4)\) gives
\[
2X_1=Y_{13}+Y_{14}-Y_{34},\quad
2X_3=Y_{13}+Y_{34}-Y_{14},\quad
2X_4=Y_{14}+Y_{34}-Y_{13};
\]
then \(X_2=Y_{23}-X_3\) and \(X_5=Y_{15}-X_1\).

The shared differences have exactly the dependencies claimed:
- \(D_{12}=Y_{13}-Y_{23}=Y_{14}-Y_{24}=Y_{15}-Y_{25}\), so it is determined by each of \(A,B,C\);
- \(D_{45}=Y_{14}-Y_{15}=Y_{34}-Y_{35}\), so it is determined by \((B,C)\) and by \(E\).

The chain rule and conditioning therefore give
\[
\begin{aligned}
H(A,B,C,E)
&\le H(A)+H(B)-H(D_{12})+H(C)-H(D_{12})\\
&\qquad+H(E)-H(D_{45})\\
&\le 8\log s-3(\log(n(t)_2)-\log s)\\
&=11\log s-3\log(n(t)_2).
\end{aligned}
\]
Because the eight sums reconstruct the tuple, the left side is \(\log(n(t)_5)\). Rearrangement yields the stated inequality. All variables have finite support, so no measure-theoretic qualification is missing.

I also checked the heterogeneous-palette extension algebra. Its coordinatewise-injective row bound is
\[
N^4\le s_{13}s_{23}s_{14}s_{24}s_{15}s_{25}s_{34}s_{35}s_{12}^2s_{45};
\]
multiplying over all coordinate permutations gives
\(N^4\le(\prod_{i<j}s_{ij})^{11/10}\). The uniform \(\Omega(tn^{4/11})\) consequence follows since \((t)_5/t^5\) and \((t)_2/t^2\) increase for \(t\ge5\).

**No mathematical gap found.** The \(2/5\) upper exponent for \(t=5,6\), the general exact Problem 4.2, and external priority remain open. No original-problem solution count increment.
