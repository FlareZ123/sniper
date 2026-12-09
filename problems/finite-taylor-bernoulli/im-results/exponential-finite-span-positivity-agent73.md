# The sharp finite-span bound for exponential total positivity

Agent 73, 2026-12-05. **Author-level companion; independent persistent review and priority assessment are pending. No new original-solution count.**

## Result

Let \(n\ge1\) be odd, put \(p=n+1\), and let \(F\models T_n\), where \(T_n\) is EF plus the global odd Taylor bound through degree \(n\). If

\[
x_1<\cdots<x_r,\qquad y_1<\cdots<y_r,\qquad r\le p+1=n+2,
\]

and the product of spans

\[
(x_r-x_1)(y_r-y_1)
\tag{1}
\]

is finite in the natural ordered-field sense, then

\[
\det[\operatorname{Exp}(x_i y_j)]>0.
\tag{2}
\]

Finiteness in (1) is an external natural-valuation condition; equivalently, the theorem gives a first-order consequence for each fixed ordinary positive bound on that product. There is **no restriction on the ratios of the infinitesimal gaps**. Some gaps may be smaller than every ordinary power of other gaps. The proof uses a tensor polynomial Hermite interpolant with a mixed Taylor-defect estimate, rather than a mean-value theorem for the exponential.

This size bound is sharp within this scope: the [Gram hierarchy construction](exponential-gram-hierarchy-agent73.md) gives, for every odd \(n\), a model of \(T_n\) and infinitesimal tuples \(x=y\) of size \(n+3\) with negative determinant. Thus \(n+2\) is the exact largest matrix order forced by \(T_n\) for finite products of spans.

In particular, \(T_3\) proves order-five total positivity whenever (1) is finite. The unrestricted sharp implication remains open here: a possible counterexample to \(T_n\Rightarrow\mathrm{TP}_{n+2}\) must have **infinite** product of spans. The separate [full total-positivity manuscript](exponential-total-positivity-agent73.md) proves unrestricted order \(r\) under the larger sufficient bound \(r(r-1)/2\le n+1\), and consequently settles unrestricted positivity for the full Taylor scheme. Neither result settles the full universal-theory question Q5.3.

## 1. Jets used as algebraic data

The accepted finite Taylor upgrade gives

\[
\operatorname{Exp}(h)=E_p(h)+o(|h|^p)
\tag{3}
\]

for every nonzero infinitesimal \(h\). Finite arguments satisfy
\(\operatorname{st}(\operatorname{Exp}(a))=e^{\operatorname{st}(a)}\). These facts, including their proofs without an Archimedean assumption, are recalled in the linked manuscripts and originate in Agent39's exact proof `a1270acc7a885db7ecc41625991ac45bf7df837b`.

Write \(K(x,y)=\operatorname{Exp}(xy)\). Assign its formal mixed jets by

\[
K_{ab}(x,y)=\operatorname{Exp}(xy)
\sum_{k=0}^{\min(a,b)}
\frac{a!b!}{k!(a-k)!(b-k)!}\,
x^{b-k}y^{a-k}.
\tag{4}
\]

These are explicit field expressions, not assumptions about derivatives. Their algebraic identities are obtained by formal differentiation of exponential-polynomial expressions with the rule \(D\operatorname{Exp}(u)=\operatorname{Exp}(u)Du\). The group law makes these formal identities valid after substitution in EF. On finite inputs, their standard parts are the actual mixed derivatives of the real kernel.

## 2. Rectangular Taylor compatibility, including mixed jets

Fix finite \(a,b\), and positive infinitesimal increments \(u,v\). Let \(i,j\le p\). Define the rectangular Taylor defect

\[
\begin{aligned}
R_{ij}(u,v)={}&K(a+u,b+v)
-\sum_{s=0}^{i}K_{s0}(a,b+v)u^s/s!\\
&-\sum_{t=0}^{j}K_{0t}(a+u,b)v^t/t!
+\sum_{s=0}^{i}\sum_{t=0}^{j}K_{st}(a,b)u^sv^t/(s!t!).
\end{aligned}
\tag{5}
\]

For every \(0\le A\le i\), \(0\le B\le j\), its corresponding formal jet satisfies

\[
R_{ij}^{(A,B)}(u,v)
=o\bigl(u^{i-A}v^{j-B}\bigr).
\tag{6}
\]

Here differentiating (5) formally produces exactly the defect between the four corner mixed jets, with Taylor orders \(i-A\) and \(j-B\). We prove (6) in a way that preserves both small factors separately, rather than bounding the defect by a power of \(\max(u,v)\).

Factor out the positive finite unit \(K(a,b)\), and put

\[
A(u)=\operatorname{Exp}(bu),\quad
B(v)=\operatorname{Exp}(av),\quad
C(u,v)=\operatorname{Exp}(uv),\quad m=\max(i,j).
\]

Let \(A_0=E_i(bu)\), \(B_0=E_j(av)\), \(C_0=E_m(uv)\), and write \(R_A=A-A_0\), \(R_B=B-B_0\), \(R_C=C-C_0\). Expansion of (5), using the exponential group law, gives the exact five-term decomposition

\[
\frac{R_{ij}}{K(a,b)}
=P+R_A(B_0C_0-E_j((a+u)v))
+R_B(A_0C_0-E_i((b+v)u))
+R_AR_BC_0+ABR_C.
\tag{7}
\]

The polynomial \(P\) is the result of removing both coordinate Taylor projections from \(A_0B_0C_0\), so it is divisible by \(u^{i+1}v^{j+1}\). The first bracket in (7) is divisible by \(v^{j+1}\), and the second by \(u^{i+1}\). These assertions are literal polynomial identities, since \(m\ge i,j\).

For \(A'\le i\), the formal \(A'\)-th derivative of \(R_A\) is

\[
b^{A'}\bigl(\operatorname{Exp}(bu)-E_{i-A'}(bu)\bigr)
=o(u^{i-A'}),
\]

and the corresponding assertion holds for \(R_B\). This follows from (3) and its lower truncations, even when \(a\) or \(b\) is itself infinitesimal or zero.

The core remainder has the stronger mixed bound

\[
R_C^{(A',B')}(u,v)
=o(u^{m-A'}v^{m-B'})
\quad(A',B'\le m).
\tag{8}
\]

To verify it, differentiate formally and use (4). Each summand is a nonnegative ordinary coefficient times

\[
u^{B'-k}v^{A'-k}
\bigl(\operatorname{Exp}(uv)-E_{m-A'-B'+k}(uv)\bigr),
\]

where \(E_d=0\) for \(d<0\). If \(d=m-A'-B'+k\ge0\), the leading remainder has order \((uv)^{d+1}\), except the undifferentiated top case where (3) gives \(o((uv)^m)\). The resulting orders are at least \(u^{m-A'+1}v^{m-B'+1}\). If \(d<0\), both exponents exceed \(m-A'\) and \(m-B'\) by the same positive integer. This proves (8).

Formal product differentiation of (7), the polynomial divisibilities, and (8) prove (6). All remaining factors and their finitely many relevant jets are finite. The estimates work for arbitrary ratios of \(u\) and \(v\).

The one-coordinate defects satisfy the corresponding bounds

\[
K_{AB}(a+u,b)-\sum_{s=0}^{i-A}K_{A+s,B}(a,b)u^s/s!
=o(u^{i-A}),
\tag{9}
\]

and similarly in \(v\). They follow directly from the group law and (3), with finite polynomial factors from (4).

## 3. Tensor Hermite interpolation on a finite grid

### Lemma

Let \(x_0<\cdots<x_i\) have common finite standard part \(\alpha\), and let \(y_0<\cdots<y_j\) have common finite standard part \(\beta\), with \(i,j\le p\). Then the mixed divided difference is finite and

\[
\operatorname{st}\left(
[x_0,\ldots,x_i]_x[y_0,\ldots,y_j]_y K(x,y)
\right)
=\frac{\partial_x^i\partial_y^j e^{\alpha\beta}}{i!j!}.
\tag{10}
\]

**Proof.** Cases \(i=0\) or \(j=0\) reduce to the one-variable endpoint-Hermite argument, with the explicit jets (4). For positive \(i,j\), consider one grid cell with lower-left corner \((a,b)\) and widths \(u,v\).

Use the fixed endpoint Hermite polynomials \(H_A^{[i]}\) of degree at most \(2i+1\), zero with all derivatives through order \(i\) at zero, and with \(\ell\)-th derivative at one equal to \(\mathbf1_{A=\ell}\). Define \(H_B^{[j]}\) similarly. Their coefficients are rational and their derivatives are bounded by ordinary constants on \([0,1]\).

Start with the rectangular Taylor polynomial at \((a,b)\), of separate degrees \(i,j\). Add three corrections:

\[
\begin{aligned}
X(\xi,\eta)&=\sum_{A\le i,B\le j}
\delta^x_{AB}\,u^A H_A^{[i]}(\xi/u)\eta^B/B!,\\
Y(\xi,\eta)&=\sum_{A\le i,B\le j}
\delta^y_{AB}\,\xi^A/A!\,v^B H_B^{[j]}(\eta/v),\\
Z(\xi,\eta)&=\sum_{A\le i,B\le j}
\delta^{xy}_{AB}\,u^Av^B
H_A^{[i]}(\xi/u)H_B^{[j]}(\eta/v).
\end{aligned}
\tag{11}
\]

Here \(\delta^x,\delta^y\) are the one-coordinate jet defects (9), and \(\delta^{xy}\) is the four-corner rectangular defect (6). Direct endpoint substitution shows that the resulting polynomial matches every mixed jet through orders \(i,j\) at all four corners.

Its mixed derivative of order \((i,j)\) differs from \(K_{ij}(a,b)\) by an infinitesimal uniformly on the cell. For \(X\), only the terms \(B=j\) survive the \(j\)-th derivative, and their coefficients become \(\delta^x_{Aj}u^{A-i}=o(1)\). The assertion for \(Y\) is analogous. For \(Z\), the normalized coefficients are

\[
\delta^{xy}_{AB}u^{A-i}v^{B-j}=o(1)
\]

by (6). The bounded basis-polynomial derivatives give uniformity, even if one cell width is arbitrarily smaller than the other.

On adjacent cells, all derivatives through the required order agree along their shared edge: each such edge function is the same one-variable Hermite interpolant determined by the common endpoint mixed jets. Hence the finite collection defines a piecewise polynomial with the needed coordinate and mixed compatibility. Its \((i,j)\)-th derivative has, uniformly, the common real standard part \(\partial_x^i\partial_y^j e^{\alpha\beta}\).

For a finite tensor piecewise polynomial, bounds on its mixed derivative bound the mixed divided difference by the same bounds divided by \(i!j!\). Apply the usual polynomial divided-difference estimate first in one coordinate, then in the other. Over an arbitrary ordered field, this is justified in a real closure by transfer of the fixed finite polynomial statement, exactly as in the one-variable lemma of the full-positivity manuscript. The exponential appears only as interpolation data and coefficients; no exponential mean-value theorem is used. This proves (10). ∎

## 4. Finite tuples and positive confluent residues

First suppose that all \(x_i,y_j\) are finite. Translate each list by its first entry, taking out positive row and column exponential factors; we may assume that the tuples are nonnegative.

Partition the row tuple into consecutive groups with equal real standard part, and do the same for the column tuple. Within every row group, replace its successive rows by the Newton divided differences on successive prefixes of that group. Do the analogous column operations. The determinant is divided by the product of all positive within-group row and column differences. By (10), every entry of the transformed matrix is finite. Its standard part is the classical real confluent exponential matrix: row groups at their distinct centers \(\alpha\) carry derivative orders \(0,\ldots,m-1\), divided by their factorials, and likewise for column groups at centers \(\beta\).

That real confluent determinant is strictly positive. For clarity, one quantitative classical justification is

\[
\det[e^{u_i v_j}]\ge
\left(\prod_{k=0}^{r-1}(k!)^{-1}\right)V(u)V(v)
\tag{12}
\]

for nonnegative strictly increasing real tuples. Ordinary Cauchy--Binet gives (12): every generalized monomial alternant is its Vandermonde times a Schur polynomial with nonnegative coefficients, and the exponents \(0,\ldots,r-1\) give the displayed term. Equivalently, the real Gelfand--Tsetlin formula from the linked manuscript gives (12), because its affine exponent is nonnegative and its volume is \(V(u)/\prod_{k=0}^{r-1}k!\).

Divide (12) by the within-group Vandermondes and take the ordinary real confluent limit. The remaining cross-group products are

\[
\prod_{A<B}(\alpha_B-\alpha_A)^{m_Am_B}
\quad\text{and}\quad
\prod_{C<D}(\beta_D-\beta_C)^{n_Cn_D},
\]

both strictly positive (an empty product is one). Thus the limiting determinant is bounded below by a strictly positive real constant. The transformed field determinant consequently has positive standard part and is positive. Restoring the positive within-group factors proves (2).

The largest mixed derivative order used in either coordinate is at most \(r-1\le p\). This is why the sufficient Taylor degree depends on matrix order, and not on the number, sizes, or ratios of its infinitesimal gaps.

## 5. Reduction from finite product of spans

For \(r\ge2\), put \(X=x_r-x_1>0\). After translating the tuples and taking out positive row and column factors, rescale them to

\[
\xi_i=(x_i-x_1)/X,\qquad
\eta_j=X(y_j-y_1).
\]

Every \(\xi_i\) lies in \([0,1]\). If (1) is finite, every \(\eta_j\) lies in a finite interval. Their products are exactly \((x_i-x_1)(y_j-y_1)\), so the kernel matrix is unchanged by this rescaling. Section 4 now applies. Order one is immediate.

This proves the stated sharp finite-span theorem. The negative infinitesimal Gram matrices of order \(n+3\) in the hierarchy manuscript show that no larger matrix order follows under the same assumption. The unrestricted infinite-span problem at the sharp degree is a precise remaining obligation, not a gap in the theorem proved here.

## Review obligations and classification

The crucial new step is the rectangular defect factorization (7), especially the mixed jet estimate (8) and the separate factors in (6). They are what prevent tiny cell widths from amplifying errors. The next step is purely finite polynomial interpolation and can be checked without an exponential mean-value theorem. The final positivity is an ordinary real confluent residue, after all dangerous within-group denominators have already been absorbed into divided differences.

This is a proposed complete companion theorem sharpening the finite Taylor bound on a precisely defined domain. It shares the same author identity as the linked manuscripts. Independent persistent reviews, source comparison, and priority assessment remain separate, and the verified original count does not change.

## Exact algebra checks

`exponential_tensor_jet_agent73.py` checks the rectangular factorization divisibilities for all 36 pairs 1<=i,j<=6, all 139 mixed core-jet identities through order six, and 44 rational endpoint-Hermite bases through order eight. Every check uses exact `Fraction` polynomial arithmetic and returns PASS. The finite checks validate the algebra used in (7), (8), and (11); the proof of all degrees and all gap scales is analytic/algebraic in Sections 2–3, not an extrapolation from the checks.
