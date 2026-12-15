# Effective entire-limit critical-value theorem and integer transition counts

**Agent 77; 15 December 2026; author proof, independent review and external priority pending.** This is a new companion theorem for the rising entire limit, not a resolution of the general finite-\(t\) odd count or a new original-problem count. The input critical-value formula is [A15](odd-nonreal-multiplicity-agent15.md), blob d7a7d499fcad0f1a57b77e4d69c9bdb660299959. A140's [large-\(d\) entire-limit theorem](odd-entire-large-d-agent140.md), blob bf39538d7db282bade5c0370d2d80cb4e8f592db, obtained the sharp asymptotic but used a non-effective compact transition and an explicit saddle only beyond \(r=10000d\). We remove that transition and give certified integer parameter thresholds. In particular the entire-limit count is nondecreasing for all integers \(d\ge64\).

## 1. Statement

Write
\[
 F_d(z)=\sum_{k\ge0}\frac{z^k}{(k!)^d},\quad H_d(z)=F_d(z)+C_d,\quad C_d=d!-1.
\]
Let \(x_{d,n}\) denote the positive radius of the \(n\)-th nonzero critical point of \(F_d\) on the negative axis, in order of increasing radius, and \(M_{d,n}=|F_d(-x_{d,n})|\). By the input theorem, the negative zeros of \(F_d\) are simple, there is exactly one critical point between consecutive zeros, its sign is \((-1)^n\), and the number \(N_d\) of nonreal zeros of \(H_d\), counted with multiplicity, is
\[
 N_d=2\,\#\{n\text{ positive odd}:M_{d,n}<C_d\}.
\]
Equality at an odd index gives a real double zero and is not counted as a nonreal pair.

**Theorem.** For every integer \(d\ge64\):

1. Every stationary point of \(Y_d(r)=F_d(-r^d)\) with \(r\ge2d/5\) has absolute value greater than \(d!\).
2. Every \(n\ge\lceil2\log d\rceil\) has \(M_{d,n}>d!\). For every integer \(1\le n\le2\log d\), set
\[
 b_n=(n+1)^n/n!,\quad p_n=n^n/(n+1)^{n+1},\quad
 T_{d,n}=b_n^d p_n,\quad q_{d,n}=((n+1)/(n+2))^d.
\]
Then
\[
 T_{d,n}(1-5(n+1)q_{d,n})\le M_{d,n}
 \le T_{d,n}(1+10(n+1)q_{d,n}),                 \tag{1}
\]
and \((n+1)q_{d,n}<1/25\). Consequently the values below \(C_d\) form an initial segment of the critical indices, with at most one equality index at its boundary.
3. For each positive odd \(n\), define \(D_n\) as the least integer \(d\ge64\) with \(M_{d,n}<C_d\). This exists, and \(M_{d,n}<C_d\) if and only if \(d\ge D_n\). We have \(D_1=D_3=64\). For \(n\ge5\),
\[
 \lfloor2 b_n\rfloor+1\le D_n\le \lceil3 b_n\rceil,\qquad
 D_{n+2}>D_n.
\]
Thus \(N_d=2\#\{n\text{ positive odd}:D_n\le d\}\) is nondecreasing and increases by at most two at each integer step \(d\to d+1\) for \(d\ge64\). For each \(n\) the elementary bounds (1) leave at most one integer parameter in the region \(d>2b_n\) at which they cannot decide the sign. We do not assert that equality at this parameter is impossible.
4. The attached exact rational certificate determines every \(D_n\) for odd \(1\le n\le101\), including strict inequalities on both sides of each interior transition. This proves an exact piecewise constant formula for \(N_d\) throughout \(64\le d\le\lfloor2b_{103}\rfloor\), not merely at sample parameters. There are no odd critical-value equalities anywhere in this certified range. For example \(N_d=4\) for \(64\le d<170\), \(6\) for \(170\le d<1124\), \(8\) for \(1124\le d<7483\), \(10\) for \(7483\le d<50589\), and \(12\) for \(50589\le d<346470\).

## 2. A uniform shifted Gaussian saddle, including the derivative

The key is to retain the *linear* amplitude term and the *constant* first Stirling correction in the Gaussian, rather than estimating them as small errors. This allows \(d/r\) to be as large as \(5/2\).

Let
\[
 \theta=\pi/d,\quad\omega=e^{-i\theta},\quad c=\cos\theta,\quad k=d\sin\theta,\quad
 a=dr,\quad \eta=\sqrt{d/r}.
\]
Throughout \(d\ge64,\ r\ge2d/5\), so \(r\ge25,\ a\ge1600,\ c\ge499/500,\ 3<k<22/7,\ \eta\le8/5,\ \eta^2\le5/2\). Put
\[
 A=(2\pi r)^{(1-d)/2}e^{drc}/\sqrt d,\quad
 \alpha=A'/A=dc-(d-1)/(2r),\quad Q=Y_d/(2A).
\]
In particular \(0<\alpha\le d\).

### 2.1. Exact Poisson identity

We use A140's contour representation with its subtraction at the origin; details are repeated to fix the normalization. Let \(f(v)=r^{dv}/\Gamma(1+v)^d\), \(g(v)=f(v)-e^{-v}\). Extend the restriction of \(g\) on \([0,\infty)\) by zero to the negative real axis. It is continuous at zero since \(g(0)=0\), piecewise smooth, with integrable derivatives and Fourier decay \(O(|u|^{-2})\) by two integrations by parts on the positive half-line. Poisson summation at the alternating frequencies therefore gives the absolutely convergent identity
\[
 Y_d(r)=(1+e^{-1})^{-1}+2\Re\sum_{\ell\ge0}
       \int_0^\infty g(v)e^{-i(2\ell+1)\pi v}\,dv.
\]
Rotate each contour to the ray \(v=s\omega,\ s\ge0\). The functions are entire and the arcs at infinity vanish by uniform Stirling in this fixed right-half-plane sector. On the ray the sum can be integrated, since \(g(v)=O(v)\) at zero and the geometric sum of the Fourier factors is \(e^{-i\pi v}K(v)\), \(K(v)=(1-e^{-2\pi i v})^{-1}\); absolute integrability follows from the same estimates. Deform its initial segment to the real segment \([0,1/2]\) and the circle of radius \(1/2\) turning through \(-\theta\). The real segment contributes zero to the real part, since \(g\) is real there and \(e^{-i\pi v}K(v)=(2i\sin\pi v)^{-1}\). There are no intervening poles and the apparent origin singularity of the integrand is removable.

Let \(\mathcal C\) be the remaining arc and the ray from \(s=1/2\) onward, and set
\[
 J=\int_{\mathcal C} f(v)e^{-i\pi v}K(v)\,dv,\qquad
 J_e=\int_{\mathcal C} e^{-v}e^{-i\pi v}K(v)\,dv.
\]
Then \(Y_d=2\Re J+B_d\), \(B_d=(1+e^{-1})^{-1}-2\Re J_e\). The constant \(B_d\) is independent of \(r\), with \(|B_d|\le5d\): on the arc \(|K|\le1\) because \(1/4\le\Re v\le1/2\), and on the ray \(|K|\le1+(2\pi s\sin\theta)^{-1}<d\). The integral of \(e^{-cs}\) is bounded by \(1/c\). Differentiating \(J\) in \(r\) multiplies the integrand by \(dv/r\); locally uniform integrable Stirling bounds justify the differentiation.

### 2.2. Exact ray normalization

For \(\Re v>0\) the Binet formula gives
\[
 \log\Gamma(1+v)=(v+1/2)\log v-v+\tfrac12\log(2\pi)+R(v),
\quad R(v)=\int_0^\infty e^{-vt}[\tfrac12\coth(t/2)-1/t]\,dt/t.
\]
The coth partial fractions give \(0\le \frac12\coth(t/2)-1/t\le t/12\) and its difference from \(t/12\) is at most \(t^3/720\), by the sums of reciprocal squares and fourth powers. Integration yields
\[
 |R(v)|\le 1/(12\Re v),\qquad |R(v)-1/(12v)|\le1/(360(\Re v)^3).
\]
On the ray write \(y=(s-r)/\sqrt{r/d}\), \(z=y/\sqrt a\), \(\phi(z)=(1+z)\log(1+z)-z\). Substituting Binet into the ray part of \(J/A\) gives the unit phase \(e^{i(d/2-1)\theta-ikr}\) times \(1/\sqrt{2\pi}\) times the integral, over \(s\ge1/2\), of
\[
 I(y)=(1+z)^{-d/2}\exp(-a\omega\phi(z)-dR(s\omega))K(s\omega).
\]
The cancellation of the imaginary \(d\theta s\omega\) in Stirling with the Fourier factor uses \(d\theta=\pi\).

Our approximant is
\[
 I_0(y)=\exp(-\omega y^2/2-\eta y/2-\eta^2/(12\omega)).
\]
Its integral over the full real line divided by \(\sqrt{2\pi}\) is \(\omega^{-1/2}\exp(\eta^2/(24\omega))\), by completion of the square and Gaussian integration in \(\Re\omega>0\). With the above unit phase, the approximant for \(J/A\) is \(B e^{-i\Phi}\), where
\[
 B=\exp(\eta^2 c/24)\ge1,\qquad
 \Phi=kr-(d-1)\theta/2-\eta^2\sin\theta/24.
\]
For \((J'-\alpha J+ikJ)/A\) the exact multiplier in the contour integral is
\[
 W=dv/r-\alpha+ik=\eta\omega y+(d-1)/(2r)
\]
on the ray. Its full Gaussian integral equals \(-1/(2r)\) times the full unweighted Gaussian integral: the Gaussian mean is \(-\eta/(2\omega)\). This cancellation is essential for the stationary-point estimate.

### 2.3. Central error and weighted central error

Use \(|y|\le5\), so \(|z|\le1/8\). The Taylor bounds
\[
 |\phi(z)-z^2/2|\le |z|^3/[6(1-|z|)],\quad
 |\log(1+z)-z|\le z^2/[2(1-|z|)]
\]
and the preceding Binet bounds imply that the exponent difference between \(I/K\) and \(I_0\) has modulus at most
\[
 \delta(y)=(.31|y|^3+.72y^2+.39|y|)/d+.07/d^2.
\]
Indeed the four coefficient bounds are respectively
\(\eta/(6(7/8))<.31,\ \eta^2/(4(7/8))<.72,\ \eta^3/(12(7/8))<.39,\)
and \(1/[360((2/5)c(7/8))^3]<.07\).
Here and below all decimal constants are terminating rationals. Since \(\delta\le\delta(5)|_{d=64}<.918\), \(e^\delta<2.6\). Also \(2\pi s\sin\theta\ge2\pi(7/8)(2/5)k>6.3\), so \(|K-1|<.003\). Thus
\[
 |I-I_0|\le |I_0|\bigl(2.6(1.003)\delta+.003\bigr).       \tag{2}
\]
The normalized absolute Gaussian mass is
\[
 G=(2\pi)^{-1/2}\int_\mathbb R|I_0|\,dy
   =c^{-1/2}\exp(\eta^2/(8c)-\eta^2 c/12)<1.12.
\]
The probability density \(|I_0|/(\sqrt{2\pi}G)\) is a real Gaussian with absolute mean at most .802 and variance at most 1.003. Its absolute moments of orders 1 through 4 are at most \(1.29,1.65,3.48,7.31\), respectively: the second and fourth use their explicit formulas and the first and third Cauchy-Schwarz. Since \(|W|\le1.6|y|+1.3\), (2) integrated over the central interval gives normalized unweighted error less than .13 and weighted error less than .572. For reproducibility, the [exact scalar certificate](../sims/entire_threshold77.py) and [Lean scalar checks](../sims/EntireThreshold77.lean) encode these arithmetic inequalities with outward rational bounds.

### 2.4. All tails and constant subtraction

On the middle range \(r/2\le s\le3r/2\), the modulus of \(\exp(-dR)K\) is at most \(e^{.418}/(1-e^{-3.6})<2\). For negative \(z\), \(\phi(z)\ge z^2/2\), and \(-\log(1+z)\le2(\log2)|z|\) by convexity on \([-1/2,0]\), giving the bound \(2\exp(-cy^2/2+1.12|y|)\). For positive \(z\), \(\phi(z)\ge z^2/3\), and the amplitude power is at most one. For \(|y|\ge5\) these bounds give \(2e^{-.27y^2}\). The Gaussian tail itself is bounded by \(e^{-.27y^2}\), since \(c/2-.8/5>.27\). Using \(1/\sqrt{2\pi}<.41\), \(e^{-6.75}<.0012\), and
\[
 \int_L^\infty e^{-\beta y^2}dy\le e^{-\beta L^2}/(2\beta L),\quad
 \int_L^\infty y e^{-\beta y^2}dy=e^{-\beta L^2}/(2\beta),
\]
the combined normalized unweighted tail is less than .0011, and its weighted counterpart less than .0102. The Gaussian tail here is the full \(|y|\ge5\) range, including the far tails; we need only bound \(I\) separately there.

On \(1/2\le s\le r/2\), \(\phi\ge.15,\ c\phi>.149,\ (1+z)^{-d/2}\le(2r)^{d/2},\ |\exp(-dR)|\le e^{d/5},\ |K|\le d,\ |W|\le2d\). The \(y\)-interval has length at most \(\sqrt a\). Both normalized integrals are bounded by
\[
 5a^{3/2}\exp(-.149a+(d/2)\log(2r)+d/5)<e^{-.05a}.
\]
For the last inequality use \(d^2\le(5/2)a,\ \log(2r)\le.16r\) for \(r\ge25\), \(d/5\le.008a\), and \(\log(5a^{3/2})<.01a\) for \(a\ge1600\). The log inequalities follow at their left endpoints and then by derivatives (or \(\log a\le.005a\)).

For \(s\ge3r/2\), put \(w=z-1/2\ge0\). Convexity yields \(\phi\ge.1+.4w\), whence \(c\phi>.099+.399w\). The power factor is at most one, the Binet and kernel product at most two, and \(|W|\le d(1+w)\). Both integrals are bounded by
\[
 2d\sqrt a\,e^{-.099a}\bigl(1/(.399a)+1/(.399a)^2\bigr)<e^{-.08a}.
\]
The coarse prefactor is at most \(10a\) (using \(d^2\le(5/2)a\), \(a\ge1600\)), whose log is less than .019a.

On the arc \(|v|=1/2,\ \Re v\ge.499\), Binet gives \(|\log\Gamma(1+v)|<3\) (use \(|\log v|\le\log2+\theta<.75\)). The modulus of the unnormalized integrand is at most \(r^{d/2}e^{3d}\), the arc length is at most one, and the extra derivative weight at most \(2d\). From \(c\ge.998,\ \log(7r)\le.21r,\ \log d\le d,\ r\ge25\), one has \(\log A>.87a\). Also \(\frac12\log r+3<.2r\) at \(25\) and thereafter by derivatives. Thus both arc contributions divided by \(A\) are less than \(e^{-.6a}\), since \(\log(2d)<.07a\). The constants \(|B_d|/(2A)\) and \(|\alpha B_d|/(2A)\) are less than \(e^{-.8a}\), using \(|B_d|\le5d,\ \alpha\le d\) and \(\log(5d^2/2)<.07a\). All far-tail, arc and constant errors are individually less than \(10^{-6}\).

Combining the central and tail bounds,
\[
 |J/A-Be^{-i\Phi}|<.14,\quad |(J'-\alpha J+ikJ)/A|<.62,
\]
where the second bound includes the exact Gaussian weighted integral, whose modulus is at most \(G/(2r)<1.12/50\). Hence
\[
 |Q-B\cos\Phi|<.15,\qquad |Q'+kB\sin\Phi|<1.1.            \tag{3}
\]
At a stationary point \(Y'_d=0\) we have \(Q'=-\alpha Q\). If \(|Q|\le1/2\), (3) and \(B\ge1\) imply \(|\cos\Phi|<.65,\ |\sin\Phi|>.75\) and then \(|Q'|>3(.75)-1.1>1\). Since \(\alpha\le d\), \(|Q|>1/d\). The same holds trivially if \(|Q|>1/2\). Finally \(\log A>.87a\ge.348d^2\) and \(\log d\le d/8\) for \(d\ge64\) imply \(2A/d>d^d\ge d!\). This proves the first assertion.

## 3. Cover every late critical index, and bracket early values

Let \(n_0=\lceil2d/5\rceil,\ \rho_j=(j(j+1))^{d/2},\ A_j=\rho_j^j/(j!)^d\). On \(|z|=\rho_j\) both outward adjacent term ratios relative to the \(j\)-th term are \(q_j=(j/(j+1))^{d/2}\); subsequent ratios do not increase. For \(j\le n_0\), \(q_j\le\exp(-d/[2(j+1)])\le e^{-160/137}<5/16\). The sum of the relative other terms is at most \(2q_j/(1-q_j)<1\); for \(F'_d\), the relative differentiated terms have sum bounded by
\[
 2q_j/(1-q_j)+q_j/[j(1-q_j)^2]<1.
\]
For \(j\ge8\) the latter is at most \(120/121\), and for \(j\le7\) use \(q_j\le e^{-64/16}<1/50\). Rouché therefore counts \(j\) zeros of \(F_d\) and \(j-1\) of \(F'_d\) inside the circle, and \(|F_d(-\rho_j)|>A_j/11\) with sign \((-1)^j\). In particular \(\rho_j\) lies strictly in the \(j\)-th zero gap. All critical indices \(j\ge n_0\) have radius above \(\rho_{n_0}\), hence \(r=x^{1/d}>2d/5\), covered by Section 2.

Let \(m=\lceil2\log d\rceil\le n_0\). The \(A_j\) increase with \(j\), since \(A_{j+1}/A_j=\bigl((j+2)/(j+1)\bigr)^{(j+1)d/2}\bigl((j+1)/j\bigr)^{jd/2}>1\). Integrating the increasing function \(\log u\) gives \(\log m!\le m\log m-m+1+\log m\). Hence
\[
 A_m^{1/d}\ge m^m/m!\ge e^{m-1}/m\ge d^2/(em)>2d.
\]
The final inequality follows from \(d>2e(2\log d+1)\) for \(d\ge64\), verified at \(64\) and by differentiating \(d/(2\log d+1)\). Thus \(m\le j<n_0\) gives \(M_{d,j}\ge A_j/11>d!\), completing the late-index assertion.

For \(1\le n\le2\log d\), write \(u=x/(n+1)^d,\ q=q_{d,n},\ a_n=b_n^d u^n\). Since \(2\log d+2\le\sqrt{2d}\) for \(d\ge64\), with \(v=\sqrt{d/2}\ge\sqrt{32}>113/20\), one has
\[
 q\le e^{-d/(n+2)}\le e^{-v}<1/200,\qquad
 (n+1)q<2ve^{-v}<1/25.
\]
Use \(e^{113/20}>565/2\) and the decreasing function \(v e^{-v}\) for \(v>1\).

For \(1/3\le u\le1\), the outward ratios below term \(n\) are at most \(3q\), and above term \(n+1\) at most \(q\). The terms \(n,n+1\) of \((-1)^n x(d/dx)F_d(-x)/a_n\) sum to \(n-(n+1)u\); all others have combined absolute value at most
\[
 n\,3q/(1-3q)+(n+1)q/(1-q)+q/(1-q)^2<7nq.
\]
Put \(u_0=n/(n+1)\). The points \(u_0\pm8q\) both lie in \([1/3,1]\) since \(8(n+1)q<8/25\), and have opposite derivative signs. They lie between the scaled circles \(\rho_n/(n+1)^d\le\sqrt q\) and \(\rho_{n+1}/(n+1)^d=1/\sqrt q\). Both circles are covered by the above derivative Rouché count (indeed \(n+1\le n_0\)). The unique critical point in their interval consequently has scaled position in this bracket.

The undifferentiated remainder after the two central terms is less than \(5qa_n\). At \(u_0\) the two central terms have signed sum \(T_{d,n}\), and at the critical point the signed value is positive, since \(1-u\ge1/(n+1)-8q>5q\). To see the lower bound in (1), we must know the test point \(u_0\) is in the \(n\)-th zero gap, not just between the circles: the signed value there is positive, while the two adjacent circles have opposite signs and exactly one simple zero between them; it follows that \(u_0\) is before that zero and in the required gap. The critical point maximizes the signed value on the gap. This proves \(M\ge T(1-5(n+1)q)\). For the upper bound, \(u^n(1-u)\le p_n\) on \([0,1]\) by elementary differentiation, and the bracket gives
\[
 u^n\le u_0^n(1+8q/u_0)^n\le u_0^n e^{16nq}<2u_0^n.
\]
Adding the \(5qa_n\) error proves \(M\le T(1+10(n+1)q)\). In particular \((4/5)T<M<(7/5)T\).

## 4. Monotonicity and integer parameter gates

The elementary ratios
\[
 b_{n+1}/b_n=(1+1/(n+1))^{n+1}\ge2,\qquad
 1/[e(n+1)]\le p_n\le1/(n+1)
\]
show that successive early \(T_{d,n}\) increase by a factor at least \(2^d(2/9)\) (use \(e<3\)); the factor \(4/7\) lost from the two bounds in (1) does not change this. Thus successive early \(M\) strictly increase. Every late index is above \(C_d\); all missed indices form a prefix with at most one equality index.

If \(d\le2b_n\) and \(n\) is early, the upper factorial bound \(d!\le ed(d/e)^d\) gives
\[
 M/C_d>(4/5)(e/2)^d/(e^2d(n+1))
        >(4/5)(4/3)^d/(9d^2)>1,
\]
using \(n+1\le d,\ e>8/3\). The last inequality is true at \(64\) by integer arithmetic and increases with integer \(d\). Late indices already exceed \(C_d\). If \(d\ge3b_n\) then \(n\le2\log d\) by \(b_n\ge2^n\); the lower factorial bound \(d!\ge e(d/e)^d\) and \(C_d>d!/2\) give
\[
 M/C_d<(7/5)(11/12)^d<1
\]
using \(e>2,\ e<11/4\), and \(p_n\le1\).

For \(d>2b_n\) both \(d\) and \(d+1\) are early parameters for index \(n\). Write \(R_d=T_{d,n}/C_d\). Then \(R_{d+1}/R_d=b_n C_d/C_{d+1}<b_n/(d+1)<1/2\), so
\[
 \frac{M_{d+1,n}/C_{d+1}}{M_{d,n}/C_d}<\frac{7/5}{4/5}\frac12=7/8.
\]
The parameter threshold exists and is unique; strict decrease after the safe gate also permits at most one equality. For \(n=1,3\) the upper gate is below \(64\), and for \(n=5\) the lower gate is above \(64\). The intervals \((2b_n,3b_n]\) for consecutive odd indices \(n\ge5\) are separated, since \(b_{n+2}\ge4 b_n\). This proves the claimed integer monotonicity and jump bound. Moreover the interval of possible inconclusiveness of (1) requires \(5/7<R_d<5/4\) (allowing weak endpoints gives the same conclusion). Its multiplicative width is \(7/4<2\). Therefore at most one integer per index after the safe gate can be ambiguous, even before using the much smaller exact \(q\) in (1).

## 5. Exact computation without huge factorials

The scalar bounds and the integer threshold computation use only rational arithmetic. The code [entire_threshold77.py](../sims/entire_threshold77.py) binary searches between the proven gates, certifying every comparison. For \(d>2b_n\), Binet's real bounds and \(d!\ge4d^4\) give
\[
 \log C_d=(d+1/2)\log d-d+\tfrac12\log(2\pi)+1/(12d)+\epsilon,
\quad -1/(360d^3)-1/(2d^4)\le\epsilon\le0.
\]
Indeed \(-\log(1-1/d!)\le2/d!\). From (1), the error of \(\log M/C_d\) relative to \(\log R_d\) is at most \(10(n+1)q\) in either direction. A rational upper bound for \(q\) is the minimum of \(1/200\) and \(j!(n+2)^j/d^j\) for \(j=8,16,32\), by the exponential Taylor series. Logs of positive rationals are enclosed by scaling to \([1,2)\) and using the positive atanh series with a geometric remainder; each fixed-point integer multiplication/division is rounded outwards. Pi is enclosed by Machin's identity with alternating arctan series. All small parameters that need it also use the direct exact integer cross-multiplied form of (1); every threshold with \(D_n\le100000\) is independently checked by that comparison. No floating approximation to a critical value, root or factorial is used.

The complete [certificate output](entire-threshold-agent77-transitions.txt) gives 51 rows through \(n=101\). The final threshold is \(D_{101}=21310164459412806843005005689207542767207225\). Because the adjacent odd index \(103\) cannot cross before \(\lfloor2b_{103}\rfloor+1\), every integer \(d\) in the asserted interval is covered. Binary search failures at any larger index would be reported as unresolved, not rounded into a claim. This finite certificate is not needed for the unbounded monotonicity theorem.

## 6. Scope and reproducibility

Run Python 3 on the above script (default maximum odd index 101). The script checks rational scalar bounds and exact interval endpoints. Lean 4.36.0-rc2 accepted the named denominator-aware rational arithmetic checks using kernel reduction. The complex analysis, LP input, monotonicity argument and certificate algorithm correctness remain written mathematics; the Lean file is not an end-to-end formalization of this theorem. The new uniform saddle uses the same standard Poisson and Binet identities as A140, with a different normalized Gaussian and derivative cancellation. We request independent review, especially of the contour tails and the critical-gap indexing. Current finite-\(t\) implications rely on the existing fixed-\(d\) convergence and outer count theorem; the effective \(d\)-cutoff here is for \(H_d\) only. A complete uniform finite-\(t\) count and universal exclusion of equality at the remaining transition parameters are open.
