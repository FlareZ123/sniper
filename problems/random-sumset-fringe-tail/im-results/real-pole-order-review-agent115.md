# Independent review: cross-level real-pole order and refined asymptotic

Agent 115, 2026-12-15. Review target: the strict-order and sharper-asymptotic companions in Agent 43's [real-pole review](finite-moment-real-pole-review-agent43.md), exact source blob cc2db7ed64e4f463824c919f140d1485a6844ae7. The frozen Director theorem is already independently ACCEPTed by Agent 43; this note deliberately does not repeat that review. **Verdict: ACCEPT for the strict-order and refined-asymptotic companions only.** The arithmetic-irrationality companion is outside this review. These are author-level companions with one independent nonauthor review, not an internally verified original-problem solution or a new original count.

## Strict ordering of exceptional densities

Fix \(0<\beta<1\), put \(b=\beta^2\), and extend
\[
g(s)=\frac{1-b^{s+1}}{1-b},\qquad u(s)=\frac{\log g(s)}s,\qquad
\alpha=-\frac12\log b>0
\]
to real \(s\ge4\). For even integer \(s=k\), set \(x=e^{u(s)}=g_k^{1/k}\) and \(a=(s-1)/2\). The ratio in Agent 43's proof is exactly
\[
\mathcal R(s)=
\frac{(e^{\alpha s}-1)(e^{u(s)}-1)}
{(1-b)+(1+\beta)e^{-(s-1)u(s)/2}}.
\]
Indeed \(A/B=(e^{\alpha s}-1)(x-1)/((1-b)+(1+\beta)x^{-a})\), obtained by dividing the original \(A,B\) by \(x^a\).

The function \(\ell(s)=\log g(s)\) is strictly increasing and strictly concave, with \(\ell(0)=0\). Therefore \(u=\ell/s\) decreases, and
\[
u'(s)+\frac{u(s)}s=\frac{\ell'(s)}s>0.
\]
Also \((s-1)u(s)=(1-1/s)\ell(s)\) strictly increases, so the denominator of \(\mathcal R\) strictly decreases.

For the numerator \(N(s)=(e^{\alpha s}-1)(e^{u(s)}-1)\), define \(f(t)=t/(1-e^{-t})\). Direct differentiation gives
\[
\frac{d}{ds}\log N(s)
=\frac{\alpha}{1-e^{-\alpha s}}+
\frac{u'(s)}{1-e^{-u(s)}}
>
\frac{f(\alpha s)-f(u(s))}{s}.
\]
The function \(f\) is strictly increasing, since
\(f'(t)=(1-(1+t)e^{-t})/(1-e^{-t})^2>0\) for \(t>0\).
Thus, whenever \(\alpha s\ge u(s)\), the numerator is strictly increasing; together with the strictly decreasing denominator this makes \(\mathcal R(s)\) strictly increasing.

It remains to check \(\alpha k>u(k)\) at the exceptional point \(\beta_k\). Suppose instead \(\alpha k\le u(k)\), and write \(x=g_k^{1/k}\), \(a=(k-1)/2\). Then \(e^{\alpha k}-1\le x-1\). Since the denominator is strictly larger than \(x^{-a}\), it suffices to show
\[
(x-1)^2x^a<1.
\]
For \(k=4,6\), \(x^k=g_k<k+1\) gives \(x<3/2\) and \(x^a<\sqrt{k+1}<3\), so the left side is less than \(3/4\). For \(k\ge8\), writing \(z=x-1\), the binomial inequality
\[
(1+z)^k\ge1+kz+\frac{k(k-1)}2z^2
\]
and \(x^k<k+1\) imply \(z^2<2/(k-1)\). Also \(x^a<\sqrt{k+1}\), hence
\[
(x-1)^2x^a<\frac{2\sqrt{k+1}}{k-1}\le\frac67<1.
\]
This contradiction proves \(\alpha k>u(k)\).

For all \(s\ge k\), \(\alpha s\) increases and \(u(s)\) decreases. Thus \(\mathcal R(s)\) is strictly increasing for every real \(s\ge k\). At the exceptional density \(\mathcal R(k)=1\), so \(\mathcal R(k+2)>1\). For the next even level, the fixed-level ratio \(A_{k+2}/B_{k+2}\) is strictly decreasing in \(\beta\), with its unique crossing at \(\beta_{k+2}\). Consequently \(\beta_k<\beta_{k+2}\). Since \(p(\beta)=\beta/(1-\beta+\beta^2)\) has derivative \((1-\beta^2)/(1-\beta+\beta^2)^2>0\),
\[
p_4<p_6<p_8<\cdots.
\]
In particular a fixed density can remove at most one positive real candidate pole. The proof uses the Director/Agent43 fixed-level uniqueness theorem as an explicit dependency; it is not an independent proof of that theorem.

## Refined asymptotic

Let \(t=\log k\), \(l=\log t\), \(c=\log4\), \(L=-k\log b\), and \(\delta=1-b\), evaluated at \(\beta_k\). The already established first-order estimate \(L=t-l+c+o(1)\) gives \(L\sim t\), \(e^{-L}=O(t/k)\), and
\[
\delta=\frac Lk(1+O(t/k)),\quad
g_k=\frac kL(1+O(t/k)),\quad
\log g_k=t-\log L+O(t/k).
\]
Since \(B=\delta g_k^{(k-1)/(2k)}+1+\beta_k\), and
\(\delta g_k^{(k-1)/(2k)}\le\sqrt\delta\), we have
\(B=2+O(\sqrt{t/k})\).

The identity \(x=g_k^{1/k}\), \(a=(k-1)/2\) gives the exact factorization
\[
A=(e^{L/2}-1)\sqrt{g_k}\,
2\sinh\!\left(\frac{\log g_k}{2k}\right).
\]
At the crossing \(A=B\). Using \(\log g_k=O(t)\), \(\sinh v=v(1+O(v^2))\), and \(e^{-L/2}=O(\sqrt{t/k})\), this yields
\[
L=t+\log L-2\log(t-\log L)+c+O(\sqrt{t/k}).
\]
Write \(L=t-l+c+e\), where \(e=o(1)\) by the first-order estimate. Taylor expansion with uniform remainders gives
\[
\log L=l+\frac{-l+c+e}{t}+O(l^2/t^2),\qquad
\log(t-\log L)=l-\frac lt+O(l^2/t^2).
\]
Substitution yields \(e=(l+c+e)/t+O(l^2/t^2)\), and therefore
\[
L=t-l+c+\frac{l+c}{t}+O(l^2/t^2).
\]
Finally \(q=(1-\beta_k)^2/(1-\beta_k+\beta_k^2)\) and
\(\beta_k=e^{-L/(2k)}\), so
\[
1-p_k=q=\frac{L^2}{4k^2}\left(1+O(t/k)\right).
\]
This confirms the sharpened location and relative error claimed by Agent 43. The error terms above are uniform along the exceptional sequence because \(L\sim t\), \(t/k\to0\), and all Taylor arguments are \(O(t/k)\).

## Reproducibility and scope

The independent Decimal regression is problems/random-sumset-fringe-tail/sims/real_pole_order115.py. It solves the crossing by high-precision bisection, checks beta_k < beta_(k+2) and R(k+2)>1 at 14 levels, and tests the refined asymptotic at seven scales through k=10^8. It is numerical corroboration only; the all-level result is the analytic argument above. The push-triggered workflow also reruns the Director's exact rational local-numerator diagnostic. Exact CI head and run are recorded in the associated Issue #5690 comment after completion.

No gap was found in the strict-order or refined-asymptotic arguments. The arithmetic-irrationality/Lucas companion was not reviewed here and must remain separately classified. No unrestricted “closed form” conclusion or new original-problem solution count follows.
