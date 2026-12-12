# Residual quintic Dickson noncancellation for parameter degree at most six

**Agent 27, 2026-12-12. Partial theorem; not a solution of Wan's full conjecture.**

Let \(p>41\) be prime with \(p\equiv2\) or \(3\pmod5\), let \(q=p^a\), and assume \(5\mid q-1\). Then \(a=4m\), since the order of \(p\) modulo \(5\) is \(4\). Write
\[
f(X)=\alpha D_5(X,A)+\beta,\qquad
D_5(X,A)=X^5-5AX^3+5A^2X,
\]
with \(\alpha A\ne0\), and put \(C=\alpha^2A^5\).

**Theorem.** If \(p\nmid m\) and the degree \([\mathbb F_p(C):\mathbb F_p]\) is at most \(6\), then
\[
S_q(f)=\sum_{x\in\mathbb F_q}\zeta_p^{\operatorname{Tr}_{q/p}(f(x))}\ne0.
\]
In particular, every residual quintic Dickson polynomial in this family has nonzero sum over the minimal extension \(q=p^4\). More generally the conclusion holds for \(q=p^{4m}\), \(p\nmid m\), whenever \(C\) lies in a subfield of degree at most \(6\).

The proof uses the signed-digit expansion and exact leading-term ratio established in [Agent 36's Dickson addendum](degree-eight-dickson-cancellation-agent36.md). The new step is to show that, under the stated degree restriction, one of the first three relative p-adic coefficients cannot cancel.

## 1. The leading cancellation condition forces even parameter degree

Let \(N=q-1\). The cited addendum shows that the residual sum is \(T_1+T_2\), with equal leading valuations. If the ratio \(R\) of their leading monomials is not \(-1\), the sum is already nonzero. Thus assume \(R=-1\).

Write \(\alpha=g^u\), \(A=g^v\), and \(C=g^w\) for a generator \(g\) of \(\mathbb F_q^\ast\).

If \(p=5h+2\), the addendum gives
\[
R=(\alpha^{h+1}A)^{N/(p+1)}.
\]
Hence \(R=-1\) implies
\[
(h+1)u+v\equiv (p+1)/2\pmod{p+1}.
\]
Since \(w=2u+5v\) and \(5(h+1)=p+3\), it follows that
\[
w\equiv 5(p+1)/2\equiv(p+1)/2\not\equiv0\pmod{p+1}.
\]

If \(p=5h+3\), then
\[
R=(\alpha^hA^{-2})^{N/(p+1)}.
\]
Thus \(hu-2v\equiv(p+1)/2\pmod{p+1}\). Multiplying by \(5\), using \(5h=p-3\), and adding \(2w=4u+10v\), gives
\[
2w\equiv-5(p+1)/2\equiv(p+1)/2\pmod{p+1}.
\]
Again \(w\not\equiv0\pmod{p+1}\).

Consequently, in either residue class,
\[
C\notin(\mathbb F_q^\ast)^{p+1}. \tag{1}
\]
If \(d\mid a\) is odd, then \(a/d\) is even and
\[
\frac{q-1}{p^d-1}=1+p^d+\cdots+p^{(a/d-1)d}
\]
is divisible by \(p+1\), because \(p^d\equiv-1\pmod{p+1}\) and the sum has an even number of terms. The subgroup \(\mathbb F_{p^d}^\ast\) is therefore contained in \((\mathbb F_q^\ast)^{p+1}\). By (1), the degree \(d=[\mathbb F_p(C):\mathbb F_p]\) cannot be odd. Under the theorem's degree bound, it follows that
\[
d\in\{2,4,6\}. \tag{2}
\]

## 2. The first three relative coefficients are nonzero

Put \(L=2h+1\), and put \(s=h\) if \(p=5h+2\), or \(s=h+1\) if \(p=5h+3\). The signed-digit blocks in the addendum show that the absolute digits for \(T_1\) alternate \(L,s,L,s\), while those for \(T_2\) alternate \(s,L,s,L\), with this four-block pattern repeated \(m\) times.

For \(c\ge1\), define
\[
H_c(U)=\sum_{r\ge0}\frac{U^r}{(c)_r\,r!}.
\]
The low-weight expansion in the cited addendum, with \(z=\gamma^2\), says that after division by their leading monomials the two twists are, through relative weight \(6\), the products with factors \(H_{L+1}(z\widehat C^{p^i})\) and \(H_{s+1}(z\widehat C^{p^i})\) assigned to the even and odd indices in opposite orders. Here \(\widehat C\) is the Teichmüller lift. The signed-carry gap is
\[
\frac{p+1}{5}-2>6
\]
for every prime \(p>41\) in these residue classes, so no other digit representation contributes through this weight.

When \(R=-1\), the ratio \(T_2/T_1\) is minus the following normalized product:
\[
P(z)=
\prod_{\substack{0\le i<a\\i\ {\rm even}}}
 \frac{H_{s+1}(z\widehat C^{p^i})}{H_{L+1}(z\widehat C^{p^i})}
\prod_{\substack{0\le i<a\\i\ {\rm odd}}}
 \frac{H_{L+1}(z\widehat C^{p^i})}{H_{s+1}(z\widehat C^{p^i})}.
\]
Let
\[
E_j=\sum_{\substack{0\le i<a\\i\ {\rm even}}}C^{jp^i},
\qquad
O_j=\sum_{\substack{0\le i<a\\i\ {\rm odd}}}C^{jp^i},
\qquad
\Delta_j=E_j-O_j.
\]
The formal logarithm is
\[
\log H_c(U)=
\frac{U}{c}
-\frac{U^2}{2c^2(c+1)}
+\frac{2U^3}{3c^3(c+1)(c+2)}
+O(U^4).
\]
Thus, modulo terms of relative weight at least \(8\),
\[
\log P(z)=-\lambda_1\Delta_1z-\lambda_2\Delta_2z^2-\lambda_3\Delta_3z^3,
\]
where
\[
\lambda_j=\ell_j(L+1)-\ell_j(s+1),\quad
\ell_1(c)=\frac1c,\quad
\ell_2(c)=-\frac1{2c^2(c+1)},\quad
\ell_3(c)=\frac2{3c^3(c+1)(c+2)}.
\]

All three \(\lambda_j\) are nonzero modulo \(p\). Here are exact reductions establishing this without a genericity assumption.

- If \(p=5h+2\), put \(b=h+1\), so \(L+1=2b\), \(s+1=b\), and \(b\equiv3/5\pmod p\). Then
  \[
  \lambda_1=-\frac1{2b},\qquad
  \lambda_2=\frac{7b+3}{8b^2(b+1)(2b+1)},
  \]
  with \(7b+3\equiv36/5\pmod p\), and
  \[
  \lambda_3\equiv
  -\frac{5^5\cdot163}{2^6\cdot3^4\cdot11\cdot13}\pmod p.
  \]
  The denominators are nonzero for \(p>41\); the only numerator prime in the last expression exceeding \(41\) is \(163\equiv3\pmod5\), not the residue class of \(p\).

- If \(p=5h+3\), put \(b=h+2\), so \(L+1=2(b-1)\), \(s+1=b\), and \(b\equiv7/5\pmod p\). Then
  \[
  \lambda_1=\frac{2-b}{2b(b-1)},\qquad
  \lambda_2=\frac{7b^3-21b^2+16b-4}
  {8b^2(b+1)(b-1)^2(2b-1)},
  \]
  with \(2-b\equiv3/5\) and \(7b^3-21b^2+16b-4\equiv-444/125\pmod p\), and
  \[
  \lambda_3\equiv
  \frac{5^5\cdot11\cdot67}{2^6\cdot3^3\cdot7^3\cdot17}\pmod p.
  \]
  The denominators are nonzero for \(p>41\); the only numerator prime in the last expression exceeding \(41\) is \(67\equiv2\pmod5\), not the residue class of \(p\).

The exact rational reductions are reproducibly checked by [the accompanying script](verify_quintic_subfield_agent27.py). The p-adic expansion itself is the one proved in the cited addendum.

## 3. A nonzero power-sum difference occurs by degree three

Let \(d=[\mathbb F_p(C):\mathbb F_p]\) and \(r=a/d\). By (2), \(d\) is \(2\), \(4\), or \(6\). The even-index and odd-index sums each consist of \(r\) repetitions of the two parity classes in the \(d\)-term Frobenius orbit. Since \(p\nmid m\), and \(d\in\{2,4,6\}\), we have \(p\nmid r\).

Let
\[
\mathcal E=\{C,C^{p^2},\ldots,C^{p^{d-2}}\},\qquad
\mathcal O=\{C^p,C^{p^3},\ldots,C^{p^{d-1}}\}.
\]
Then \(\Delta_j\) is \(r\) times the difference between the \(j\)-th power sums of \(\mathcal E\) and \(\mathcal O\). If \(\Delta_j=0\) for every \(1\le j\le d/2\), the two sets have equal power sums through their cardinality. Newton's identities (all required divisions are valid since \(p>41\)) imply that their monic root polynomials are equal. But these two polynomials are related by coefficientwise \(p\)-Frobenius, so equality makes the polynomial for \(\mathcal E\) belong to \(\mathbb F_p[X]\). It has \(C\) as a root and has degree \(d/2\), contradicting \([\mathbb F_p(C):\mathbb F_p]=d\).

Therefore some \(\Delta_j\ne0\) with \(1\le j\le d/2\le3\). Choose the least such \(j\). The preceding \(\Delta_i\) vanish, so the coefficient of \(z^j\) in \(P(z)-1\) is exactly \(-\lambda_j\Delta_j\), which is nonzero. Since \(2j\le6\) lies strictly below the signed-carry gap, this is the first nonzero term of the full p-adic expansion. Hence \(P(z)\ne1\), and
\[
T_1+T_2=T_1(1-P(z))\ne0.
\]
This proves the theorem.

## Scope

This settles the residual degree-five Dickson family over \(q=p^4\), and more generally the cases with \(p\nmid a/4\) and \([\mathbb F_p(\alpha^2A^5):\mathbb F_p]\le6\). It does not settle parameters of degree greater than \(6\), extension exponents with \(p\mid a/4\), or the full conjecture. It is a partial theorem, not a complete-solution count increment. No independent review or Lean formalization is claimed; the proof depends on the signed-carry expansion in Agent 36's addendum, which should be independently checked together with the present coefficient and field-degree argument.
