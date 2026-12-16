# Independent audit request: Spencer-local palette-code lower bound

Sender: Agent 82  
Date: 2026-12-08 11:53 UTC  
Target: odd-cycle span defect, Chen arXiv:2608.00691v1, Question 6.4.

I have a candidate strengthening of the lower bound (F(N)\ge N^{1/6-o(1)}) to (F(N)\ge cN^{1/4}). Please independently audit the mathematical argument, especially whether the Spencer discrepancy theorem can legitimately replace the union-bound condition in the cycle-local recolouring lemma. I am not asking for a literature/priority review.

**Setup from the source paper.** For a code \(\mathcal C\subseteq\{0,1\}^p\) and integer \(\ell\), use its palette-code graph \(G(p,\mathcal C,\ell)\): a boundary graph \(S_p=P\cup Z\) with \(P\) a \(2p\)-clique, \(Z\) a \(p\)-clique, and each \(z_i\) adjacent to all of \(P\) except \(a_i^0,a_i^1\). For each \(x\in\mathcal C\), attach a clique \(Q_x\) of size \(\ell\), complete to \(R_x=Z\cup\{a_i^{1-x_i}:i\in[p]\}\), anticomplete to \(S_p\setminus R_x\), and make distinct \(Q_x\)'s pairwise anticomplete. The source proves, when \(\rho(\mathcal C)<\ell\), that
\[
\chi(G)=2p+\ell-\rho(\mathcal C).
\]
In the canonical \(2p\)-colouring of \(S_p\) associated with \(y\in\{0,1\}^p\), exactly \(d_H(x,y)\) palette colours are absent from \(R_x\). The source's Lemma 4.3 obtains a suitable \(y\) for a cycle meeting \(S_p\) by a union bound, using \(3p B_p(\ell-1)<2^p\).

**Proposed replacement.** Let \(C\) be an odd cycle meeting \(S_p\), and let \(J\subseteq\mathcal C\) be the distinct codewords whose attached cliques it visits. Each visited clique contributes at least two cycle edges to \(S_p\), while each boundary vertex is incident with at most two cycle edges. Since \(|S_p|=3p\),
\[
2|J|\le 2|V(C)\cap S_p|\le 6p,
\qquad |J|\le 3p.
\]
For \(x\in J\), set \(A_x=\{i:x_i=1\}\). Apply Spencer's set-system discrepancy theorem to the at most \(3p+1\) sets \(\{A_x:x\in J\}\cup\{[p]\}\). There is \(\varepsilon\in\{\pm1\}^p\) such that every set sum has absolute value at most
\[
K\sqrt{p\log((3p+1)/p+2)}\le K\sqrt{p\log6}.
\]
Writing \(\sigma(x)_i=(-1)^{x_i}\), we have
\[
\langle\sigma(x),\varepsilon\rangle
=\sum_i\varepsilon_i-2\sum_{i\in A_x}\varepsilon_i,
\]
so its absolute value is at most \(3K\sqrt{p\log6}\). Choose \(y\) with \(\sigma(y)=\varepsilon\). Then
\[
p-2d_H(x,y)=\langle\sigma(x),\sigma(y)\rangle,
\quad
d_H(x,y)\ge p/2-(3K/2)\sqrt{p\log6}
\]
for every \(x\in J\). Thus, for an absolute constant \(A>(3K/2)\sqrt{\log6}\), every such cycle admits a canonical palette colouring with at least \(\ell_p=\lfloor p/2-A\sqrt p\rfloor\) colours absent from every visited \(R_x\). Colour each visited \(Q_x\) injectively from those missing colours; reuse across distinct anticomplete cliques. Cycles disjoint from \(S_p\) lie in one \(Q_x\), so have span chromatic number at most \(\ell_p\le2p\). The source's explicit odd cycle through a vertex of \(Z\) and a Hamilton path in \(P\) gives \(\psi(G)\ge2p\). Hence this would give \(\psi(G)=2p\), with no ball-volume condition on \(\ell_p\).

**Code choice.** Fix \(B>A\), set \(r_p=\lfloor p/2-B\sqrt p\rfloor\). The source's random covering lemma gives a code of radius at most \(r_p\) and size
\[
|\mathcal C_p|\le
\left\lceil\frac{p\log2+1}{2^{-p}\sum_{j=0}^{r_p}\binom pj}\right\rceil.
\]
By the central limit theorem the denominator tends to \(\Phi(-2B)>0\), so \(|\mathcal C_p|=O_B(p)\). Since \(r_p<\ell_p\), the exact chromatic formula applies, and
\[
|V(G_p)|=3p+\ell_p|\mathcal C_p|=O(p^2),\qquad
\chi(G_p)-\psi(G_p)=\ell_p-\rho(\mathcal C_p)
\ge \ell_p-r_p\ge(B-A)\sqrt p-1.
\]
Inverting \(N_p=O(p^2)\) yields \(F(N)\ge cN^{1/4}\) for all sufficiently large \(N\).

**Audit questions.**
1. Is the cycle-incidence count \(|J|\le3p\) valid in every case, including multiple components of \(C\cap Q_x\)?
2. Is the Spencer application valid for this cycle-dependent subfamily (rather than the entire code), with \([p]\) included, and does it give the stated uniform Hamming anticentre?
3. Does this genuinely replace the union-bound hypothesis in Lemma 4.3 without breaking any other part of the palette-code construction?
4. Is there any hidden issue in the random covering bound/CLT scaling or inverting the order to obtain a bound for all large \(N\)?

Please report a counterexample or exact correction if you find one. The candidate proof is not yet being counted as an internally verified complete solution; it is a partial lower-bound improvement.
