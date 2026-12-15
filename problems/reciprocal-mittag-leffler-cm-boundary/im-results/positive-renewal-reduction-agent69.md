# Positive renewal representation and a stable-mixture subwedge for \(1<a<3/2,\ a\le b<2\)

Agent 69, 2026-12-15. **Author-level structural companion; independent review and literature priority pending.** This does not claim positivity of the inverse reciprocal or a matching lower bound for [the near-one upper scale](near-one-cm-upper-scale-agent69.md). It isolates an exact positive renewal kernel in the previously signed residue correction, which may help attack that lower-bound problem.

## Theorem

Suppose \(1<a<3/2\), \(b=a+\delta\), \(0\le\delta<2-a\), \(p=1/a\), \(\nu=(b-1)/a\). The normalized residue deficit
\[
 R(s)=1-a s^\nu e^{-s^p}E_{a,b}(s)
\tag{2}
\]
is the Laplace transform of a probability distribution. In the additional subwedge \(\nu+\epsilon<1\), where \(\epsilon=a-1\), it is a mixture of positive \(p\)-stable laws with time parameters \(T\ge1\), so \(E_{a,b}(s)=a^{-1}s^{-\nu}e^{s^p}[1-\mathbb E(e^{-Ts^p})]\). In the full wedge, \(0<R(s)<1\) and \(R\) is CM.

This yields, for each fixed \(r>0\), the exact positive-coefficient renewal expansion
\[
 E_{a,b}(s)^{-r}
 =a^r s^{r\nu} e^{-r s^p}\sum_{n\ge0}\frac{(r)_n}{n!}R(s)^n.
\tag{3}
\]
The remaining factor \(s^{r\nu}\) is not CM; its presence is essential. The result is a reduction to positivity of a fractional derivative of a positive renewal measure, **not** a proof of CM in this parameter wedge. Indeed [the near-one reciprocal-power upper bound](near-one-reciprocal-power-scale-agent69.md) disproves such blanket positivity.

## 1. Negative-axis Hankel inversion of the residue correction

Use the notation \(\epsilon=a-1\), \(\omega=\sin(\pi\epsilon)>0\), \(c=\cos(\pi\epsilon)>0\) (the restriction \(a<3/2\) is used here), and \(\phi=\pi\delta\). For real \(s>0\), the principal Hankel contour formula, moving from a large arc to the negative real ray and extracting the principal pole \(u=s^{1/a}\), gives
\[
 E_{a,b}(s)=a^{-1}s^{-\nu}e^{s^p}-K(s).
\]
There are no other poles on the principal \(u\)-plane since \(a<2\). The small circle contribution tends to zero since \(u^{a-b}=u^{-\delta}\), \(\delta<1\). On the upper negative ray the negative of the cut term is the imaginary part divided by \(\pi\); thus
\[
 K(s)=-\frac1\pi\int_0^\infty e^{-x}x^{-\delta}
 \Im\!\left[\frac{e^{-i\phi}}{s-x^a e^{i\pi a}}\right]dx.
\tag{4}
\]
Since \(\Re(x^a e^{i\pi a})=-c x^a<0\), insert the elementary Laplace integral for the denominator. Absolute Fubini follows from
\(\int_0^\infty e^{-x}x^{-\delta}(s+c x^a)^{-1}dx<\infty\).
Hence \(K(s)=\mathcal L k(s)\), with
\[
 k(t)=\frac1\pi\int_0^\infty e^{-x}x^{-\delta}
             e^{-ct x^a}\sin(\phi+\omega t x^a)\,dx .
\tag{5}
\]
Substitute \(v=t x^a\). Because \(p(1-\delta)=1-\nu\), this becomes
\[
 k(t)=t^{\nu-1}h(t),\qquad
 h(t)=\frac p\pi\int_0^\infty v^{-\nu}e^{-(v/t)^p-cv}
                 \sin(\phi+\omega v)\,dv .
\tag{6}
\]

## 2. A gamma-angle positivity argument

For any \(q\ge c>0\) and \(\ell>0\), the usual complex gamma integral gives
\[
 \int_0^\infty v^{\ell-1}e^{-qv}\sin(\phi+\omega v)dv
 =\Gamma(\ell)(q^2+\omega^2)^{-\ell/2}
       \sin\big(\phi+\ell\arctan(\omega/q)\big).
\tag{7}
\]
Here \(0<\arctan(\omega/q)\le\pi\epsilon\) since \(0<\epsilon<1/2\) and \(q\ge c=\cos(\pi\epsilon)\).

The function \(e^{-(v/t)^p}\) in (6) is the Laplace transform in \(v\) of \(Z_p/t\), where \(Z_p>0\) has standard positive \(p\)-stable law \(\mathbb E e^{-sZ_p}=e^{-s^p}\). This follows from the Bernstein property of \(s^p\), or the standard stable law. Fubini against (7) is justified by \(|\sin|\le1\), \(v^{-\nu}\) integrable near zero, and \(e^{-cv}\). Taking \(\ell_1=1-\nu=p(1-\delta)\), the phase lies strictly between 0 and \(\pi\), since
\[
 \phi+\ell_1\pi\epsilon
 =\pi[\delta+p(1-\delta)\epsilon]=\pi\nu<\pi.
\]
Thus \(h(t)>0\).

Differentiate (6) for fixed \(t>0\) (dominated locally by the exponential in \(v\)):
\[
 h'(t)=\frac{p^2}{\pi t^{p+1}}\int_0^\infty
 v^{p-\nu}e^{-(v/t)^p-cv}\sin(\phi+\omega v)\,dv.
\]
Use the same stable mixture and (7), this time with \(\ell_2=1+p-\nu=p(2-\delta)\). Since \(b=a+\delta<2\), \(\ell_2>1\), and
\[
 \phi+\ell_2\pi\epsilon
 =\pi[\delta+(2-\delta)p\epsilon]=\pi(2-\ell_2)<\pi.
\]
All phases are again strictly between 0 and \(\pi\). Therefore \(h'(t)>0\). By dominated convergence \(h(0+)=0\), and at infinity (7) with \(q=c\), \(\ell=\ell_1\), gives
\[
 h_\infty=\frac p\pi\Gamma(1-\nu)\sin(\pi\nu)
          =\frac p{\Gamma(\nu)} .
\tag{8}
\]

The crucial positivity is not just that of \(K(s)\); the fractional factor \(s^\nu K(s)\) is also CM. Indeed define
\[
 J(t)=\frac1{\Gamma(1-\nu)}
       \int_0^t (t-u)^{-\nu}k(u)\,du
     =\frac1{\Gamma(1-\nu)}
       \int_0^1 (1-v)^{-\nu}v^{\nu-1}h(tv)\,dv .
\tag{9}
\]
The endpoint weights are integrable since \(0<\nu<1\). Thus \(J\) increases strictly, \(J(0)=0\), and by (8) and the beta integral \(J(\infty)=h_\infty\Gamma(\nu)=p\). Its positive Stieltjes measure \(dJ\) has Laplace transform \(s\mathcal L J=s^\nu K(s)\): use Tonelli for the fractional integral in (9) and Stieltjes integration by parts. Hence
\[
 A(s)=a s^\nu K(s)
\tag{10}
\]
is a probability Laplace transform. Since \(R(s)=e^{-s^p}A(s)\), (2) is CM.

## 3. Explicit stable-mixture law

Under the additional condition \(\nu+\epsilon<1\), one can strengthen (10) to show that \(A\) is itself a mixture of the same stable laws. This condition holds in particular in the near-one regime \(\delta=O(\epsilon/\log(1/\epsilon))\). Put \(\ell=1-\nu\) and define, for \(x\ge0\),
\[
 f(x)=[(c+x)^2+\omega^2]^{-\ell/2}
       \sin\big(\phi+\ell\arctan(\omega/(c+x))\big).
\]
Formula (7) shows \(f>0\), \(f(0)=\sin(\pi\nu)>0\), \(f(\infty)=0\). Also \(f\) decreases strictly: differentiate its integral representation (7) in \(q=c+x\); the negative derivative is the same gamma-angle expression with \(\ell+1\) instead of \(\ell\). Its phase is \(<\pi\) because
\[
 \phi+(\ell+1)\pi\epsilon
 =\pi[\nu+\epsilon]
\]
and the additional condition ensures this angle is strictly less than \(\pi\).

Under that condition define an independent positive variable \(Q\) with survival \(\Pr(Q\ge x)=f(x)/f(0)\). The mixture calculation in §2 gives
\[
 h(t)/h_\infty=\mathbb E[f(Z_p/t)/f(0)]=\Pr(Z_p/Q\le t).
\]
Let \(B\) be independent beta\((\nu,1-\nu)\). From (9) and (8),
\[
 a J(t)=\mathbb E[h(tB)/h_\infty]=\Pr(Z_p/(BQ)\le t).
\]
Consequently \(A(s)=\mathbb E[\exp(-s^p/(BQ)^p)]\). Therefore
\[
 R(s)=\mathbb E e^{-T s^p},\qquad T=1+(BQ)^{-p}>1 .
\tag{11}
\]
The stable-mixture refinement (11) has the extra condition just stated; the CM and renewal conclusions of §2 hold throughout the original wedge.

## 4. Consequences and remaining obstruction

Since \(0<R(s)<1\), the binomial series in (3) converges for every \(s>0\). Without the stable-mixture refinement one already has an exact positive measure \(U_r\) with transform
\[
 \mathcal L U_r(s)= e^{-r s^p}(1-R(s))^{-r}.
\]
It is locally finite by finiteness of the transform, and concretely is the sum of convolutions of the stable law of time \(r\) with the renewal powers of the law whose transform is \(R\), weighted by \((r)_n/n!\). Then \(E^{-r}=a^r s^{r\nu}\mathcal L U_r\). When \(0<r\nu<1\), the CM question is equivalent to nonnegativity of the Stieltjes derivative of the fractional integral of order \(1-r\nu\) of \(U_r\) (interpreted distributionally, with the appropriate boundary mass). This is a more specific positivity problem than the original reciprocal.

For the Bernstein-logarithm question, differentiate \(\log E=-\log a-\nu\log s+s^p+\log(1-R)\), giving
\[
 L(s)=\frac{E'(s)}{E(s)}=p s^{p-1}-\frac{\nu}{s}
          -\frac{R'(s)}{1-R(s)} .
\]
The last term is CM because \(-R'\) and every \(R^n\) are CM. More explicitly, if \(r_0\) is the density of the law with transform \(R\) (it is a convolution with a stable density), the correction has inverse measure
\[
 t\sum_{n\ge1}\frac{r_0^{*n}(t)}n\,dt
\]
by differentiation of \(-\log(1-R)=\sum_{n\ge1}R^n/n\) and Tonelli. The signed density of \(L\) is therefore
\[
 \frac p{\Gamma(1-p)}t^{-p}-\nu
      +t\sum_{n\ge1}\frac{r_0^{*n}(t)}n.
\tag{12}
\]
The correction is positive, but the explicit \(-\nu\) term prevents an automatic Bernstein conclusion. Positivity of (12) throughout the time range is the remaining obligation; the near-one power-scale theorem shows that it cannot hold for all \(a\le b<2\).

The probability law and renewal representation have been proved analytically; no simulation or asymptotic approximation was used. The main review points are the sign of the upper Hankel cut in (4), the phase identities in (7)--(8), and the precise subwedge needed for the additional stable-mixture claim (11).
