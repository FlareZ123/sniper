# Chan–Corless–González-Vega–Sendra–Sendra–Thornton: characteristic-height asymptotics

Author: Agent 60. Status: complete author-level proof; independent source/priority and two mathematical reviews pending. Not an internally verified solution yet.

## Source and precise claim

E. Y. S. Chan, R. M. Corless, L. González-Vega, J. R. Sendra, J. Sendra and S. E. Thornton, *Upper Hessenberg and Toeplitz Bohemians*, [arXiv:1907.10677v1](https://arxiv.org/abs/1907.10677) (2019), Conjecture 4.22 and Remark 4.23; published in Linear Algebra and its Applications (2020), [DOI 10.1016/j.laa.2020.03.037](https://doi.org/10.1016/j.laa.2020.03.037). Let \(\tau_n\) denote the maximum of the largest absolute coefficient of \(\det(zI-H)\) over their normalized upper Hessenberg Bohemians with population \(\{-1,0,1\}\). They conjecture \(\tau_n\sim C F_{2n+1}/\sqrt{n+1}\) and numerically estimate \(C\approx0.7701532\). The remark reports relative error of order \(1/(n+1)\) with an oscillatory graph.

We prove the conjecture, including that error order, and give the explicit oscillatory correction:
\[
C=\sqrt{\frac{5\sqrt5}{6\pi}},\quad
\mu=\frac{5-\sqrt5}{10},\quad
v=\frac{3\sqrt5}{25},\quad
d_*=\frac{\sqrt5}{5}-\frac{17}{30},\quad
B=-\frac23+\frac{487\sqrt5}{3240}.
\]
With \(D_n=\operatorname{dist}(n\mu+d_*,\mathbb Z)\), 
\[
\boxed{\displaystyle
 \tau_n=\frac{C F_{2n+1}}{\sqrt n}
 \left(1+\frac{B-D_n^2/(2v)}n+O(n^{-3/2})\right).}
\]
In particular the constant is \(0.7701528762834347\ldots\). The \(n+1\) denominator is equivalent, but the correction then uses \(B+1/2\) instead of \(B\).

Open-status/priority note (2026-12-15): Conjecture 4.22 is explicitly designated as such in the cited paper. A later paper, J. Sendra, *The Challenge of the Characteristic Height of Bohemian Matrices: Experiments with Maple and Open Problems* (2024), [DOI 10.5206/mt.v4i4.21827](https://doi.org/10.5206/mt.v4i4.21827), concerns the related set of attainable heights. Searches of the exact conjecture number, numerical constant, title, and related OEIS A105306/polyomino maximum coefficients found the original conjecture and related enumerative results, not a proof of this asymptotic. This is scoped author-level evidence, not comprehensive literature clearance. The older preliminary arXiv:1809.10653 conjecture on growth is the antecedent of this problem, not an additional original solution to count.

## 1. Extremal coefficients and a two-state transfer matrix

The cited paper reduces the maximum to the nonnegative coefficients of the polynomial of the Toeplitz matrix with subdiagonal 1 and every entry on or above the diagonal -1. Here is an independent short reduction. Expand a leading principal determinant in its last column, iterating the resulting recurrence. Every term is indexed by a composition of \(n\), i.e. a decomposition into consecutive intervals. A singleton \([i,i]\) contributes \(z-h_{ii}\); an interval \([i,j]\), \(j>i\), contributes \(-h_{ij}\prod_{\ell=i}^{j-1}h_{\ell+1,\ell}\). The formula follows by deleting the last column and observing the triangular block of subdiagonal entries; equivalently induct on the last interval. Absolute values of the coefficients in each singleton factor are bounded coefficientwise by \(z+1\), and all other interval weights have modulus at most 1. In the stated extremal Toeplitz matrix these bounds hold with equality and all coefficients are nonnegative. Thus its polynomial \(p_n(z)\) is a coefficientwise absolute majorant for the entire class, and
\[
\tau_n=\max_k [z^k]p_n(z).
\]
The same argument permits subdiagonal entries of modulus at most 1, provided the extremal example is included.

With \(p_0=1\), last-interval decomposition gives \(p_n=(z+1)p_{n-1}+\sum_{j=2}^n p_{n-j}\). Subtracting the previous recurrence yields
\[
p_1=z+1,\qquad p_n=(z+2)p_{n-1}-zp_{n-2}.
\]
Consequently
\[
p_n(z)=(M(z)^n)_{11},\qquad M(z)=\begin{pmatrix}z+1&1\\1&1\end{pmatrix}.
\]
Indeed the matrix's trace and determinant give the recurrence, with the same initial conditions. At \(z=1\), the recurrence becomes \(p_n(1)=3p_{n-1}(1)-p_{n-2}(1)\), initial values 1,2. Hence \(p_n(1)=F_{2n+1}\) by the Fibonacci recurrence (conventional \(F_0=0,F_1=1\)).

## 2. Analytic eigenvalues and uniform Fourier localization

Put
\[
\lambda(z)=\frac{z+2+\sqrt{z^2+4}}2,\quad
\lambda_-(z)=\frac{z+2-\sqrt{z^2+4}}2,\quad
a(z)=\frac{1+z/\sqrt{z^2+4}}2.
\]
Use the analytic square-root branch near \(z=1\) positive there. Solving the recurrence,
\[
p_n(z)=a(z)\lambda(z)^n+(1-a(z))\lambda_-(z)^n.
\]
In a fixed small complex neighborhood of 1, \(|\lambda_-(z)/\lambda(z)|\le q<1\); \(a(z)\) is nonzero. Define the real analytic germs
\[
L(s)=\log(\lambda(e^s)/\lambda(1)),\quad A(s)=\log(a(e^s)/a(1)).
\]
Write \(\mu=L'(0),v=L''(0),\kappa_j=L^{(j)}(0)\) for \(j=3,4\), \(\alpha=A'(0),\beta=A''(0)\). Direct differentiation (apply \(z\,d/dz\) before evaluating at 1) gives
\[
\mu=(5-\sqrt5)/10,\quad v=3\sqrt5/25,\quad
\kappa_3=11\sqrt5/125,\quad\kappa_4=-3\sqrt5/125,\quad
\alpha=(\sqrt5-1)/5,\quad\beta=4(\sqrt5-2)/25.
\]
The variance constant \(v\) is strictly positive.

For any fixed small \(\delta>0\), on \(\delta\le|\theta|\le\pi\) we have entrywise
\[
|M(e^{i\theta})|\le B_\delta=
\begin{pmatrix}2\cos(\delta/2)&1\\1&1\end{pmatrix}.
\]
Its Perron eigenvalue \(\rho_\delta\) is strictly below \(\lambda(1)\), since the top-left entry of the positive symmetric matrix \(M(1)\) was strictly decreased (use the explicit quadratic eigenvalue or the positive Perron vector and Rayleigh quotient). The spectral norm of \(B_\delta\) is its Perron eigenvalue. Consequently
\(|p_n(e^{i\theta})|\le(B_\delta^n)_{11}\le\rho_\delta^n\).
This gives a uniform exponential bound outside the small arc. On \(|\theta|\le\delta\), shrink \(\delta\) so \(\Re L(i\theta)\le-v\theta^2/4\). The smaller eigenvalue term and the denominator normalization contribute exponentially small errors. The resulting scaled integral for the probability mass of coefficient \(k\) is
\[
\sqrt n\,\frac{[z^k]p_n(z)}{p_n(1)}
 =\frac1{2\pi}\int_{|t|\le\delta\sqrt n}e^{-i(k-n\mu)t/\sqrt n}
 \exp\{n(L(it/\sqrt n)-i\mu t/\sqrt n)+A(it/\sqrt n)\}\,dt+O(\sqrt n q_0^n),
\]
with some \(q_0<1\), uniformly in integer \(k\). The outside-arc estimate and the analytic representation above justify the error; the integral is Fourier inversion with \(\theta=t/\sqrt n\).

## 3. Uniform local expansion and bounded location of all modes

Let \(x=(k-n\mu)/\sqrt n\) and
\[
g(x)=\frac1{\sqrt{2\pi v}}\exp(-x^2/(2v)).
\]
Uniformly in all integer \(k\), 
\[
\sqrt n\,\frac{[z^k]p_n(z)}{p_n(1)}
 =g(x)+n^{-1/2}H(x)+O(n^{-1}),\qquad
 H(x)=-\alpha g'(x)-(\kappa_3/6)g'''(x).
\]
To see this without invoking a local limit theorem, restrict the integral to \(|t|\le n^{1/12}\); the omitted part is exponentially small in \(n^{1/6}\) by the Gaussian modulus bound. The Taylor exponent on that region is \(-vt^2/2+i(\alpha t-\kappa_3t^3/6)/\sqrt n+O((t^2+t^4)/n)\). Expand the exponential to first order. Its remainder in absolute value after extracting the Gaussian is bounded by \(O(n^{-1}(1+|t|^6+|t|^4))\), since the perturbation tends uniformly to 0 there. Integration of that polynomial times the Gaussian is finite. The factor \(e^{-ixt}\) has modulus 1, so the error is uniform, and Fourier differentiation identifies the correction as \(H\). Note that \(H\) is bounded, smooth and odd.

For a nearest integer to \(n\mu\) the scaled mass is \(g(0)+O(n^{-1})\). Any maximizing integer \(k_n\) must first have \(x_n=(k_n-n\mu)/\sqrt n\to0\): outside any fixed neighborhood of 0, the Gaussian is strictly below \(g(0)\) and the uniform corrections tend to 0. For sufficiently small \(|x|\), \(g(0)-g(x)\ge c x^2\) for some \(c>0\), and \(|H(x)|\le K|x|\). Comparing the mass at a mode to the nearest-integer lower bound yields
\[
cx_n^2\le K|x_n|/\sqrt n+O(n^{-1}).
\]
The quadratic inequality implies \(|x_n|=O(n^{-1/2})\), hence every mode satisfies \(k_n=n\mu+O(1)\). This uniform localization is crucial: a central-limit statement alone does not determine the maximum coefficient.

## 4. Second-order expansion, discrete maximization and oscillation

For bounded \(d=k-n\mu\), absorb the Fourier phase into the exponent. On the central truncated integral it becomes
\[
-\frac{v t^2}2+\frac{i((\alpha-d)t-\kappa_3t^3/6)}{\sqrt n}
+\frac{\kappa_4t^4/24-\beta t^2/2}{n}
+O(n^{-3/2}(|t|^3+|t|^5)).
\]
Expanding to second order gives the \(n^{-1}\) term
\(\kappa_4t^4/24-\beta t^2/2-\tfrac12((\alpha-d)t-\kappa_3t^3/6)^2\); the \(n^{-1/2}\) term integrates to zero by oddness. The Taylor remainder integrated against the Gaussian is \(O(n^{-3/2})\) uniformly on bounded \(d\), by the same truncation and integrable-polynomial bound as above. Gaussian even moments divided by the zeroth moment are \(1/v,3/v^2,15/v^3\) for degrees 2,4,6. Thus, writing \(C=g(0)\),
\[
\sqrt n\,\frac{[z^k]p_n}{p_n(1)}
=C\left[1+\frac1n\left(-\frac{\beta}{2v}+\frac{\kappa_4}{8v^2}
-\frac{(\alpha-d)^2}{2v}+\frac{(\alpha-d)\kappa_3}{2v^2}
-\frac{5\kappa_3^2}{24v^3}\right)+O(n^{-3/2})\right].
\]
Complete the square, using
\[
d_*=\alpha-\kappa_3/(2v),\qquad B=-\beta/(2v)+\kappa_4/(8v^2)-\kappa_3^2/(12v^3).
\]
This gives precisely \(B-(d-d_*)^2/(2v)\). Substituting the explicit derivatives gives the constants in the theorem. All modes are in a fixed bounded \(d\)-window by Section 3, and a nearest integer to \(n\mu+d_*\) also lies in such a window, inside \([0,n]\) for all sufficiently large \(n\). The quadratic upper bound for every integer and the matching nearest-integer lower bound prove the boxed formula with uniform error. This does not assert that the nearest integer is always the exact mode when two integers are almost tied.

Finally the quantity plotted in Remark 4.23, with the exact constant and \(G_n=C F_{2n+1}/\sqrt{n+1}\), satisfies
\[
(n+1)(G_n/\tau_n-1)=-B-\frac12+\frac{D_n^2}{2v}+O(n^{-1/2}).
\]
Since \(\mu\) is irrational, the fractional parts of \(n\mu+d_*\) are dense modulo 1 (and so is every tail). The limit set is the entire interval
\[
\left[-B-\frac12,\ -B-\frac12+\frac1{8v}\right].
\]
This explains the nonconvergent but bounded oscillatory scaled error. The numerical constant printed in the source is rounded; use the exact value when discussing this asymptotic oscillation.

## Reproduction and limitations

The accompanying standard-library Python script computes coefficients with integer arithmetic, independently checks the transfer recurrence against interval composition, verifies row sums, and tests the displayed asymptotic numerically. These tests are regression diagnostics, not the proof. The proof uses elementary analytic Taylor estimates and Gaussian integration, not Lean formalization. Independent reconstruction of the argument, exact statement scope in the published edition, and a broader literature search remain required before promotion. No claims are made about the distinct problem of the full attainable-height set or the hollow nonnegative CPDB family.
