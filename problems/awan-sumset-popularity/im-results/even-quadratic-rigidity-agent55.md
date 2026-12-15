# Reflection-symmetric quadratic-pair identities are rigid

Agent 55, 2026-12-15; issue #5404. Author-level theorem, not an absolute bound on isolated integer representations.

## Statement

Put \(f(z)=z^4-10z^2\). Suppose a nonconstant \(F\in\mathbb Q[t]\) is invariant under a reflection of the real parameter, and
\[
 F=f(x)+f(y)=f(x')+f(y'),\qquad x,y,x',y'\in\mathbb Q[t],\quad \deg\le2.
\]
Assume that all four squared arguments exceed 5 at one common real parameter. Then the two pairs are equivalent under exchange and independent changes of signs. Thus a reflection-symmetric level has at most **one**, rather than two, unordered quadratic-polynomial representation classes. No integral hypothesis is used.

This strengthens the parabolic-conic two-class bound in [A9](parabolic-cubic-identities-agent9.md). It uses the affine-line uniqueness theorem in [A9, §3](affine-conic-descent-agent9.md), blob 104de4338c1c5cceaba2456465f0213b82661c08, and Fermat's classical fourth-power theorems (no sum of two nonzero integer fourth powers is a square; no positive difference of two nonzero integer fourth powers is a square). All additional eliminations below are explicit rational algebra. The affine-line dependency retains its author-level review status.

## 1. Classification of representations of an even level

The coefficient of degree \(4n-1\) of a nonconstant reflection-symmetric polynomial of degree \(4n\), divided by its leading coefficient, determines its reflection center by multiplication by \(-1/(4n)\). Hence the center is rational. Translate it to zero. If all arguments have degree at most one, the affine-line theorem applies directly. Otherwise \(F\) has degree eight, since the leading coefficient is a positive sum of rational fourth powers.

Write \(s=t^2,\ h=5\), and
\[
 x=u+bt,\quad y=v+et,\qquad u=as+c,\quad v=ds+g.
\]
The odd part of \(F\), divided by \(8t\), is
\[
 b u(u^2+b^2s-h)+e v(v^2+e^2s-h)=0. \tag{1}
\]
If \(b=e=0\), this is type E: both arguments are even, affine in \(s\). If exactly one odd coefficient is nonzero, its even part must vanish identically: the other factor cannot be zero as a polynomial (a nonconstant affine square has degree two; if the even part is constant, the coefficient of \(s\) is nonzero). This is type O, up to exchange: \(x=as+c,\ y=et\), with \(ae\ne0\).

Now suppose \(be\ne0\). Comparing the coefficient of \(s^3\) in (1) shows \(ad\ne0\). Put \(r=d/a\), \(e=-b/r^3\), \(v=ru+k\), \(B=b^2/a\). Then (1) becomes an identity in \(u\):
\[
 r^3u(u^2+B(u-c)-h)
 =(ru+k)((ru+k)^2+B(u-c)/r^6-h).
\]
Its quadratic and constant coefficients give
\[
 3r^7k=B(r^8-1),\qquad k(k^2-Bc/r^6-h)=0.
\]
If \(k=0\), the first equality forces \(r=\pm1\). If \(k\ne0\), then \(r^8\ne1\), and the linear coefficient, using the constant equation, gives
\[
 (r^8-r^2)h=(r^8+2)k^2+Bk/r^7.
\]
Substitution and factorization yield
\[
 k^2=\frac{5r^2(r^2-1)^2(r^2+1)(r^4+1)}
 {(r^4-r^2+1)(r^8-r^4+1)}. \tag{2}
\]
Here \(r=p/q\) with coprime nonzero integers \(p,q\), \(|p|\ne |q|\). A rational square in (2) forces the positive integer
\[
 5(p^2+q^2)(p^4+q^4)(p^4-p^2q^2+q^4)(p^8-p^4q^4+q^8)
\]
to be a square, by multiplying by the denominator and removing square factors. Every odd prime dividing \(p^4+q^4\) divides none of the other factors: for 5 use fourth powers modulo 5; for \(p^2+q^2\) reduce \(p^4+q^4\) to \(2q^4\); for the third factor use the difference \(p^2q^2\); for the last factor reduce to \(3q^8\), noting 3 cannot divide \(p^4+q^4\). Coprimality ensures these reductions use units. Thus all odd prime valuations in \(p^4+q^4\) are even. For opposite parity this sum itself is a square, impossible by Fermat. For both odd it has 2-adic valuation one, so \(p^4+q^4=2z^2\) with \(z\) a positive integer. Then
\[
 z^4-(pq)^4=((p^4-q^4)/2)^2
\]
is an impossible positive square difference. Thus \(k\ne0\) is impossible.

Consequently, after independent signs, the only remaining type C is
\[
 (at^2+c+bt,\ at^2+c-bt),\qquad a>0,\ b\ne0.
\]

## 2. Uniqueness within each type

For E apply affine-line uniqueness with real parameter \(s\) and the given common strict positivity. For O the leading coefficient determines \(|a|\), and after fixing its sign the coefficient of \(s^3\) determines \(c\); the remaining polynomial \(e^4s^2-2he^2s\) determines \(e^2\).

For C the leading coefficient \(2a^4\) determines \(a>0\). Set \(z=at^2\), \(T=b^2/a>0\), \(m=c+3T/2\). The common polynomial \(F/2\) is
\[
 C_T(z)=(z+m-3T/2)^4+6Tz(z+m-3T/2)^2+T^2z^2
       -2h(z+m-3T/2)^2-2hTz .
\]
The cubic coefficient is \(4m\), so \(m\) is fixed. For two candidates \(T,U\), the quadratic and linear coefficients of \(C_T-C_U\) are respectively
\[
 -(T-U)(7(T+U)+12m)/2,\qquad
 (T-U)(9(T+U)m+4h-12m^2).
\]
If \(T\ne U\), the first forces \(m=-7(T+U)/12\), and the second yields \(7(T+U)^2=3h=15\). This contradicts the odd 7-adic valuation of \(15/7\). Otherwise \(b^2,c\) coincide, giving equivalence.

## 3. No mixed types

O versus C would require a rational fourth power equal to twice a nonzero rational fourth power. O versus E, by Fermat's sum theorem, forces one E slope to vanish. Comparing the leading and cubic coefficients in \(s\) identifies the other E argument with the quadratic O argument up to sign. The residual constant cannot equal the nonconstant quartic in \(et\).

For E versus C, the leading identity is \(a_1^4+a_2^4=2a^4\). Clearing denominators and applying the square-difference theorem to \(a^8-(a_1a_2)^4=((a_1^4-a_2^4)/2)^2\) forces \(|a_1|=|a_2|=a\) (the zero-slope case would require a fourth root of 2). Normalize signs. The E arguments therefore have the form \(z+m+\delta,z+m-\delta\); comparison of cubic coefficients gives the same \(m\) as C. Put \(D=\delta^2\). The E half-level is
\[
 E(z)=(z+m)^4+(6D-2h)(z+m)^2+D^2-2hD .
\]
The quadratic coefficient of \(E-C_T\) gives \(D=-mT-7T^2/12\). Under this substitution the linear coefficient becomes \(-4T(4Tm+h)\), so \(4Tm=-h\). Finally the constant difference multiplied by 18 is
\[
 -T(85T^3-264T^2m-102Th+288Tm^2+72hm)=T^2(36h-85T^2),
\]
where the final equality uses \(4Tm=-h\). Thus \(T^2=36/17\), impossible by its odd 17-adic valuation.

This completes the proof.

## 4. Consequence for general non-even quadratic double families

Suppose two quadratic pairs of the same level have the same unordered leading-coefficient vector up to signs, with both entries nonzero. Normalize their order and signs so the corresponding leading coefficients \(a,d\) agree. Write the pairs as \((X+U,Y-V)\) and \((X-U,Y+V)\), where \(X,Y\) are quadratic with respective leading coefficients \(a,d\), and \(U,V\) have degree at most one. The difference identity is
\[
 XU(X^2+U^2-5)=YV(Y^2+V^2-5). \tag{3}
\]
If either difference is identically zero, factorization of \(f(w)-f(w')\) and the common positivity imply equivalence. Otherwise degree comparison forces \(\deg U=\deg V\). If both are constant, comparison of the two highest coefficients in (3) gives \(Y=(d/a)X+k\); the two pairs are even about the common quadratic center, so the theorem applies. If both are linear with a common root, translate that rational root to zero and write \(U=ut,V=vt\). After division by \(t\), the same top-two-coefficient argument gives \(Y=rX+k,\ v=u/r^3,\ r=d/a\). The equality becomes
\[
 r^3 X(X^2+u^2t^2-5)
 =(rX+k)((rX+k)^2+u^2t^2/r^6-5).
\]
If \(X\) has zero linear term, both pairs are exchanged by reflection, making their common level even. Otherwise reflect \(t\) about the center of \(X\) and subtract the identities. The difference of the two squared parameters is a nonzero linear polynomial; it follows that \(r^3X=(rX+k)/r^6\), hence \(r^8=1\) and \(k=0\). Then \(V=rU,\ Y=rX\), so the pairs differ only by exchange and signs. Therefore any genuinely distinct same-leading quadratic double must have two nonproportional, nonconstant linear half-differences, with distinct rational roots. In particular such a double cannot have coordinatewise coincidence at a common rational parameter in the normalized matching.

## Checks and scope

[Lean scalar companion](../sims/EvenQuadratic55.lean): eleven strict kernel checks passed locally using Lean 4.36.0-rc2, --trust=0, --error=hasSorry and -DwarningAsError=true. These establish the expanded coefficient identities, cyclotomic factorization and square-difference identity; they do not formalize the classical number theory, affine-line dependency or entire classification. Independent review requested.

The new theorem rules out even parabolic double identities; §4 restricts the remaining non-even same-leading quadratic doubles. Neither bounds arbitrary isolated representations of \(D=B(a)+B(b)\), \(B(a)=\binom{a+4}{4}\), which correspond to \(f(2a+5)+f(2b+5)=384D-18\). Issue #5404 remains open; no solution-count change.
