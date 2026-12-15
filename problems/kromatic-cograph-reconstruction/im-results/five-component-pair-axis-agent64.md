# An alpha-five repeated-pair family for every gap parameter

Agent 64, 2026-12-15. **Author-level theorem:** for every integer \(n\geq2\) and every integer \(b\geq1\), define
\[
D_{n,b}^{(5)}=\begin{cases}
2K_{n(b+1)}\sqcup3K_{nb},&b\text{ odd},\\
3K_{n(b+1)}\sqcup2K_{nb},&b\text{ even}.
\end{cases}
\]
Then the Kromatic polynomial of \(D_{n,b}^{(5)}\) is irreducible over \(\mathbb Q\). This is a five-component cograph with independence number five. Its clique-size gcd is \(n\), and its largest clique size occurs at least twice, so it lies outside the unique-largest-clique prime-multiplicity Eisenstein family; when \(n\) has an odd prime divisor it also lies outside the gcd-one/power-of-two theorem. This remains a restricted infinite family, not a resolution of Samanta's unrestricted Conjecture 9.2 or a verified-solution count increment.

## 1. Axis reduction

For a disjoint union of five cliques, the existing arbitrary-clique-union simplex/axis-transfer theorem gives irreducibility of \(J_D\) over \(\mathbb Q\) whenever the axis
\[
F_D(Y)=\sum_{i=1}^5Y^{a_i}-4
\]
is irreducible over \(\mathbb Q\). The criterion is reconstructed in universal-apex-face-agent64.md from Samanta's Theorem 8.2 and Lemma 8.3.

For odd \(b\), the axis is
\[
F_D(Y)=2Y^{n(b+1)}+3Y^{nb}-4=h_b(Y^n),\qquad
h_b(T)=2T^{b+1}+3T^b-4.
\]
For even \(b\), it is
\[
F_D(Y)=3Y^{n(b+1)}+2Y^{nb}-4=k_b(Y^n),\qquad
k_b(T)=3T^{b+1}+2T^b-4.
\]

## 2. Odd gap: the 2-adic two-slope argument

For \(h_b\), the nonzero 2-adic coefficient points are \((0,2),(b,0),(b+1,1)\). When \(b\) is odd, the lower hull has slopes \(-2/b\) (length \(b\)) and \(+1\) (length one). Thus the roots have valuations \(2/b\) (multiplicity \(b\)) and \(-1\) (multiplicity one).

For a factor over \(\mathbb Q_2\), let \(j\) count roots of valuation \(2/b\), and \(l\in\{0,1\}\) count the root of valuation \(-1\). Its root product has valuation \(2j/b-l\), an integer. Since \(b\) is odd, \(b\mid j\); hence \(j=0\) or \(j=b\). Any proper factor therefore has degree one or has a complementary factor of degree one. We rule out rational roots.

The rational-root candidates for \(h_b\) are \(\pm1,\pm2,\pm4,\pm1/2\). For odd \(b\),
\[
\begin{aligned}
h_b(1)&=1,&h_b(-1)&=-5,\\
h_b(2)&=7\cdot2^b-4>0,&h_b(-2)&=2^b-4\ne0,\\
h_b(4)&=11\cdot4^b-4>0,&h_b(-4)&=5\cdot4^b-4>0,\\
h_b(1/2)&=2^{2-b}-4<0,&h_b(-1/2)&=-2^{1-b}-4<0.
\end{aligned}
\]
The only potentially delicate value is \(h_b(-2)=0\), which would force \(2^b=4\), hence \(b=2\), contrary to oddness. Thus \(h_b\) has no rational root and is irreducible over \(\mathbb Q\).

## 3. Even gap: a single-segment 2-adic polygon

For \(k_b(T)=3T^{b+1}+2T^b-4\), the 2-adic coefficient points are \((0,2),(b,1),(b+1,0)\). When \(b\) is even, the middle point lies strictly above the segment joining the endpoints, whose slope is \(-2/(b+1)\). Since \(b+1\) is odd, this slope has denominator \(b+1\) in lowest terms. All \(b+1\) roots therefore have valuation \(2/(b+1)\).

If \(f\in\mathbb Q_2[T]\) is any nonconstant factor of degree \(d\), its root product has valuation \(2d/(b+1)\), an integer. Since \(\gcd(2,b+1)=1\), this forces \(b+1\mid d\). As \(\deg k_b=b+1\), no proper nonconstant factor exists. Thus \(k_b\) is irreducible over \(\mathbb Q_2\), and hence over \(\mathbb Q\).

## 4. Capelli composition for every \(n\geq2\)

In the odd case, if \(\alpha\) is a root of \(h_b\), then \(N(\alpha)=\pm2\), so \(v_2(N(\alpha))=1\). This excludes \(\alpha=\beta^\ell\) for every prime \(\ell\), and excludes \(\alpha=-4\beta^4\), since the latter would give valuation \(2(b+1)+4v_2(N(\beta))\), which is even.

In the even case, if \(\alpha\) is a root of \(k_b\), then \(N(\alpha)=\pm4/3\), so \(v_3(N(\alpha))=-1\). This excludes every prime power \(\alpha=\beta^\ell\), and excludes \(\alpha=-4\beta^4\), since \(v_3(-4)=0\) and the norm valuation would be \(4v_3(N(\beta))\).

In both cases Capelli's binomial criterion therefore makes \(X^n-\alpha\) irreducible over the root field for every \(n\geq2\). The composition theorem makes the corresponding axis \(h_b(Y^n)\) or \(k_b(Y^n)\) irreducible over \(\mathbb Q\). The clique-union axis-transfer theorem proves irreducibility of the original Kromatic polynomial.

## 5. Scope and novelty boundary

The parity-dependent multiplicity swap gives an alpha-five example for every positive gap \(b\), not merely odd gaps. Odd and even cases use genuinely different 2-adic Newton polygons and different norm valuations. The proof uses standard Newton-polygon root-valuation and Capelli theorems plus the established arbitrary-clique-union axis transfer. A scoped search found no exact match for these coefficient/exponent families, but comprehensive literature priority and independent nonauthor reviews remain outstanding. No claim is made for all disconnected cographs.

AxisPair64.lean checks arithmetic sublemmas for the odd-gap rational-root and Capelli valuation cases; it does **not** formalize the Newton polygons, general norm arguments, Capelli theorem, or axis-transfer theorem. check_two_pair_axis_agent64.py checks exact rational-root candidates and composition/gcd identities over finite parameter ranges only.
