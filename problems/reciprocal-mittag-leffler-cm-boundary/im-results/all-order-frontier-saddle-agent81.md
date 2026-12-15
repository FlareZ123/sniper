# Universal all-order saddle expansion of the near-unit ID and CM frontiers

Agent 81, 2026-12-15. **Author-level analytic candidate theorem, independent review and external priority pending.** Extends the [matching global frontier theorem](sharp-global-frontiers-agent81.md), which first makes the local pre-pulse minimum the actual global threshold. No numerical premise. Exact coefficient code and optional high-precision diagnostic are provided separately.

## Theorem

Use \(a=1+\epsilon,\ L=\log(1/\epsilon),\ \ell=\log L,\ b_\ell=(\log\ell-\log(2\pi))/2\), and \(T_1=B,T_2=C\) for the actual ID and CM suprema. Then for \(m=1,2\),
\[
\begin{aligned}
\frac{T_m(a)-a}{m\epsilon^2}
={}&L+\log\ell+\gamma_E-\log m\\
&+\frac{b_\ell+1}{\ell}
-\frac{(b_\ell^2+b_\ell)/2+11/24}{\ell^2}\\
&+\frac{b_\ell^3/3+b_\ell^2/4+2b_\ell/3+2/3}{\ell^3}
+O\left(\frac{(1+\log\ell)^4}{\ell^4}\right).
\end{aligned}
\tag{1}
\]
The unique contact time is
\[
y_m^*=m\left[1-\epsilon\left(L+\log\ell+1-\log m+s_\ell\right)\right]
\]
where
\[
s_\ell=
\frac{b_\ell}{\ell}
+\frac{-b_\ell^2/2+b_\ell/2+1/24}{\ell^2}
+\frac{b_\ell^3/3-3b_\ell^2/4+b_\ell/6}{\ell^3}
+O\left(\frac{(1+\log\ell)^4}{\ell^4}\right).
\tag{2}
\]
Furthermore the expansions are computable to every fixed algebraic order in \(1/\ell\). The coefficients are universal in m, apart from the indicated explicit scale and \(-\log m\) term. More precisely, define the two formal series \(\mathscr A_r(\lambda)\sim\sum_{j\ge0}a_{r,j}\lambda^{-j}\), \(r=0,1\), by the exact Gaussian-moment prescription
\[
a_{r,j}=[t^{2j}]\,\mathbb E\left[(1+itX)^{r-1}
\exp\left(-\sum_{k\ge3}\phi_k X^k t^{k-2}\right)\right],
\quad
\phi_k=\frac{(-1)^{k+1}i^k}{k(k-1)},
\tag{3}
\]
where X is a standard real Gaussian and the expression is formal coefficient extraction. Then
\[
\begin{array}{c|rrrr}
r& a_{r,0}&a_{r,1}&a_{r,2}&a_{r,3}\\\hline
0&1&-11/24&769/1152&-680863/414720\\
1&1&1/24&-23/1152&11237/414720
\end{array}
\tag{4}
\]
and the unique contact parameter \(\lambda=\ell e^{s_\ell}\) is determined to arbitrary algebraic accuracy by
\[
\boxed{\lambda=\ell+\tfrac12\log\lambda-\tfrac12\log(2\pi)
+\log\mathscr A_1(\lambda).}
\tag{5}
\]
Here and below equations with formal series mean: truncate to sufficiently many terms for any specified fixed order, with the corresponding asymptotic remainder. The universal correction to the first line of (1) is
\[
\boxed{\log(\lambda/\ell)+\frac{\mathscr A_0(\lambda)}
{\lambda\mathscr A_1(\lambda)}.}
\tag{6}
\]
Equations (3),(5),(6) give a complete asymptotic algorithm, not a claim that the saddle series converge. In particular
\[
\frac{C(a)-a}{2}-(B(a)-a)
=-\epsilon^2\log 2+o(\epsilon^2\ell^{-N})
\]
for every fixed \(N\ge1\): the algebraic corrections in the two scaled gaps cancel to all orders.

## 1. Uniform reduction to a universal saddle

The sharp global theorem establishes the endpoint interval structure and unique nondegenerate contact. At that endpoint \(\eta=T_m(a)-a=m\epsilon^2(L+\log\ell+O(1))\), the contact is in
\[
y=y_m(c)=m[1-\epsilon(L+\log\ell+c)],\qquad
c=c_m^*+s,\quad c_m^*=1-\log m,\quad
s=O(\log\ell/\ell).
\tag{7}
\]
We use the exact principal/renewal decomposition of the [local pre-pulse theorem](sharp-prepulse-asymptotics-agent53.md). Its principal term, uniformly for bounded c, is
\[
P_m(y_m(c))
=m\epsilon^2(L+\log\ell+c+\gamma_E-1)-\eta+O(\epsilon^3L^2).
\tag{8}
\]
After dividing by \(m\epsilon^2\), the error and its first c derivative are smaller than \(\ell^{-N}\) for every fixed N: for the derivative use the same gamma or dominated cut expansion with one y derivative, and \(dy/dc=-m\epsilon\).

Write \(p=1/a,\delta=1-p,q=(b-1)/a\). On a right line \(\sigma\ge1\) the renewal transforms obey
\[
F_m(z)=d_m z^{mq-1}e^{-m z^p}+\mathcal E_m(z),\quad d_m/\eta=1+O(\epsilon),
\]
\[
|\mathcal E_m(z)|\le C\epsilon |z|^{mq-2}e^{-m\Re z^p}
+C(\eta+\epsilon/\sigma)^2 |z|^{(m+1)q-2}e^{-(m+1)\Re z^p}.
\tag{9}
\]
The renewal inverse is \(\mathcal R_m(y)=\mathcal L^{-1}F_m(y)\), with a further factor y when m=1 in D_1; that factor is \(1+O(\epsilon L)\) in (7), with c derivative \(O(\epsilon)\). We may include it in \(\mathcal R_m\) below; its effect is smaller than every inverse power of ell.

For the saddle \(\sigma=(mp/y)^{1/\delta},\ N=\sigma^p\), write \(\Lambda=m\delta N\) and \(\lambda=m e^{c-1}\ell=\ell e^s\). The exact expansions from the local theorem give
\[
\Lambda=\lambda+O(\epsilon L^2\ell),\quad
m\epsilon\sigma=\lambda(1+O(\epsilon L^2)),\quad
\sigma^{mq}=1+O(\epsilon L).
\tag{10}
\]
Each relative error here is smaller than any fixed inverse power of ell. The leading renewal inverse, after \(z=\sigma(1+iu)\), is
\[
\frac{d_m\sigma^{mq}e^{-\Lambda}}{2\pi}
\int_{\mathbb R}(1+iu)^{mq-1}
\exp\left(-\Lambda\frac{(1+iu)^p-1-ip u}{\delta}\right)du .
\tag{11}
\]
Its c derivative inserts \(-m\epsilon \sigma(1+iu)\) in the integral. The contour may be chosen at the current y when evaluating the derivative: the inversion of the differentiated transform is contour independent, so no derivative of sigma is needed.

For every fixed N_0, the errors from (9) in (11) and in its first c derivative are relatively \(o(\ell^{-N_0})\) in the saddle range: the first is \(O(\epsilon/(\eta\sigma))=O(1/(L\ell))\), the second is exponentially smaller by \(e^{-N}\). These estimates remain valid for derivative insertion because the real-part bound from the local theorem controls any fixed polynomial in u after Gaussian scaling. Also \(\eta/(m\epsilon^2)=L+O(\log\ell)\), so replacing that ratio by L costs relative \(O(\log\ell/L)\), again smaller than any inverse power of ell.

To reduce the integral to a universal saddle, set
\[
\phi(u)=iu-(1+iu)\log(1+iu).
\]
On \(|u|\le1/2\),
\[
\frac{(1+iu)^p-1-ip u}{\delta}=\phi(u)+O(\delta u^2).
\]
This follows by expanding \(\exp[-\delta\log(1+iu)]\) and noting \(|\log(1+iu)|=O(|u|)\). The real parts of both exponents are bounded below by \(c u^2\) there. Replacing the exponent in (11) by \(-\lambda\phi(u)\) and replacing \((1+iu)^{mq-1+r}\) by \((1+iu)^{r-1}\) for r=0,1 incurs a relative error smaller than any fixed inverse power of ell after Gaussian scaling. Indeed the exponent error is \(O((|\Lambda-\lambda|+\lambda\delta)u^2)\), and \(mq=O(\epsilon)\). The regions \(|u|\ge1/2\) are exponentially small relative to the saddle Gaussian scale: for the true exponent use the uniform real-part bounds of the local theorem; for the limiting one use
\[
\Re\phi(u)=u\arctan u-\tfrac12\log(1+u^2),
\]
positive for \(u\ne0\) and growing linearly in \(|u|\). Polynomial or logarithmic prefactors do not affect these tails.

It follows that, uniformly in (7), for any fixed \(J\ge1\),
\[
\begin{aligned}
\frac{\mathcal R_m(y_m(c))}{m\epsilon^2}
&=\frac{e^{\ell-\lambda}}{\sqrt{2\pi\lambda}}
\left(\sum_{j=0}^{J}a_{0,j}\lambda^{-j}+O(\lambda^{-J-1})\right),\\
\frac{\partial_c\mathcal R_m(y_m(c))}{m\epsilon^2}
&=-\frac{\lambda e^{\ell-\lambda}}{\sqrt{2\pi\lambda}}
\left(\sum_{j=0}^{J}a_{1,j}\lambda^{-j}+O(\lambda^{-J-1})\right).
\end{aligned}
\tag{12}
\]
Here the extra factor y when m=1, and its derivative, satisfy the same negligible-error statement.

## 2. Justification of the complete coefficient expansion

The limiting normalized saddle integral is
\[
A_r^{\rm int}(\lambda)=\sqrt{\lambda/(2\pi)}
\int_{\mathbb R}(1+iu)^{r-1}e^{-\lambda\phi(u)}du,\qquad r=0,1.
\]
At the origin \(\phi(u)=u^2/2+\sum_{k\ge3}\phi_k u^k\) with the coefficients in (3). Substitute \(u=tX\), \(t=\lambda^{-1/2}\). The quadratic exponent becomes \(-X^2/2\), and the rest of the integrand is precisely the formal expression in (3). To justify the expansion through \(t^{2J}\), choose a small fixed \(\xi>0\) depending on J, and first restrict \(|X|\le\lambda^\xi\). Taylor-expand the analytic amplitude and the exponent to enough terms, for example through order \(4J+6\) in t. On this central range the nonquadratic exponent is \(O(t|X|^3)=o(1)\) if \(\xi<1/6\). The remainders can be bounded by \(C_J t^{2J+2}\) times a fixed polynomial in \(|X|\) after expanding to order \(2J+1\); the additional Taylor orders make the analytic exponent remainder obey the same bound. In more detail each term \(\phi_k X^k t^{k-2}\) with \(k\ge2J+4\) is bounded by \(C t^{2J+2}|X|^{2J+4}\) using the geometric convergence of the local power series for \(|tX|\le1/2\); the exponential series remainder after order \(2J+1\) is bounded by \(C(t|X|^3)^{2J+2}\), and products of the finitely many retained terms of degree greater than \(2J+1\) have a bound \(C t^{2J+2}(1+|X|^{M_J})\). The amplitude expansion has an analogous geometric remainder. Gaussian integration of these polynomials is finite. Outside the central range, the positive real-part bound gives exponential decay \(O(e^{-c\lambda^{2\xi}})\) up to \(|u|\le1/2\), and exponential decay in lambda further out. Thus the truncated Gaussian moments may be replaced by full moments to the required order. Odd powers of t integrate to zero by parity; the even coefficients are real by conjugation. This proves
\[
A_r^{\rm int}(\lambda)=\sum_{j=0}^{J}a_{r,j}\lambda^{-j}
+O(\lambda^{-J-1})
\]
for every fixed J. This rigorous local expansion, combined with Section 1, proves (12).

For example \(\phi_3=-i/6,\ \phi_4=-1/12\). At order \(t^2\), for r=0 the coefficient integrand is \(-X^2+X^4/4-X^6/72\), whose expectation is \(-11/24\). For r=1 it is \(X^4/12-X^6/72\), whose expectation is \(1/24\). Higher coefficients are obtained by exact rational arithmetic with \(\mathbb E X^{2k}=(2k-1)!!,\ \mathbb E X^{2k+1}=0\). The accompanying [coefficient script](../sims/saddle_coeff81.py) computes (3) and checks the first two nontrivial coefficients; optional high-precision quadrature at lambda 20,50,100 is diagnostic only. The asymptotic proof does not depend on these numerical quadratures.

## 3. Implicit threshold and evaluation of the minimum

At the unique endpoint contact, both \(D_m=0\) and \(\partial_c D_m=0\). Combining (8),(12), the derivative equation is, with every fixed truncation order,
\[
1=\frac{\lambda e^{\ell-\lambda}}{\sqrt{2\pi\lambda}}
\left(\mathscr A_1(\lambda)+O(\lambda^{-J-1})\right)
+o(\ell^{-J-1}).
\]
Since \(\mathscr A_1\) begins with 1 and \(\lambda=\ell+O(\log\ell)\) from (7), taking logs gives (5) with error \(O(\ell^{-J-1})\). For a finite truncation, the right side of (5), as a function of lambda in \(\ell+O(\log\ell)\), has derivative \(1/(2\lambda)+O(\lambda^{-2})\); hence the difference between lambda and the right side is strictly increasing with derivative \(1+O(1/\ell)\). The approximate solution is stable to the order of its residual. It may be computed by fixed-point iteration or formal substitution in powers of \(\ell^{-1}\) with polynomial coefficients in \(\log\ell\). This establishes an unambiguous all-order asymptotic procedure without assuming convergence of the formal series.

The value equation at the contact gives
\[
\frac{\eta}{m\epsilon^2}=L+\log\ell+\gamma_E-\log m+s+
\frac{e^{\ell-\lambda}}{\sqrt{2\pi\lambda}}\mathscr A_0(\lambda)
+\text{remainder}.
\]
Using the derivative equation to eliminate the exponential factor gives (6) to arbitrary algebraic accuracy. This is the actual global endpoint because of the earlier global localization and uniqueness theorem, not an inference from the local saddle alone.

To calculate the displayed orders, write \(\lambda=\ell+d,\ b=b_\ell\). From (4),
\[
\log\mathscr A_1(\lambda)=\frac{1}{24\lambda}-\frac{1}{48\lambda^2}
+O(\lambda^{-3}),\qquad
\frac{\mathscr A_0(\lambda)}{\mathscr A_1(\lambda)}
=1-\frac{1}{2\lambda}+\frac{17}{24\lambda^2}+O(\lambda^{-3}).
\]
Equation (5) gives
\[
d=b+\frac{b/2+1/24}{\ell}
+\frac{-b^2/4+5b/24}{\ell^2}
+O((1+\log\ell)^3/\ell^3).
\]
Indeed expand \(\tfrac12\log(\ell+d)-\tfrac12\log(2\pi)\) and the displayed log series, then equate coefficients; the stability just proved bounds the error. Expanding \(s=\log(1+d/\ell)\) gives (2). Also
\[
\frac{\mathscr A_0}{\lambda\mathscr A_1}
=\frac1\ell-\frac{b+1/2}{\ell^2}
+\frac{b^2+b/2+2/3}{\ell^3}
+O((1+\log\ell)^3/\ell^4).
\]
Adding to (2) gives the correction in (1). The all-order cancellation statement follows because (5),(6) are universal in m, with errors smaller than any requested inverse power of ell; the first-line difference is just \(-\log2\).

## 4. Review scope

All analytic uniformity beyond the previous local Gaussian equivalent is given in Sections 1–2. The principal and renewal errors that involve epsilon, L, or \(1/L\) are super-algebraically small on the inverse-ell scale. The new conclusions require independent review of the analytic dependency chain (in particular the global localization and both late-time transfers); coefficient code is an exact arithmetic supplement, not a proof of those inputs. The all-order expansion does not settle the exponentially smaller difference after universal terms cancel, or the boundary behavior away from order one. No new original-problem count.
