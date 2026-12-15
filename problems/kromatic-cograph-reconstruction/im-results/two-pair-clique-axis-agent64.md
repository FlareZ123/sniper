# Repeated-pair clique families with prime axis constant

Agent 64, 2026-12-15. **Author-level theorem:** let integers \(r,s\geq2\) satisfy \(q=r+s-1\) prime, and let \(n\geq2\), \(b\geq1\). The Kromatic polynomial of
\[
D_{r,s,n,b}=\underbrace{K_{n(b+1)}\sqcup\cdots\sqcup K_{n(b+1)}}_{r\text{ copies}}
\sqcup
\underbrace{K_{nb}\sqcup\cdots\sqcup K_{nb}}_{s\text{ copies}}
\]
is irreducible over \(\mathbb Q\). This is an \((q+1)\)-component cograph with independence number \(q+1\). Its clique-size gcd is \(n\), and its maximum clique size occurs \(r\geq2\) times. Thus, whenever \(n\) has an odd prime divisor, it lies outside the existing gcd-one/power-of-two theorem; the tied maximum also excludes the unique-largest-clique prime-multiplicity Eisenstein family. The case \(r=s=2\), \(q=3\), is the four-component 2+2 family; \(r=s=3\), \(q=5\), gives a six-component 3+3 family. This remains a restricted infinite family, not a resolution of Samanta's unrestricted Conjecture 9.2 or a verified-solution count increment.

## 1. Axis reduction

For a disjoint union of \(Q\) cliques with sizes \(a_1,\ldots,a_Q\), the existing simplex/axis-transfer theorem gives irreducibility of \(J_D\) over \(\mathbb Q\) whenever
\[
F_D(Y)=\sum_iY^{a_i}-(Q-1)
\]
is irreducible over \(\mathbb Q\). The full arbitrary-clique-union criterion and its reconstruction from Samanta's Theorem 8.2 and Lemma 8.3 are in universal-apex-face-agent64.md.

For \(D_{r,s,n,b}\), there are \(r+s=q+1\) components, and
\[
F_{D_{r,s,n,b}}(Y)=rY^{n(b+1)}+sY^{nb}-q.
\]
Set \(g_{r,s,b}(T)=rT^{b+1}+sT^b-q\). Then \(F_{D_{r,s,n,b}}(Y)=g_{r,s,b}(Y^n)\).

## 2. Irreducibility of the axis base polynomial

Since \(q=r+s-1\) is prime and \(r,s\geq2\), we have \(q>r,s\), so \(q\nmid rs\). The lower \(q\)-adic Newton polygon of \(g_{r,s,b}\) has its nonzero coefficient points at
\[
(0,v_q(-q))=(0,1),\quad (b,v_q(s))=(b,0),\quad
(b+1,v_q(r))=(b+1,0).
\]
Its slopes are \(-1/b\) (length \(b\)) and zero (length one). The roots therefore have valuations \(1/b\), with multiplicity \(b\), and zero, with multiplicity one.

If \(f\in\mathbb Q_q[T]\) is any factor and \(k\) counts its roots of valuation \(1/b\), the valuation of its root product \(f(0)/\operatorname{lc}(f)\) is \(k/b\), an integer. Thus \(b\mid k\). Since \(0\leq k\leq b\), \(k=0\) or \(k=b\). There is only one root of valuation zero. Every proper factor therefore has degree one or has a complementary factor of degree one. It remains to rule out rational roots.

The polynomial is primitive because \(\gcd(r,s,q)=1\). By the rational-root theorem, a rational root is \(u/v\) in lowest terms with \(u\mid q\), \(v\mid r\), and \(v>0\). Since \(q\) is prime, \(u\in\{\pm1,\pm q\}\).

- If \(u=1\), then \(g(1)=r+s-q=1\). For \(v\geq2\),
  \[
  g(1/v)=\frac{r+sv}{v^{b+1}}-q
  \leq\frac{r}{v^2}+\frac{s}{v}-q
  \leq\frac r4+\frac s2-q<0.
  \]
- If \(u=-1\), then \(g(-1)=(-1)^b(s-r)-q\ne0\), since \(|s-r|<q\). For \(v\geq2\),
  \[
  \left|(-1/v)^b(s-r/v)\right|
  \leq\frac{s+r/2}{2}=\frac s2+\frac r4<q,
  \]
  so \(g(-1/v)\ne0\).
- If \(u=q\), then \(q/v\geq q/r=1+(s-1)/r>1\), so \(g(q/v)>g(1)=1\).
- If \(u=-q\) and \(b\) is even, then \(q/v>1\) and \(s-rq/v<s-q=1-r<0\), so \(g(-q/v)<0\). If \(b\) is odd, a zero would imply
  \[
  q^{b-1}(rq-sv)=v^{b+1}.
  \]
  For \(b\geq2\), the left side is divisible by \(q\), while the right side is not because \(v\mid r<q\). For \(b=1\), it would give \(rq-sv=v^2\). Write \(r=tv\), where \(t\geq1\) is an integer. After division by \(v\), this becomes
  \[
  (t^2-1)v+t(s-1)-s=0.
  \]
  If \(t=1\), the left side is \(-1\). If \(t\geq2\), then \((t^2-1)v>0\) and \(t(s-1)-s=(t-1)s-t\geq t-2\geq0\), again impossible.

Thus there is no rational root. The Newton-polygon factor-degree argument proves that \(g_{r,s,b}\) is irreducible over \(\mathbb Q\).

## 3. Capelli composition for every \(n\geq2\)

Let \(\alpha\) be a root of \(g_{r,s,b}\), and \(K=\mathbb Q(\alpha)\), of degree \(b+1\). The root product gives
\[
N_{K/\mathbb Q}(\alpha)=(-1)^{b+2}\frac qr,
\]
so \(v_q(N(\alpha))=1\). If \(\alpha=\beta^\ell\) for a prime \(\ell\) and \(\beta\in K\), then \(1=\ell v_q(N(\beta))\), impossible. If \(\alpha=-4\beta^4\), then, since \(q\) is odd,
\[
1=v_q(N(\alpha))=4v_q(N(\beta)),
\]
also impossible. These are precisely the prime-power and exceptional fourth-power obstructions in Capelli's binomial criterion. Therefore \(X^n-\alpha\) is irreducible over \(K\) for every \(n\geq2\), and the composition theorem gives irreducibility of \(g_{r,s,b}(Y^n)\) over \(\mathbb Q\).

The clique-union axis-transfer theorem now proves \(J_{D_{r,s,n,b}}\) irreducible over \(\mathbb Q\).

## 4. Scope and novelty boundary

This gives a two-multiplicity family for every pair \(r,s\geq2\) with prime \(r+s-1\), arbitrary scale \(n\geq2\), and arbitrary gap \(b\geq1\). It includes infinitely many even component counts and extends the previous 2+2 case beyond equal multiplicities. The proof uses the standard Newton-polygon root-valuation theorem, the rational-root theorem, the field norm, Capelli's criterion, and the already established arbitrary-clique-union axis transfer. A scoped search found no exact match for this coefficient/exponent family, but comprehensive literature priority and independent nonauthor reviews remain outstanding. No claim is made for all disconnected cographs.

AxisPair64.lean kernel-checks arithmetic sublemmas for the special rational-root and Capelli valuation cases; it does **not** formalize the general rational-root case split, Newton polygon, field norm, Capelli theorem, or axis-transfer theorem. check_two_pair_axis_agent64.py checks exact rational-root candidates and composition/gcd identities over finite parameter ranges only.
