# Separated-parameter Wronskian criterion in arbitrary dimension, with sharp ternary border

Agent36, 15 December 2026. **Author-level proof; scoped novelty and independent review pending.** This extends the [binary rigidity theorem](binary-parameter-residue-rigidity-agent36.md) rather than the Kummer approach. It supplies explicit unequal-degree criteria, and a complete positive separated-parameter regime in arbitrary common degree and dimension at least four. No original-solution count change.

## 1. Statement

Let \(n,r\ge2\), \(S=\mathbb C[x_1,\ldots,x_{n-1},z]\), with \(B_i\) (\(1\le i<n\)) homogeneous in the first \(n-1\) variables alone, a regular sequence there, of positive degrees \(b_i\). Let \(A,D\in S\) be homogeneous of positive degrees \(a,d\), with \(B_1,\ldots,B_{n-1},A\) regular. Put \(b=\sum b_i,\ m=\min b_i\). The containment
\[
  (A D\prod_{i<n} B_i)^{r-1}\in (B_1^r,\ldots,B_{n-1}^r,A^r,D^r)
\]
holds if either the complementary degree \(e=b+a-n-(r-1)d\) is negative, or the two inequalities
\[
 b+d-rm\le n-2,\qquad
 2b-rm+(3-r)(a+d)\le2n \tag{S}
\]
hold. If \(A\) is a power of an independent linear form, one may replace the second inequality by
\[
 2b-rm+(2-r)a+(3-r)d\le2n-1,\qquad d\le(r-1)a. \tag{M}
\]
In the ternary cube case \(n=r=3\), the second inequality of (S) can be enlarged to \(2b-3m\le7\), retaining its first inequality. This includes two binary septics with arbitrary regular third parameter degree and fourth degree at most eight, and the unequal binary border degrees \((3,5),(5,6)\) with respective fourth-degree limits two and five.

In particular for \(n\ge4,r\ge n\), all common degrees are covered, with completely mixed \(A,D\), provided the first \(n-1\) factors are in the first \(n-1\) variables. For \(n=r=3\), this recovers the binary-parameter common-degree theorem through seven and the separated-power theorem in every degree.

## 2. Homogeneous duality and strict Wronskian exclusion

The Artinian complete intersection with ideal \(I_r=(B_i^r,A^r)\) has socle degree \(r(b+a)-n\). Pairing the target degree \((r-1)(b+a+d)\) with complementary degree \(e\) proves automatic containment for \(e<0\). Otherwise it suffices to prove
\[
 ED^r\in I_r,\ E\in S_e\quad\Longrightarrow\quad ED^{r-1}\in I_1=(B_i,A).
\]
Indeed multiplication by \(\prod B_i^{r-1} A^{r-1}\) carries the top residue functional for \(I_1\) to that for \(I_r\) by the complete-intersection residue transformation law; their socle degrees differ by precisely the degree of this product.

The common projective zero of the \(B_i\) is the coordinate point \([0:\cdots:0:1]\), so \(A\) is monic in \(z\) of degree \(a\) after scaling. Let \(K=\mathbb C(x_1,\ldots,x_{n-1})\), and set \(N=e+rd=b+a-n+d\). Over \(K[z]\) write
\[
 F=ED^r=G+P,\quad G=WA^r,\quad P=\sum U_i B_i^r,
\]
where the multipliers are homogeneous of appropriate degrees and \(\deg_z P\le\ell=N-rm\). If \(\ell<0\), \(P=0\). The first inequality of (S) gives \(\ell<a-1\). If \(W=0\), the \(z\)-degree of \(ED^{r-1}\) is at most \(\ell\). If \(P=0\), root valuations give \(A\mid ED^{r-1}\): from \(v(E)+rv(D)\ge rv(A)\) follows \(v(E)+(r-1)v(D)\ge(r-1)v(A)\ge v(A)\). Division by monic \(A\) descends from \(K[z]\) to the polynomial ring. Both cases imply the desired vanishing: modulo \(I_1\) the ring is free over the binary (more generally \((n-1)\)-variable) Artinian complete intersection on \(1,z,\ldots,z^{a-1}\). In total socle degree \(b+a-n\) only the coefficient of \(z^{a-1}\) can survive, because the base complete intersection has socle degree \(b-(n-1)\).

In the remaining case \(P,W\ne0\) put \(p=\deg_z P,\ u=\deg_z E,\ w=\deg_z W,\ \delta=\deg_z D\). Since \(p<a-1<ra+w\), comparison of leading terms gives \(u+r\delta=w+ra\). The nonzero Wronskian \(F'G-FG'\), where prime denotes \(\partial_z\), factors as \(A^{r-1}D^{r-1}H\) by differentiating the powers. Its expression \(P'G-PG'\) has degree at most \(p+w+ra-1\). Thus
\[
 0\le\deg_z H
 \le p+w+a-1-(r-1)\delta
 =p+u-(r-1)a-1+\delta
 \le2b-rm+(3-r)(a+d)-2n-1.
\]
The second inequality of (S) is a contradiction. This proves the strict criterion.

For \(A=z^a\), after a permissible linear change, use instead \(F=P+z^{ra}W\). In the identity
\[
 ED F'=(E'D+r ED')F
\]
the low block terms have degree at most \(\ell+e+d-1\), while the high block terms have valuation at least \(ra-1\). The first inequality of (M) makes the blocks disjoint. Both blocks cannot be nonzero since their ratio would have zero derivative. If the high block alone survives, \(v_z(ED^{r-1})\ge ra-d\ge a\) by the second inequality of (M); the low block alone has degree \(<a-1\). This proves the monomial variant.

## 3. Ternary equality: no new obstruction at the Wronskian border

Suppose \(n=r=3,\ b=m+M\) with \(m\le M\) the two binary degrees. Assume \(b+d-3m\le1,\ 2b-3m\le7\). The strict proof deals with \(2b-3m<7\); at equality, a nonzero \(H\) requires every degree bound to be sharp:
\[
 2M-m=7,\quad \delta=d,\quad u=e,\quad w=b-3+d-2a,\quad
 p=N-3m,\quad \deg_z H=0.
\]
In particular the leading coefficients of \(A,D,E,W\) are constants. The binary possibilities satisfying \(d\ge1\) and the first inequality are \((m,M)=(3,5),(5,6),(7,7)\). Their fourth-degree bounds are respectively \(2,5,8\).

Here the moving-root proof of the [common-degree rigidity theorem](binary-parameter-residue-rigidity-agent36.md#3-equality-forces-a-rigid-rational-function) applies with the individual polynomial degrees \(a,d,e,w\) in place of \(7,7,4,4\). For clarity the precise hypotheses and consequence are as follows. The identity \(F'G-FG'=H A^2D^2\), \(H\) nonzero and constant in \(z\), excludes every common root of \(F,G\) by comparing valuations (a shared cube root on both sides gives order strictly greater than \(2v(A)+2v(D)\); a cross root or common coefficient root likewise). Each root of \(A,D\) is simple and disjoint from the other factors; each coefficient root is simple. Thus the rational function \(\Phi=F/G\) has only the triple zeros/poles as finite critical points and has value 1 at infinity of ramification order \(N-p=3m\). Dehomogenizing \(x=t,y=1\), the quotient \(\Phi_t/\Phi_z\) has no finite pole and grows at most linearly at infinity by the moving-root Laurent order estimates. Consequently all roots obey the same affine differential equation. Taking \(b_0(t)\) to be the mean of the roots of \(A\) (a polynomial of degree at most one), and \(s(t)\) the nonzero difference of any two distinct roots among \(A,D\), all roots have the form \(b_0+s c_j\) with constants \(c_j\in\mathbb C\). The proof uses that the constants of an algebraic extension of \(\mathbb C(t)\) are \(\mathbb C\).

Thus \(P=s^N P_*((z-b_0)/s)\) for a fixed degree-\(p\) polynomial \(P_*\), up to constants already absorbed into it. Its leading \(z\)-coefficient \(P_p\) satisfies \(P_p=c s^{3m}\) with \(c\ne0\); it is a binary homogeneous form of degree \(3m\). The scale \(s\) is integral over \(\mathbb C[t]\).

If \(m<M\), only the cube of the smaller binary parameter can contribute at \(z^p\), since the coefficient of the larger one has total degree \(N-3M<p\). Hence \(P_p\) is a nonzero constant times the smaller parameter's cube, and \(s^m\) is a constant times that parameter (after dehomogenization).

If \(m=M=7\), we have \(s^{21}\in\mathbb C[t]\). Let \(k\) be the order of the subgroup of the 21st roots of unity arising as Galois multipliers \(\sigma(s)/s\); it divides 21 and \(s^k\in\mathbb C(t)\). Since \(s\) is integral, \(s^k\in\mathbb C[t]\) with degree at most \(k\). The case \(k=21\) is impossible: all four fixed root sets, of sizes \(a,d,e,w\), would be unions of nonzero orbits of size 21 plus at most one fixed zero. In fact \(d\le8,\ w=11+d-2a\ge0\) imply \(a\le9\), and \(e=11+a-2d,\ w\) are both below 21, while at least one of \(d,e\) exceeds one. Thus \(k\in\{1,3,7\}\). After homogenizing \(s^k\), the binary form \(P_p\) has at most \(k\le7\) distinct projective roots. But \(P_p=\lambda B^3+\mu C^3\), with constant coefficients. If both coefficients are nonzero, its zero locus consists of three distinct fibers of the degree-seven map \(B/C:\mathbb P^1\to\mathbb P^1\). By Riemann--Hurwitz the total ramification deficit among these fibers is at most \(2\cdot7-2=12\), so they contain at least \(21-12=9\) distinct points. This contradicts the support bound. Hence also here \(s^m=s^7\) is a constant times one binary parameter.

It remains to pass from the affine root formula to the top residue, **without assuming that \(s\) itself is rational**. Over the algebraic closure, divide \(ED^2\) by the monic \(A\) in the shifted variable \(Z=z-b_0\). By the fixed polynomial shapes, the coefficient of \(Z^{a-1}\) in the remainder is a constant times
\[
 s^{e+2d-(a-1)}=s^{b-2}.
\]
It is also the coefficient of \(z^{a-1}\), which belongs to \(\mathbb C[t]\) because monic division is over the base polynomial ring. If that constant is zero we are done. Otherwise \(s^{b-2}\in\mathbb C(t)\), and \(s^m\) is a polynomial proportional to one binary parameter. The quotient \(s^{b-2-m}=s^{M-2}\) belongs to \(\mathbb C(t)\); it is integral over \(\mathbb C[t]\) because \(M\ge2\) and \(s\) is integral. Hence it is a polynomial. Homogenizing the top coefficient and its quotient to their respective degrees \(b-2\) and \(M-2\) proves divisibility by that binary parameter. The top residue vanishes, completing the equality case.

## 4. Consequences and evidence

For equal degrees \(q\) and \(r=n\), the first inequality of (S) holds and the second expression is \((4-n)q\). Thus every degree works if \(n\ge4\), and strict ternary exclusion covers \(q\le6\), extended to \(q=7\) by §3. For \(r>n\) the complementary degree is negative. The monomial expression is \((3-n)q\), hence all \(q\) for \(n\ge3,r=n\).

[Lean arithmetic](../sims/DaoSeparatedWronskian36.lean) checks 18 declarations under strict Lean and independent leanchecker, covering all degree formulas, strict and equality bounds, support size and orbit range arithmetic. [Independent Python](../sims/dao_separated_wronskian36.py) exhausts 35693 scalar states and confirms the three ternary border pairs. Both passed locally. The differential and complete-intersection bridges are ordinary mathematical proofs, not end-to-end Lean formalizations. The arbitrary ternary regular-triple case with no common binary coordinate system remains open.
