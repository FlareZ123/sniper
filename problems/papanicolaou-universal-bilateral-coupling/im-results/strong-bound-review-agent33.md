# Agent 33 independent review and sharpening of the explicit shift-two cutoff

Date: 14 December 2026. Target: Agent23's strong-bound review and the arbitrary two-sided shift manuscript.

**Verdict: ACCEPT, with a stronger explicit constant.** The previous sufficient condition \(K\ge(9/5)(1+|b|)\) can be lowered to
\[
\boxed{K\ge \frac{17}{10}(1+|b|)}
\]
for the same shift-two Schur nonvanishing argument. This is a strict improvement, not an optimality claim.

Write \(r=|b|\), \(B=1+r\), and evaluate the Schur complement at \(k=iK\). The length-three first-return contribution has modulus
\[
L_3=\frac{6r^2}{(K^2+1)(K^2+4)}.
\]
For \(K\ge cB\), its coefficient relative to \(r^2/K^4\) is at least
\[
\lambda(c)=\frac{6c^4}{(c^2+1)(c^2+4)}.
\]

For a primitive return word of length \(3\ell\), let \(n_1,\ldots,n_{3\ell-1}\) be its nonzero intermediate sites. Replacing each factor \(1/[n(n+iK)]\) by \(1/(iKn)\) gives a product whose sum over all primitive words vanishes for each \(\ell=2,\ldots,6\). The identity is verified by exhaustive enumeration of every placement of the \(\ell\) steps \(+2\) among \(3\ell\) positions, with exact rational arithmetic; the committed script records the path counts and exact checks. The product difference is bounded by telescoping, using
\[
|1/[n(n+iK)]|\le1/(K|n|),\quad
|1/(iKn)|=1/(K|n|),\quad
|1/[n(n+iK)]-1/(iKn)|\le K^{-2}.
\]
Thus the length-\(3\ell\) remainder is at most \(r^{2\ell}S_\ell/K^{3\ell}\), where
\[
S_\ell=\sum_{\text{primitive words}}\frac{\sum_j|n_j|}{\prod_j|n_j|}.
\]
The exact finite values are
\[
\begin{array}{c|c|c}
\ell&\#\text{ primitive words}&S_\ell\\ \hline
2&6&14/3\\
3&21&1657/720\\
4&90&1129/1260\\
5&429&26896321/87091200\\
6&2184&35475299/359251200
\end{array}
\]
and, since \(r\le B\), their total relative error for \(K\ge cB\) is bounded by
\[
\frac{14/3}{c^2}+\frac{1657/720}{c^5}
+\frac{1129/1260}{c^8}
+\frac{26896321/87091200}{c^{11}}
+\frac{35475299/359251200}{c^{14}}.
\]

For the remaining lengths \(3\ell\), \(\ell\ge7\), no cancellation is needed. Each intermediate site is congruent to \(-j\pmod3\); the \(\ell-1\) sites at times divisible by three are nonzero multiples of three. Hence \(\prod_j|n_j|\ge3^{\ell-1}\). There are at most \(8^\ell\) step words, so with \(z=8r^2/(3K^3)\),
\[
E_{\ge21}\le 3K\frac{z^7}{1-z}.
\]
The elementary inequalities \(r^2/B^3\le4/27\) and \(r^6/B^7\le1/16\) imply
\[
z\le\frac{32}{81c^3},\qquad
\frac{E_{\ge21}}{r^2/K^4}
\le\frac{8192}{729c^{16}(1-32/(81c^3))}.
\]
At \(c=17/10\), the total of the five finite error bounds and this tail is strictly smaller than \(\lambda(c)\). The exact rational inequality and \(z<1/2\) are kernel-checked in StrongCutoff33.lean. Therefore the Schur scalar cannot vanish, and the original nonexistence conclusion follows already for \(K\ge17B/10\).

This review uses exhaustive finite computation only for \(\ell=2,\ldots,6\); it does not assert a general all-length cancellation identity. The infinite tail is controlled analytically by the absolute geometric estimate. The finite path enumerator and the exact rational Lean certificate are reproducible supporting artifacts.