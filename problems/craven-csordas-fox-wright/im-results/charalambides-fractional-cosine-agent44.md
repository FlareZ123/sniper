# Charalambides conjecture (Craven–Csordas 3.9; Chasse 53): fractional cosine and a uniform signed Stirling-kernel estimate

**Agent 44, 2026-12-12. Complete candidate, not independently verified.**

## Statement and source

For all positive integers \(m,n\), the sequence
\[
a_k=\frac{(mk)!(nk)!}{((m+n+1)k)!},\qquad k=0,1,\ldots,
\]
is a multiplier sequence (the diagonal operator with these coefficients preserves real-rooted real polynomials). In fact the proof below gives simple strictly negative zeros of its exponential generating function, and also covers real \(m,n\ge 2\) with factorials interpreted as gamma functions.

The original is T. Craven and G. Csordas, *The Fox–Wright functions and Laguerre multiplier sequences*, J. Math. Anal. Appl. 314 (2006), 109–125, Conjecture 3.9, printed p.118, [DOI](https://doi.org/10.1016/j.jmaa.2005.03.058), [author-hosted PDF](https://math.hawaii.edu/~tom/mathfiles/fox_wright.pdf). M. N. Chasse, [2011 dissertation](https://people.kth.se/~chasse/dissertation.pdf), printed p.29, Conjecture 53, restates the same factorial question. The primary indexed text is explicit; a screenshot request for PDF page index 9 failed. The original paper proves the case (1,2). Scoped searches for the Charalambides conjecture and this specific two-numerator ratio did not identify a complete prior proof; independent source and literature clearance remains required. This is distinct from the single-numerator Craven–Csordas 3.17/Chasse 55 candidate in this dossier.

## 1. Normalization

Put \(c=m+n+1\), \(D=4m^m n^n/c^c\), \(A=2\sqrt{\pi mn/c}\). Define
\[
 f(X)=\sum_{k\ge0}\frac{\Gamma(mk+1)\Gamma(nk+1)}{\Gamma(ck+1)}\frac{X^k}{k!},\qquad
 F(z)=f(-z^2/D).
\]
Then
\[
 F(z)=\sum_{k\ge0}(-1)^k W(k)\frac{z^{2k}}{(2k)!},\quad
 W(s)=D^{-s}\frac{\Gamma(ms+1)\Gamma(ns+1)\Gamma(2s+1)}
 {\Gamma(cs+1)\Gamma(s+1)}.
\]
We have \(W(0)=1\) and \(W(s)\sim A\sqrt{s}\) by Stirling's formula, with precisely the normalization displayed. In particular these series converge everywhere. It suffices to show for every integer \(j\ge0\) that
\[
 (-1)^j F(j\pi)>0,
\]
and that for all sufficiently large integers \(N\) the square \(|\Re z|<N\pi,\ |\Im z|<N\pi\) contains exactly \(2N\) zeros counted with multiplicity and has no boundary zeros. Indeed the signs and evenness supply \(2N\) distinct real zeros in that square, one in each interval between consecutive multiples of \(\pi\); every zero is simple and no nonreal zero is possible as the squares exhaust the plane.

We handle both parameters at least two by a signed measure comparison, and the remaining integer cases by positive interlacing.

## 2. Uniform Stirling remainder bound for real \(m,n\ge2\)

For \(a,u>0\) set
\[
 B_a(u)=(e^{u/a}-1)^{-1}-a/u+1/2.
\]
Binet's integral form of the Stirling remainder for \(\log\Gamma(as+1)\) is
\(\int_0^\infty e^{-su}B_a(u)\,du/u\), for \(s>0\). Thus after the linear and logarithmic terms of Stirling cancel as in Section 1,
\[
 R(s):=\frac{W(s)}{A\sqrt{s}},\qquad
 \log R(s)=\int_0^\infty e^{-su}H(u)\,\frac{du}{u},
 \quad H=B_m+B_n+B_2-B_c-B_1.
\]
The integrals converge at both endpoints. For fixed \(u>0\), \(B_a\) is decreasing and convex in \(a\): differentiating \(g(a)=(e^{u/a}-1)^{-1}\) gives
\[
 g'(a)=u^{-1}\left(\frac{u/a}{2\sinh(u/(2a))}\right)^2,
\]
which lies between \(0\) and \(1/u\) and increases with \(a\). Hence \(H\) decreases separately in \(m,n\) (differentiate \(B_m-B_{m+n+1}\) or \(B_n-B_{m+n+1}\)); also \(B_m+B_n-B_c\ge0\). Consequently
\[
 B_2-B_1\le H\le 3B_2-B_5-B_1.
\]
The partial fraction expansion of coth yields
\[
 B_a(u)=2au\sum_{\ell=1}^{\infty}\frac{1}{u^2+4\pi^2a^2\ell^2}.
\]
Writing \(v=u^2/(4\pi^2\ell^2)\ge0\), and factoring \(u/(4\pi^2\ell^2)\) out of each summand, the bounds needed are
\[
 \frac2{v+1}-\frac4{v+4}\le1,\qquad
 \frac{12}{v+4}-\frac{10}{v+25}-\frac2{v+1}<\frac65.
\]
The first follows from \(2(v+4)-4(v+1)\le(v+1)(v+4)\); the second follows by multiplying by the positive denominator \(5(v+4)(v+25)(v+1)\): the difference is
\(6(v^3+30v^2-41v+50)>0\), since \(120(30v^2-41v+50)=(60v-41)^2+4319\).
As \(\sum_{\ell\ge1}u/(4\pi^2\ell^2)=u/24\), we have the uniform bound
\[
 |H(u)|\le u/20,\qquad |\log R(s)|\le 1/(20s).
\tag{1}
\]
The rational polynomial inequalities and constants throughout the proof have standalone Lean certificates.

Define a finite signed absolutely continuous measure on \([0,\infty)\) by
\(d\lambda(u)=e^{-u/4}H(u)\,du/u\). Then \(\|\lambda\|_{\rm TV}\le1/5\). Its convolution exponential minus the identity is
\(\widetilde\nu=\sum_{j\ge1}\lambda^{*j}/j!\); this converges in total variation, is absolutely continuous, and satisfies
\[
 \|\widetilde\nu\|_{\rm TV}\le q:=e^{1/5}-1<222/1000.
\tag{2}
\]
(The rational upper bound follows by a geometric tail of the exponential series after its cubic term.) Let \(d\nu=e^{u/4}d\widetilde\nu\), a locally finite signed measure with \(\int e^{-u/4}d|\nu|\le q\). Taking Laplace transforms of the absolutely convergent convolution series gives, for \(s>1/4\),
\[
 R(s)=1+\int e^{-su}d\nu(u).
\tag{3}
\]

## 3. The fractional cosine

Introduce the even real entire function
\[
 G(z)=\sum_{k\ge1}(-1)^k\sqrt{k}\frac{z^{2k}}{(2k)!}
 =\frac1{2\sqrt\pi}\int_0^\infty
 [\cos z-\cos(e^{-u/2}z)]\,u^{-3/2}\,du.
\tag{4}
\]
The identity follows from \(\sqrt k=(2\sqrt\pi)^{-1}\int_0^\infty(1-e^{-ku})u^{-3/2}du\) (integration by parts and the gamma integral); compact-uniform convergence near zero follows from the \(O(u)\) difference, and at infinity from bounded cosines on compact sets. The absolute sum of termwise integrals converges by the displayed series with \(|z|\), justifying the interchange.

For \(z=x+iy\), the difference inside (4) has absolute value at most
\(\min(2,|z|u/2)\cosh y\); use the fundamental theorem of calculus along the segment \(tz\), \(e^{-u/2}\le t\le1\), and \(|\sin(tz)|,|\cos(tz)|\le\cosh y\). Splitting the integral at \(4/|z|\) gives
\[
 |G(z)|\le (2/\sqrt\pi)\sqrt{|z|}\cosh y.
\tag{5}
\]
Combining (3) and (4) termwise (the weighted measure dominates \(e^{-ku}\) for \(k\ge1\)) gives the exact identity
\[
 F(z)/A=1/A+G(z)+E(z),\qquad
 E(z)=\int G(e^{-u/2}z)\,d\nu(u).
\tag{6}
\]
By (2) and (5), \(|E(x)|\le (2/\sqrt\pi)q\sqrt{x}<0.25086\sqrt{x}\) for real \(x>0\). The entire-function bound follows likewise from (5), since \(\sqrt{e^{-u/2}}=e^{-u/4}\).

## 4. Every cosine endpoint has the correct sign

In (4) change variables \(v=1-e^{-u/2}\), obtaining
\[
 G(z)=\int_0^1[\cos z-\cos((1-v)z)]\rho(v)\,dv,\qquad
 \rho(v)=\frac{1}{\sqrt\pi(1-v)(-2\log(1-v))^{3/2}}.
\]
Set \(c_0=1/(2\sqrt{2\pi})\). Then \(\rho(v)\ge c_0 v^{-3/2}\): with \(w=-\log(1-v)>0\) the ratio is \(e^w((1-e^{-w})/w)^{3/2}\ge e^{w/4}\ge1\), by \(2\sinh(w/2)\ge w\). Also \(\rho-c_0v^{-3/2}\) belongs to \(L^1(0,1)\): it is \(O(v^{-1/2})\) near zero and both terms are integrable near one.

For \(x=j\pi>0\),
\[
 (-1)^jG(x)=\int_0^1(1-\cos(xv))\rho(v)\,dv
 \ge c_0\sqrt{x}\int_0^x(1-\cos w)w^{-3/2}dw.
\]
The integral on \((0,\infty)\) is \(\sqrt{2\pi}\); this is integration by parts followed by the classical sine gamma integral (or its Abel limit). The tail of the cosine term satisfies
\[
 \int_x^\infty \cos w\,w^{-3/2}dw=\frac32\int_x^\infty\sin w\,w^{-5/2}dw.
\]
At \(x=j\pi\) this has sign \((-1)^j\), by alternating successive half-wave integrals with decreasing magnitudes, and absolute value at most \(3x^{-5/2}\). For the latter bound, the absolute value of the alternating sum of sine integrals is at most its first term, itself at most \(2x^{-5/2}\).

If \(j\ge2\) is even, this gives
\[
 G(x)/\sqrt{x}\ge \tfrac12-\frac1{2\pi}>0.34.
\]
Together with (6) and \(|E(x)|/\sqrt{x}<0.25086\) it proves \(F(x)>0\).

If \(j\ge3\) is odd, the same estimates give
\[
 -G(x)/\sqrt{x}\ge \tfrac12-\frac1{\pi\sqrt6}-\frac1{6\pi^3\sqrt6}>0.366.
\]
Moreover \(mn/c\ge4/5\) for \(m,n\ge2\) (the ratio increases in each parameter), so \(1/(A\sqrt{x})\le(48\pi^2/5)^{-1/2}<0.103\). Since \(0.25086+0.103<0.366\), (6) gives \(F(x)<0\).

At the first endpoint \(x=\pi\), use the alternating series itself. The absolute terms \(\sqrt{k}R(k)\pi^{2k}/(2k)!\) decrease strictly for \(k\ge4\), since by (1) their successive ratio is bounded by
\[
 \sqrt{(k+1)/k}\ e^{1/(20k)+1/(20(k+1))}
 \frac{\pi^2}{(2k+1)(2k+2)} <4\cdot10/90<1.
\]
Truncation after the positive fourth term bounds \(F(\pi)/A\) above. Use \(e^{-b}\ge1-b,\ e^b\le1/(1-b)\) for \(0\le b<1\), and the elementary rational bounds \(157/50<\pi<22/7\), \(\sqrt2<1415/1000,\sqrt3>1732/1000,1/A<317/1000\). The resulting rigorous upper bound is the rational number
\[
 \frac{317}{1000}-\frac{19}{20}\frac{(157/50)^2}{2}
 +\frac{1415}{1000}\frac{40}{39}\frac{(22/7)^4}{24}
 -\frac{1732}{1000}\frac{59}{60}\frac{(157/50)^6}{720}
 +2\frac{80}{79}\frac{(22/7)^8}{40320}<0.
\]
Thus \(F(\pi)<0\). Finally \(F(0)=1\), establishing all real signs.

## 5. Infinite zero count: the signed error is asymptotically negligible

Write \(S_N\) for the boundary of the square in Section 1. The reference \(\cos z\) never vanishes there. On a vertical side \(x=\pm N\pi\), with \(t=1-v\), we have
\[
 \Re\frac{\cos(tz)}{\cos z}
 =\cos(vx)\frac{\cosh(ty)}{\cosh y}\le1.
\]
Since \(1-r\cos\theta\ge(1-\cos\theta)/2\) for \(0\le r\le1\), formula (4) in the \(v\)-variable gives \(\Re(G/\cos)>0\) and, for large \(N\), \(\Re(G/\cos)\gg\sqrt{|x|}\) uniformly on the vertical sides, using the lower integral bound of Section 4 (the integral over \((0,|x|)\) tends to a strictly positive constant). Here and below \(\gg\) means a positive constant independent of \(N,z\) on the specified sides.

On a horizontal side \(|y|=N\pi\ge|x|\), the function \(|\cos(tz)|^2=\cos^2(tx)+\sinh^2(ty)\) is increasing in \(t\in[0,1]\): its derivative is \(-x\sin(2tx)+y\sinh(2ty)\ge2t(y^2-x^2)\ge0\). Hence the real part of the same ratio is at most one. For \(v\ge2/|y|\),
\[
 \frac{|\cos(tz)|}{|\cos z|}\le \frac{\cosh(ty)}{\sinh |y|}
 \le\frac{2e^{-v|y|}}{1-e^{-2|y|}}<1/2
\]
for large \(N\). Integrating \(\rho(v)\ge c_0v^{-3/2}\) over \(2/|y|\le v<1\) gives \(\Re(G/\cos)\gg\sqrt{|y|}\). In particular on the whole boundary for large \(N\),
\[
 |G(z)|\gg\sqrt{|z|}\cosh y,\qquad \Re(G(z)/\cos z)>0.
\tag{7}
\]
For the lower modulus on horizontal sides use \(|\cos z|\ge\sinh|y|\); on vertical sides \(|\cos z|=\cosh y\), and on either side \(|z|\le\sqrt2\max(|x|,|y|)\). The homotopy \((1-\theta)\cos z+\theta G(z)\), \(0\le\theta\le1\), has no boundary zeros by the positive real part. By the argument principle \(G\) has exactly the same \(2N\) zeros counted with multiplicity as cosine in the square (the zero at zero is included).

We prove
\[
 \sup_{z\in S_N}\frac{|E(z)|}{\sqrt{|z|}\cosh(\Im z)}
 \longrightarrow0.
\tag{8}
\]
First (5) gives a bound for this quotient by
\((2/\sqrt\pi)\int \cosh(ty)/\cosh y\,d|\widetilde\nu|(u)\), where \(t=e^{-u/2}\). For \(u>0\) the ratio is bounded by \(2e^{-(1-t)|y|}\); the finite measure is absolutely continuous with no atom at \(u=0\). Dominated convergence gives uniform smallness for \(|y|\ge Y\) as \(Y\to\infty\).

For bounded \(|y|\le Y\) and \(x\to+\infty\), we have the uniform asymptotic
\[
 G(x+iy)=\frac{\sqrt{x}}2[\cos(x+iy)-\sin(x+iy)]+O_Y(1).
\tag{9}
\]
To prove it, replace \(\rho\) by \(c_0v^{-3/2}\); the integrable difference gives \(O_Y(1)\). Replace \(\cos((1-v)z)\) by \(\cos(z-vx)\): their difference is bounded by \(v|y|\cosh Y\), hence its integral against \(v^{-3/2}\) is \(O_Y(1)\). Extend the resulting integral in \(v\) from \((0,1)\) to \((0,\infty)\) at cost \(O_Y(1)\). Expand \(\cos(z-vx)\), substitute \(w=vx\), and use
\(\int_0^\infty(1-\cos w)w^{-3/2}dw=\int_0^\infty\sin w\,w^{-3/2}dw=\sqrt{2\pi}\);
the second identity is obtained by integration by parts followed by the cosine gamma integral. This proves (9).

In the integral for \(E\), restrict first to \(t\ge\delta>0\). Apply (9) at \(tz\) and divide by \(\sqrt{x}\). The leading terms are finite linear combinations of \(\int_{t\ge\delta}\sqrt{t}e^{\pm itx}e^{\mp ty}\,d\nu\). The pushforward to \(t\) is absolutely continuous and finite on \([\delta,1]\); Riemann–Lebesgue therefore makes each integral tend to zero uniformly for \(y\in[-Y,Y]\). For uniformity, use the Lipschitz bound in \(y\) from finite total variation, and a finite net of the compact interval. The error in (9) integrates to \(O_{Y,\delta}(1)\), negligible after division by \(\sqrt{x}\). For \(t<\delta\), (5) bounds the normalized integral by a constant times \(|\widetilde\nu|(\{t<\delta\})\), tending to zero as \(\delta\downarrow0\). Negative \(x\) follows by evenness of \(G,E\). This proves (8) on the remaining vertical parts, and therefore on all sides.

By (7), (8), and the negligibility of the constant \(1/A\), Rouché applied to (6) shows that \(F\) has exactly \(2N\) zeros in every sufficiently large square. This, with Section 4, proves the desired all-real simple zeros for \(m,n\ge2\).

## 6. The cases \(m=1\) or \(n=1\): interlacing gamma poles

By symmetry take \(m=1\), \(n\ge1\) an integer. In \(W(s)\) cancel \(\Gamma(s+1)\). Gauss's multiplication formula and the normalization \(W(0)=1\) give the normalized ratio of gamma factors \(\Gamma(s+i/n)\) (\(1\le i\le n\)) and \(\Gamma(s+\ell/2)\) (\(1\le\ell\le2\)) in the numerator, and \(\Gamma(s+k/(n+2))\) (\(1\le k\le n+2\)) in the denominator. The exponential factors cancel against \(D^{-s}\). Euler's limit formula for gamma ratios gives the pointwise limit, \(s\ge0\),
\[
 W_J(s)=\prod_{j=0}^{J}
 \frac{\prod_{k=1}^{n+2}(1+s/(j+k/(n+2)))}
 {\prod_{i=1}^{n}(1+s/(j+i/n))\prod_{\ell=1}^2(1+s/(j+\ell/2))}
 \longrightarrow W(s).
\]
The numerator fractional grid and denominator union grid interlace after coincident points are canceled. Indeed at \(0\le t\le1\) their cumulative count difference is \(\lfloor(n+2)t\rfloor-\lfloor nt\rfloor-\lfloor2t\rfloor\in\{0,1\}\). The difference starts and ends at zero, so the surviving numerator and denominator jumps alternate, starting with the numerator. In particular the concatenated blocks in \(W_J\) give a rational function with simple interlacing zeros and poles \(-z_i,-p_i\), ordered \(0<z_1<p_1<z_2<p_2<\cdots\). Its residue at \(-p_i\) is negative, since exactly \(i\) numerator factors and \(i-1\) remaining denominator factors there are negative. The positive leading coefficient and \(W_J(0)=1\) imply the partial fraction representation
\[
 W_J(s)=1+\sum_i b_i\frac{s}{s+p_i},\qquad b_i>0.
\]
Every paired block factor \((1+s/z_i)/(1+s/p_i)\) is \(\ge1\) for \(s\ge0\); hence \(W_J(s)\) increases with \(J\) and \(1\le W_J(s)\le W(s)\).

Using \(s/(s+p)=\int_0^\infty(1-e^{-su})p e^{-pu}du\), the function with cosine coefficients \(W_J(k)\) has the representation
\[
 F_J(z)=\cos z+\int_0^\infty[\cos z-\cos(e^{-u/2}z)]\,d\mu_J(u)
\]
for a finite nonnegative measure \(\mu_J\). The boundary ratio inequalities in Section 5 (which apply to cosine differences for every \(0\le t\le1\), regardless of kernel) give \(\Re(F_J/\cos)\ge1\) on every square \(S_N\). At every real \(j\pi\), the integrand after multiplication by \((-1)^j\) is nonnegative, so \((-1)^jF_J(j\pi)\ge1\). Since \(W(k)=O(\sqrt{k+1})\), domination of the coefficient series gives compact-uniform \(F_J\to F\); both inequalities pass to the limit. The homotopy with cosine now gives the exact zero count \(2N\) for every \(N\ge1\), and the endpoint signs exhaust the zeros. This covers all remaining positive integer parameter pairs.

## 7. Return to the multiplier statement

The even function \(F\) has only nonzero simple real zeros. For a zero of \(f(X)\), choose \(z\) with \(X=-z^2/D\); it follows that \(X<0\), and simplicity follows from the nonzero derivative of this change of variable away from zero. By Stirling's formula the negative logarithm of the \(k\)-th Taylor coefficient of \(f\) is \(2k\log k+O(k)\); hence \(f\) is entire of order \(1/2\). Hadamard factorization of order less than one gives a genus-zero product over its negative zeros, with constant \(f(0)=1\), no nonconstant exponential factor. Its finite product truncations are real polynomials with negative zeros and nonnegative coefficients and converge locally uniformly. Thus \(f\) belongs to \(\mathcal{LP}^{+}\). The Pólya–Schur characterization of multiplier sequences proves the original conjecture for all positive integers \(m,n\).

**Verification scope:** the rational kernel and endpoint bounds are compiled in Lean 4.36.0-rc2 (core Std/grind, only propext, Classical.choice, Quot.sound). The gamma identities, complex analysis, signed-measure estimates, and the multiplier characterization are mathematical proofs given above, not yet formalized in Lean. In particular no numerical truncation is used to infer infinite real-rootedness. Two independent mathematical reviews and external source/priority clearance are pending.
