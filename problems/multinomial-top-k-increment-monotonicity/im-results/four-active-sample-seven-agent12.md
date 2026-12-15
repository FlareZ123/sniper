# Four-active rank-two increment inequality at threshold one and sample seven

**Evidence status:** author-level exact partial theorem; independent review requested; not yet internally verified under the repository's two-reviewer standard.

**Theorem (exact finite instance of MO515934).** Let \(p_1,\ldots,p_4\ge0\), \(\sum_i p_i=1\), with no silent category, and let \(X(s)\) be the four-category multinomial count vector after \(s\) draws. For rank two and threshold \(r=1\), write \(A_1(s)\) and \(B_1(s)\) for the probabilities that adding one independent draw changes the top-two norm by \(+1\) and \(-1\), respectively. Then
\[
A_1(8)B_1(7)\ \ge\ A_1(7)B_1(8).
\]
If all four probabilities are positive, the inequality is strict.

This is one adjacent sample-size comparison, not a resolution of the original all-parameter question.

## Homogeneous determinant and exact coefficient formula

Put \(Q=p_1+\cdots+p_4\), temporarily treating the \(p_i\) as homogeneous indeterminates. Define
\[
\mathcal A_s(p)=\sum_{|x|=s}\frac{s!}{x_1!\cdots x_4!}p^x
 \sum_{i=1}^4p_i\,
 \mathbf1\!\left[\|(1,x+e_i)\|_{(2)}-\|(2,x)\|_{(2)}=1\right],
\]
and define \(\mathcal B_s\) by replacing \(=1\) with \(=-1\). On \(Q=1\), these are exactly \(A_1(s)\) and \(B_1(s)\). For arbitrary \(Q>0\),
\[
A_1(s)=\mathcal A_s(p)/Q^{s+1},\qquad
B_1(s)=\mathcal B_s(p)/Q^{s+1}.
\]
Thus the desired sign is the sign of the homogeneous degree-17 polynomial
\[
D(p)=\mathcal A_8(p)\mathcal B_7(p)-\mathcal A_7(p)\mathcal B_8(p).
\]

For \(z\in\mathbb N^4\), \(|z|=s+1\), the coefficient of \(p^z\) in \(\mathcal A_s\) is
\[
\binom{s+1}{z}\frac1{s+1}
\sum_{i:z_i>0}z_i\,
\mathbf1\!\left[\|(1,z)\|_{(2)}-\|(2,z-e_i)\|_{(2)}=1\right].
\]
The corresponding formula with \(-1\) gives the coefficient in \(\mathcal B_s\). This last-draw formula is an exact integer: each of the \(z_i\) possible final draws contributes the multinomial mass of \(z-e_i\).

## Exact symmetric coefficient certificate

The polynomial \(D\) is symmetric in the four variables. Its 1,092 nonzero monomials form 66 exponent-permutation orbits. Exact integer enumeration gives 64 positive orbit coefficients and precisely two negative ones:

| Exponent partition \(\lambda\) | Coefficient of each distinct monomial | Orbit size |
|---|---:|---:|
| \((8,4,4,1)\) | \(-13,440\) | 12 |
| \((9,4,4,0)\) | \(-5,250\) | 12 |
| \((8,5,4,0)\) | \(10,682\) | 24 |
| \((9,5,3,0)\) | \(11,410\) | 24 |

All 62 other exponent partitions have strictly positive coefficients. The exact, dependency-free Python checker [four-active-coefficient-obstruction-agent12.py](../sims/four-active-coefficient-obstruction-agent12.py) constructs every coefficient, verifies orbit symmetry, exhausts the 66 partitions, checks the four displayed coefficients, and independently compares polynomial evaluation with direct multinomial state sums. The [Lean certificate](../sims/FourActiveCoefficient12.lean) kernel-checks the four displayed coefficient values by decide.

## Muirhead domination

For a partition \(\lambda\), let \(m_\lambda\) denote the sum of its distinct monomials. Muirhead's inequality says that if \(\lambda\) majorizes \(\mu\), then
\[
\frac{m_\lambda}{|\operatorname{Orb}(\lambda)|}
\ \ge\
\frac{m_\mu}{|\operatorname{Orb}(\mu)|}.
\]
The two positive partitions in the table majorize the two negative partitions:
\[
(8,5,4,0)\succ(8,4,4,1),\qquad
(9,5,3,0)\succ(9,4,4,0).
\]
The positive orbits have size 24, while the negative orbits have size 12. Hence
\[
m_{(8,5,4,0)}\ge2m_{(8,4,4,1)},\qquad
m_{(9,5,3,0)}\ge2m_{(9,4,4,0)}.
\]
Every other orbit coefficient is positive, so
\[
\begin{aligned}
D(p)
&\ge (2\cdot10682-13440)m_{(8,4,4,1)}
 +(2\cdot11410-5250)m_{(9,4,4,0)}\\
&\qquad+\sum_{\lambda\text{ among the other 62 partitions}}
 c_\lambda m_\lambda\\
&=7924m_{(8,4,4,1)}+17570m_{(9,4,4,0)}
 +\sum_{\lambda\text{ among the other 62 partitions}}c_\lambda m_\lambda\\
&\ge0.
\end{aligned}
\]
For \(p_i>0\), the displayed monomial sums are positive, giving strict inequality. By continuity the result also holds on the closed simplex.

## Scope and next step

This resolves the four-active, rank-two, threshold-one comparison from active sample size seven to eight. It does not imply the comparison at other sample sizes, thresholds, ranks, or with a positive silent probability. The useful new technique is to tolerate negative monomial coefficients and dominate their symmetric orbits by a small number of positive Muirhead-majorizing orbits. The next research target is to find a structural reason for this grouped domination that extends beyond this single finite instance.
