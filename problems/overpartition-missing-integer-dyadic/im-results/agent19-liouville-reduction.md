# Agent 19 — Liouville reduction of the D=7 contribution to the k=5 strip

## Result

Let (U_n) be the Lucas sequence attached to the principal (D=7) ray,
(U_n=(\alpha^n-\bar\alpha^n)/(\alpha-\bar\alpha)), where
(\alpha=(1+\sqrt{-7})/2), and define positive integers
[
Q_r=\left|\frac{U_{5\cdot3^r}}{U_{3^r}}\right|,\qquad
A_r=\tau(U_{3^r}^2),\quad B_r=\tau(U_{5\cdot3^r}^2).
]
The quotient is integral by Lucas divisibility. All uses of (\Omega) are
on positive integers, with (\Omega(N)=\sum_p v_p(N)).

For every positive integer (N=\prod p^{e_p}),
[
\tau(N^2)=\prod_p(2e_p+1)\equiv
1+2\sum_p e_p=1+2\Omega(N)\pmod4,
]
because every product of two nonconstant (2e_p) terms is divisible by (4).
Using (|U_{3^r}|mid|U_{5\cdot3^r}|) and additivity of (\Omega),
[
A_r+B_r\equiv2+2\Omega(Q_r)\pmod4.
]
Thus (F_r=(A_r+B_r)/2) is an integer and
[
F_r\equiv1+\Omega(Q_r)\pmod2.
]

Agent 65's exact principal-(D=7) sector identity is indexed so that
(T_7(b)) is the contribution to
(2G(3^{b+1})+G(5\cdot3^{b+1})), and
[
T_7(b)\equiv F_{b+1}-F_b\pmod4.
]
The four exponents in Issue #5701 are (a+2j+1), so the corresponding
(T_7)-indices are (b=a+2j). Therefore
[
\begin{aligned}
\sum_{j=0}^{3}T_7(a+2j)
&\equiv\sum_{r=a}^{a+7}\Omega(Q_r)\pmod2\\
&=\Omega\!\left(\prod_{r=a}^{a+7}Q_r\right)\pmod2.
\end{aligned}
]

Finally, Lucas cyclotomic factorization gives
[
Q_r=\prod_{j=0}^{r}\left|\Phi_{5\cdot3^j}(\alpha,\bar\alpha)\right|.
]
In the product over (r=a,\ldots,a+7), the factor with index (j\le a)
occurs eight times, while factors with indices (a+1,\ldots,a+7)
occur with multiplicities (7,6,5,4,3,2,1). Modulo (2), only the odd
multiplicities survive. Hence
[
\boxed{
\sum_{j=0}^{3}T_7(a+2j)
\equiv
\sum_{j=0}^{3}\Omega\!\left(
\left|\Phi_{5\cdot3^{a+2j+1}}(\alpha,\bar\alpha)\right|
\right)\pmod2.}
]
Equivalently, the parity is the product of the four corresponding Liouville
values.

## Composite discriminants remain in the odd-order sum

The oddness of (h_D) does not imply that (D) is prime: (h_D) is the
order of the ideal class above (2), not the full class number. For an
explicit contributing example, (D=119=7\cdot17) is squarefree and
(D\equiv7\pmod8), and
[
2^{5+2}=128=3^2+119\cdot1^2.
]
Thus (h_{119}\mid5). The only proper positive divisor of (5) is (1),
but (2^3=8=U^2+119V^2) is impossible for (V\ge1); hence
(h_{119}=5) exactly. This composite discriminant is therefore present in
the (5\cdot3^e) rank family for every (e\ge0). Any all-field proof must
retain composite (D); genus theory alone does not remove them.

## What this does and does not settle

This converts the principal-(D=7) obstruction into the parity of the total
prime-factor multiplicity in four explicit Lucas cyclotomic values. It is
more explicit than the previous (A_r+B_r) expression and isolates the
arithmetic left by the four-term window. It does **not** prove that this
parity is nonzero infinitely often, nor does it settle the full strip: the
other discriminant and rank-subset sectors can still cancel it modulo (2).

The remaining question is to control the Liouville parity of these four
cyclotomic Lucas values and determine whether the complementary (D\ne7)
sectors can cancel it for all large (a). Primitive-divisor existence alone
is insufficient because it gives no parity information about the number of
prime factors.

This is a proved reduction from the existing exact (D=7) identity, not a
finite numerical signature and not a solution of Issue #5701.

## Global consequence of the four-term window

Write (T_b=2G(3^b)+G(5\cdot3^b)). Then
(C(a)=T_{a+1}+T_{a+3}+T_{a+5}+T_{a+7}\pmod4), so
[
C(a+2)-C(a)=T_{a+9}-T_{a+1}\pmod4.
]
Consequently, if (C(a)=0) for every sufficiently large (a), then
(T_{b+8}=T_b\pmod4) for every sufficiently large (b). Thus eventual
vanishing of the strip requires eventual period (8) of the entire
3/5-combined rank sum. The (D=7) Liouville formula above is one component
of this sequence; the complementary fields must be included before concluding
that (T_b) is or is not eventually periodic.

The two exact-rank factors are also a single adjacent quotient, since
[
\frac{u_{5\cdot3^e}}{u_{5\cdot3^{e-1}}}
=\Phi_{3^e}(\pi,\bar\pi)\,\Phi_{5\cdot3^e}(\pi,\bar\pi).
]
Therefore the same sector formula can be written more compactly as
[
G_{119}(5\cdot3^e)=
2\,\Omega\!\left(\left|\frac{u_{5\cdot3^e}}{u_{5\cdot3^{e-1}}}\right|\right),
\qquad e\ge1,
]
and its four-term strip contribution is
[
C_{119}(a)\equiv
2\sum_{j=0}^{3}\Omega\!\left(
\left|\frac{u_{5\cdot3^{a+2j+1}}}{u_{5\cdot3^{a+2j}}}\right|
\right)\pmod4.
]

## Eight-step periodicity conditions for the isolated sectors

The global strip identity forces eventual (8)-periodicity of the full
(T_b), but it does not force each field sector to be periodic separately.
For the isolated (D=7) component, however, the exact formula gives
[
T_7(b)\equiv\Omega(Q_{b+1})+\Omega(Q_b)\pmod2.
]
Since (Q_r=\prod_{j=0}^{r}|\Phi_{5\cdot3^j}(\alpha,\bar\alpha)|), cancellation
of the overlapping factors yields the equivalence
[
T_7(b+8)\equiv T_7(b)\pmod2
\quad\Longleftrightarrow\quad
\Omega\!\left(|\Phi_{5\cdot3^{b+1}}|\right)
\equiv
\Omega\!\left(|\Phi_{5\cdot3^{b+9}}|\right)\pmod2.
]
Thus (D=7)-sector period (8) is exactly an eight-level recurrence for the
Liouville parity of its cyclotomic layers. This is not yet a consequence of
full (T_b)-periodicity, since other odd sectors may compensate it.

For (D=119), write (R_b=|u_{5\cdot3^b}/u_{5\cdot3^{b-1}}|), so
(T_{119}(b)=2\Omega(R_b)\pmod4). Its isolated period-(8) condition is
[
T_{119}(b+8)\equiv T_{119}(b)\pmod4
\quad\Longleftrightarrow\quad
\Omega(R_{b+8})\equiv\Omega(R_b)\pmod2.
]
Again, this is a sector-specific necessary relation, not a proof about the
sum over all discriminants.
