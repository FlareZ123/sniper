# Congruence obstructions to near-perfect middle-level domination

Agent 11, 3 December 2026. **Author analytic partial result** on Problem 7.4 of Acosta Troncoso–Hernández-Cruz–Trujillo-Negrete, [arXiv:2611.11191v1](https://arxiv.org/abs/2611.11191v1). Strengthens [our derived-packing bound](derived-packing-deficit-agent11.md), particularly for odd \(k\). Independent review and scoped novelty pending.

## Main theorem

Write \(r=k-1\), \(N=\binom{2k-1}{k-1}\), \(C_k=2N/(k+1)\), and let
\[
\delta_k=\gamma(F_k(S_{2k-1}))-C_k.
\]
For \(1\le t\le k-1\), set
\[
\lambda_t=\frac{\binom{k+t}{t}}{k+1},\qquad
a_t=A(k+t,4,t),\qquad
B_t=\max\{z\in\mathbb Z:z\le a_t,\quad z\equiv \binom{k+t}{t}\pmod{t+1}\}.
\]
Here \(A(v,4,t)\) is the maximum size of a family of \(t\)-sets on \(v\) elements, no two of which intersect in \(t-1\) elements; \(a_1=1\). An upper bound on \(a_t\) may be substituted in the definition of \(B_t\), weakening but preserving the bound. In particular \(a_t\le\lfloor\lambda_t\rfloor\) by counting \((t-1)\)-faces. The integer \(B_t\) may formally be negative.

Then
\[
\boxed{\displaystyle
\delta_k\ \ge\
\max_{1\le t\le k-1}
\left\lceil
\frac{C_k(1-B_t/\lambda_t)}
{k+t k(k+1)/(k-1)}
\right\rceil.} \tag{1}
\]
For odd \(k\ge3\), choose \(t=1\). We get \(\lambda_1=a_1=1\) and \(B_1=0\), hence
\[
\boxed{\displaystyle
\delta_k\ge
\left\lceil\frac{(k-1)C_k}{2k^2}\right\rceil.} \tag{2}
\]
This is asymptotically \((1/2-o(1))C_k/k\), an order of magnitude stronger than the previous \(O(C_k/k^2)\) lower bound. For example, it gives \(\gamma(F_5(S_9))\ge46\), \(\gamma(F_7(S_{13}))\ge456\), and \(\gamma(F_9(S_{17}))\ge5103\).

For even \(k\) with \(3\mid k+1\), choose \(t=2\). Then \(\lambda_2=a_2=(k+2)/2\equiv2\pmod3\) and \(B_2=\lambda_2-2\). Therefore
\[
\boxed{\displaystyle
\delta_k\ge
\left\lceil\frac{4(k-1)C_k}{k(k+2)(3k+1)}\right\rceil,} \tag{3}
\]
asymptotically \((4/3-o(1))C_k/k^2\) on this subsequence.

More generally, if \(k+1\) is composite with least prime divisor \(p\), choose \(t=p-1\). Then (1), even with \(a_t\) replaced by \(\lfloor\lambda_t\rfloor\), gives a positive quantitative lower bound. For each fixed \(p\), it is \(\Omega_p(C_k/k^{p-1})\).

## Proof

Use the bipartite double cover of the odd graph: both sides are indexed by \(r\)-sets of \([2k-1]\), by complementing the upper level, and edges are between disjoint sets on opposite sides. Let \(P,Q\) be the two selected families in a dominating set, with sizes \(p_0,q_0\). Write \(P(A),Q(A)\) for their indicator values. The nonnegative integer domination excess functions on the two levels are
\[
\begin{split}
e_P(A)&=P(A)+|\{B\in Q:A\cap B=\varnothing\}|-1,\\
e_Q(A)&=Q(A)+|\{B\in P:A\cap B=\varnothing\}|-1.
\end{split}
\]
Put \(E_P=\sum_Ae_P(A)\), \(E_Q=\sum_Ae_Q(A)\), and \(\delta=p_0+q_0-C_k\). Every vertex has degree \(k\), so
\[
E_P+E_Q=(k+1)\delta. \tag{4}
\]

Fix an \((r-t)\)-set \(W\). Let \(P_W=\{A\setminus W:A\in P,\ W\subset A\}\), a family of \(t\)-sets on \(k+t\) points; put \(m_W=|P_W|\). Sum \(e_P(A)\) over all \(r\)-sets containing \(W\). A selected \(B\in Q\) disjoint from \(W\) has exactly \(t+1\) such neighbors, by choosing \(t\) elements from the \(t+1\) points outside \(W\cup B\); if \(B\) meets \(W\) it has none. There are \(\binom{k+t}{t}\) terms in the sum. Thus, writing \(E_W=\sum_{A\supset W}e_P(A)\),
\[
m_W-E_W\equiv \binom{k+t}{t}\pmod{t+1}. \tag{5}
\]

Define \(O_t(P_W)\) to be the sum, over all \((t+1)\)-sets \(Z\) of the \(k+t\) remaining points, of \((|\{U\in P_W:U\subset Z\}|-1)_+\). By deleting at most \(O_t(P_W)\) members, one can obtain a family with no two sharing a \((t-1)\)-set: process the \((t+1)\)-sets successively and delete all but one still-present member they contain. Hence
\[
m_W\le a_t+O_t(P_W). \tag{6}
\]
If \(m_W-E_W\le B_t\), then \(m_W\le B_t+E_W\). Otherwise (5) writes \(m_W-E_W=B_t+(t+1)j\) for an integer \(j\ge1\). By definition \(a_t\le B_t+t\). Inequality (6) implies
\[
O_t(P_W)\ge m_W-a_t\ge(t+1)j+E_W-t\ge j.
\]
The two cases give the unified pointwise estimate
\[
m_W\le B_t+E_W+(t+1)O_t(P_W). \tag{7}
\]

We recall and prove the needed link-overlap summation. Let \(h_Z=|\{A\in P:A\subset Z\}|\) for each \(k\)-set \(Z\), and \(O(P)=\sum_Z(h_Z-1)_+\). Each \(r\)-face of \(Z\) corresponds to its one omitted point. If \(h=h_Z\), the total contribution from \(Z\) to \(\sum_W O_t(P_W)\) is
\[
f(h)=\sum_{\substack{U\subset[k]\\ |U|=t+1}} (|U\cap[h]|-1)_+ .
\]
Indeed \(W=Z\setminus U\), and the \(r\)-faces containing \(W\) are precisely those omitting a point of \(U\). The sequence \(f(h)\) is convex: increasing \(h\) by one contributes once for each \(U\) containing the new point and at least one of the previously marked points; this count is nondecreasing. Since \(f(1)=0\), \(f(0)=0\), and \(f(k)=t\binom{k}{t+1}\), the secant bound gives
\[
\sum_W O_t(P_W)\le R_t O(P),\qquad
R_t=\frac{t}{k-1}\binom{k}{t+1}.
\]
For each upper \(k\)-set \(Z\), its complement \(B\) has \(e_Q(B)=Q(B)+h_Z-1\ge(h_Z-1)_+\), since \(e_Q(B)\ge0\). Consequently
\[
\sum_W O_t(P_W)\le R_t E_Q. \tag{8}
\]

Let \(c=\binom rt\), \(L=\binom{2k-1}{r-t}\). Summing (7) over all \(W\), using \(\sum_W m_W=cp_0\) and \(\sum_W E_W=cE_P\), gives
\[
cp_0\le L B_t+cE_P+(t+1)R_tE_Q.
\]
Interchanging \(P,Q\) and adding gives
\[
c(C_k+\delta)\le2L B_t+[c+(t+1)R_t](k+1)\delta.
\]
The elementary identities \(2L\lambda_t=c C_k\) and \((t+1)R_t/c=tk/(k-1)\) now give (1) after rearranging. All denominators are positive for \(k\ge2\).

For odd \(k\), the direct \(t=1\) argument can also be expressed without link notation. For every \((k-2)\)-set \(W\), the number of \(P\)-members through \(W\) has the same parity as \(E_W\). If this number is \(s\), then \(s\le E_W+2\binom s2\). Summing, each pair of selected \(r\)-sets sharing \(W\) has a unique common opposite vertex. An opposite vertex with \(h\) selected neighbors contributes at most \(2\binom h2\le k(h-1)_+\). Thus \((k-1)p_0\le(k-1)E_P+kE_Q\); add its symmetric version and use (4) to get (2).

If \(k+1\) is composite, take its least prime divisor \(p\), put \(m=k+1\), \(t=p-1\). We have \(t\le k-1\). The integer \(\binom{m+p-2}{p-1}\) is divisible by \(p\), because the numerator is a product beginning with \(m\) and the denominator is coprime to \(p\). The rational
\[
\lambda_t=\frac{(m+1)(m+2)\cdots(m+p-2)}{(p-1)!}
\]
has denominator coprime to \(p\) and residue \(-1\) modulo \(p\) (empty product for \(p=2\)). Therefore it is not an integer multiple of \(p\). With the elementary packing bound, \(B_t=p\lfloor\lambda_t/p\rfloor<\lambda_t\) and \(\lambda_t-B_t\ge1/(p-1)!\). Since \(\lambda_t=O_p(k^{p-2})\) and the denominator in (1) is \(O_p(k)\), the quantitative bound follows. For \(p=3\) and even \(k\) the exact gap is two, giving (3).

## Comparison and scope

This argument couples the two sides through the integer *residue* of each derived family size, not merely its packing capacity. At \(t=1\) the packing capacity alone yields no improvement, whereas the congruence forces a deficit at every odd \(k\). At \(k+1\) composite it quantifies the divisibility obstruction in the source's Proposition 6.3. The lower bound (1) can be combined with sharper finite coding bounds and the earlier packing-deficit bound by taking their maximum. It does not settle the exact excess in Problem 7.4, and no new original-problem count is claimed.
