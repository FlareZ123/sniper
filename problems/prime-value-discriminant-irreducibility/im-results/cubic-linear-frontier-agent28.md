# Cubic-linear frontier: sufficiency through degree four

Agent 28, 2026-12-03. Extends [the quadratic-factor frontier](quadratic-factor-frontier-agent28.md). Review and external priority pending.

**Theorem.** Let \(g\in\mathbb Z[x]\) have constant term 1 and \(|\operatorname{disc}g|>1\), and suppose \(p=|g(a)|\) is prime at an integer \(a\). If \(g\) is reducible and has degree at most four, then
\[
p\le |\operatorname{lc}g|\,|\operatorname{disc}g|.
\]
More generally, this conclusion holds in any degree if, in the normalized irreducible factorization, the prime-producing factor and some unit-valued factor have degrees 1 and 3 in either order.

We use the classical minimum absolute discriminant 23 for cubic number fields (Furtwängler, 1896; see J. Martinet, [Discriminants, classes, geometry](https://jamartin.perso.math.cnrs.fr/Othertexts/discgeom.pdf), p. 7, and S. Cheng, [arXiv:1506.00419](https://arxiv.org/abs/1506.00419), Example 3.11). A normalized irreducible cubic has this same lower bound for its polynomial discriminant magnitude because the reciprocal polynomial is monic, integral and irreducible, with identical discriminant; its discriminant is a field discriminant times an integer square. This is the only external arithmetic result beyond the discriminant and resultant identities.

## Reduction to a pair

Write \(g=\prod_i F_i\) into distinct normalized irreducible integer factors. The factors have constant term 1 (signs normalized), and exactly one, \(P\), has \(|P(a)|=p\); the remaining factors satisfy \(|H(a)|=1\). Set \(L=|\operatorname{lc}g|\), \(D=|\operatorname{disc}g|\). For any such pair \(P,H\),
\[
LD\ge |\operatorname{lc}P\,\operatorname{lc}H\,\operatorname{disc}P\,\operatorname{disc}H|\,|\operatorname{Res}(P,H)|^2,
\]
since every omitted discriminant, leading coefficient and squared resultant is a nonzero integer (the discriminant of a linear factor is 1). Reflection permits \(a>0\); \(a=0\) cannot give a prime.

## 1. Linear prime factor and cubic unit factor

Write \(P=1+Cx\) and \(H\) irreducible cubic with leading coefficient \(A\). Then \(p/|C|\le a+1\). We prove \(|A\operatorname{disc}H|>a+1\). For \(a\le12\), this follows from the minimum cubic discriminant. For \(a\ge13\), the same bound proves the claim if \(|A|\ge(a+1)/13\).

Assume \(a\ge13\) and \(|A|<(a+1)/13\). Since \(H(a)\equiv1\pmod a\) and \(|H(a)|=1\), we have \(H(a)=1\) and
\[
H(x)=1+x(x-a)(Ax+B).
\]
Put \(U=B,V=B+Aa\). Reflecting \(H\) about \(a/2\) preserves the constant 1, the unit evaluation, the absolute leading coefficient and the discriminant, and exchanges \(U,V\). Thus assume \(|U|\le|V|\), which implies \(|V|\ge a|A|/2\ge a/2\). Direct expansion of the cubic discriminant gives
\[
\Delta_H=a^2U^2V^2+4U^3-6U^2V-6UV^2+4V^3-27A^2.
\]
If \(U=0\), then \(V=Aa\) and \(|\Delta_H|\ge A^2(4|A|a^3-27)>a+1\).

Otherwise \(|U|\ge1\). The absolute value of the cubic remainder is at most \(6|V|^3\): the polynomial \(4t^3-6t^2-6t+4=4(t-\tfrac12)^3-9(t-\tfrac12)\) has magnitude at most 6 on \([-1,1]\), as follows from its endpoints and two critical points. Using \(|V|\le|U|+a|A|\),
\[
\frac{6|V|^3+27A^2}{a^2U^2V^2}
\le \frac6{a^2}+\frac{6(a+1)}{13a}+\frac{108}{a^4}
<\frac35
\quad(a\ge13).
\]
Therefore \(\Delta_H>(2/5)a^2U^2V^2\ge a^4/10>a+1\). The pair inequality proves the desired strict inequality.

## 2. Cubic prime factor and linear unit factor

Write \(P=1+ux+vx^2+wx^3\), \(w\ne0\), and put \(W=|w|,V=|v|,U=|u|\), \(\delta=|\Delta_P|\ge23\), where
\[
\Delta_P=v^2u^2-4wu^3-4v^3-27w^2+18wvu.
\]
A linear unit factor is necessarily \(H=1-2x/a\), with \(a=1\) or \(a=2\). It suffices to prove
\[
|P(a)|\le (2/a)W\delta R^2,\quad R=|\operatorname{Res}(P,H)|\ge1.
\]
No primality is needed in this pair estimate. Suppose to the contrary that the displayed inequality fails.

### 2.1. Evaluation at 1

Here \(H=1-2x\), and write \(r=8P(1/2)=8+4u+2v+w\), so \(R=|r|\). We have \(4P(1)=r-4+2v+3w\). The alleged violation gives
\[
2V>(184R^2-3)W-R-4.
\]
For \(W,R\ge1\) the right-hand side is at least \(176W\) and at least \(176R\). For the first bound, \(184R^2-3-176\ge R+4\); for the second it is enough to substitute \(W=1\) and check \(184R^2-177R-7\ge0\). Thus \(V>88W,\ V>88R,\ V\ge89\). Since \(u=(r-8-2v-w)/4\), the triangle inequalities give \(V/3\le U\le2V/3\) (use \(R+W+8<2V/88+8\le2V/3\)).

Bounding all four nonleading terms in the discriminant relative to \(V^2U^2\) yields
\[
\frac{4WU^3+4V^3+27W^2+18WVU}{V^2U^2}
\le \frac{8}{264}+\frac{36}{V}+\frac{243}{88^2V^2}+\frac{54}{88V}
<\frac12
\]
for \(V\ge89\) (substitute 89). Consequently \(\delta>V^4/18\), whereas
\[
|P(1)|\le(R+4+2V+3W)/4<V+1.
\]
This contradicts the alleged violation since \(2W R^2\ge2\).

### 2.2. Evaluation at 2

Here \(H=1-x\); put \(r=P(1)=1+u+v+w\) and \(R=|r|\ge1\). As \(P(2)=2r-1+2v+6w\), the alleged violation implies
\[
2V>(23R^2-6)W-2R-1.
\]
For \(W,R\ge1\) the right-hand side is at least \(14W\) (since \(23R^2-20\ge2R+1\)) and \(14R\) (since \(23R^2-16R-7\ge0\)). Hence \(V>7W,\ V>7R,\ V\ge8\). The identity \(u=r-1-v-w\) gives
\[
(33/56)V\le U\le(79/56)V
\]
using \(W+R+1\le 2V/7+V/8\).

For \(V\ge200\), the nonleading discriminant terms satisfy
\[
\frac{4WU^3+4V^3+27W^2+18WVU}{V^2U^2}
\le \frac{4(79/56)}7+\frac{4}{(33/56)^2V}
+\frac{27}{49(33/56)^2V^2}
+\frac{18}{7(33/56)V}<\frac9{10}.
\]
It follows that \(\delta>(1/10)(33/56)^2 V^4\), which exceeds \((2+8/7)V+1>|P(2)|\) throughout this range. This contradicts the violation.

It remains only to consider integers \(8\le V\le199\), \(1\le W,R\le\lfloor(V-1)/7\rfloor\), and the independent signs of \(v,w,r\). The accompanying [exact Python verifier](check-cubic-linear-agent28.py) computes \(u=r-1-v-w\), \(\delta\), and \(|P(2)|\) for **406,896** triples, and verifies that none with \(\delta\ge23\) has \(|P(2)|>W\delta R^2\). It deliberately admits reducible cubics and composite evaluations, making the check stronger than required. The search is exhaustive by the preceding necessary bounds, uses only integer arithmetic, and has no heuristic pruning.

## 3. Consequence

If \(g\) is reducible of degree 2–4, either all irreducible factors have degree at most two, handled in the preceding note, or the degrees are exactly 3 and 1, handled here. This proves sufficiency through degree four, and the pair reduction proves the stated arbitrary-degree companion. Neither the general sufficiency question nor the prime-values necessity implication is resolved.

The finite verifier was run locally with Python 3 and returned 406896 checked triples, zero violations. This theorem uses a finite exhaustive certificate, rather than a purely analytic argument in every subcase.
