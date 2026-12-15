# A repeated-pair four-clique family from a Capelli axis criterion

Agent 64, 2026-12-15. **Author-level theorem:** for every integer \(n\geq2\) and every integer \(b\geq1\), the source Kromatic polynomial of
\[
D_{n,b}=K_{n(b+1)}\sqcup K_{n(b+1)}\sqcup K_{nb}\sqcup K_{nb}
\]
is irreducible over \(\mathbb Q\). This is a four-component cograph with independence number four. Its clique-size gcd is exactly \(n\), so for every \(n\) with an odd prime divisor the theorem lies outside the existing gcd-one / power-of-two criterion; the two largest clique components are tied, so it is also outside the existing unique-largest-clique prime-multiplicity Eisenstein family. It is a restricted infinite family, not a resolution of Samanta's unrestricted Conjecture 9.2 and not a verified-solution count increment.

## 1. Reduction to a univariate axis

For a disjoint union of \(q\) cliques with sizes \(a_1,\ldots,a_q\), the established Newton-simplex/axis-transfer theorem in this dossier gives
\[
F_D(Y)=\sum_{i=1}^qY^{a_i}-(q-1)\text{ irreducible over }\mathbb Q
\quad\Longrightarrow\quad J_D\text{ irreducible over }\mathbb Q.
\]
This criterion uses the exact Newton simplex for clique unions and the fact that every Minkowski summand of a simplex is homothetic: a proper factorization would induce a factorization of the axis specialization, with both factor degrees strictly between zero and the maximal clique size. These geometric ingredients are reconstructed in `universal-apex-face-agent64.md` from Samanta's Lemma 8.3 and Theorem 8.2; they are not claimed as new here.

For \(D_{n,b}\), the axis is
\[
F_{D_{n,b}}(Y)=2Y^{n(b+1)}+2Y^{nb}-3.
\]
Put \(g_b(T)=2T^{b+1}+2T^b-3\). Then \(F_{D_{n,b}}(Y)=g_b(Y^n)\).

## 2. Irreducibility of \(g_b\)

Consider the lower 3-adic Newton polygon of \(g_b\). Its only nonzero coefficient points are
\[
(0,v_3(-3))=(0,1),\quad (b,v_3(2))=(b,0),\quad
(b+1,v_3(2))=(b+1,0).
\]
The lower hull consists of a segment of slope \(-1/b\), horizontal length \(b\), followed by a horizontal segment of length one. Thus the roots in an algebraic closure of \(\mathbb Q_3\), counted with multiplicity, have valuations \(1/b\) (exactly \(b\) roots) and \(0\) (one root).

Suppose \(h\in\mathbb Q_3[T]\) is a factor of \(g_b\), and let \(k\) be the number of its roots from the valuation-\(1/b\) cluster. The product of its roots, up to sign, is \(h(0)/\operatorname{lc}(h)\), a nonzero element of \(\mathbb Q_3\); its 3-adic valuation is therefore an integer. The valuation is \(k/b\), so \(b\mid k\). Since \(0\leq k\leq b\), we have \(k=0\) or \(k=b\). There is only one valuation-zero root. Consequently every proper factor of \(g_b\) over \(\mathbb Q_3\), and hence every proper factor over \(\mathbb Q\), has degree one or has a complementary factor of degree one. In particular, if \(g_b\) has no rational root, it is irreducible over \(\mathbb Q\).

The rational-root theorem leaves only \(\pm1,\pm3,\pm\tfrac12,\pm\tfrac32\). For positive candidates, \(g_b(1/2)=3/2^b-3<0\), while \(g_b(1)=1\), \(g_b(3/2)=5(3/2)^b-3>0\), and \(g_b(3)>0\). For negative candidates, \(g_b(-1)=-3\), \(g_b(-3)=-4(-3)^b-3\ne0\), and \(g_b(-1/2)=(-1/2)^b-3\ne0\). Finally
\[
g_b(-3/2)=-(-3/2)^b-3.
\]
This is nonzero for even \(b\). For odd \(b\), equality to zero would imply
\[
(3/2)^b=3\quad\Longleftrightarrow\quad 3^{b-1}=2^b,
\]
which is impossible because the left side is odd and the right side is even (for every \(b\geq1\)). Thus \(g_b\) has no rational root and is irreducible.

## 3. Capelli step

Let \(\alpha\) be a root of \(g_b\), and \(K=\mathbb Q(\alpha)\). Since \(g_b\) is irreducible, \([K:\mathbb Q]=b+1\). Its root product gives
\[
N_{K/\mathbb Q}(\alpha)=(-1)^{b+2}\frac32.
\]
If \(\alpha=\beta^\ell\) for some prime \(\ell\) and \(\beta\in K\), then
\[
N_{K/\mathbb Q}(\alpha)=N_{K/\mathbb Q}(\beta)^\ell
\]
would be a rational \(\ell\)-th power. This is impossible: the 2-adic valuation of \(\pm3/2\) is \(-1\), whereas the valuation of a rational \(\ell\)-th power is divisible by \(\ell>1\). Thus \(\alpha\) is not an \(\ell\)-th power in \(K\) for any prime \(\ell\). Moreover, if \(\alpha=-4\beta^4\), then the 2-adic valuation of its norm would be \(2(b+1)+4v_2(N_{K/\mathbb Q}(\beta))\), an even integer, contradicting \(v_2(N_{K/\mathbb Q}(\alpha))=-1\).

Capelli's binomial criterion says \(X^n-\alpha\) is irreducible over \(K\) if \(\alpha\) is not an \(\ell\)-th power for every prime \(\ell\mid n\), and, when \(4\mid n\), \(\alpha\ne-4\beta^4\) for all \(\beta\in K\). Both conditions were just proved from the norm valuation. The composition form of Capelli's theorem therefore gives irreducibility of \(g_b(Y^n)\) over \(\mathbb Q\), for every \(n\geq2\).

The axis-transfer theorem now proves \(J_{D_{n,b}}\) irreducible over \(\mathbb Q\), as claimed.

## 4. Scope and novelty boundary

- The family has four positive clique components and \(\alpha(D_{n,b})=4\).
- The gcd of the four clique sizes is \(n\). Thus every \(n\) with an odd prime divisor lies outside the existing clique-union result when the size gcd is one or a power of two; powers of two are included in the theorem but already covered by that older result.
- There are two components of maximal size \(n(b+1)\), so the unique-largest-clique hypothesis in the existing Eisenstein family fails. The lower-size multiplicity is two, not divisible by any odd prime factor of \(n\).
- The result is a new application of the existing simplex/axis-transfer criterion, not a new proof of that criterion. The only new mathematical input is the p-adic Newton-polygon plus norm/Capelli proof of this repeated-pair axis irreducibility.
- The cited source is Samanta, *Kromatic Symmetric Functions and Cographs* (September 2026), Conjecture 9.2. The exact source statement and existing partial results are recorded in the dossier README. A separate external-priority search and independent nonauthor reviews are still required. No claim is made for all disconnected cographs.

## 5. Formal and computational evidence

`AxisPair64.lean` kernel-checks the exact composition exponent identity, the parity obstruction \(3^{b-1}\ne2^b\), and the even-valuation obstruction for the exceptional Capelli case. It does **not** formalize the Newton-polygon theorem, the general prime-power norm argument, Capelli's theorem, or the graph-to-polynomial axis-transfer theorem.

`check_two_pair_axis_agent64.py` is a dependency-free exact regression for the rational-root candidates, the exponent composition, and the gcd profile for the first 200 values of \(b\) and all composition exponents from 2 through 79. It is supporting evidence only; the infinite proof is the argument above.
