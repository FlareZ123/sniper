# Eventual log-concavity throughout the exceptional ERZ row

Agent 4, 2026-12-01. Strengthens [all-order endpoint certificates](exceptional-lc-agent4.md) for Conjecture 4.6 in the exceptional class of {123,132}. We prove **strict log-concavity at every interior coefficient for all sufficiently large n**, with an analytic argument uniform in the coefficient index. No effective numerical cutoff is asserted, so the exact all-size conjecture remains open.

## 1. Parity-free coefficient representation

Use the positive formula and column generating functions from the preceding note:
\[
 b_{n,k}=\sum_r\binom r{k+2-r}\binom{n-r}k,\qquad
 G_k(z)=\frac{z^k}{(1-z)^{k+1}}F^*_{k+2}(z),
\]
where \(F^*_0=1,F^*_1=z,F^*_h=z(F^*_{h-1}+F^*_{h-2})\).
Let \(d_n=\lfloor(2n-2)/3\rfloor\) and \(\delta=2n-3k-2\). Put
\[
 a(x)=\operatorname{arsinh}(x/2),\quad f(x)=a(x)-\log(1-x^2),\quad
 g(x)=\frac{2e^{3a(x)}}{(1-x^2)\sqrt{4+x^2}} .
\]
All branches are analytic on \(|x|<1\) and real at positive x. The characteristic roots of the recurrence for \(F^*_h(x^2)\) are \(xe^{a(x)}\) and \(-xe^{-a(x)}\), with difference \(x\sqrt{4+x^2}\). Consequently
\[
 G_k(x^2)=
 \frac{x^{3k+2}}{(1-x^2)^{k+1}\sqrt{4+x^2}}
 \{e^{(k+3)a(x)}-(-1)^{k+3}e^{-(k+3)a(x)}\}.
\]
Since \(a(-x)=-a(x)\) and \(\delta\equiv k\pmod2\), the two terms in braces contribute equally to the coefficient at the desired exponent. Thus the exact identity
\[
 b_{n,k}=[x^\delta]g(x)e^{kf(x)} \tag{1}
\]
holds for \(n\ge1,0\le k\le d_n\). In particular there is no alternating parity term in the upper-edge saddle asymptotics. (The expression on the right is not being interpreted as an arbitrary positive-coefficient exponential family.)

## 2. Uniform saddle asymptotic

Let \(D=r\,d/dr\), \(a_j(r)=D^j f(r)\), \(g_j(r)=D^j g(r)\). For \(k,\delta>0\), choose the unique \(r\in(0,1)\) with \(k a_1(r)=\delta\); existence and uniqueness follow from
\[
 a_1=\frac r{\sqrt{4+r^2}}+\frac{2r^2}{1-r^2},\qquad
 a_2=\frac{4r}{(4+r^2)^{3/2}}+\frac{4r^2}{(1-r^2)^2}>0 .
\]
Set \(h=1-r\), \(M=kr\), \(K=ka_2(r)\). Uniformly over \(0<r<1\),
\[
 K\asymp M/h^2,\qquad a_1+3\asymp 1/h,\qquad
 M\asymp\min(k,\delta). \tag{2}
\]
Here and below the implicit constants are absolute (or depend only on a fixed derivative order). For \(r\le1/2\), \(a_1\asymp r\); for \(r\ge1/2\), \(a_1\) is bounded away from zero, proving the last equivalence. The first two follow from the displayed formulas.

We claim that as \(M\to\infty\), uniformly in r,
\[
 b_{n,k}=\frac{g(r)e^{kf(r)}}{r^\delta\sqrt{2\pi K}}\,
 \bigl(1+E(k,r)+O(M^{-2})\bigr), \tag{3}
\]
where
\[
 E=-\frac{g_2}{2g K}
    +\frac{k a_4}{8K^2}
    +\frac{k a_3g_1}{2g K^2}
    -\frac{5k^2a_3^2}{24K^3}. \tag{4}
\]
In particular \(E=O(M^{-1})\).

### Derivative bounds and minor arcs

On a complex theta disk \(|\theta|\le c h\) for a sufficiently small absolute c, \(f(re^{i\theta})\) and \(g(re^{i\theta})\) are analytic. For each fixed \(j\ge1\), their j-th theta derivatives are bounded respectively by \(C_j r/h^j\) and \(C_j g(r)/h^j\) on a smaller such disk. To see the first bound, for \(r\le1/2\) take a small fixed-radius theta disk and use \(f(z)=O(r)\) there with Cauchy estimates. For \(r\ge1/2\), the arcsinh part and \(\log(1+z)\) have bounded derivatives on these disks. For \(-\log(1-z)\), every positive-order derivative is a rational function with denominator a power of \(1-z\) of order at most j, and \(|1-re^{i\theta}|\asymp h\). For g the explicit formula gives \(|g(re^{i\theta})|=O(g(r))\) throughout the larger disk, and Cauchy gives the derivative bounds.

For real theta we have the global angular estimate
\[
 \Re\{a(r)-a(re^{i\theta})\}\ge c_0r(1-\cos\theta) \tag{5}
\]
with some absolute \(c_0>0\). Indeed write \(a(re^{i\theta})=u+iv\) and \(A=a(r)>0\). Then
\(\sinh^2u+\sin^2v=r^2/4\), so \(|u|\le A\). By continuity of the analytic inverse, \(|v|<\pi/2\), hence \(u\) has the sign of \(\cos\theta\). If \(\cos\theta<0\), the gap is at least \(A\asymp r\), as required. Otherwise
\[
 \sinh^2 A-\sinh^2 u=\sin^2v
 =\frac{r^2\sin^2\theta}{4\cosh^2u}
 \ge \frac{r^2\sin^2\theta}{5}.
\]
The mean value bound for the left side is \(C r(A-u)\). Since \(\sin^2\theta\ge1-\cos\theta\) in this case, (5) follows.

The modulus of the exponential in the Cauchy integral, after division by its value at r, is therefore bounded by
\[
 e^{-c_0 kr(1-\cos\theta)}
 \left(1+\frac{4r^2\sin^2\theta}{(1-r^2)^2}\right)^{-k/2}. \tag{6}
\]
Also \(|g(re^{i\theta})|/g(r)\le C\) from (5), the identical denominator inequality, and \(|4+r^2e^{2i\theta}|\ge3\).

We record why (6) makes the error estimates genuinely uniform, including \(r\to1\). If \(r\le1/2\), it is bounded by \(\exp(-cM\theta^2)\) on \([-\pi,\pi]\) and \(K\asymp M\). For \(r\ge1/2\), put \(d=\mathrm{dist}(\theta,\pi\mathbb Z)\le\pi/2\). The second factor in (6) is bounded by \((1+c d^2/h^2)^{-k/2}\). On \(d/h\le1\) this gives a Gaussian bound \(\exp(-c'k d^2/h^2)\). On \(d/h\ge1\), its integral is at most \(C h e^{-c'' k}\): split the exponent into two halves, bound one by \((1+c)^{-k/4}\), and integrate the other after scaling by h (the latter integral is bounded for \(k\ge8\)). Near \(\pm\pi\), the first factor in (6) is additionally \(\exp(-c'''k)\), since \(r\ge1/2\). The total integral outside \(|\theta|\le M^{1/20}/\sqrt K\) is thus
\[
 O(K^{-1/2} e^{-c M^{1/10}})
\]
uniformly; in particular this bound does not lose a factor \(1/h\) at the pole. Constants can be decreased to absorb polynomial factors.

### Major arc expansion

By Cauchy's formula and \(\delta=ka_1(r)\), set \(v=\sqrt K\,\theta\). On the major arc \(|v|\le M^{1/20}\), (2) and the derivative bounds yield
\[
 k\{f(re^{i\theta})-f(r)-ia_1\theta\}
 =-\frac{v^2}{2}
  -\frac{i k a_3 v^3}{6 K^{3/2}}
  +\frac{k a_4 v^4}{24 K^2}
  +\frac{i k a_5 v^5}{120 K^{5/2}}
  +O(M^{-2}|v|^6).
\]
Here the successive coefficients after the Gaussian have sizes \(O(M^{-1/2}),O(M^{-1}),O(M^{-3/2})\). The normalized amplitude has expansion
\[
 \frac{g(re^{i\theta})}{g(r)}
 =1+\frac{i g_1 v}{g\sqrt K}
   -\frac{g_2 v^2}{2g K}
   -\frac{i g_3 v^3}{6g K^{3/2}}
   +O(M^{-2}|v|^4).
\]
Its successive nonconstant coefficients have the same size hierarchy. Expand the first exponential after removing \(e^{-v^2/2}\), retaining terms of orders \(M^{-1/2},M^{-1},M^{-3/2}\), and multiply by the amplitude expansion. The error is \(O(M^{-2})\) times a fixed polynomial in \(|v|\), because the non-Gaussian exponent is uniformly \(o(1)\) on the chosen arc and the exponential Taylor remainder of fourth order has that bound. The terms of orders \(M^{-1/2}\) and \(M^{-3/2}\) are odd and integrate to zero on the symmetric interval. At order \(M^{-1}\), the even terms are
\[
 -\frac{g_2v^2}{2gK}+\frac{k a_4 v^4}{24K^2}
 +\frac{k a_3 g_1 v^4}{6g K^2}
 -\frac{k^2 a_3^2 v^6}{72K^3}.
\]
Gaussian moments \(1,3,15\) at degrees 2,4,6 give (4). Extending the Gaussian integrals to the whole line has superpolynomially small error, and the minor arcs were already controlled. This proves (3).

## 3. Uniform strict log-concavity in the divergent middle

Let n be fixed and extend k to a positive real variable with \(\delta=2n-3k-2>0\), using the same real saddle r(k). Define
\[
 \Phi(k)=kf(r)-\delta\log r,\quad
 P(k)=\log g(r)-\tfrac12\log(2\pi k a_2(r)).
\]
From (3), for integral k and large M,
\[
 \log b_{n,k}=\Phi(k)+P(k)+E(k,r(k))+O(M^{-2}). \tag{7}
\]
Put \(s=\log r\), where primes now denote differentiation in k along this fixed-n curve. Implicit differentiation of \(ka_1=\delta\) gives
\[
 s'=-\frac{a_1+3}{ka_2},\qquad
 \Phi'=f(r)+3\log r,\qquad
 \Phi''=-\frac{(a_1+3)^2}{ka_2}. \tag{8}
\]
By (2), \(-\Phi''\asymp M^{-1}\), \(|s'|\le Ch/M\). Also
\[
 \frac{s''}{s'}=-\frac2k-\frac{a_3}{a_2}s',
\]
obtained by differentiating the logarithm of \(-s'\). The derivative bounds of §2 imply \(|a_3/a_2|\le C/h\), hence \(|s''|\le Ch/M^2\). Moreover \(M'=r+kr s'\) is bounded by an absolute constant, and \(|h'|/h=|rs'|/h\le C/k\). Thus M at k±1 is comparable to M at k for large M.

For both \(u=g\) and \(u=a_2\), \(|D\log u|\le C/h\), \(|D^2\log u|\le C/h^2\). For \(g\) use the explicit positive formula and derivative bounds; for \(a_2\) use \(Da_2=a_3,D^2a_2=a_4\), its positivity, and (2). Therefore \(P''=O(M^{-2})\). Write \(E=k^{-1}H(r)\) using (4). Each of the four summands in H is \(O(1/r)\) and its D derivative is \(O(1/(rh))\), by the same derivative estimates and \(a_2\asymp r/h^2\). Hence \(E'=O(M^{-2})\). Finally the logarithmic derivative of \(-\Phi''\) is
\[
 \frac{2a_2s'}{a_1+3}-\frac1k-\frac{a_3s'}{a_2}
 =-\frac3k-\frac{a_3s'}{a_2}=O(M^{-1}),
\]
so \(\Phi'''=O(M^{-2})\).

Apply central finite differences to (7), at interior integral k with M large. The two neighbors have positive k and delta and comparable M. Taylor's integral identity for the second finite difference of a twice differentiable function, plus the bound on \(\Phi'''\), gives
\[
 \log\frac{b_{n,k}^2}{b_{n,k-1}b_{n,k+1}}
 =\frac{(a_1(r)+3)^2}{k a_2(r)}+O(M^{-2}). \tag{9}
\]
The \(P,E\) and remainder contributions are \(O(M^{-2})\), as just shown (for E a first-difference bound suffices). The leading term is positive and bounded below by \(c/M\). Thus there is an absolute \(M_0\) such that every interior coefficient with \(M\ge M_0\) satisfies strict log-concavity, uniformly in n.

Since \(M\asymp\min(k,\delta)\), (9) holds and implies strictness along **every** sequence of indices with \(k\to\infty\) and \(d_n-k\to\infty\). It also describes the curvature at both approaching edges, not merely in a compact density interval.

## 4. Consequence for the full row

For each fixed lower index \(k\ge1\), strict log-concavity holds eventually by the polynomial leading-coefficient calculation in [the endpoint note](exceptional-lc-agent4.md). For each fixed upper distance \(d_n-k\ge1\), the same holds by the slack-polynomial leading term there, separately on all three residue classes of n. These leading terms are strictly positive in every case.

If there were arbitrarily large n with an interior counterexample, take a sequence of such n and indices. Either the minimum of the two edge distances is unbounded on a subsequence, contradicting (9), or there is a subsequence at one fixed edge distance, contradicting its eventual strictness. This proves the claimed all-row eventual strict log-concavity.

The uniform argument also implies that only finitely many indices and sizes could violate the conjecture. But the constants in the estimates have not been made numerical; thus neither the earlier n<=3000 finite check nor the all-order k<=150 and upper-distance<=60 certificates yet close the finite remainder. No verified original-solution count increment. An explicit sharp saddle-error bound or a purely discrete argument could settle the exact all-size statement.
