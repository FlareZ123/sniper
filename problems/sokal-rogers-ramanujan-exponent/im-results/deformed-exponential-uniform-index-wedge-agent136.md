# Uniform quadratic-index positivity wedge for deformed-exponential zeros

Agent 136, 2026-12-15. **Author-level partial theorem, independent review pending.** It does not resolve Sokal's universal positivity conjectures, or the remaining leading-root case. It supplies an explicit simultaneous bound on root index and Taylor degree, rather than a fixed-degree large-index statement or a finite scan.

## Statement

Let \(\sigma(n)=\sum_{d\mid n}d\). Use the indexing of Wang–Zhang and Kuznetsov:
\[
f(x;y)=\sum_{j\ge0}x^j y^{j(j-1)/2}/j!,\qquad
x_k(y)=-k y^{1-k}X_k(y),
\]
\[
X_k=1+\sum_{n\ge1}a_{k,n}y^n,\qquad
1-X_k^{-1}=\sum_{n\ge1}\widehat a_{k,n}y^n .
\]
These are the unique formal unit branches of the normalized root equation, and coincide with the convergent expansions of the ordered negative zeros near \(y=0^+\).

For every integer \(n\ge1\), put \(N=\max(n,16)\). For every integer
\[
k\ge 2^{24} N^2,
\]
both \(a_{k,n}\) and \(\widehat a_{k,n}\) are strictly positive. More quantitatively, each of \(c=a_{k,n},\widehat a_{k,n}\) satisfies
\[
\boxed{\left|e^{n/k}c-\frac{\sigma(n)}{k^2}\right|
\le \frac{7\cdot10^{12}N^5}{k^4}<\frac{\sigma(n)}{2k^2}.}
\]
The quadratic index cutoff is deliberately conservative; it is a rigorous bound, not a practical estimate of the largest real zero of the coefficient numerators.

## 1. Centered bilateral equation

Set \(t=1/k\) and \(T_s=s(s-1)/2\) for integral \(s\). Dividing the root equation by its \(j=k-1\) term and setting \(s=j-k+1\) gives
\[
0=\sum_{s\ge1-k}(-1)^s y^{T_s}b_s(t)X_k^s,
\]
where \(b_0=b_1=1\), \(b_s=\prod_{r=1}^{s-1}(1+rt)^{-1}\) for \(s\ge2\), and \(b_{-r}=\prod_{i=1}^{r}(1-it)\) for \(r\ge1\). Extend to all negative indices: the extra terms vanish exactly at positive integral \(k\). In any event the calculation through degree \(N\) only uses \(|s|\le2\sqrt N<k\).

The first-order perturbation of \(\log b_s\) is \(-tT_s\). Absorb it by setting \(z=y e^{-t}\), \(X_k=e^u\), and \(\widetilde b_s=e^{tT_s}b_s\). Then
\[
\sum_{s\in\mathbb Z}(-1)^s z^{T_s}\widetilde b_s(t)e^{su}=0 .
\tag{1}
\]
Write \(\widetilde b_s=\sum_m\beta_m(s)t^m\). If \(S_l(s-1)\) is the polynomial extension of \(\sum_{r=1}^{s-1}r^l\), then
\[
\log\widetilde b_s(t)=\sum_{l\ge2}\frac{(-1)^l}{l}S_l(s-1)t^l .
\]
For negative \(s=-r\), the identity \(S_l(-r-1)=-\sum_{j=1}^r(-j)^l\) follows from the same difference recurrence and verifies this expression. Therefore
\[
\beta_0=1,\quad \beta_1=0,\quad
\beta_2(s)=\frac{2s^3-3s^2+s}{12},\quad
\beta_3(s)=-\frac{s^4-2s^3+s^2}{12},
\]
and \(\deg\beta_m\le\lfloor3m/2\rfloor\) for all \(m\ge2\): every factor of \(t^l\) contributes degree at most \(l+1\), with \(l\ge2\).

## 2. Theta normalization and a derivative majorant

Work in the finite-dimensional Banach algebra \(B_N=\mathbb C[z]/(z^{N+1})\) with norm \(\|\sum c_i z^i\|=\sum |c_i|\). Its norm is submultiplicative. Define
\[
\Delta(z)=\prod_{r\ge1}(1-z^r)^3,\quad
\Phi(v)=\Delta^{-1}\sum_{s\in\mathbb Z}(-1)^s z^{T_s}e^{sv}.
\]
Initially \(v\) is a complex scalar; derivatives may subsequently be evaluated at any element of \(B_N\) by their convergent Taylor series. Jacobi's triple product gives
\[
\Phi(v)=(1-e^v)\exp\left(-2\sum_{j\ge1}\frac{v^{2j}}{(2j)!}
\sum_{l\ge1}\sigma_{2j-1}(l)z^l\right),
\]
where \(\sigma_a(l)=\sum_{d\mid l}d^a\). Since
\[
\left\|\sum_{l\ge1}\sigma_{2j-1}(l)z^l\right\|
=\sum_{d\le N}d^{2j-1}\lfloor N/d\rfloor\le N^{2j},
\]
the norm of \(\Phi(v)\) is at most \(2/N\) when \(|v|\le1/(2N)\). Indeed \(|1-e^v|\le |v|e^{|v|}\le1/N\) and the exponential factor is at most \(\exp(2(\cosh(1/2)-1))<2\). Cauchy's estimate, followed by summing the Taylor series at \(\|u\|\le1/(4N)\), gives for every \(j\ge0\)
\[
\|\Phi^{(j)}(u)\|\le \frac4N j!(4N)^j .
\tag{2}
\]
Explicitly, the coefficient bound on the circle of radius \(r=1/(2N)\) gives \(\|\Phi^{(j)}(u)\|\le (2/N)j!r^{-j}(1-\|u\|/r)^{-j-1}\), which implies (2). Also \(\Phi(0)=0\), \(\Phi'(0)=-1\).

Write the left hand side of (1) divided by \(\Delta\) as
\[
H(u;t)=\sum_{m\ge0}t^m H_m(u),\qquad H_m=\beta_m(\partial_v)\Phi(v)|_{v=u}.
\]
The stated formula for \(\beta_2=T_s(2s-1)/6\), the symmetry \(s\leftrightarrow1-s\), and \(\sum(-1)^s s z^{T_s}=-\Delta\) give
\[
H_2(0)=-\frac13\frac{z\Delta'(z)}{\Delta(z)}
=\sum_{l\ge1}\sigma(l)z^l=:A(z).
\tag{3}
\]
The polynomial \(\beta_3=-T_s^2/3\) is symmetric, hence \(H_3(0)=0\). Thus the centering removes the entire cubic-order root correction. Formula (2), with the explicit polynomials, yields uniformly on \(\|u\|\le1/(4N)\)
\[
\|H_0''(u)\|\le128N,\quad
\|H_2'(u)\|\le4500N^3,\quad
\|H_3'(u)\|\le46000N^4 .
\tag{4}
\]
For example, the last two constants follow by bounding respectively \((2\Phi^{(4)}-3\Phi^{(3)}+\Phi^{(2)})/12\) and \(-(\Phi^{(5)}-2\Phi^{(4)}+\Phi^{(3)})/12\) with (2).

## 3. Uniform control of all perturbation orders

Put \(K=2^{24}\), \(0<t\le1/(KN^2)\), and \(M=\lceil\sqrt N\rceil+4\).

For \(2\le m<M\), let \(d=\lfloor3m/2\rfloor\). For each integer \(0\le s\le d\), on the complex circle \(|t|=1/(4m)\) the factors of \(\widetilde b_s\) have \(|rt|\le3/8\), and the absolutely convergent logarithm satisfies
\[
|\log\widetilde b_s(t)|
\le\frac{\sum_{r=1}^{s-1}r^2}{16m^2\cdot2(1-3/8)}
\le\frac{9m}{160}<\frac{m}{16}.
\]
The \(s=0,1\) factors are identically one. By Cauchy's estimate \(|\beta_m(s)|\le(5m)^m\). Newton interpolation of the polynomial yields
\[
\beta_m(s)=\sum_{j=0}^d c_{m,j}\binom{s}{j},
\qquad |c_{m,j}|\le2^j(5m)^m .
\]
For the operator \(\binom{\partial_v}{j}\) the sum of absolute coefficients weighted by \(x^\ell\) is \(x(x+1)\cdots(x+j-1)/j!\). Using (2), and \((\ell+r)!\le(j+r)!\) for \(\ell\le j\), gives
\[
\left\|\binom{\partial_v}{j}\Phi^{(r)}(u)\right\|
\le\frac4N\frac{(j+r)!}{j!}(4N)^r(4N+j)^j,
\qquad r=0,1.
\]
Here \(m<M\) implies \(m\le\sqrt N+4\le2\sqrt N\) for \(N\ge16\), so \(j\le3\sqrt N\le N\). Summing the geometric majorant in \(j\), and using \(10^{3/2}<32\), yields
\[
\|H_m(u)\|\le\frac8N(160m N^{3/2})^m,\quad
\|H_m'(u)\|\le32(d+1)(160m N^{3/2})^m .
\tag{5}
\]
For \(m\ge4\), \(m^4\le4^4 3^{m-4}\) because the consecutive ratios are at most \((5/4)^4<3\). Also \(m^{m-4}\le(2\sqrt N)^{m-4}\). Consequently (5) is bounded by
\[
B_m=C_0 N^5(960N^2)^{m-4},\qquad
4N(2m+1)B_m
\tag{6}
\]
respectively, where \(C_0=8\cdot160^4\cdot4^4=1342177280000\).
Since \(960N^2t<1/2\), summing (6) for \(4\le m<M\) gives at most \(2C_0N^5t^4\) and \(88C_0N^6t^4\). For the derivative use \(\sum_{l\ge0}(9+2l)2^{-l}=22\).

For \(m\ge M\) use the original finite bilateral sum rather than an increasing polynomial degree. The inverse product satisfies
\[
\|\Delta^{-1}\|\le e^{7\sqrt N}.
\tag{7}
\]
To see this take \(\rho=e^{-1/\sqrt N}\) and use nonnegative coefficients: \(\|\Delta^{-1}\|\le \rho^{-N}\Delta(\rho)^{-1}\). The logarithm of the product is at most \(3\sqrt N\sum_{l\ge1}l^{-2}<6\sqrt N\), since \(e^x-1\ge x\). For \(T_s\le N\) we have \(|s|\le2\sqrt N\); on \(|t|=1/(4\sqrt N)\), the centered logarithm has norm at most \(\sqrt N/2\). This follows by the same quadratic logarithm bound, with \(\sum r^2\le8N^{3/2}\) and \(|rt|\le1/2\), for positive and negative \(s\). Thus \(|\beta_m(s)|\le e^{\sqrt N/2}(4\sqrt N)^m\). There are at most \(5\sqrt N\) relevant \(s\), and \(\|e^{su}\|\le2\). Together with (7):
\[
\|H_m(u)\|\le10\sqrt N e^{8\sqrt N}(4\sqrt N)^m,
\quad
\|H_m'(u)\|\le20N e^{8\sqrt N}(4\sqrt N)^m.
\]
Let \(r=4\sqrt N t\le1/2\). Since \(e^8r<1\) and \(M-4\ge\sqrt N\), one has \(e^{8\sqrt N}r^{M-4}\le1\). Summing the high tail gives at most \(5120N^{5/2}t^4\le5N^5t^4\) and \(10N^6t^4\), respectively. We have therefore proved the uniform estimates
\[
\begin{aligned}
\left\|\sum_{m\ge4}t^mH_m(u)\right\|&\le(2C_0+5)N^5t^4,\\
\left\|\sum_{m\ge4}t^mH_m'(u)\right\|&\le(88C_0+10)N^6t^4 .
\end{aligned}
\tag{8}
\]
No formal truncation in perturbation order has been substituted for the true rational factors.

## 4. Root construction and error

Let \(u_*=t^2A(z)\). Since \(\|A\|\le N^2\), \(\|u_*\|\le N^2t^2\). On the ball \(\|u\|\le2N^2t^2\) we have \(\|u\|\le1/(4N)\). By (3), (4), and (8),
\[
\begin{aligned}
\|H(u_*;t)\|
&\le64N\|u_*\|^2+4500N^3t^2\|u_*\|
+46000N^4t^3\|u_*\|+(2C_0+5)N^5t^4\\
&\le 3\cdot10^{12}N^5t^4=:R .
\end{aligned}
\]
Use \(Nt\le1\). On that ball the derivative of the map \(u\mapsto u+H(u;t)\) satisfies
\[
\|1+H'(u;t)\|\le4756N^3t^2+46000N^4t^3+
(88C_0+10)N^6t^4<1/2.
\]
The final inequality follows already from replacing these three terms by \(4756/K^2,\ 46000/K^3,\ (88C_0+10)/K^4\). Also \(2R\le N^2t^2\). Hence the closed ball centered at \(u_*\) of radius \(2R\) is mapped into itself and the map is a contraction. The resulting unique fixed point solves (1) and satisfies
\[
\|u-u_*\|\le6\cdot10^{12}N^5t^4 .
\]
At \(z=0\) the equation is \(1-e^u=0\); the small ball forces constant term zero. The derivative of the normalized equation at \(z=0,u=0\) is \(-1\), so uniqueness of the formal solution modulo \(z^{N+1}\) identifies this fixed point with the normalized branch \(X_k\). This also justifies the use of the positive-integer root index rather than a general continuation of the rational coefficient functions.

Both \(e^u-1\) and \(1-e^{-u}\) differ from \(u\) by at most \(\|u\|^2\le4N^4t^4\), since \(\|u\|\le1/(4N)\). Thus their coefficients differ from those of \(t^2A(z)\) by at most \(7\cdot10^{12}N^5t^4\). The substitution \(z=y e^{-t}\) multiplies the degree-\(n\) coefficient by \(e^{-nt}>0\). Since \(\sigma(n)\ge n\), \(N/n\le16\), and \(16\cdot7\cdot10^{12}/K^2<1/2\), the relative error is less than one half. This proves the claimed bound and strict signs.

## Formal scalar checks

[EndpointWedge136.lean](../formal/EndpointWedge136.lean), blob `eba081fbab2ce1c98e3049a24badc4333517f65a`, checks the exact integer budgets in (4), (6), (8), and the final contraction and relative error inequalities with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`. The checked blob is identical to the committed file at `7ea7c5194397c1fae4d3b76ca869c8f5bcb85276`; the three principal declarations are axiom-free. This does not formalize Jacobi's triple product, the Banach-algebra estimates, or the full theorem.

## Source, novelty, and limitations

- [Wang–Zhang, *Zeros of the deformed exponential function*, Adv. Math. 332 (2018), 311–348](https://arxiv.org/abs/1709.04357), established the asymptotic expansion in inverse root index, with \(A=\sum\sigma(n)y^n\) the leading correction.
- [Kuznetsov, *On series expansions of zeros of the deformed exponential function*, arXiv:2412.02462v1, §§1–3](https://arxiv.org/html/2412.02462v1), states Sokal's Conjectures 2 and 3, proves rational coefficient formulas with positive leading polynomial coefficients for fixed degree, and investigates finite-degree largest real roots through degree 300. In particular his (17) implies positivity at each fixed \(n\) for sufficiently large \(k\). The known fixed-degree leading two terms are \(\sigma(n)/k^2-n\sigma(n)/k^3\); those are not claimed here as new.
- The new contribution is a simultaneous all-degree quadratic index cutoff, using an exact centered equation in a truncated algebra with a tail estimate valid at every perturbation order. A focused literature search on 2026-12-15 for uniform joint \(k,n\) positivity bounds located these prior results and the original conjecture descriptions but no matching uniform polynomial bound. Independent priority review is still required.
- The theorem leaves the entire region \(1\le k<2^{24}\max(n,16)^2\) for arbitrarily large degrees unresolved. It neither proves the endpoint \(k=1\) nor changes the verified original-problem count. The constant is very coarse and should not be confused with the much smaller empirical root bounds.
