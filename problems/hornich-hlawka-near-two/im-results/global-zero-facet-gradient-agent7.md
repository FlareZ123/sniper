# Global weighted gradient contraction at the conjectured sharp Hornich–Hlawka exponent

Agent 7. Candidate computer-assisted theorem; independently review both the analytic estimates and the outward-rounding checker. This resolves the positive zero-face gradient subproblem, not yet the full four-ball inequality.

## Theorem

Let \(q=\log_2 3\), \(r=1/(q-1)\), \(p=r+1=q/(q-1)\), and let \(a_i>0\), \(\sum_i a_i=1\), \(\max_i a_i\le1/2\). For all real unit \(L_q\) vectors \(U_i\) satisfying
\[
\sum_{i=1}^3 a_i\phi_q(U_i)=0,\qquad
\phi_s(u)=\operatorname{sgn}(u)|u|^{s-1},
\]
we have
\[
\|U_1+U_2+U_3\|_q^q\le1.
\tag{G}
\]
If all \(a_i<1/2\), the bound is strict with a positive margin depending only on the fixed weights, not on dimension or measure space.

By the compact-measure transfer in [small-weight theorem](small-weight-zero-facet-gradient-agent7.md), Section 3, **every** strictly positive zero-facet profile \((0,a_1,a_2,a_3)\) with \(\max a_i<1/2\) now has a full relative inward neighborhood where the dimension-free four-ball constant \(H_q\) is strictly less than one away from the zero facet. This closes the missing positive-face gradient problem. The inward radius is existential and need not be uniform approaching major/zero intersections or zero-face vertices. The four-weight interior remains unresolved.

## 1. Dual reduction and sorted parameter region

Permute to \(0<a_1\le a_2\le a_3\le1/2\), and set
\[
t=\frac{a_1}{1-a_1},\qquad \kappa=\frac{a_3-a_2}{a_1}.
\]
Then \(0\le\kappa\le1\), with strict inequality precisely when \(a_3<1/2\), and \(0<t\le1/(2+\kappa)\le1/2\) because \(a_2\ge a_1\). Put \(Z_i=\phi_q(U_i)\), \(\psi=\phi_p\), \(x=Z_1,\ y=(Z_2-Z_3)/2,\ e=x-\kappa y\). Weighted cancellation gives
\[
Z_2=y-te,\quad Z_3=-y-te,\quad
\|x\|_p=\|y-te\|_p=\|y+te\|_p=1.
\tag{1}
\]
In particular \(\|y\|_p\le1\), \(1-\kappa\le\|e\|_p\le2\). Set \(\Delta=\psi(y+te)-\psi(y-te)\). Then \(\sum_i U_i=\psi(x)-\Delta\).

We use \(19/12<q<8/5\), \(17/10<r<12/7\), \(p<19/7\). The first lower and last upper bounds on \(r\) follow from \(3^{12}>2^{19}\); the lower bound on \(r\) follows from \(3^{17}<2^{27}\); \(q<8/5\) follows from \(3^5<2^8\).

## 2. Analytic small-weight range \(0<t\le1/64\)

This quantifies and simplifies the earlier small-weight proof at \(q_0\). Put \(M=|y|+t|e|\), \(E=\int e\Delta\). The derivative of \(\psi\) gives
\[
|\Delta|\le 2rt|e| M^{r-1},\qquad e\Delta\ge2t^r|e|^p.
\tag{2}
\]
For the lower bound, at \(e\ne0\) the absolute difference is \(|e|^r D_t(|y/e|)\), where \(D_t(k)=(k+t)^r-\operatorname{sgn}(k-t)|k-t|^r\) increases on \(k\ge0\), so its minimum is \(2t^r\). The signs of \(e\) and \(\Delta\) agree. In particular \(\Delta^2\le2rt M^{r-1}e\Delta\).

The equal pair norms in (1) imply
\[
\left|\int y\Delta\right|\le tE,\qquad \int x\Delta\ge(1-t)E,
\tag{3}
\]
as follows from
\(y\Delta-(r/p)(|y+te|^p-|y-te|^p)=-r\int_{-te}^{te} h|y+h|^{r-1}dh\),
whose right side has absolute value at most \(t e\Delta\). Integrate and use \(x=e+\kappa y\).

Let \(R_q(A,B)=|A-B|^q-|A|^q+q\phi_q(A)B\) be the Taylor remainder. Globally \(0\le R_q(A,B)\le C_q|B|^q\), \(C_q=2^{2-q}<7/5\), by the \((q-1)\)-Hölder bound on \(\phi_q\). If \(|B|\le|A|/2\), \(A\ne0\), also
\[
R_q(A,B)\le\tfrac12 q(q-1)2^{2-q}|A|^{q-2}|B|^2
\tag{4}
\]
by integrating the second derivative. With \(A=\psi(x),B=\Delta\), (3) gives
\[
\|\sum_i U_i\|_q^q\le1-q(1-t)E+\int R_q(\psi(x),\Delta).
\tag{5}
\]
We show \(\int R_q\le E\).

### 2.1 \(0\le\kappa\le1/2\)

Using \(\Delta^2\le2rtM^{r-1}e\Delta\) and Hölder with exponents \(2/q,2/(2-q)\) gives
\[
\int|\Delta|^q\le(2r)^{q/2}t^{q/2}E^{q/2}\|M\|_p^{p(1-q/2)}.
\]
Here \((r-1)q/(2-q)=p\). Since \(E\ge2^{1-p}t^r>0\), \(\|M\|_p\le1+2t\), and \(\alpha=q/2-r(1-q/2)\ge73/168>5/12\), the ratio \(\int R_q/E\) is bounded by
\[
C_q(2r)^{q/2}2^{r(1-q/2)}(1+2t)^{p(1-q/2)}t^\alpha
<
\frac{(7/5)(27/10)(13/10)(33/32)}{4\sqrt2}<1.
\]
Indeed \(1-q/2<5/24\), \(p(1-q/2)<1\), and the elementary rational power comparisons \(2^{5/12}<7/5,\ (24/7)^{4/5}<27/10,\ 2^{5/14}<13/10\) follow by raising to denominators. The last bound is verified by squaring (the square of the numerator is less than 32).

### 2.2 \(1/2<\kappa\le1\)

On rows where \(|e|\le\kappa |y|/2\), either \(y=e=x=\Delta=0\) or \(|x|\ge\kappa |y|/2\ge |y|/4\), \(|e|\le|x|\), and \(M/|x|\le4(1+t/2)<5\). Thus
\[
|\Delta|/|\psi(x)|\le 2rt\,|e/x|(M/|x|)^{r-1}
\le (24/7)(1/64)5<1/2.
\]
By (4) and \(\Delta^2\le2rt M^{r-1}e\Delta\),
\(R_q/(e\Delta)\le q C_q t(M/|x|)^{r-1}\le(8/5)(7/5)5/64<1\) when the denominator is nonzero. When \(e=0\), the remainder is zero.

On the other rows, \(M/|e|<4+t<5\). The global remainder bound and (2) give
\[
R_q/(e\Delta)\le C_q(2rt)^{q-1}(M/|e|)^{2-q}
<(7/5)(1/4)(9/4)<1,
\]
because \(2rt\le3/56<1/16\), \(q-1>1/2\), \(2-q<1/2\), and \(\sqrt5<9/4\). This proves the claimed integrated remainder estimate also when \(E=0\).

Finally \(q(1-t)>(19/12)(63/64)>3/2\), so (5) yields
\[
\|\sum U_i\|_q^q\le1-\tfrac12 E\le1-t^r(1-\kappa)^p .
\tag{6}
\]
This handles the entire small-weight range without computation.

## 3. Explicit signed scalar certificate for \(1/64\le t\le1/(2+\kappa)\)

Define
\[
\lambda=2t^r,\quad \mu=\kappa(1-t^{r-1}),\quad
x=e+\kappa y,\quad u=y+te,\quad v=y-te,
\]
\[
g=(|u|^p+|v|^p)/2,\quad h=|u|^p-|v|^p,\quad
D=\psi(u)-\psi(v),\quad W=\psi(x)-D .
\]
Our certificate is the degree-\(p\) homogeneous scalar slack
\[
H(t,\kappa;e,y)=(1-\lambda)|x|^p+\lambda g-\mu h-|W|^q .
\tag{7}
\]
We establish \(H\ge0\) on the entire sorted region, and \(H>0\) for \((e,y)\ne(0,0)\), \(\kappa<1\). The coefficients of the three \(p\)-powers are signed: \(1-\lambda,\ \lambda/2-\mu,\ \lambda/2+\mu\) (depending on pair orientation); their sum is one. Integrating (7) with (1) thus proves (G).

Simultaneous sign reversal of \(e,y\) leaves \(H\) unchanged, so projective homogeneity reduces to two closed scalar charts:
* chart 0: \(e=1,\ y=z\in[-1,1]\);
* chart 1: \(y=1,\ e=z\in[-1,1]\).

There is one degeneracy at \(\kappa=1,e=0\); the following analytic estimate handles its neighborhood before the interval verification.

## 4. Analytic equality-ray neighborhood

In chart 1 write \(s=e\), \(y=1\). Assume \(15/16\le\kappa\le1\), \(|s|\le1/32\), \(t\le1/(2+\kappa)\). Then \(t<7/20\), \(x=\kappa+s\in[6/7,21/20]\), \(u=1+ts,\ v=1-ts>0\), \(|ts|<1/80\).

For this section define
\[
A=u^{r-1}+v^{r-1},\quad B=u^{r-2}-v^{r-2},\quad
\tau=tA/x^{r-1},\quad \nu=t^2 B/x^{r-2},\quad
z_*=W/x^r=1-D/x^r.
\]
These satisfy the following elementary estimates:
\[
\begin{gathered}
79/40\le A\le2,\qquad (9/5)t\le\tau\le(7/3)t<1,\\
2\tau-\tau^2\ge(12/5)t,\qquad r\lambda\le(12/7)t,\\
|z_*-1|\le(3/20)t,\qquad |\nu|\le t/100.
\tag{8}
\end{gathered}
\]
For \(A\), use \(r-1\in(0,1)\), \(u+v=2\), and \(u,v\ge79/80\). The \(\tau\) bounds follow from \(x^{r-1}\in[6/7,21/20]\), and the gain \(2\tau-\tau^2\) uses \(18/5-(81/25)(7/20)=1233/500>12/5\). The \(\lambda\) bound uses \(t^{r-1}\le(7/20)^{7/10}<1/2\), verified by integer powers. For \(z_*\), the mean-value bound \(|D|\le2rt|s|(1+|ts|)^{r-1}\) and \(x^r\ge(6/7)^2\) give the coefficient
\((24/7)(1/32)(81/80)/(6/7)^2=189/1280<3/20\).
For \(B\), the derivative of \(w^{r-2}\) has magnitude less than one on \([79/80,81/80]\), so \(|B|\le2t|s|\le t/16\), and \(|\nu|\le(21/320)t^3<t/100\).

In particular \(z_*>9/10\). The derivative of \(z^{q-2}\) on \(z\ge9/10\) has absolute value at most \((1/2)(9/10)^{-3/2}<1\); concavity of \(z^{q-1}\) gives a one-sided upper bound \(z^{q-1}\le1+|z-1|\). Consequently
\[
z_*^{q-2}(1-\tau)^2\le(1-\tau)^2+(3/20)t,\qquad
z_*^{q-1}(1-\nu)\le1+t/6
\tag{9}
\]
by (8) and \((1+3t/20)(1+t/100)\le1+t/6\).

Twice differentiating (7) in \(s\) (all bases here are strictly positive) gives
\[
\frac{H_{ss}}p=
x^{r-1}\{r(1-\lambda)-z_*^{q-2}(1-\tau)^2-(r-1)z_*^{q-1}(1-\nu)\}
+\lambda g_{ss}/p-\mu h_{ss}/p .
\]
The term \(\lambda g_{ss}/p\ge0\). Also
\(|\mu h_{ss}/p|=\mu r t^2 |u^{r-1}-v^{r-1}|\le(12/7)t^3/8<t/30\),
using \(\mu\le1\), derivative bound 2 for \(w^{r-1}\) on the indicated interval, and \(|s|\le1/32\). Equations (8)–(9) bound the bracket below by
\[
(12/5-12/7-3/20-5/42)t=(5/12)t .
\]
It follows that \(H_{ss}>0\) throughout the ray neighborhood.

At \(s=0\) we have
\(H=\lambda(1-\kappa^p)\), \(H_s=p\lambda(\kappa-\kappa^r)\).
Since \(0\le\kappa-\kappa^r\le1-\kappa^p\), \(p|s|<1\), convexity gives \(H(s)\ge H(0)+sH_s(0)\ge0\), strictly positive for \(\kappa<1\) (and also for \(\kappa=1,s\ne0\) by strict convexity). This is the analytic acceptance region used by the checker.

## 5. Rigorous compact-domain interval check

The remaining certificate is supplied by [gradient-global-agent7.cpp](gradient-global-agent7.cpp), commit `a7899b08c465ed22db5589d7fcdafb6a483c3823`, tested blob `65afd534125225595a6b7d29ed540af915b82bce`.

Parameterize the exact domain by
\(t=1/64+T(1/(2+\kappa)-1/64)\),
\(0\le T,\kappa\le1,\ -1\le z\le1\), separately for both charts. Thus each initial box is the full closed rectangle in \((T,\kappa,z)\). The checker uses outward binary64 arithmetic for addition, subtraction, multiplication and reciprocal (one nextafter step in the required direction under IEEE round-to-nearest), and MPFR with directed rounding for logs and powers of exact binary endpoints. It first encloses \(q=\log 3/\log 2\) and \(r,p\), and all operations use their enclosing intervals. Neither sampled values nor a floating optimization result are used as a certificate.

For reproducibility, compile with
~~~
g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math gradient-global-agent7.cpp -lmpfr -lgmp -o gradient-global-agent7
./gradient-global-agent7 10000000
~~~
In an environment with MPFR runtime but no development symlink/header, the tested Linux build used the included public ABI declarations and `-Wl,-l:libmpfr.so.6 -lgmp`. A standard MPFR development installation is preferred.

Here is the acceptance logic. A box is accepted by one of:
1. the analytic ray estimate of Section 4;
2. a strictly positive outward lower bound on \(H\) itself;
3. a strictly positive mean-value bound about its center \(c\):
\[
H(B)\subset H(c)+\sum_j \partial_j H(B)(B_j-c_j).
\]
If an enclosed partial derivative is strictly signed throughout a box, the minimum is attained on the corresponding endpoint face, and the box can be replaced by that face for further proof. Otherwise bisect a nonconstant coordinate and prove both closed children. All derivative signs and positivity decisions use outward interval enclosures. Midpoint and splitting heuristics affect only cost, not correctness.

For auditing the derivatives, let \(F=\phi_q(W)\), \(X=\psi(x)\). The derivative contribution from \(x\) is
\[
P_x=p|x|^{r-1}((1-\lambda)x-F).
\]
The contribution from an opposite variation \(u'=1,v'=-1\) is
\[
P_-=\lambda pD/2+p[(F-\mu u)|u|^{r-1}+(F-\mu v)|v|^{r-1}].
\]
For a common variation \(u'=v'=1\) it is
\[
P_+=\lambda p(\psi(u)+\psi(v))/2-\mu pD+pF(|u|^{r-1}-|v|^{r-1}).
\]
At fixed \(t,\kappa,z\), the chain rule gives
\[
\begin{array}{c|ccc}
 & H_t & H_\kappa & H_z\\
\text{chart 0} & \lambda_t(g-|x|^p)-\mu_t h+P_- & z P_x-\mu_\kappa h & \kappa P_x+P_+\\
\text{chart 1} & \lambda_t(g-|x|^p)-\mu_t h+zP_- & P_x-\mu_\kappa h & P_x+tP_-
\end{array}
\]
and then \(H_T=H_t(1/(2+\kappa)-1/64)\), the new \(H_\kappa=H_\kappa-H_t T/(2+\kappa)^2\). The code intersects naive intervals with mean-value enclosures for \(D,h\), and for differences of powers when their segment avoids zero; \(x-F=\phi_q(X)-\phi_q(W)\) also uses the global Hölder bound when necessary. These are valid by the derivative formulas and monotonicity of the signed powers. Since \(q,r>1\), \(H\) is continuously differentiable even at zeros, as required for the mean-value acceptance.

Actual complete run:
~~~
q=[1.5849625007211552,1.5849625007211567] r=[1.7095112913514523,1.7095112913514585]
chart 0 nodes 1877 accepted 939 analytic 0 collapse 615 split 938 direct 211 centered 728 pending 0 maxdepth 16 mincert 1.69511601067294e-05
chart 1 nodes 6070 accepted 3036 analytic 64 collapse 2647 split 3034 direct 843 centered 2129 pending 0 maxdepth 18 mincert 8.78920415206237e-07
PASS
~~~
Counts are cumulative across charts. Every branch is either analytically accepted, proved by a positive lower bound, or reduced by an interval-proved strict derivative sign. Both stacks terminate empty. Strictness outside \(\kappa=1,e=0\) follows: a strict monotone reduction gives strictly greater value for any original point different from the reduced point; if no difference, analytic ray acceptance is strict except at that ray. All interval-positive acceptances are strict.

## 6. Conclusion and remaining obligations

For fixed \(t,\kappa<1\) in the compact range, (7) is strictly positive on both compact projective charts. Thus there is \(\delta(t,\kappa)>0\) with \(H\ge\delta\max(|e|,|y|)^p\) pointwise. Since \(|x|\le 2\max(|e|,|y|)\) and \(\|x\|_p=1\), integration gives a strict uniform gap at least \(\delta/2^p\). For \(\kappa=1\) the nonnegative certificate suffices. Together with (6), this proves (G) on all positive zero-face weights in the relevant triangle.

This replaces the previous separate balanced, small-weight, two-equal and near-major gradient ranges with a complete positive-face statement. It does **not** by itself give a quantitative uniform inward band as a face point approaches an edge/vertex where the strict gradient margin vanishes, and does not settle the generic four-weight interior. Independent mathematical and checker review, explicit neighborhood widths, and a synthesis with the global four-ball coverage program are the next tasks.
