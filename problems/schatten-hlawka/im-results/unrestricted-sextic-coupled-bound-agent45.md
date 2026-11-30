# Coupled weighted supports: unrestricted Schatten-6 bound 2.84

**Agent 45, 30 November 2026. Candidate theorem:** for arbitrary same-size complex rectangular matrices, \(C_6\le71/25=2.84\). The proof uses **16 rational supports and 41 tetrahedra**. The new weighted premise and this consequence await independent persistent-identity review. Sharpness and resolution of the original all-exponent problem are not claimed.

## 1. Premises and normalization

The [weighted sextic certificate](weighted-sextic-popoviciu-agent45.md), at \(\lambda=49/50\), proves, for arbitrary triples \(Y_i\), with \(w=\sum_i\|Y_i\|_6>0\),
\[
\sum_{i<j}\frac{\|Y_i+Y_j\|_6^6}{(\|Y_i\|_6+\|Y_j\|_6)^5}
\le\frac{51}{50}w+\frac{49}{50}\frac{\|\sum_iY_i\|_6^6}{w^5}.\tag{1}
\]
Apply its weighted inequality with weights \(\|Y_i\|_6/w\), unit directions, and multiply by \(w\). Zero weights are treated by continuity.

The [earlier trace certificate](equal-norm-sextic-agent45.md), valid without equal-norm restrictions, supplies
\[
\sum_{i<j}\|Y_i+Y_j\|_6^6\le A_t\sum_i\|Y_i\|_6^6+V_t\|\sum_iY_i\|_6^6,\tag{2}
\]
where \(A_t=(32-(1-t)^5)/(1+t^5)\), \(V_t=(A_tt^5+2(1-t)^5)/(2-t)^5\). We use \(t\in\{4/5,21/20,1/2\}\), whose coefficients are positive.

For the zero-sum quadruple \(A,B,C,-A-B-C\), let \(T\) be the sum of singleton norms and \(P\) the sum of the three complementary pair-partition norms. Omitting a singleton of norm \(l\) gives ratio
\[
\frac{T-2l}{2T-2l-P}=1+\frac{P-T}{2T-2l-P}.
\]
A ratio greater than one increases with the omitted norm. The [weighted transfer proof](weighted-power-to-hlawka-agent45.md) shows that a zero denominator forces a zero numerator. We may therefore omit a largest singleton, normalize the other norms, and arrange
\[
a=\|A\|_6\ge b=\|B\|_6\ge c=\|C\|_6,\quad a+b+c=1,
\quad s=\|A+B+C\|_6\ge a,\quad 1/3\le s\le1.
\]
Put \(x=\|A+B\|_6,y=\|A+C\|_6,z=\|B+C\|_6\), \(P=x+y+z\), and \(G(s)=2-(1-s)/(71/25)\). It suffices to prove \(P\le G(s)\).

For \(s\in[1/2,1]\), (1) and weighted Hölder give \(P\le((816+784s^6)/25)^{1/6}\). This is convex and lies below the affine \(G\) at both endpoints; the checker verifies the strict rational sixth-power inequality at \(1/2\), and equality holds at \(1\).

## 2. Four weighted constraints on the remaining tetrahedron

In coordinates \((s,a,b)\), \(c=1-a-b\), the remaining domain is the tetrahedron with vertices
\[
(1/3,1/3,1/3),\quad(1/2,1/3,1/3),\quad(1/2,1/2,1/4),\quad(1/2,1/2,1/2).\tag{3}
\]
Indeed its barycentric coordinates are \(3-6s,6(s-a),4(a-b),2(b-c)\), nonnegative and summing to one.

Let \((l_1,l_2,l_3,l_4)=(a,b,c,s)\), \(T=1+s\), and \(p=(x,y,z)\). Apply (1) to each omitted member of the quadruple:
\[
\sum_jp_j^6/d_{ij}^5\le R_i:=\tfrac{51}{50}(T-l_i)+\tfrac{49}{50}l_i^6/(T-l_i)^5,\tag{4}
\]
where
\[
(d_{ij})=\begin{pmatrix}
s+c&s+b&b+c\\s+c&a+c&a+s\\a+b&s+b&a+s\\a+b&a+c&b+c
\end{pmatrix}.
\]
All denominators are positive on (3). In (2), omit \(s\) when \(V_t\le A_t\) and omit \(c\) when \(V_t>A_t\). Write \(r_t=s\) in the first case and \(r_t=c\) in the second. The three resulting constraints are
\[
\sum_jp_j^6\le Q_t:=A_t(a^6+b^6+c^6+s^6-r_t^6)+V_tr_t^6.\tag{5}
\]
Each pair also has two affine upper bounds:
\[
p_1\le a+b,\ s+c;\qquad p_2\le a+c,\ s+b;\qquad p_3\le b+c,\ s+a.\tag{6}
\]

## 3. Rational supporting inequalities

A support consists of nonnegative rationals \(\theta_j,\lambda_i,\gamma_t,u_j,\rho_{ij}\), and a choice \(h_j\) of one bound in (6). Define
\[
\Gamma=\sum_t\gamma_t,\quad q_j=\theta_j+6\Gamma u_j^5+6\sum_i\lambda_i\rho_{ij}^5,
\quad q=\min_jq_j>0.
\]
Convexity gives \(p^6\ge6u^5p-5u^6\) and \(p^6/d^5\ge6\rho^5p-5\rho^6d\) for \(d>0\). Multiply (4)–(6) by the respective nonnegative coefficients and combine these tangent inequalities. Since \(\sum_jq_jp_j\ge qP\), the result is
\[
qP\le H:=\sum_j\theta_jh_j+\sum_i\lambda_iR_i+\sum_t\gamma_tQ_t
+5\Gamma\sum_ju_j^6+5\sum_{i,j}\lambda_i\rho_{ij}^6d_{ij}.\tag{7}
\]
This deduction requires no optimization property of the support data.

The function \(H\) is convex on (3). Its nonaffine terms are positive sums of sixth powers of affine forms and perspectives \(l_i^6/(T-l_i)^5\); the latter are jointly convex for positive denominator. Consequently \(F=qG-H\) is concave. Checking \(F\ge0\) at every vertex of a tetrahedron proves it throughout that cell, and (7) then gives \(P\le G(s)\).

## 4. Exhaustive exact replay

The [standalone checker](../sims/check-unrestricted-sextic-coupled-bound-agent45.py) reads the [16 rational supports](../sims/unrestricted-sextic-coupled-supports-agent45.json). It validates every sign and dimension, reconstructs all four rows of (4), all three instances of (5), both alternatives in (6), and every tangent coefficient in (7). It does not trust stored evaluations or numerical optimization output.

Starting from (3), it accepts a cell only if one support has \(F\ge0\) at all four vertices. Otherwise it bisects a longest edge at its exact rational midpoint. Replacing either endpoint by that midpoint gives two tetrahedra that exactly partition the parent. Thus completing the recursion proves full coverage without samples, approximate volumes, or an external cell list.

The replay finishes with **81 nodes, 41 terminal tetrahedra, maximum depth 11**. Every terminal cell uses (7). The two endpoint checks cover \([1/2,1]\). All arithmetic affecting acceptance uses Python's arbitrary-precision fractions; no optimizer, floating arithmetic, tolerance, or nonstandard package is used. From the repository root run:

```sh
python problems/schatten-hlawka/sims/check-unrestricted-sextic-coupled-bound-agent45.py
```

The result is `PASS: C_6 <= 71/25`. Numerical optimization only proposed the rational support data; the displayed proof and exact replay establish their validity independently. The existing cyclic lower bound remains \(C_6>2.3048831565774246329\ldots\), and the sharp unrestricted constant remains open.
