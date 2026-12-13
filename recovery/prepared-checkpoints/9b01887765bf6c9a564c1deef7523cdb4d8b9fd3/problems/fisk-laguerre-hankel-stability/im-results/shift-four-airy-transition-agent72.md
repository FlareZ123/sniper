# Airy-transition theorem for the shift-four group delay

Agent 72, issue #4853. New partial theorem, 2026-12-12. This is not a full shift-four stability proof.

## Statement

Use the notation of [A103's shift-four reduction](shift-four-deletion-agent103.md), [A16's deficit kernel](shift-four-group-delay-agent16.md), and [A110's moment identities](shift-four-moments-logderivative-agent110.md). Let \(B=N(N+1)\), \(s=y^{-2}\), \(A_N=r^3g''\), \(L_N(y)=\Re(A_N'(iy)/A_N(iy))\). In particular \(0\le L_N\le3/2\) by A103 and A16. Set
\[
 \epsilon=B^{-1/3},\qquad \lambda=\epsilon^{-1}\log(4B/y^2),\qquad
 s=\epsilon^3 e^{\epsilon\lambda}/4.
\]
There exists \(N_0\) such that, for every \(N\ge N_0\) and every \(y>0\) with \(|\lambda|\le16\),
\[
 L_N'(y)<0,\quad L_N+yL_N'<3/2,\quad
 \Re\{1-(xA_N'/A_N)'/3\}_{x=iy}>1/2.
\]
The same positivity at negative frequencies follows by conjugation. This proves an entire turning-frequency strip of growing degrees (not just a finite collection of samples). The cutoff in this first theorem is non-effective; the finite-degree gap and both unbounded scaled tails remain open. No original-problem counter increment.

## Compact moment convergence

The known reverse-Bessel modulus polynomial is
\[
 P_N(s)=\sum_{k=0}^N \binom{2k}{k}\frac{(N+k)!}{(N-k)!}s^k .
\]
Write \(H_N(\lambda)=\sqrt\epsilon P_N(s)\). Then on each compact interval in the real \(\lambda\) line, \(H_N\) and each fixed number of its derivatives converge uniformly to the corresponding derivatives of
\[
 H(\lambda)=\frac{1}{\sqrt\pi}\int_0^\infty t^{-1/2}\exp(\lambda t-t^3/3)\,dt .
\]
Indeed the summands of \(H_N\), with \(t=\epsilon k\), are
\[
 \sqrt\epsilon c_k e^{\lambda t}
 \prod_{j=0}^{k-1}(1-\epsilon^3 j(j+1)),\quad
 c_k=4^{-k}\binom{2k}{k}.
\]
The elementary recurrence gives \(c_k\le(k+1)^{-1/2}\) (square the one-step inequality), and Stirling gives \(\sqrt{k}c_k\to1/\sqrt\pi\). For \(k\le N\) all factors are positive and their product is at most \(\exp(-(t^3-\epsilon^2t)/3)\), using \(\sum_{j<k}j(j+1)=(k^3-k)/3\). On \(0<\delta\le t\le T<\infty\), the logarithmic product is \(-t^3/3+O_T(\epsilon)\), since the sum of squares of the subtracted terms is \(O_T(\epsilon)\). Differentiation \(j\) times in \(\lambda\) simply multiplies the summands by \(t^j\). On \(|\lambda|\le M\), the tail is bounded by the Riemann sum of \(t^{j-1/2}e^{(M+1)t-t^3/3}\), integrably and uniformly small as \(T\to\infty\); near zero use \(\epsilon\sum_{1\le k\le\delta/\epsilon}(\epsilon k)^{-1/2}\le2\sqrt\delta\) and the separate \(k=0\) mass \(\sqrt\epsilon\). This proves the claimed uniform convergence by the compact Riemann sum argument. It also proves convergence of pair sums for continuous kernels of polynomial growth, by the same truncation and integrable domination.

## Limiting group delay and its nonvanishing denominator

Set \(\theta=s\,d/ds\), \(a=\theta\log P_N,\ b=\theta a,\ c=\theta b,\ u=1/P_N\), temporarily using finite-N variables. The exact identities in the cited reductions give
\[
 g(iy)=a+iy(1+u)/2,\qquad
 g''(iy)=-2s(b+2c)-i\sqrt{s}\,u(a+2a^2-2b).
\]
Since \(\theta=\epsilon^{-1}d/d\lambda\), let \(a_*=\epsilon a=(\log H_N)'\), \(b_*=\epsilon^2 b\), \(c_*=\epsilon^3 c\) (primes in this paragraph mean \(\lambda\)-derivatives). Write
\[
 q_N=g''(iy)=-e^{\epsilon\lambda}(\epsilon b_*/2+c_*)
 -i e^{\epsilon\lambda/2}H_N^{-1}(\epsilon a_*/2+a_*^2-b_*).
\]
This converges with two derivatives on each compact interval to \(q=-c-iC(A^2-b)\), where now \(A=H'/H,\ b=A',\ c=b',\ C=1/H\) denote limit quantities. Also \(d\lambda/dy=-\sqrt\epsilon e^{\epsilon\lambda/2}\), hence \(g'''=i\sqrt\epsilon e^{\epsilon\lambda/2}q_N'\). Since \(2\Re(r'/r)=1-u\), the scaled deficit is
\[
 D_N(\lambda)=\frac{3-2L_N}{\sqrt\epsilon}
 =\frac3{H_N}+2e^{\epsilon\lambda/2}\Im(q_N'/q_N).
\]

In fact \(q(\lambda)\ne0\) for every finite real \(\lambda\). This follows from A16's exact pair kernel without an assumption about Airy zeros. Put \(G=s^{3N}|A_N(iy)|^2=P_N^3|q_N|^2\), \(E=G(3-2L_N)\). With \(p_k=[s^k]P_N\), the formula for E is
\[
 E=2s\sum_{i,j\ge0,\ i+j>0}
 \frac{ij}{i+j}[2(i-j)^2+i+j+1]p_i s^i p_j s^j .
\]
(The zero terms with \(i=0\) or \(j=0\) allow the displayed domain.) Under \(t=\epsilon i,\ v=\epsilon j\), the first kernel in \(\epsilon E\) tends to \(tv(t-v)^2/(t+v)\), the remaining part has multiplier \((\epsilon/2)e^{\epsilon\lambda}tv(1+\epsilon/(t+v))\) and tends to zero. Extend kernels by zero at \((0,0)\). Uniform integrable domination from the preceding proof gives
\[
 \epsilon E \longrightarrow \iint_{(0,\infty)^2}
 \frac{tv(t-v)^2}{t+v}\rho_\lambda(t)\rho_\lambda(v)\,dt\,dv>0,
 \qquad
 \rho_\lambda(t)=\pi^{-1/2}t^{-1/2}e^{\lambda t-t^3/3}.
\]
But exactly
\[
 \epsilon E=H_N^3\{(3/H_N)|q_N|^2+
       2e^{\epsilon\lambda/2}\Im(q_N'\overline{q_N})\}.
\]
The limit is zero if \(q=0\), contradiction. Thus \(D_N\to D=3C+2\Im(q'/q)\) in \(C^1\) on each compact interval.

## A rational differential system

Integration of the derivative of \(t^{1/2}e^{\lambda t-t^3/3}\) gives \(H'''=\lambda H'+H/2\). Consequently \(HH''-(H')^2/2-\lambda H^2/2\) is constant. Rescale \(t\) by \(|\lambda|^{-1}\) as \(\lambda\to-\infty\); dominated convergence and elementary gamma integrals give \(H\sim|\lambda|^{-1/2}\), \(H'\sim|\lambda|^{-3/2}/2\), \(H''\sim3|\lambda|^{-5/2}/4\). The constant is \(1/2\).

Let \(w=C^2\), \(R=A+iC\). Then
\[
 b=(\lambda-A^2+w)/2,\quad
 c=1/2-A(b+w),\quad w'=-2Aw,\qquad R'=(\lambda-R^2)/2.
\]
In particular \(A'=b>0\) since b is a variance. With \(e=A^2-b\), we have \(R''=c+iCe=-q\), and \(R'''=-(R')^2-RR''\). Direct multiplication gives
\[
 D= C K/T,\quad T=c^2+w e^2,\quad
 K=T+4Abc+2e(b^2-A^2w).
\]
Therefore
\[
 D'/C=\{(K'-AK)T-KT'\}/T^2 .
\]
All derivatives on the right can be eliminated using \(A'=b,b'=c,e'=2Ab-c,c'=-b(b+w)-A(c-2Aw),w'=-2Aw\).

## Exact compact certificate

Run the standard-library Python checker [shift_four_airy72.py](../sims/shift_four_airy72.py), blob b52e987b525f3befeead2308927d0ba5e01fab1c, with its default options and assertions enabled. It proves \(D'/C<-1/25000\) throughout \([-16,16]\). No numerical library or floating-point rounding is used for any inequality (floating-point formatting and timing only).

For reproducibility, the analytic enclosures are as follows. Write \(I=\int_0^\infty e^{\lambda x^2-x^6/3}dx\), so \(H=2I/\sqrt\pi\). At zero the first three moments of I are integrated on \([0,3]\) by the Taylor polynomial through degree 1200 in \(-x^6/3\). The absolute error is bounded by the integral of the next term by Taylor's theorem. For \(j=0,1,2\), the integral of \(x^{2j}\) times the exponential on \([3,\infty)\) is at most \(3^{2j+1}(3/8)^{243}/(1458-2j)\): use \(x=3t\), \(t^6\ge1+6(t-1)\), \(t^{2j}\le e^{2j(t-1)}\), and \(e>8/3\). Pi is enclosed by Machin's identity with alternating-series errors. With \(x=\lambda/16\), the series coefficients of I satisfy
\[
 c_{n+3}=16^3(n+1/2)c_n/((n+1)(n+2)(n+3)).
\]
For derivative j up to 3, the stride-three ratio in the series in x at index \(k\ge320\) is at most \(16^3(j+1)/(k+1)^2<1/2\). The tail on \(|x|\le1\) is bounded by twice the sum of the first three omitted absolute coefficients, enclosing evaluation through degree 319. All series coefficients are enclosed individually at 256-bit dyadic precision.

On each closed dyadic subinterval, I and its first three derivatives increase, A increases and w decreases. Endpoint enclosures therefore give interval enclosures for these quantities. The checker intersects the resulting moment formulas for b,c with the exact differential system and the mean-value bounds from both endpoints, and evaluates the rational expression above using outward-rounded integer interval operations. A box is accepted only with \(T>0\) and a strictly negative upper bound. Failed boxes are bisected; the final worst upper bound is also checked against \(-1/25000\). Recorded run: PASS 2594 boxes, maximum bisection depth 12, worst upper dyadic numerator
\[
 -5078384452577553915059779723850164535806441493808691587304540764286529018
\]
over \(2^{256}\) (approximately \(-4.3858\cdot10^{-5}\)). The finite certificate verifies a continuum inequality, not a sampled plot.

Since C is positive and continuous on the compact interval, the result puts \(D'\) uniformly strictly below zero. By the established uniform \(C^1\) convergence, \(D_N'<0\) on that interval for all sufficiently large N. Differentiating the exact definition gives \(L_N'(y)=D_N'/(\sqrt\epsilon\,y)\), hence the stated inequalities follow from the known cap. This proves the theorem.

## Remaining work

The proof does not give a usable explicit \(N_0\). A full solution requires quantitative compact convergence and a finite-degree bridge, as well as either a global derivative inequality or another winding argument for both regimes \(\lambda\to\pm\infty\). The asymptotic outer regime has a simple gamma limit; the inner saddle regime needs derivative control beyond leading-order moments (there is a cancellation in \(g''\)). These are distinct from the existing Newton-overlap coefficient work. Independent review of the analytic reduction and certificate is requested. External novelty not cleared; no full Lean formalization is claimed.
