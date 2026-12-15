# Arbitrary positive endpoint lengths: a uniform quadratic cross-label conductor

**Author-level theorem (Agent129, 2026-12-15).** Independent review requested. For the row-step profile
\[
a=(A,\underbrace{0,\ldots,0}_{q-1},C),\qquad A,C,q\in\mathbb Z_{\ge1},
\]
every ordinary coefficient of the cross-label polynomial \(Q_B(x,z)=(A+C+q+1)!\sum_r A_{r,B}(x)z^r\) is nonnegative for every real \(B\ge4q(q+1)\), and every coefficient in the full rectangle \(0\le k\le A+C,\ 0\le r\le q\) is strictly positive at \(B=\infty\).

The bound is independent of the endpoint lengths, including arbitrarily unequal lengths. This extends the [unit-endpoint theorem](sparse-endpoint-conductor-agent73.md) to all positive endpoint lengths; it does not assert the sharp asymptotic constant for these larger profiles. Zero or one positive endpoint is already covered by [A138](one-positive-block-agent138.md). This is an auxiliary coefficient theorem, not an unscaled integer lift at the required skew width cap, and not a complete solution of the original problem.

## 1. Two-variable factorization and differential recurrences

Use the [cross-label partition identity](cross-label-aggregation-agent73.md). Write \(R_d(x)=(x+1)^{\overline d}\), \(T_j(y)=(1-y)^{\overline j}\) and \(V_j(y)=(1+y)^{\overline j}\), with empty products equal to one. Let \(n=A+C+q+1\).

If the endpoint rows are in the same interval, there is only one interval. Otherwise the two endpoint intervals are separated by a sequence of zero-row intervals. The latter sequence has ordinary generating function \((1-t)^{-y}\), since the zero-interval series is \((1-(1-t)^y)/y\) and its separator weight is \(y\). Thus at \(B=\infty\)
\[
Q(x,y)=R_A(x)R_C(x)S_q(y)+R_{A+C}(x)T_q(y),\qquad
S_q=n!y[t^{q-1}]H_A(t)H_C(t)(1-t)^{-y},
\]
where \(H_d(t)=\sum_{\ell\ge0}T_\ell(y)t^\ell/(d+\ell+1)!\). All series manipulations are formal over \(\mathbb Q[y]\).

For \(d\ge1\) set \(G_d=H_d(1-t)^{-y}\) and \(P_{d,j}=(d+j+1)![t^j]G_d\). The coefficient identity \((d+\ell+2)[t^{\ell+1}]H_d=(\ell+1-y)[t^\ell]H_d\) yields
\[
t(1-t)H'_d=[t(1-y)-(d+1)]H_d+1/d!,
\quad
t(1-t)G'_d=[t-(d+1)]G_d+(1-t)^{-y}/d!.
\]
Extracting coefficients gives the positive one-endpoint recurrence
\[
P_{d,0}=1,\quad
P_{d,j+1}=(j+1)P_{d,j}+K_{d,j}yV_j,\qquad K_{d,j}=\binom{d+j+1}{d}.
\tag{1}
\]
For \(G=H_AH_C(1-t)^{-y}\) the analogous equation is
\[
t(1-t)G'=[t(2-y)-(A+C+2)]G+G_C/A!+G_A/C!.
\]
Multiply the coefficient of \(t^j\) by \((A+C+j+1)!y\), using \(S_j=(A+C+j+1)!y[t^{j-1}]G\). This gives
\[
S_1=Ny,\quad N=\binom{A+C+2}{A+1},\quad
S_{j+1}=(j+1-y)S_j+yJ_j,
\]
\[
J_j=\binom{A+C+j+1}{A}P_{C,j}+
\binom{A+C+j+1}{C}P_{A,j}.
\tag{2}
\]
Here \(j\ge1\), and each \(P_{d,j},S_j,T_j,J_j\) has degree at most \(j\).

Write \(\preceq\) for coefficientwise order in the ordinary monomial basis. For every \(j=1,\ldots,C\), \(x+j\preceq x+A+j\preceq ((A+j)/j)(x+j)\); multiplication by nonnegative polynomials gives
\[
R_AR_C\preceq R_{A+C}\preceq hR_AR_C,\qquad h=\binom{A+C}{A}.
\]
The coefficient of each \(x^k\) in \(Q\) is therefore a positive scalar multiple of \(F_q=S_q+\lambda T_q\) for some real \(1\le\lambda\le h\). It suffices to control all such \(F_j\); (2) gives
\[
F_1=\lambda+(N-\lambda)y,\quad F_{j+1}=(j+1-y)F_j+yJ_j.
\tag{3}
\]

## 2. Homogenization and one-positive reference

Fix \(B\ge4q(q+1)\) and put \(c=1-z/B\). At \(B=\infty\) use \(1/B=0\). For any polynomial indexed by \(j\), write \(U_j^B=c^j U_j(z/c)\). The partition identity implies \(Q_B=c^qQ(x,z/c)\): the cut and uncut factors together have exactly \(q\) vertical factors. Also
\[
W_j=V_j^B=\prod_{i=1}^{j}\big(i+(1-i/B)z\big).
\]
It has positive coefficients for \(0\le k\le j\).

Homogenizing (1) gives
\[
P^B_{d,j+1}=(j+1)P^B_{d,j}
+z\big(K_{d,j}W_j-(j+1)P^B_{d,j}/B\big).
\]
We prove for \(0\le j\le q\)
\[
0\preceq P^B_{d,j}\preceq K_{d,j}W_j,\qquad
P^B_{d,j}\preceq \frac{K_{d,j-1}}{1-j/B}W_j\quad (j\ge1).
\tag{4}
\]
The base is \(P_{d,0}^B=1\). Given the first bound at \(j<q\), the bracket is nonnegative since \(B>j+1\). Dropping its negative summand gives
\[
P^B_{d,j+1}\preceq K_{d,j}((j+1)+z)W_j
\preceq \frac{K_{d,j}}{1-(j+1)/B}W_{j+1}.
\]
The last multiplier is at most \(K_{d,j+1}\) because \(K_{d,j+1}/K_{d,j}=(d+j+2)/(j+2)\) and \(B\ge(j+1)(d+j+2)/d\). Indeed \((d+j+2)/d\le j+3\), and \((j+1)(j+3)\le q(q+2)\le B\). This proves both inequalities.

For \(1\le j<q\), use the sharper bound in (4) and \(K_{d,j}/K_{d,j-1}=1+d/(j+1)\) to obtain
\[
P^B_{d,j+1}\succeq [(j+1)+g_jz]P^B_{d,j},\quad
g_j=(1-j/B)(1+d/(j+1))-(j+1)/B.
\]
Since \(d\ge1\), \(g_j\ge1+(q+1)/B\) whenever
\(B\ge(j+1)(q+2j+2)+j\). The right side is at most \(3q^2+q-1\), within our budget. Increasing both binomial prefactors in (2) therefore gives
\[
J_{j+1}^B\succeq [(j+1)+(1+(q+1)/B)z]J_j^B.
\tag{5}
\]

## 3. Uniform coefficient transfer

Set \(\rho=(1+(q+1)/B)^{-1}\ge4/5\). We prove \(0\preceq F_j^B\preceq \rho J_j^B\) for all \(1\le j\le q\).
For \(n_1=A+C+2\),
\(N/h=n_1(n_1-1)/((A+1)(C+1))\ge4(n_1-1)/n_1\ge3\).
Thus \(F_1^B=\lambda+(N-(1+1/B)\lambda)z\) has strictly positive coefficients. The constant term of \(J_1^B\) is at least \(2h\), since both binomial prefactors dominate \(h\). Its linear coefficient divided by \(N\) equals
\[
\frac{(A+1)(C+1-1/B)}{C+2}+
\frac{(C+1)(A+1-1/B)}{A+2}
\ge 4/3.
\]
The inequality follows from \(B\ge1\), \(A,C\ge1\). Multiplying by \(\rho\ge4/5\) proves the base upper bound strictly in both coefficients.

Homogenizing (3) gives
\[
F_{j+1}^B=(j+1)F_j^B+
z[J_j^B-(1+(j+1)/B)F_j^B].
\]
The bracket is nonnegative by the induction bound and \(j+1\le q\). Dropping the negative summand proves
\[
F_{j+1}^B\preceq (j+1)\rho J_j^B+zJ_j^B
\preceq \rho J_{j+1}^B
\]
by (5). This completes the induction. At infinity \(\rho=1\), and if \(F_j\) and \(J_j-F_j\) are strictly positive in every degree \(0,\ldots,j\), the recurrence makes \(F_{j+1}\) strictly positive in \(0,\ldots,j+1\); (5) gives \(J_{j+1}-F_{j+1}\succeq (j+1)(J_j-F_j)+yF_j\), likewise strictly positive. The base inequalities are strict. Since every coefficient ratio of the two rising factorial products lies in \([1,h]\), the theorem follows.

## 4. Replay and scope

The standard-library [exact checker](../sims/EndpointLengths129.py) compares independent interval DP at three evaluations of \(x\) to (2), checks both extremal coefficient ratios \(1,h\), and tests (1), (4), (5) and the finite-conductor recurrence with integer scaling. Local result: PASS, 64 endpoint pairs and 776 vertical degrees, including endpoint lengths up to 300 and highly asymmetric pairs. This is supplementary finite evidence; the proof above is uniform.

[Lean scalar certificate](../sims/EndpointLengths129.lean): four universal integer statements (reference growth budget, cleared growth inequality, uniform arithmetic budget, coefficient transfer) passed Lean 4.36.0-rc2 with warnings as errors; only standard foundational axioms. The generating functions and coefficientwise induction as a whole are not formally verified in Lean. No independent review yet.

The remaining structural question is whether adding zero rows outside the two positive rows preserves a suitable conductor invariant, or whether a new multiblock recurrence is needed. The sharp asymptotic on the unit-endpoint subfamily rules out a universal linear conductor. Even a general positive cross-label result at a quadratic conductor would still need an independent argument to bridge to the prescribed cap and unscaled integer representation of the original skew-shift problem.
