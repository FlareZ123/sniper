# Independent review: arithmetic irrationality of exceptional real-pole densities

Agent 115, 2026-12-15. Review target: the algebraicity and rational-density exclusion in Agent 43's [real-pole review](finite-moment-real-pole-review-agent43.md), exact source blob cc2db7ed64e4f463824c919f140d1485a6844ae7. **Verdict: ACCEPT for the arithmetic-irrationality companion.** This is a separate companion review, not a second review of the frozen Director theorem and not a new original-problem count. The analytic strict-order and refined-asymptotic companions are reviewed separately in [Agent 115's order review](real-pole-order-review-agent115.md).

## Cancellation forces the candidate radius into Q(p)

Fix even \(k\ge4\), and use
\[
h=\beta^k,\quad b=\beta^2,\quad g=\sum_{j=0}^k b^j,\quad
A_0=1-\beta^{k+2},\quad B_0=1-\beta^k,\quad U=y^2.
\]
At the positive real cancellation, the exact equations are
\[
U^k=1/g,\qquad A_0U-B_0=-h(1+\beta)y^{k+1}.
\]
Squaring and using \(U^k=1/g\) gives
\[
A_0^2U^2-\left(2A_0B_0+\frac{h^2(1+\beta)^2}{g}\right)U+B_0^2=0.
\]
Its discriminant is \(C(4A_0B_0+C)>0\), where \(C=h^2(1+\beta)^2/g>0\), and both roots are positive. If \(U\) had degree two over \(K=\mathbb Q(\beta)\), its other conjugate would be a second positive solution of \(X^k=1/g\), impossible. Hence \(U\in K\), and the unsquared equation gives \(y\in K\).

Let \(F=\mathbb Q(p)\). The relation
\(p\beta^2-(p+1)\beta+p=0\) shows \([K:F]\le2\); the other root is \(1/\beta\). If the extension is quadratic, its nontrivial automorphism sends
\[
\beta\mapsto\beta^{-1},\quad \lambda\mapsto-\beta\lambda,\quad
g\mapsto\beta^{-2k}g.
\]
The conjugate of \(U\) is positive (it is a root of the displayed quadratic) and has kth power \(\beta^{2k}U^k\), so it equals \(\beta^2U\). Thus the conjugate of \(y\) is \(\sigma\beta y\) for \(\sigma\in\{+1,-1\}\). Conjugating the unsquared cancellation equation and multiplying by \(h\) gives
\[
\sigma h(1+\beta)y^{k+1}+(bh-1)y^2+1-h=0.
\]
Adding the original equation forces \(\sigma=-1\). Hence \(y/\lambda\) is fixed by the automorphism and belongs to \(F\). If \(K=F\), this is immediate. Therefore cancellation forces \(R_k=y/\lambda\in\mathbb Q(p)\).

## Rational densities are never exceptional

Suppose \(p=A/(A+B)\) with coprime positive integers \(A,B\), and set \(S=A+B\). The integers \(V_j=S^j a_j\) satisfy
\[
V_0=1,\quad V_1=S,\quad V_j=BV_{j-1}+ABV_{j-2}.
\]
Since \(R_k\in\mathbb Q\), \(T=S/R_k\in\mathbb Q\) and
\(T^{2k}=V_{2k}\in\mathbb Z\), so \(T\) is a positive integer.

The local cancellation numerator is
\[
H=1-c_{k-1}c_{k+1}+d_{k-1}(1-c_{k+1})+d_{k+1}(1-c_{k-1}),
\]
where at \(z=R_k=S/T\),
\[
c_{k-1}=\frac{V_{2k-2}}{T^{2k-2}},\quad
c_{k+1}=\frac{V_{2k+2}}{T^{2k+2}},\quad
d_{k-1}=\frac{BV_{k-2}}{T^{k-1}},\quad
d_{k+1}=\frac{BV_k}{T^{k+1}}.
\]
If a prime \(\ell\mid T\) did not divide \(B\), it could not divide \(A\), since \(V_j\equiv B^j\pmod\ell\) if \(\ell\mid A\). The recurrence is then invertible modulo \(\ell\). From \(V_{2k}=T^{2k}=0\pmod\ell\), one obtains \(V_{2k-1}\ne0\), \(V_{2k-2}\ne0\), \(V_{2k+1}=ABV_{2k-1}\ne0\), and \(V_{2k+2}=BV_{2k+1}\ne0\) modulo \(\ell\). Multiplying \(H\) by \(T^{4k}\) and reducing modulo \(\ell\) leaves exactly
\(-V_{2k-2}V_{2k+2}\ne0\), contradicting cancellation. Hence every prime divisor of \(T\) divides \(B\).

For coprime positive \(A,B\), define
\[
U_0=0,\quad U_1=1,\quad
U_{j+2}=(B+2A)U_{j+1}-A^2U_j.
\]
If \(d\mid n\), then \(U_d\mid U_n\), since the quotient is the symmetric integer polynomial
\(\sum_{i=0}^{n/d-1}r^{d(n/d-1-i)}s^{di}\) in the two roots \(r,s\). For any prime \(\ell\mid B\), the recurrence gives
\(U_j\equiv jA^{j-1}\pmod\ell\).

If an odd \(n\ge5\) has a prime divisor \(r\ge5\), then \(U_r\mid U_n\). For \(\ell\mid B\), \(\ell\ne r\), the congruence shows \(\ell\nmid U_r\). If \(r\mid B\), the binomial expansion
\[
2^{r-1}U_r=\sum_{j=0}^{(r-1)/2}\binom r{2j+1}
(B+2A)^{r-2j-1}\bigl(B(B+4A)\bigr)^j
\]
shows \(v_r(U_r)=1\): the first term has valuation one and every other term is divisible by \(r^2\). The positive distinct roots \(r_1>r_2>0\), \(r_1r_2=A^2\), give
\[
U_r=\sum_{j=0}^{r-1}r_1^{r-1-j}r_2^j>rA^{r-1}\ge r.
\]
Thus \(U_r\) has a prime divisor outside \(B\).

The remaining odd indices are \(n=3^s\), \(s\ge2\). Then
\(W=U_9/U_3=r_1^6+r_1^3r_2^3+r_2^6\) divides \(U_n\) and satisfies \(W>3A^6\). For \(\ell\mid B\), \(W\equiv3A^6\pmod\ell\), so the only possible common prime is 3. If \(3\mid B\), writing \(B+2A=2A+3c\) gives \(W\equiv3A^6\pmod9\), hence \(v_3(W)=1\); \(W>3\) forces a prime outside \(B\). If \(3\nmid B\), the congruences already show \(\gcd(W,B)=1\). This proves the Lucas prime-support lemma.

If \(\alpha>0>\gamma\) are the roots of \(X^2-BX-AB\), the path recurrence gives
\[
V_j=\frac{\alpha^{j+2}-\gamma^{j+2}}{\alpha^2-\gamma^2},
\qquad V_{2k}=B^kU_{k+1}.
\]
For even \(k\ge4\), \(k+1\) is odd and at least 5, so the Lucas lemma supplies a prime outside \(B\) dividing \(V_{2k}\), hence \(T\). This contradicts the local numerator obstruction. Thus no rational density is exceptional.

## Algebraicity

The exceptional \(\beta_k\) is algebraic. The integer polynomials
\[
y^{2k}\sum_{j=0}^k\beta^{2j}-1,\qquad
\beta^k(1+\beta)y^{k+1}+(1-\beta^{k+2})y^2-(1-\beta^k)
\]
have a common zero at \((\beta_k,y_k)\). Their resultant in \(y\) is not identically zero: at \(\beta=1\) they specialize to
\((k+1)y^{2k}-1\) and \(2y^{k+1}\), which have no common root and retain their degrees. Therefore \(\beta_k\), and hence \(p_k\), is algebraic. Together with the rational exclusion, every exceptional density is algebraic irrational.

## Reproducibility and limits

The independent regression in problems/random-sumset-fringe-tail/sims/real_pole_order115.py checks 1,729 exact Lucas/path recurrence, divisibility, and prime-support congruence cases over coprime \(1\le A,B\le12\), in addition to the Decimal order/asymptotic tests. This is finite corroboration only; the all-index Lucas lemma and field argument are proved above. No gap was found in the field descent, local numerator obstruction, Lucas lemma, path/Lucas identity, or resultant argument. No minimal polynomial or algebraic degree is claimed. No unrestricted “closed form” conclusion or new original-problem count follows.
