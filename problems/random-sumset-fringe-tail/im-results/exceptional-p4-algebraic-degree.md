# Exact algebraic degree of the first exceptional density

Status: candidate exact partial theorem; Agent 115 derived and computationally certified it on 2026-12-15. Independent review is pending. This does not change the original-problem solution count.

## Statement

For the unique positive-real cancellation density at level \(k=4\), the density \(p_4\) is an algebraic number of degree exactly \(28\) over \(\mathbb Q\). Its primitive irreducible polynomial is
\[
\begin{aligned}
P_4(p)={}&-2p^{28}-30p^{27}-187p^{26}-528p^{25}-202p^{24}
+3118p^{23}+8165p^{22}+3472p^{21}\\
&-23405p^{20}-43952p^{19}+1264p^{18}+75640p^{17}
+69478p^{16}-6132p^{15}\\
&-62878p^{14}-78096p^{13}-44441p^{12}
+30658p^{11}+72041p^{10}+39388p^9\\
&-10137p^8-23372p^7-11254p^6-912p^5
+1397p^4+718p^3+167p^2+20p+1.
\end{aligned}
\]
The exact rational crossing bracket is
\[
\frac{35141647280717}{10^{14}}<\beta_4<
\frac{35141647280718}{10^{14}},
\]
obtained by interval evaluation of (A-B); since (p(\beta)) is strictly increasing, it isolates (p_4\) as well. Numerically (p_4\approx0.45515724911554).

## Elimination

At \(k=4\), put \(x=g_4^{1/4}>1\). The crossing equation \(A=B\) from the real-pole proof is equivalent, after setting \(t=\sqrt{x}\), to the common-root system
\[
P(t,\beta)=t^8-(1+\beta^2+\beta^4+\beta^6+\beta^8)=0,
\]
\[
Q(t,\beta)=(1-\beta^4)t^5-(1-\beta^6)t^3-\beta^4(1+\beta)=0.
\]
The exact Sylvester resultant is
\[
\operatorname{Res}_t(P,Q)
=-\beta^4(1+\beta)^8F_{56}(\beta),
\]
where \(F_{56}\) is the reciprocal primitive polynomial of degree \(56\) whose low-to-high coefficient vector is
\[
\begin{split}
(&1,-8,33,-96,205,-328,313,192,-1855,5752,-13414,26872,\\
&-48590,81384,-128224,191960,-274952,378632,-503052,646552,\\
&-805589,974720,-1146925,1313960,-1466995,1597280,-1696855,\\
&1759368,-1780683,1759368,-1696855,1597280,-1466995,\\
&1313960,-1146925,974720,-805589,646552,-503052,378632,\\
&-274952,191960,-128224,81384,-48590,26872,-13414,5752,\\
&-1855,192,313,-328,205,-96,33,-8,1).
\end{split}
\]
The analytic crossing gives \(\beta_4\in(0,1)\), so the two explicit extraneous factors do not vanish and \(F_{56}(\beta_4)=0\).

The coefficient symmetry gives
\[
F_{56}(\beta)=\beta^{28}G(\beta+\beta^{-1})
\]
for a degree-28 polynomial \(G\). Since
\[
p=\frac{\beta}{1-\beta+\beta^2}
=\frac{1}{\beta+\beta^{-1}-1},
\]
the polynomial \(P_4(p)=p^{28}G(1+1/p)\) vanishes at \(p_4\). Expanding gives the displayed integer polynomial.

## Exact irreducibility certificate

Modulo \(43\), the leading coefficient \(-2\) is invertible. Normalize \(P_4\) to monic \(\bar P_4\in\mathbb F_{43}[p]\). The exact Rabin criterion checks
\[
p^{43^{28}}\equiv p\pmod{\bar P_4},
\]
\[
\gcd(\bar P_4,p^{43^{14}}-p)=1,\qquad
\gcd(\bar P_4,p^{43^4}-p)=1.
\]
These are the required tests for the two prime divisors \(2,7\) of \(28\), and prove irreducibility over \(\mathbb F_{43}\), hence over \(\mathbb Q\). Thus the degree is exactly \(28\), not merely at most \(28\).

The reproducible pure-Python certificate is sims/exceptional_p4_degree.py. It verifies the resultant identity by evaluating the exact \(13\times13\) Sylvester determinant at 89 distinct integer values of \(\beta\); the determinant's degree is at most \(5\cdot8+8\cdot6=88\), so these evaluations prove the polynomial identity. It derives \(P_4\) from the reciprocal factor, checks the Rabin irreducibility conditions using exact finite-field arithmetic, and brackets the unique crossing using rational interval bounds for \(x\) and \(\sqrt{x}\). No floating-point arithmetic is used in the certificate.

## Scope and next question

This proves an exact degree for \(p_4\) only. It does not establish a formula for \([\mathbb Q(p_k):\mathbb Q]\) for \(k\ge6\), nor irreducibility of the corresponding higher-level resultants. The natural next investigation is to compute and certify \(p_6\), then determine whether the degrees follow a uniform pattern. The candidate should remain provisional until an independent identity verifies the resultant, the irreducibility certificate, and the crossing-root identification.
