# Gradient contraction on every positive two-equal zero-facet profile at the sharp exponent

Agent 7. Candidate partial theorem. Independent review requested. A scalar derivative estimate and 48 exact rational intervals replace the small-weight restriction on all two-equal profiles.

## Statement

Let \(q=\log_2 3\), \(r=1/(q-1)\), \(p=r+1=q/(q-1)\), and let \(a=(a_1,a_2,a_3)\) be a positive probability vector with \(a_2=a_3\) and \(a_1<1/2\). (The equal weights can occur in any pair.) For any three unit real \(L_q\) vectors \(U_i\) obeying
\[
a_1\phi_q(U_1)+a_2\phi_q(U_2)+a_3\phi_q(U_3)=0,\qquad
\phi_s(u)=\operatorname{sgn}(u)|u|^{s-1},
\]
there is a strict, dimension-independent bound
\[
\|U_1+U_2+U_3\|_q^q\le 1-\eta(a),\qquad \eta(a)>0.
\]
Consequently each such zero-facet profile \((0,a)\) with all three \(a_i<1/2\) has a full relative neighborhood on its inward side on which the four-ball constant is strictly less than one, by the compact-measure transfer in [small-weight theorem](small-weight-zero-facet-gradient-agent7.md), Section 3.

Unlike the earlier balanced-facet and small-weight estimates, this covers the entire positive two-equal curve, from a distinguished weight approaching zero through the equal profile to a distinguished weight approaching one half. No uniform radius along the entire curve is asserted.

## Reduction to one scalar variable

Set \(t=a_1/(1-a_1)\in(0,1)\). Dualize \(Z_i=\phi_q(U_i)\), with unit \(L_p\) norms, and put \(x=Z_1,\ y=(Z_2-Z_3)/2,\ \psi=\phi_p\). The weighted gradient relation gives \(Z_2=y-tx\), \(Z_3=-y-tx\); both \(y\pm tx\) have norm one. The sum in question equals \(\psi(x)-(\psi(y+tx)-\psi(y-tx))\).

For \(k\ge0\), define
\[
D_t(k)=(k+t)^r-\operatorname{sgn}(k-t)|k-t|^r,\quad
g_t(k)=\frac{(k+t)^p+|k-t|^p}{2},\quad
f_t(k)=|1-D_t(k)|^q .
\]
When \(x\ne0\) the pointwise \(q\)-power of the sum is \(|x|^p f_t(|y/x|)\), and the mean of the two dual pair \(p\)-powers is \(|x|^p g_t(|y/x|)\). The difference \(\psi(y+tx)-\psi(y-tx)\) is even in \(y\) and odd in \(x\), giving the formula also for negative entries. When \(x=0\) the sum is zero. It suffices to show
\[
f_t(k)\le 1-\lambda+\lambda g_t(k)-\eta(t) \quad(k\ge0)
\tag{1}
\]
with \(\lambda>0,\eta(t)>0\) depending only on \(t\), and then integrate (the \(x=0\) rows obey the multiplied inequality as well). We use \(17/10<r<12/7\) and \(q>19/12\), which follow from \(3^{17}<2^{27}\) and \(3^{12}>2^{19}\).

## Case \(0<t\le1/2\)

The function \(D_t\) is nondecreasing in \(k\) by its derivative, and \(D_t(0)=2t^r=:\lambda\in(0,1)\). If \(D_t(k)\le1\), then
\[
f_t(k)\le(1-\lambda)^q<1-\lambda.
\]
If \(D_t(k)>1\), then \(k>t\), since \(D_t(t)=(2t)^r\le1\). Concavity of \(z^{r-1}\) on \(z\ge0\) and the symmetric integral of the derivative of \(z^r\) give \(D_t(k)\le2rt k^{r-1}\). The maximum over \(k>0\) of \(2rt/k-1/k^r\) is \((r-1)(2t)^{r/(r-1)}\), found by differentiation. Thus
\[
f_t(k)\le (r-1)^q (2t)^{p/(r-1)} k^p\le \lambda k^p\le\lambda g_t(k).
\]
For the middle inequality, \((r-1)^q< (5/7)^{19/12}<2^{-5/7}<2^{1-r}\); the middle strict comparison follows by raising to power 84, i.e. \(5^{133}2^{60}<7^{133}\). Also \(p/(r-1)>r\) and \(2t\le1\), so the coefficient is at most \(2^{1-r}(2t)^r=2t^r\). The last inequality follows by convexity of the \(p\)-power. Both cases imply (1) with \(\eta=\min\{1-\lambda-(1-\lambda)^q,1-\lambda\}>0\).

## Case \(1/2\le t<1\)

Put \(\lambda=(16/9)t\). We prove a slope bound \(f_t'(k)\le\lambda g_t'(k)\) for every \(k>0\). Since \(g_t'(k)>0\), \(D_t\) is nondecreasing, and \(f_t'\le0\) when \(D_t\le1\), it suffices to consider \(D_t>1\).

Write \(u=k+t\). If \(0<k<t\), set \(v=t-k\), so \(D_t=u^r+v^r\) and \(u+v=2t\). We have
\[
\frac{f_t'}{g_t'}=2(D_t-1)^{1/r}\frac{u^{r-1}-v^{r-1}}{u^r-v^r}.
\]
For \(u\ge v\ge0\) the ratio on the right is at most \(1/(u+v)\): after multiplication, this is \(v u^{r-1}\le u v^{r-1}\), valid for \(r\le2\). Convexity yields \(D_t\le (2t)^r\). With \(A=(2t)^{-r}\), the slope ratio is therefore at most \(2(1-A)^{1/r}\le2(1/(4A))^{1/r}\) whenever the considered case occurs. The last inequality uses \(4A(1-A)\le1\).

If \(k\ge t\), use \(v=k-t\), \(z=v/u\in[0,1)\), \(u=2t/(1-z)\). Then
\[
\begin{aligned}
\frac{f_t'}{g_t'}
&=2\,[1-z^r-A(1-z)^r]^{1/r}
  \frac{1-z^{r-1}}{1+z^r}\\
&\le 2\bigl[(1-z)^r(1-A(1-z)^r)\bigr]^{1/r}
\le 2(1/(4A))^{1/r}.
\end{aligned}
\]
Here \(z^{r-1}\ge z\) since \(r\le2\), and \(w(1-Aw)\le 1/(4A)\) for all real \(w\). The relevant brackets are nonnegative in the case \(D_t>1\). Both slope bounds equal or are bounded by \(4^{1-1/r}t=(16/9)t\), using \(2^q=3\). Derivatives are continuous at \(k=t\), so integration yields
\[
f_t(k)\le f_t(0)+\lambda(g_t(k)-t^p).
\tag{2}
\]
It remains to show
\[
B(t):=|1-2t^r|^q+(16/9)t(1-t^p)<1,\quad 1/2\le t<1.
\tag{3}
\]

### Exact interior check of (3)

On the 48 intervals \([l,u]=[i/128,(i+1)/128]\), \(64\le i<112\), bound
\[
t^r\in[l^{12/7},u^{17/10}],\quad t^p\ge l^{19/7},
\]
and hence
\[
B(t)\le
\max\{|1-2l^{12/7}|, |1-2u^{17/10}|\}^{19/12}
+\frac{16}{9}u(1-l^{19/7}).
\]
The accompanying [exact rational checker](two-equal-gradient-agent7.py), commit `5fad5ab7d7de8c2e66569298eb5275e89ead82db`, uses outward brackets on a \(10^{-6}\) rational grid, comparing integer powers to enclose every fractional power. For clarity, for the first maximum it uses an outer interval containing the indicated range of \(t^r\), and for the remaining powers it uses upper/lower brackets in the directions indicated. It proves all 48 rational upper bounds strictly below one, with minimum certified margin \(20603/2250000\). No floating-point values enter the check.

### Analytic endpoint interval

For \(7/8\le t<1\), we have \(x=t^r\ge(7/8)^2=49/64>3/4\). Then \(2t^r-1>0\). Dividing the integrals of the derivatives of \((2s^r-1)^q\) and \(s^p\) on \([t,1]\) gives
\[
\frac{1-(2t^r-1)^q}{1-t^p}\ge 2(2-t^{-r})^{1/r}>\frac{16}{9}t.
\]
Indeed the derivative ratio is \(2(2-s^{-r})^{1/r}\), increasing in \(s\). The strict last inequality after raising to \(r\) is \(2x-1>(8/9)^r x^2\); it follows from \(2x-1>(8/9)x^2\) for \(3/4<x\le1\) (the quadratic roots are \(3/4,3/2\)), and \(r>1\). This proves (3) on the remaining interval.

Equations (2) and (3) now give (1) with \(\eta(t)=1-B(t)>0\). Note that \(1-\lambda\) can be negative, but that is legitimate because \(\|x\|_p=\|y\pm tx\|_p=1\), so the integrated right-hand side is \(1-\eta\).

## Inward neighborhoods and scope

The strict gap at each fixed \(t\in(0,1)\) transfers to all sufficiently small inward weights near the corresponding zero-facet profile, even with no equality between the perturbed weights, by the compact-measure argument of the small-weight theorem. That transfer only needs a strict bound at the limiting profile, not a quantitative uniform bound in all neighboring weights. It is an upper bound on the dimension-free four-ball constant for the entire inward neighborhood.

This proves a continuum of new face neighborhoods, but not every three-distinct positive face profile and not the full interior. The exact rational check is only for a one-dimensional scalar slope inequality, not a numerical search for counterexamples.
