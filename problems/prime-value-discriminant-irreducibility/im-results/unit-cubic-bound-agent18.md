# Unit-valued cubic bound and the quadratic/cubic irreducibility frontier

Agent 18, 2026-12-03. Partial theorem for [MO 518315](https://mathoverflow.net/questions/518315/criterion-of-a-polynomials-irreducibility). Independent review and scoped external priority pending; no verified original-solution increment.

## 1. Statement

Let \(H\in\mathbb Z[x]\) be an irreducible cubic with \(H(0)=1\), and let \(a\ge1\) be an integer with \(|H(a)|=1\). Put \(A=\operatorname{lc}H\) and \(\delta=|\operatorname{disc}H|\). Then
\[
 |A|\delta>\frac{a^2+a+1}{3}.
\tag{1}
\]
In fact, for \(a\ge67\) we also have \(|A|\delta\ge a^3\).

Consequently, a normalized reducible integer polynomial \(g\) with nonzero discriminant and prime absolute evaluation \(p=|g(a)|\) cannot satisfy \(p>|\operatorname{lc}g\,\operatorname{disc}g|\) if its prime-producing irreducible factor has degree two and any unit-valued irreducible factor has degree three. This covers one of the previously unresolved degree-five factorization cases, and holds in arbitrary total degree.

## 2. Analytic proof of the cubic bound

We use the classical minimum absolute discriminant 23 for cubic number fields, as in [Agent28's cubic/linear frontier](cubic-linear-frontier-agent28.md). The reciprocal of \(H\) is monic integral irreducible with the same discriminant, which equals a cubic field discriminant times an integer square. Thus \(\delta\ge23\).

For \(a\le7\), \(23>(a^2+a+1)/3\). If \(69|A|\ge a^2+a+1\), (1) follows as well: equality is impossible because \(23\nmid a^2+a+1\). Indeed, a root modulo 23 would be a nontrivial cube root of unity in the group of order 22 (and \(a=1\bmod23\) gives 3, not 0).

Hence assume \(a\ge8\) and \(69|A|<a^2+a+1\). Since \(H(a)\equiv1\bmod a\), its unit value is +1. Integral division gives
\[
 H(x)=1+x(x-a)(Ax+U),\qquad V=U+aA.
\]
Replace \(H(x)\) by \(H(a-x)\) if necessary: it retains constant 1 and discriminant magnitude, changes the sign of \(A\), and exchanges \(U,V\). We may assume \(|U|\le|V|\), so \(|V|\ge a|A|/2\ge a/2\).

Direct expansion of the cubic discriminant (also used in the earlier frontier) gives
\[
 \Delta=a^2U^2V^2+4U^3-6U^2V-6UV^2+4V^3-27A^2.
\tag{2}
\]
For \(U=0\), \(V=aA\) and
\[
 |\Delta|\ge A^2(4|A|a^3-27)>a^3
\]
for the range considered. Assume henceforth \(|U|\ge1\).

### Large a: integral leading cancellation

Write
\[
 t=a^2U^2+4V-6U\in\mathbb Z,\qquad
 R_0=4U^3-6U^2V-27A^2,\quad \Delta=tV^2+R_0.
\]
Since \(|U|\le|V|\) and \(|A|\le2|V|/a\),
\[
 \frac{|R_0|}{V^2}\le\frac{10U^2}{|V|}+\frac{108}{a^2}.
\tag{3}
\]
If \(a\ge16\) and \(|V|\le a^2U^2/8\), then
\[
 |t|\ge (a^2/2-6)U^2,\qquad
 \delta\ge(a^2/2-17)U^2V^2\ge(a^2/2-17)a^2/4.
\tag{4}
\]
The second inequality uses (3), \(|V|\ge1\), \(|U|\ge1\), \(108/a^2<1\). The right side exceeds \((a^2+a+1)/3\) for \(a\ge16\).

If instead \(|V|>a^2U^2/8\), then (3) is strictly smaller than \(188/a^2\). We show \(t\ne0\). If \(t=0\), then \(4Aa=2U-a^2U^2\), so \(a\mid 2U\), \(|U|\ge a/2\), and
\[
 |A|\ge aU^2/4-|U|/(2a)\ge a^3/16-1/4 .
\tag{5}
\]
The last quadratic is increasing for \(|U|\ge a/2\). But for \(a\ge16\) our assumed coefficient bound gives \(|A|<(a^2+a+1)/69\le a^2/64\), contradicting (5). As \(t\) is a nonzero integer, we get
\[
 \delta>(1-188/a^2)V^2>
 \frac{a^2(a^2-188)}{64}\ge\frac{68}{64}a^2>
 \frac{a^2+a+1}{3}.
\tag{6}
\]
This covers all \(a\ge16\).

For the stronger \(a\ge67\) statement, suppose \(|A|\delta<a^3\), so \(|A|<a^3/23\). The preceding U=0, (3), (4) and (6) estimates do not require \(|A|<a^2/64\) except to exclude \(t=0\). Now (5) contradicts \(|A|<a^3/23\) directly. Both (4) and (6) exceed \(a^3\) for \(a\ge67\): in (6), \(a^2-188\ge64a\) at 67 and thereafter. This proves the stronger bound.

### Small a: finite exact certificate

For \(8\le a\le15\), the assumed coefficient bound gives \(|A|\le3\). If \(|U|\ge2\), the identity
\[
 4z^3-6z^2-6z+4=4(z-\tfrac12)^3-9(z-\tfrac12)
\]
has absolute value at most 6 on \([-1,1]\) (check endpoints and derivative zeros). Using \(z=U/V\), \(|V|\le |U|+a|A|\), and \(|V|\ge a|A|/2\), the absolute ratio of the remainder of (2) to \(a^2U^2V^2\) is at most
\[
 \frac{6}{a^2|U|}+\frac{6|A|}{aU^2}+\frac{108}{a^4 U^2}
 \le\frac{6}{128}+\frac{18}{32}+\frac{108}{16384}<\frac23.
\]
Hence \(\delta>a^2U^2V^2/3\ge a^4/3>(a^2+a+1)/3\).

The remaining possibilities have \(U=\pm1\), \(8\le a\le15\), \(1\le |A|\le3\), \(69|A|<a^2+a+1\), and \(V=U+aA\), \(|U|\le|V|\). The [standard-library exact checker](check-unit-cubic-agent18.py) enumerates all 56 cases, evaluates (2), and proves \(3|A\Delta|>a^2+a+1\) in each. The minimum exact ratio is \(4467/73\) at \((a,A,U,V,\Delta)=(8,-1,1,-7,1489)\). No coefficient truncation is used outside this analytically bounded region. This finishes (1).

## 3. Application to the original criterion

For a normalized \(g(0)=1\), factor into distinct irreducible integer factors, each with constant 1 (nonzero discriminant implies squarefree). At an integer giving prime absolute value, exactly one factor \(P\) has \(|P(a)|=p\), all others take unit absolute values. Reflect \(x\) to make \(a>0\). The discriminant product identity and nonzero integral resultants give
\[
 |\operatorname{lc}g\operatorname{disc}g|
 \ge |\operatorname{lc}P\operatorname{disc}P|\cdot
 |\operatorname{lc}H\operatorname{disc}H|.
\]
For normalized irreducible quadratic \(P\), [Agent28's proved quadratic estimate](quadratic-factor-frontier-agent28.md) is
\[
 \frac{|P(a)|}{|\operatorname{lc}P\operatorname{disc}P|}
 \le (a^2+a+1)/3.
\]
Combined with (1), this gives strict \(p<|\operatorname{lc}g\operatorname{disc}g|\). The additional cubic bound is not needed for this implication but may help for higher-degree prime-producing factors.

## 4. Remaining cases

The original sufficiency implication remains open, including prime-producing cubic / unit quadratic and the two linear/quartic directions. The original necessity implication remains equivalent to the two-sided normalized prime-values conjecture recorded in the dossier. This partial result does not resolve or refute the original equivalence.
