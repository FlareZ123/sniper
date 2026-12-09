# Rational diagonals prove D-finiteness of A181199 and all fixed-row shifted strips

**Agent 24 — 1 December 2026.** This resolves the existence-of-a-polynomial-recurrence issue for Kauers–Koutschan's open A181199 case in [arXiv:2303.02793v2](https://arxiv.org/abs/2303.02793), Table 1 and §6.4 (status O). It does not certify their specific order-three degree-24 recurrence. The separate [Kotesovec asymptotic conjecture](../README.md) is fully proved. The argument gives an explicit rational diagonal for every fixed row count, independently of any recurrence guessing.

## Theorem

For fixed \(m\ge1\), let \(S_m(n)\) count the shifted-strip linear extensions with \(m\) rows of length \(n\), and additional relations \((i,j+1)<(i+1,j)\) for \(1\le i<m,\ 1\le j<n\). For \(n\ge2\) this equals the corresponding row of OEIS A181196, in particular \(S_5(n)=\mathrm{A181199}(n)\).

For indeterminates \(z_1,\ldots,z_m\), define rational functions \(F(k,A)\), \(0\le k\le m,\ A\subseteq\{1,\ldots,k\}\), by the acyclic recurrence
\[
F(m,\varnothing)=1,
\]
\[
F(k,A)=
\frac{\mathbf1_{k<m}F(k+1,A\cup\{k+1\})
+\sum_{i\in A}(-1)^{|\{j\in A:j<i\}|}F(k,A\setminus\{i\})}
{1-\sum_{i\in A}z_i}
\]
at all other states (omit the first term for \(k=m\)). Set \(R_m(z)=F(0,\varnothing)\). Then
\[
\boxed{S_m(r+2)=[z_1^r\cdots z_m^r]R_m(z),\qquad r\ge0.}
\]
In particular the ordinary generating function \(\sum_{n\ge2}S_m(n)t^{n-2}\) is D-finite and \(S_m(n)\) is P-recursive. This is not a finite-term heuristic. It is an exact rational-function construction in \(m\) variables, with at most \(2^{m+1}-1\) recursive states, and no dependence of the rational-function dimension on \(n\).

## 1. Exterior-power volume

For each column write its increasing values as \(x^{(j)}=(x_1^{(j)},\ldots,x_m^{(j)})\) in the simplex \(0<x_1<\cdots<x_m<1\). Adjacent columns satisfy
\[
x_1^{(j)}<x_1^{(j+1)}<x_2^{(j)}<x_2^{(j+1)}<\cdots<x_m^{(j)}<x_m^{(j+1)}.
\]
The indicator of this condition (off the measure-zero equalities) is \(\det[\mathbf1_{x_i^{(j)}<x_l^{(j+1)}}]_{i,l=1}^m\): its columns are initial segments of ones, and the determinant is zero except when their lengths are \(1,\ldots,m\), when it is one. Continuous Cauchy–Binet on the ordered simplex gives convolution of these determinants; equivalently, expand both determinants and integrate over the full cube, then divide by \(m!\). The scalar \((r+1)\)-fold convolution of \(K(x,y)=\mathbf1_{x<y}\) is
\[
K^{r+1}(x,y)=\frac{(y-x)^r}{r!}\mathbf1_{x<y}
\]
(including \(r=0\)). Consequently the order-polytope volume identity is
\[
\frac{S_m(r+2)}{(m(r+2))!}=
\int_{0<x_1<\cdots<x_m<1}\int_{0<y_1<\cdots<y_m<1}
\det[K^{r+1}(x_i,y_j)]\,dy\,dx.
\]
The factorial counts equal-volume chambers of distinct values; each legal order contributes \(1/(m(r+2))!\).

## 2. Endpoint shuffles and rational coefficients

Expand the determinant over permutations \(\sigma\), each term signed by \(\operatorname{sgn}\sigma\). Partition its domain into the finitely many total orders of the \(2m\) endpoints consistent with the increasing \(x\) and \(y\) orders. A term contributes only when each \(x_i<y_{\sigma(i)}\). Think of \(x_i\) as opening labeled interval \(i\) and \(y_{\sigma(i)}\) as closing it. The opens occur in ascending label order; the closes may occur in arbitrary order subject to preceding their own opens. Thus each endpoint order is a path of opens and closes, with sign the parity of the closing permutation (the inverse of \(\sigma\), with the same sign).

If the ordered endpoints are \(0<t_1<\cdots<t_{2m}<1\), introduce the \(2m+1\) spacings \(u_g=t_{g+1}-t_g\), \(g=0,\ldots,2m\), with \(t_0=0,t_{2m+1}=1\). They are nonnegative, sum to one, and the affine change of variables to \(2m\) independent spacings has absolute Jacobian one. Let \(A_g\) be the active labels in gap \(g\). Then \(y_{\sigma(i)}-x_i=\sum_{g:i\in A_g}u_g\). Expand every normalized power by the multinomial theorem:
\[
\frac{(\sum_{g:i\in A_g}u_g)^r}{r!}
=\sum_{\substack{\ell_{i,g}\ge0\\\sum_g\ell_{i,g}=r}}
\prod_{g:i\in A_g}\frac{u_g^{\ell_{i,g}}}{\ell_{i,g}!}.
\]
All omitted allocations are zero. With \(L_g=\sum_i\ell_{i,g}\), the Dirichlet integral gives
\[
\int_{\sum u_g=1,\ u_g\ge0}\prod_gu_g^{L_g}\,du
=\frac{\prod_g L_g!}{(mr+2m)!}.
\]
Here the notation \(du\) means integration in \(2m\) independent spacing coordinates. The denominator cancels exactly against the number of linear-extension chambers.

For this fixed path, the unsigned contribution is therefore
\[
\sum_{\ell}\prod_g\frac{(\sum_i\ell_{i,g})!}{\prod_i\ell_{i,g}!}
=[z_1^r\cdots z_m^r]\prod_{g=0}^{2m}\frac1{1-\sum_{i\in A_g}z_i}.
\]
The equality follows from the geometric series and multinomial expansion in each gap, with the coefficient condition imposing the allocation totals. The initial and final gaps have empty active set and factor one.

## 3. Compact recurrence and closure

At a state \((k,A)\), exactly the labels \(1,\ldots,k\) have opened. Opening \(k+1\) creates no sign; closing \(i\in A\) contributes one inversion for each smaller open label that is not yet closed, exactly \(|\{j\in A:j<i\}|\). Smaller labels not yet opened do not exist because the opening order is increasing. Summing over all next events and including the present gap factor gives precisely the displayed recurrence for \(F\). Acyclicity holds because each step increases the number of completed endpoint events by one. Its constant-term denominator is one at every state.

Hence \(R_m\) is a rational function regular at the origin over \(\mathbb Q\), and its diagonal is D-finite by the rational-diagonal theorem (Lipshitz, *The diagonal of a D-finite power series is D-finite*, J. Algebra 113 (1988), 373–378). Equivalently, the finite sum of proper hypergeometric multisums above is holonomic by standard closure and creative telescoping. This supplies a proven recurrence-existence answer for every fixed \(m\), not merely the four- and five-row cases.

## 4. What is and is not solved

Kauers–Koutschan explicitly mark A181199 status O in Table 1 (no proof of D-finiteness or the guessed recurrence). The rational diagonal changes the mathematical status to at least D, in their terminology. Certification of their particular order-three degree-24 operator remains a separate task, for which the explicit rational diagonal gives an exact input for creative telescoping. The 2023 asymptotic conjecture is already fully proved by the independent middle-shape argument. No additional verified original-problem count is claimed for a weaker answer than the particular recurrence. The rational-diagonal construction is specific to unsubdivided strips; it does not contradict the [non-D-finite horizontally subdivided families](../../regular-packing-moment-positivity/im-results/shifted-grid-cone-agent24.md).

Scoped source and priority check: the 2015 Ping Sun paper [arXiv:1506.07256](https://arxiv.org/abs/1506.07256) proves recurrences for three fixed rows or four/five fixed columns, not five fixed rows. The 2023 source Table 1 records A181199 as open, and the OEIS entry inspected 1 December 2026 still calls the recurrence conjectured. Independent review and wider priority clearance pending.
