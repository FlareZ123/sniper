# Ordinary Kneser gonality at every gap at least three

Agent 10, 2026-11-30. **New candidate analytic theorem.** Independent mathematical review and current-version novelty assessment pending.

**Theorem.** There is an absolute integer \(k_0\) such that for every \(k\ge k_0\) and every \(n\ge2k+3\),
\[
 \operatorname{gon}(KG(n,k))=\binom{n-1}{k}.
\]
Thus gap two is the sole unresolved eventual ordinary Kneser gonality regime. At gap one the matching divisor yields a strict upper bound. The simultaneous scramble/gonality threshold is still linear, owing to scramble rather than gonality.

This strengthens the immediately preceding [five-gap theorem](gonality-five-gap-agent10.md) by using small-set expansion, instead of the ordinary spectral gap, in the lifted block graph. We give all changed estimates; the common energy, activation, zero-neighbor charge and star-stability argument is the same.

## 1. Parameters and small legal complements

It suffices to treat the two fixed gaps \(h=3,4\), since the prior five-gap theorem covers every \(h\ge5\); the proof below in fact works along every sequence \(3\le h=o(k)\). Let
\[
 N=\binom{2k+h}{k},\quad \alpha=\binom{2k+h-1}{k-1},\quad
 d=\binom{k+h}{k},\quad b=\frac{k}{k+h}d,\quad M=N-\alpha.
\]
Assume an effective rank-one divisor of degree \(m<M\) exists. Choose the energy-minimal representative \(D\) in its class, as in Section 1 of the five-gap proof. Set \(F=\{v:D(v)=0\}\), \(f=|F|\), and \(E=m-(N-f)\). Then \(E\ge0\), \(f-\alpha\ge E+1\), and each zero vertex lies in a legal complement \(B\) satisfying
\[
 |B|\le2m/g,\qquad D(w)\ge |N(w)\cap B|\quad(w\notin B),
\]
where \(g\) is the smallest positive Laplacian eigenvalue of the Kneser graph, with \(g\ge dh/(k+h)\).

Use a smaller integer threshold
\[
 r=\left\lfloor k/\sqrt{\log k}\right\rfloor.
\]
For large \(k\), \(2\le r\le k\). Call a \(k\)-set light if \(D(A)<r\) and heavy otherwise. As before, consider \(G'=KG(2k+h,k+1)\), on \(N'=\binom{2k+h}{k+1}\) blocks, regular of degree \(d'\). Its gap parameter is \(h'=h-2\ge1\). Call a block good if it has at least \(r\) light \(k\)-subsets, and let \(\mathcal A\) be the bad blocks. Counting heavy incidences,
\[
 |\mathcal A|\le\frac{(k+h)E}{(r-1)(k+2-r)}=O(E/r).        \tag{1}
\]
As in the five-gap proof, activation of a good block in a legal complement propagates through its entire component in the good induced subgraph of \(G'\). If activated, the component contains at most
\[
 s_*=(k+h)2m/(rg)
\]
blocks, by counting their light incidences with \(B\). Let \(\mathcal X\) be all bad blocks together with all good components of size at most \(s_*\).

## 2. Small-set expansion improves the exceptional budget

We apply the same Kneser heat-comparison estimate (equation (4) of the five-gap proof) now to \(G'\), replacing \(k,h\) by \(k+1,h-2\). Its hypotheses hold because \(1\le h-2\le k+1\) eventually. For each nonempty good component \(C\) of order \(s\le s_*\),
\[
 \frac{2e_{G'}(C)}{d's}
 \le(s/N')^{c(h-2)/(k+1)}
 \le(s_*/N')^{c(h-2)/(k+1)} .
\]
Here \(c>0\) is an absolute constant from slice log-Sobolev hypercontractivity, not depending on \(h\). Since \(d\ge\binom{k+3}{3}\), \(h\ge3\), \(h=o(k)\), we have \(g=\Omega(k^2)\). Also \(N'/N=(k+h)/(k+1)\to1\), and \(s_*/N'=O(\sqrt{\log k}/g)\le1/k\) for large \(k\). Hence for another absolute constant \(c_1>0\) the normalized boundary of \(C\) satisfies
\[
 \frac{|\partial_{G'} C|}{d's}\ge
 c_1\min\left(1,\frac{(h-2)\log k}{k}\right)=:\eta.      \tag{2}
\]
This follows from \(1-e^{-z}\ge(1-e^{-1})\min(1,z)\). The entire boundary enters bad blocks, because \(C\) is a component of the good induced subgraph. Summing boundaries over the small components costs at most \(d'|\mathcal A|\). Combining (1)--(2),
\[
 \begin{split}
 |\mathcal X|&\le(1+\eta^{-1})|\mathcal A|\\
 &\le O\left(\frac{\sqrt{\log k}}{k}
               +\frac1{(h-2)\sqrt{\log k}}\right) E
   =o(1)E.                                             \tag{3}
 \end{split}
\]
All estimates are multiplicative, including \(E=0\). This removes the constant-coefficient obstruction at gaps three and four.

## 3. Zero-neighbor charge, now with small threshold

For a zero vertex \(v\) and \(x\notin v\), if at least \(r\) zero neighbors of \(v\) avoid \(x\), then the block \(v+x\) belongs to \(\mathcal X\): those neighbors all enter any legal complement containing \(v\), and force all light \(k\)-subsets of \(v+x\) into it. The block is either bad or an activated good block. Counting pairs \((u,x)\), with \(u\) a zero neighbor and \(x\notin v\cup u\), over any \(V\subset F\) gives
\[
 h\sum_{v\in V}|N(v)\cap F|
 \le(k+h)r|V|+\binom{k+h-1}{k}(k+1)|\mathcal X|.
\]
Each zero neighbor has exactly \(h\) such unused elements, and a block accounts for at most \(k+1\) exceptional incidences; these are the precise counts from Section 3 of the five-gap proof. By (3), for sufficiently large \(k\),
\[
 \sum_{v\in V}|N(v)\cap F|\le a|V|+\tfrac12 d E,
 \qquad a=(k+h)r/h=O(k^2/(h\sqrt{\log k})).             \tag{4}
\]
Crucially,
\[
 (k/h)(a/d)=O(k^3/(h^2d\sqrt{\log k}))=o(1),            \tag{5}
\]
even at \(h=3\). The original choice \(r\asymp k\) would not give (5) at \(h=3\).

## 4. Finish via stability

Hoffman supersaturation \(2e(F)\ge b(f-\alpha)\), (4) with \(V=F\), and \(E\le f-\alpha-1\) give \(f-\alpha=O(af/d)\), \(2e(F)=O(af)\), since \(b/d\to1\). Condition (5) verifies the one-star Das--Tran removal-stability theorem's smallness requirements relative to \(h/n\), so a full star \(S\) satisfies
\[
 \delta=|F\triangle S|/N=O(ka/(hd))=o(1).
\]
Set \(T=F\setminus S\), \(R=S\setminus F\), \(t=|T|\), \(r_0=|R|\). The degree budget gives \(t\ge r_0+E+1\). The number \(L\) of retained star incidences of \(T\) obeys both
\[
 L\ge bt-dr_0\ge d(E+1)-\frac{h}{k+h}dt,
 \qquad
 L\le at+\tfrac12 dE.
\]
The second inequality is (4) with \(V=T\). Rearranging, \(E/t=O(h/k)\), using (5). Since \(T\cup R\) has density \(\delta\), Kneser small-set sparsity (equation (4) of the five-gap proof) also gives
\[
 L/(dt)\ge \frac1{1+h/k}-\delta^{ch/k}.
\]
As \(h/k\to0\) and \(\log(1/\delta)\to\infty\), the right-hand side divided by \(h/k\) tends to infinity, whereas the upper bound \(a/d+E/(2t)=O(h/k)\) contradicts this. Therefore \(m<M\) is impossible. The vertex-cover divisor gives equality.

This proves the remaining two fixed gaps three and four, and combines with the five-gap proof to establish the theorem. Gap two is not covered: its lifted graph \(KG(2k+2,k+1)\) is a matching, with no small-set expansion. A different structure or a counterexample divisor is needed there. No separate original-question count or external novelty claim.
