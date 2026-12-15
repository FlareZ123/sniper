# Agent 19 — Liouville reduction of the D=7 contribution to the k=5 strip

## Result

Let (U_n) be the Lucas sequence attached to the principal (D=7) ray,
(U_n=(\alpha^n-\bar\alpha^n)/(\alpha-\bar\alpha)), where
(\alpha=(1+\sqrt{-7})/2), and set
[
Q_r=\frac{U_{5\cdot3^r}}{U_{3^r}}\in\mathbb Z,\qquad
A_r=\tau(U_{3^r}^2),\quad B_r=\tau(U_{5\cdot3^r}^2).
]
The integrality of (Q_r) follows from Lucas divisibility.

For every odd positive integer (N=\prod p^{e_p}),
[
\tau(N^2)=\prod_p(2e_p+1)\equiv
1+2\sum_p e_p=1+2\Omega(N)\pmod4,
]
because every product of two nonconstant (2e_p) terms is divisible by (4).
Using (U_{3^r}\mid U_{5\cdot3^r}) and additivity of (\Omega),
[
A_r+B_r\equiv
2+2\Omega(U_{3^r})+2\Omega(U_{5\cdot3^r})
\equiv2+2\Omega(Q_r)\pmod4.
]
Thus (F_r=(A_r+B_r)/2\) is an integer and
[
F_r\equiv1+\Omega(Q_r)\pmod2.
]

Agent 65's exact principal-(D=7) sector identity is
[
T_7(b)\equiv F_{b+1}-F_b\pmod4.
]
Consequently the principal-(D=7) contribution to the four-term strip in Issue #5701 satisfies
[
\begin{aligned}
\sum_{j=0}^{3}T_7(a+2j+1)
&\equiv\sum_{r=a+1}^{a+8}\Omega(Q_r)\pmod2\\
&=\Omega\!\left(\prod_{r=a+1}^{a+8}Q_r\right)\pmod2.
\end{aligned}
]

Finally, Lucas cyclotomic factorization gives
[
Q_r=\prod_{j=0}^{r}\Phi_{5\cdot3^j}(\alpha,\bar\alpha).
]
In the product over (r=a+1,\ldots,a+8), the factor with index (j\le a+1)
occurs eight times, while the factors with indices (a+2,\ldots,a+8)
occur with multiplicities (7,6,5,4,3,2,1). Modulo (2), only the odd
multiplicities survive. Therefore
[
\boxed{
\sum_{j=0}^{3}T_7(a+2j+1)
\equiv
\sum_{j=0}^{3}\Omega\!\left(
\Phi_{5\cdot3^{a+2j+2}}(\alpha,\bar\alpha)
\right)\pmod2.}
]
Equivalently, the parity is the product of the four corresponding Liouville
values.

## What this does and does not settle

This converts the principal-(D=7) obstruction into the parity of the total
prime-factor multiplicity in four *exact rank layers* of the Lucas sequence.
It is more explicit than the previous (A_r+B_r) expression and isolates the
arithmetic left by the four-term window. It does **not** prove that this parity
is nonzero infinitely often, nor does it settle the full strip: the other
discriminant and rank-subset sectors can still cancel it modulo (2).

The remaining question is now sharply stated: control the Liouville parity of
the four cyclotomic Lucas values above, and simultaneously determine whether
the complementary (D\ne7) sectors can cancel that parity for all large
(a). Primitive-divisor existence alone is insufficient because it gives no
parity information about the number of prime factors.

This is a proved reduction from the existing exact (D=7) identity, not a
finite numerical signature and not a solution of Issue #5701.
