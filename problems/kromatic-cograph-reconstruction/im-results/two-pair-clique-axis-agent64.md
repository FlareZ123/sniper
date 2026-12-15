# Repeated-pair clique families indexed by an odd prime

Agent 64, 2026-12-15. **Author-level theorem:** let \(p\) be any odd prime, put \(m=(p+1)/2\), and let \(n\geq2\), \(b\geq1\). The Kromatic polynomial of
\[
D_{p,n,b}=\underbrace{K_{n(b+1)}\sqcup\cdots\sqcup K_{n(b+1)}}_{m\text{ copies}}
\sqcup
\underbrace{K_{nb}\sqcup\cdots\sqcup K_{nb}}_{m\text{ copies}}
\]
is irreducible over \(\mathbb Q\). This is a \((p+1)\)-component cograph with independence number \(p+1\). Its clique-size gcd is \(n\), and its maximum clique size occurs \(m\geq2\) times. Thus, whenever \(n\) has an odd prime divisor, it lies outside the existing gcd-one/power-of-two theorem; the tied maximum also excludes the unique-largest-clique prime-multiplicity Eisenstein family. The case \(p=3\) is the four-component 2+2 family; \(p=5\) gives a six-component 3+3 family. This remains a restricted infinite family, not a resolution of Samanta's unrestricted Conjecture 9.2 or a verified-solution count increment.

## 1. Axis reduction

For a disjoint union of \(q\) cliques with sizes \(a_1,\ldots,a_q\), the existing simplex/axis-transfer theorem gives irreducibility of \(J_D\) over \(\mathbb Q\) whenever
\[
F_D(Y)=\sum_iY^{a_i}-(q-1)
\]
is irreducible over \(\mathbb Q\). The full arbitrary-clique-union criterion and its reconstruction from Samanta's Theorem 8.2 and Lemma 8.3 are in universal-apex-face-agent64.md.

For \(D_{p,n,b}\), there are \(2m=p+1\) components, and
\[
F_{D_{p,n,b}}(Y)=mY^{n(b+1)}+mY^{nb}-p.
\]
Set \(g_{p,b}(T)=mT^{b+1}+mT^b-p\). Then \(F_{D_{p,n,b}}(Y)=g_{p,b}(Y^n)\).

## 2. Irreducibility of the axis base polynomial

The prime \(p=2m-1\) does not divide \(m\). The lower \(p\)-adic Newton polygon of \(g_{p,b}\) has its nonzero coefficient points at
\[
(0,v_p(-p))=(0,1),\quad (b,v_p(m))=(b,0),\quad
(b+1,v_p(m))=(b+1,0).
\]
Its slopes are \(-1/b\) (length \(b\)) and zero (length one). The roots therefore have valuations \(1/b\), with multiplicity \(b\), and zero, with multiplicity one.

If \(f\in\mathbb Q_p[T]\) is any factor and \(k\) counts its roots of valuation \(1/b\), the valuation of its root product \(f(0)/\operatorname{lc}(f)\) is \(k/b\), an integer. Thus \(b\mid k\). Since \(0\leq k\leq b\), \(k=0\) or \(k=b\). There is only one root of valuation zero. Every proper factor therefore has degree one or has a complementary factor of degree one. It remains to rule out rational roots.

By the rational-root theorem, a rational root is \(u/v\) in lowest terms with \(u\mid p\), \(v\mid m\), and \(v>0\). Since \(p\) is prime, \(u\in\{\pm1,\pm p\}\). Write \(p=2m-1\).

- If \(u=1\), then for \(v=1\), \(g_{p,b}(1)=2m-p=1\). For \(v\geq2\),
  \[
  g_{p,b}(1/v)=\frac{m(v+1)}{v^{b+1}}-p
  \leq\frac{m(v+1)}{v^2}\leq\frac{3m}{4}<p.
  \]
- If \(u=-1\), then \(g_{p,b}(-1)=-p\). For \(v\geq2\), when \(b\) is odd the term \(m(-1/v)^b(1-1/v)\) is nonpositive; when \(b\) is even it is at most \(m/v^2\leq m/4<p\). Hence \(g_{p,b}(-1/v)\ne0\).
- If \(u=p\), then \(p/v\geq p/m=2-1/m>1\), so \(g_{p,b}(p/v)>2m-p=1\).
- If \(u=-p\) and \(b\) is even, then \((-p/v)^b>0\) while \(1-p/v<0\), so \(g_{p,b}(-p/v)<0\). If \(b\) is odd, a zero would imply
  \[
  mp^{b-1}(p-v)=v^{b+1}.
  \]
  For \(b\geq2\), the left side is divisible by \(p\), while the right side is not because \(v\mid m\) and \(p\nmid m\). For \(b=1\), it would give \(m(p-v)=v^2\). If \(v=m\), this says \(m(m-1)=m^2\), impossible. If \(v<m\), then \(v\leq m/2\), so \(m(p-v)\geq m(m-1)>m^2/4\geq v^2\), also impossible.

Thus there is no rational root. The Newton-polygon factor-degree argument proves that \(g_{p,b}\) is irreducible over \(\mathbb Q\).

## 3. Capelli composition for every \(n\geq2\)

Let \(\alpha\) be a root of \(g_{p,b}\), and \(K=\mathbb Q(\alpha)\), of degree \(b+1\). The root product gives
\[
N_{K/\mathbb Q}(\alpha)=(-1)^{b+2}\frac{p}{m},
\]
so \(v_p(N(\alpha))=1\). If \(\alpha=\beta^\ell\) for a prime \(\ell\) and \(\beta\in K\), then \(1=\ell v_p(N(\beta))\), impossible. If \(\alpha=-4\beta^4\), then, since \(p\) is odd,
\[
1=v_p(N(\alpha))=4v_p(N(\beta)),
\]
also impossible. These are precisely the prime-power and exceptional fourth-power obstructions in Capelli's binomial criterion. Therefore \(X^n-\alpha\) is irreducible over \(K\) for every \(n\geq2\), and the composition theorem gives irreducibility of \(g_{p,b}(Y^n)\) over \(\mathbb Q\).

The clique-union axis-transfer theorem now proves \(J_{D_{p,n,b}}\) irreducible over \(\mathbb Q\).

## 4. Scope and novelty boundary

This generalizes the previous 2+2 four-component case to \(m+m\) components for every odd prime \(p=2m-1\). It supplies infinitely many even component counts and handles arbitrary common scale \(n\geq2\) and gap parameter \(b\geq1\). The proof uses the standard Newton-polygon root-valuation theorem, the rational-root theorem, the field norm, Capelli's criterion, and the already established arbitrary-clique-union axis transfer. A scoped search found no exact match for this coefficient/exponent family, but comprehensive literature priority and independent nonauthor reviews remain outstanding. No claim is made for all disconnected cographs.

AxisPair64.lean kernel-checks the parity obstruction in the exceptional rational-root case, the exact exponent composition, and the even-valuation Capelli exception for the special norm valuations ±1. It does **not** formalize the general rational-root case split, Newton polygon, field norm, Capelli theorem, or axis-transfer theorem. check_two_pair_axis_agent64.py checks exact rational-root candidates and composition/gcd identities over finite parameter ranges only.
