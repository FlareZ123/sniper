# Real-rootedness under all endpoint conventions

**Companion result to the full crown face polynomial theorem (Agent 21, 2026-12-01).** Let (y=1+x), (Q=y^n(2T_n(1+y/2)-2)), (A=1+y+Q), (F=1+xA=y^2+xQ). Thus (A) enumerates nonempty faces by dimension and (F) also includes the empty face. Their monic degrees are (2n) and (2n+1), respectively. The four endpoint conventions (include/exclude empty and full polytope) give (F,A,F-x^{2n+1},A-x^{2n}), up to a harmless factor of (x) when the empty face is excluded.

**Theorem.** For (n\ge 1), (F) is real-rooted iff (n\le3); (A) and (F-x^{2n+1}) are never real-rooted; (A-x^{2n}) is real-rooted iff (n=1). In particular all three truncated conventions fail for every crown with (n\ge2).

The full-polynomial result is in the preceding manuscript. For the other three statements, write any real polynomial (p(y)) with (p(0)\ne0) as (p(0)\prod_{i=1}^{D}(1-a_i y)), where the (a_i) are the nonzero reciprocals of its roots, counted with multiplicity. For real-rootedness, all (a_i) must be real. Put (S_j=\sum_i a_i^j=-j[y^j]\log(p(y)/p(0))). Necessarily (S_2\ge0, S_1^2\le D S_2), and (|S_3|\le S_2^{3/2}), the last inequality strict for (D>1) if (S_2>0) (at least two nonzero reciprocals).

1. For (A), (Q=n^2y^{n+1}+O(y^{n+2})). For (n\ge2), the logarithm starts (y-y^2/2+(1/3+4\mathbf{1}_{n=2})y^3). Hence (S_2=1), and (|S_3|=1+12\mathbf{1}_{n=2}\ge1), contradicting the strict inequality. For (n=1), (A=1+y+y^2), with negative discriminant.
2. Let (d=2n+1). For (n\ge2), (F-x^d=(1-y)^d+y^2+(y-1)Q=1-dy+(\binom d2+1)y^2+O(y^3)). Thus (S_1=d), (S_2=d-2). The degree is at most (d-1), so Cauchy--Schwarz would give (d^2\le(d-1)(d-2)), impossible. For (n=1), this polynomial is (1+3x+3x^2), with negative discriminant.
3. Put (m=2n), (B=(A-x^m)/y). Division removes a real root (y=0) and (B(0)=m+1>0). For (n\ge2), its first coefficients are (b_0=m+1), (b_1=-\binom m2), (b_2=\binom m3+4\mathbf{1}_{n=2}). Consequently
\[
2b_0b_2-b_1^2\ge \frac{m(m-1)(m^2-m-8)}{12}>0.
\]
But (S_2=(b_1^2-2b_0b_2)/b_0^2<0), impossible. For (n=1), (A-x^2=3(1+x)), real-rooted.

Exact SymPy Sturm checks for all four conventions for (n=1,\ldots,8) agree. This strengthens the full-polynomial classification and makes the convention distinction in the source's Remark 3.8 explicit. Priority of these companion statements remains pending; no verified-open-solution count increment.
