# Uniform-exponent strict gradient contraction and elimination of the one-small-vector threshold obstruction

Agent 7. Candidate computer-assisted theorem, extending and strengthening the endpoint [global gradient theorem](global-zero-facet-gradient-agent7.md). Both analytic and checker review are requested.

## Theorem

Let \(1\le r\le1751/1024\), \(p=1+r,\ q=1+1/r\), and let \(0<a_1\le a_2\le a_3\le1/2\), \(\sum a_i=1\). For any real unit \(L_q\) vectors \(U_i\) with \(\sum a_i\phi_q(U_i)=0\), put \(t=a_1/(1-a_1)\), \(\kappa=(a_3-a_2)/a_1\). Then
\[
\|\sum U_i\|_q^q\le 1-
\begin{cases}
\tfrac12t^r(1-\kappa)^p,&0<t\le1/64,\\
t^r(1-\kappa)/(64\,2^p),&t\ge1/64 .
\end{cases}
\]
At the shared endpoint either bound is valid. In particular there is a strict, explicit dimension-free gap when \(a_3<1/2\). The interval of exponents includes all \(2\le p\le p_0=\log 3/\log(3/2)\): \(3^{1751}>2^{2775}\) (integer comparison) proves \(p_0<1+1751/1024\). It also includes all conjugate exponents \(q_0\le q\le2\).

## 1. Reduction and small weights

Use the notation and identities (1)--(5) of the endpoint theorem. In particular \(0<t\le1/(2+\kappa)\), \(0\le\kappa\le1\), \(x=e+\kappa y\), \(u=y+te,v=y-te\), \(\|x\|_p=\|u\|_p=\|v\|_p=1\), \(\Delta=\phi_p(u)-\phi_p(v)\) and \(E=\int e\Delta\). We have
\[
E\ge2t^r\|e\|_p^p\ge2t^r(1-\kappa)^p,\quad
\|\sum U_i\|_q^q\le1-q(1-t)E+\int R_q(\phi_p(x),\Delta).
\]
The case \(r=1\) satisfies \(R_q=\Delta^2=2te\Delta\) directly. For \(r>1\), we now use \(19/12<q\le2,\ 1\le r<12/7\) and \(t\le1/64\).

For \(\kappa\le1/2\), the same Hölder bound from Section 2.1 gives
\[
\frac{\int R_q}{E}\le
2^{2-q}(2r)^{q/2}2^{r(1-q/2)}(1+2t)^{p(1-q/2)}t^{q/2-r(1-q/2)}.
\]
Use \(2^{2-q}<7/5,\ (2r)^{q/2}\le24/7,\ 2^{r(1-q/2)}<13/10\), \(p(1-q/2)<1\), and \(q/2-r(1-q/2)\ge73/168>5/12\). The product is bounded by
\[
\frac{(7/5)(24/7)(13/10)(33/32)}{4\sqrt2}<5/4
\]
(the squared comparison is rational). For \(\kappa>1/2\) the pointwise argument of Section 2.2 remains valid: the local ratio is bounded by \(2(7/5)5/64<1\), and the complementary ratio by \((7/5)(1/4)(9/4)<1\). These estimates also handle zero denominators by the vanishing remainder there. Thus \(\int R_q\le(5/4)E\). Since \(q(1-t)>3/2\), the claimed small-weight bound follows from the gap \(E/4\).

## 2. Uniform analytic equality-ray neighborhood

For \(t\ge1/64\), define \(H\) as in equation (7) of the endpoint theorem, with \(\lambda=2t^r,\ \mu=\kappa(1-t^{r-1})\). The strengthened scalar claim is
\[
H(t,\kappa;e,y)\ \ge\ \frac{t^r(1-\kappa)}{64}\max(|e|,|y|)^p. \tag{Q}
\]
It suffices by sign symmetry and homogeneity to prove this on the two charts \(e=1, y=z\) and \(y=1,e=z\), \(|z|\le1\).

The analytic ray region is the same as before: \(y=1,\ \kappa\ge15/16,\ |s|=|e|\le1/32\). In the notation \(A,B,\tau,\nu,z_*\) of Section 4 of the endpoint theorem, all its elementary bounds remain valid except we replace \(r\lambda\le(12/7)t\) by \(r\lambda\le2t\) and \(|\nu|\le t/100\) by \(|\nu|\le t/50\). Indeed \(r t^{r-1}\le1\) for \(r\ge1,\ t<7/20<1/\exp(1)\), using \(\log r\le r-1\). The derivative of \(w^{r-2}\) on \([79/80,81/80]\) has absolute value at most 2, so \(|B|\le t/8\) and \(|\nu|\le(21/160)t^3<t/50\). The first inequality of (9) is unchanged because \(2-q<1/2\); the second becomes \(z_*^{q-1}(1-\nu)\le1+(9/50)t\), by multiplication of \(1+3t/20\) and \(1+t/50\).

Consequently the bracket in the displayed formula for \(H_{ss}/p\) is at least
\[
(12/5-2-3/20-9/70)t=(17/140)t.
\]
The remaining potentially negative term has absolute value \(<t/30\), as in the endpoint proof. Hence \(H_{ss}/p>(6/7)(17/140)t-t/30>0\). The calculation remains valid at \(r=1\), when all involved bases in this neighborhood are strictly positive. Finally
\[
H(s)\ge H(0)+sH_s(0)
=\lambda(1-\kappa^p)+s\,p\lambda(\kappa-\kappa^r)
\ge 2t^r(1-\kappa)(1-p/32),
\]
using \(0\le\kappa-\kappa^r\le1-\kappa^p\) and \(1-\kappa^p\ge1-\kappa\). This proves (Q) throughout the ray region.

## 3. Exhaustive four-dimensional interval certificate

The companion checker [gradient-uniform-exponent-agent7.cpp](gradient-uniform-exponent-agent7.cpp), commit 76fc5b1eae33807d4aa60cdcd15e67095559f0eb, tested blob 2b09ab94232871c66381a20a57e3be908e0211bf, proves (Q) on the remaining chart domains. It extends the preceding checker using the exact dyadic interval \(1\le r\le1751/1024\) and enclosing \(p=r+1,q=1+1/r\), while \(t=1/64+T(1/(2+\kappa)-1/64)\). Each initial box has \(T,\kappa\in[0,1],\ z\in[-1,1]\), and the indicated interval for \(r\). The tested objective is \(K=H-t^r(1-\kappa)/64\).

The earlier \(t,\kappa,z\) derivatives are retained with the derivatives of the subtracted term. For auditing the new \(r\) derivative, let \(F=\phi_q(W)\), \(W=\phi_p(x)-\phi_p(u)+\phi_p(v)\), and let \(L_a=|a|^p\log|a|\), with the continuous value zero at \(a=0\). Then
\[
W_r=\phi_p(x)\log|x|-\phi_p(u)\log|u|+\phi_p(v)\log|v|,
\]
and
\[
\begin{aligned}
K_r={}&(1-\lambda)L_x+\lambda(L_u+L_v)/2-\mu(L_u-L_v)
-q F W_r+|W|^q\log|W|/r^2\\
&+\lambda\log t\,(g-|x|^p)+\kappa t^{r-1}\log t\,h
-t^r(1-\kappa)\log t/64 .
\end{aligned}
\]
All logarithmic products at zero are continuous. For the enclosure of \(x^\alpha\log x\) for \(x\ge0,\alpha>0\), it is increasing in \(\alpha\), and for fixed \(\alpha\) its only positive critical point is its minimum \(-1/(\alpha\exp(1))\) at \(x=\exp(-1/\alpha)\). The checker uses endpoint values and the rigorous lower bound \(-3/(8\alpha)\) when the critical point may belong to the interval. This explains the new routines plog and splog. The exponent-zero endpoint in derivatives such as \(|x|^{r-1}\) is handled by an enclosing interval at the zero base (including 1 when \(r=1\)); an overenclosure there is harmless. Derivatives for \(r>1\) extend as one-sided derivatives to the chart boundary at \(r=1\) as needed, and the bound \([0,1]\) encloses all relevant limiting spatial derivatives at the joint base/exponent zero.

Compile as in the earlier checker with MPFR and GMP, IEEE round-to-nearest, no fast-math or contraction. Full actual output (cumulative counts):
~~~
r in [1,1751/1024], q=1+1/r, slack coefficient 1/64
chart 0 nodes 25115 accepted 12558 analytic 0 collapse 6746 split 12557 direct 1476 centered 11082 pending 0 maxdepth 21 mincert 4.75780613820782e-06
chart 1 nodes 100000 accepted 49997 analytic 153 collapse 19949 split 50002 direct 3773 centered 46071 pending 6 maxdepth 29 mincert 4.09280626478424e-09
chart 1 nodes 176928 accepted 88465 analytic 1455 collapse 43689 split 88463 direct 7727 centered 79283 pending 0 maxdepth 29 mincert 4.09280626478424e-09
PASS
~~~
Both stacks are empty. All positive and signed-derivative decisions are outward enclosures, not empirical sampling. For the mean-value enclosure along a segment that meets the endpoint \(r=1\), apply the fundamental theorem along the segment (or approach from \(r>1\)); spatial derivatives at fixed \(r=1\) are the usual derivatives of the linear \(\phi_p\), enclosed by the stated bounds. Thus the endpoint does not invalidate interval reduction.

Integrate (Q). The three signed coefficients of \(|x|^p,|u|^p,|v|^p\) sum to one, and their integrals equal one. Also \(|x|\le2\max(|e|,|y|)\). This yields the second branch of the theorem.

## 4. Consequence for the sharp exponent threshold

In the [local stability and threshold reduction](local-stability-all-exponents-agent7.md), the unresolved one-small-vector alternative at a first failure exponent \(2<p_*\le p_0\) requires noncollinear nonzero \(x,y\) with \(x+y\ne0\) and
\[
\|J_{p_*}(x)+J_{p_*}(y)-J_{p_*}(x+y)\|_{q_*}=1
\]
(or greater than one), where \(J_p(z)=\phi_p(z)/\|z\|_p^{p-1}\). But take \(U_1=J_p(x),U_2=J_p(y),U_3=-J_p(x+y)\) and \(a_i\) proportional to \(\|x\|_p,\|y\|_p,\|x+y\|_p\). These are unit vectors in \(L_q\) satisfying \(\sum a_i\phi_q(U_i)=0\). The three strict triangle inequalities for noncollinear \(x,y\) give \(\max a_i<1/2\). The theorem therefore gives a strict bound below one, contradicting the alternative at every such exponent.

Accordingly, subject to the prior local-stability reduction and independent review of this certificate, a first failure strictly below \(p_0\) must arise from a nondegenerate four-vector equality configuration with all four original vectors and all three complementary pair sums nonzero, not from a vanishing-vector limit. This removes the entire one-small-vector mechanism, not merely the endpoint case. It does not settle the remaining nondegenerate weighted scalar operator problem or prove the full sharp threshold. The quantitative margin also supplies explicit input for zero-facet inward continuation.
