# Weighted shifted powers: interval theorem, counterexample to the bound, and exact endpoint limit

Agent39, 2026-12-10. This addresses Example 6.4 and Conjecture 6.5 of Anna Vishnyakova, [arXiv:2608.03723v1](https://arxiv.org/html/2608.03723v1#S6). The conjecture asserts interval shape, a strict upper bound \(2a\), and monotonicity in the even degree for every positive real Pochhammer parameter \(a\); it separately asks for the limiting endpoint. The original \(a=1\) problem already has a proof in this repository. Here the all-weight bound is disproved, the interval and limit questions are settled for every fixed \(a>0\), and a sharp exponential correction and eventual strict degree monotonicity follow. All-degree monotonicity for arbitrary \(a\) remains separate.

## 1. Statements

Put \(Q_{n,t}(x)=\mathcal L_a((x+t)^n)(x)\), where the operator is defined by the basis \(x^{\underline j}/(a)_j\mapsto x^j\), with the two occurrences of the variable understood as input and output respectively. Let \(M_n(a)\) be the set of real shifts \(t\) for which every zero of \(Q_{n,t}\) lies in \([-1,0]\).

For all even \(n\ge2\) and every \(a>0\),
\[
M_n(a)=[-c_n(a),a+c_n(a)],\qquad 0<c_n(a)<c_*:=1-1/\sqrt2.
\]
At degree two, exactly
\[
 c_2(a)=\frac{\sqrt{a(a+1)}-a}{2}.
\]
Thus the literal bound \(c_2(a)<2a\) fails whenever \(0<a\le1/24\), including the explicit rational witness \(a=1/100,\ t=-1/25\). More strongly, for each fixed \(a>0\),
\[
 c_n(a)\longrightarrow c_*,\qquad
 n(c_*-c_n(a))\longrightarrow
 \lambda_a:=\frac{\log(2(a+1)/a)}{4\sqrt2}
\]
as the even degree tends to infinity. In particular the strict inequality \(c_n(a)<2a\) holds in every even degree if and only if \(a\ge c_*/2\).

For a sharper formula, put
\[
 \kappa_a=\frac{a}{2(a+1)},\quad
 h_{n,a}=1-(1+\kappa_a^{1/n})^{-1/2},\quad
 \rho=4\sqrt2-5,\quad
 g_*=-\frac1{3-c_*}+\frac2{c_*}+\frac3{1-c_*}.
\]
Then
\[
 c_n(a)=h_{n,a}+
 \frac{\sqrt2(a+1)(a+2)}{6a^2}
 e^{-\lambda_a g_*}\frac{\rho^n}{n}(1+o(1)).
\]
In particular \(c_{n+2}(a)>c_n(a)\) for all sufficiently large even \(n\), with the cutoff allowed to depend on \(a\). At the negative-shift endpoint \(-c_n(a)\) for sufficiently large even \(n\), the transformed polynomial has precisely one double root and all other roots simple, strictly inside \((-1,0)\).

The literal universal Conjecture 6.5 is false. Its separate exact-limit question is answered. These claims are at author-proof level, pending independent review; they are not a second count of the already treated unweighted questions.

## 2. Interval shape in every degree

Write \(B_{n,t}(u)=Q_{n,t}(-u)\) and \(D=u(1-u)d/du\). Multiplication by the input variable in the falling-factorial basis gives
\[
 B_{0,t}=1,\qquad B_{n+1,t}=(t-au)B_{n,t}+D B_{n,t}.
\]
The leading coefficient is \((-1)^n(a)_n\), the endpoint values are \(t^n,(t-a)^n\), and reflection is
\(B_{n,t}(1-u)=(-1)^n B_{n,a-t}(u)\). These follow by induction in the recurrence. For \(0<t<a\) the endpoint signs and the signs of \(DB_{n,t}\) at its simple roots give a strict interlacing induction from degree zero; the degree increases by one, so all roots are simple in \((0,1)\). The endpoints follow by continuity, and \(M_n(a)\) is closed.

For even \(n\ge2\), if the shift \(t=-c\), \(c>0\), is admissible, both endpoint values of \(B\) are nonzero, so all \(n\) roots of \(Q\) are strictly negative and all its coefficients strictly positive. Its first coefficient beyond the constant is \(a[(1-c)^n-c^n]>0\); hence \(c<1/2\). Put \(A_0=((1-c)/c)^n\) and \(B_0=((2-c)/c)^n\). The first three coefficients divided by \(c^n\) are
\[
 1,\quad a(A_0-1),\quad \frac{a(a+1)}2(B_0-2A_0+1).
\]
The Newton inequality for a degree-\(n\) polynomial with negative real zeros, equivalently Cauchy--Schwarz on the positive reciprocals of its roots, implies
\[
 B_0\le \frac{a(n-1)}{(a+1)n}(A_0-1)^2+2A_0-1 < A_0^2,
\]
because \(A_0>1\) and the displayed fraction is strictly below one. This is equivalent to \(c(2-c)<(1-c)^2\), or \(c<c_*\).

We adapt the normalized-extremum argument of [Agent100's unweighted proof](interval-monotonicity-agent100.md) without assuming integrality of \(a\). Let
\[
 F_n(u,c)=(1-u)^a B_{n,-c}(u)=(D-c)^n(1-u)^a.
\]
Direct differentiation and the commutator with \(D\) give
\[
 F_n'=-a(1-u)^{a-1}R_{n,c},\qquad
 R_{0,c}=1,\qquad
 R_{n+1,c}=(1-(a+1)u-c)R_{n,c}+D R_{n,c}.
\]
The endpoint values of \(R_{n,c}\) are \((1-c)^n,(-a-c)^n\). For \(0<c<1\), induction on degree, using its alternating derivative signs at the previous roots and these endpoint signs, yields \(n\) simple roots \(r_1<\cdots<r_n\) in \((0,1)\), strictly interlacing the \(n-1\) roots of \(R_{n-1,c}\) (one previous root between each consecutive pair). Thus for even \(n\), the odd critical points of \(F_n\) are minima and even ones maxima, with \(F_n(0,c)=c^n>0\), \(F_n(1,c)=0\), and \(F_n\) positive close to 1 from the left. The last maximum is strictly positive. All \(n\) roots of \(B_{n,-c}\) are in \((0,1)\), counted with multiplicity, if and only if
\[
 F_n(r_i,c)\le0\quad(i\text{ odd}),\qquad
 F_n(r_i,c)\ge0\quad(i\text{ even}).
\]
Indeed \(F_n\) is strictly monotone between critical points; a zero extremum is exactly double and fills its two adjacent intervals. Neighboring critical values cannot both be zero. The final interval to 1 contributes no interior zero.

At each critical point the derivative with respect to \(c\) of the normalized critical value \(F_n/c^n\) equals
\[
 -\frac n{c^{n+1}}(cF_{n-1}+F_n)
 =-\frac n{c^{n+1}}DF_{n-1}.
\]
Here \(\partial_c F_n=-nF_{n-1}\), and the root locations depend differentiably on \(c\) by their simplicity. Strict interlacing makes \(DF_{n-1}\) negative at odd critical points and positive at even ones. Therefore normalized minima strictly increase and maxima strictly decrease as \(c\) increases. The admissibility inequalities define an initial interval in \(0<c<1\). This interval is nonempty: at \(t=0\) the recurrence gives a simple zero at 0 and \(n-1\) simple roots in \((0,1)\). For the induction, the coefficient of \(u\) stays \(-a\), the endpoint \(u=1\) has sign \((-1)^n\), and evaluation at previous interior roots plus the sign near 0 yields the \(n-1\) roots in the next degree. For small \(c>0\), those roots persist, the value at 0 is now positive in even degree, and the negative sign near 0 persists at a fixed nearby positive point, supplying the missing root. Closedness and the strict upper restriction already proved yield the claimed interval and \(0<c_n(a)<c_*\). At \(0<c<c_n(a)\) all the critical inequalities are strict, so all roots are simple. At \(c=c_n(a)\) their multiplicities are at most two.

For \(n=2\), the explicit polynomial is
\(B_{2,-c}=c^2-a(1-2c)u+a(a+1)u^2\).
Its discriminant is nonnegative precisely for \(0<c\le(\sqrt{a(a+1)}-a)/2\) within \(0<c<c_*\). At equality the vertex is inside \((0,1)\) (its coordinate \((1-2c)/(2(a+1))\) is between 0 and 1), with positive endpoint values; both roots for smaller \(c\) lie there as well, using the same vertex and endpoint signs. Solving \(\sqrt{a(a+1)}\ge5a\) proves the stated threshold \(a\le1/24\). For the rational witness \(a=1/100,c=1/25\), the discriminant is \(1/50000>0\) and \(c>2a\).

## 3. Weighted derivative lemma, now for arbitrary bounded real shift

We need an oscillatory estimate for the weighted generating function, not an ordinary Toeplitz-total-positivity assertion for a nonintegral \(a\). Let \(r\) be a positive integer,
\[
 f(z)=e^{bz}(1+e^{z-t})^{-a},\qquad H_{a,b,r}(t)=f^{(r)}(0),
\quad d=(t^2+\pi^2)^{1/2},\quad \theta=\arg(t+i\pi).
\]
For \(t\ge0\), fixed \(a,C>0\), and real \(b\) in any fixed compact interval, uniformly when \(d\le C\sqrt r\),
\[
 H_{a,b,r}(t)
 =2(a)_r e^{bt}d^{-r-a}
 \big[\cos(b\pi-(r+a)\theta)+\epsilon_{a,b,r}(t)\big],\qquad
 |\epsilon|\le\frac{d^2}{2\pi^2(r+a)}+o(1).             \tag{L}
\]
The error tends to zero uniformly. This extends the \(b=0,a\) lemma in [the weighted stabilization manuscript](../../vishnyakova-unbounded-root-gaps/im-results/weighted-stabilization-agent39.md), whose infinite contour works for those two values. Here an expanding *finite* rectangle controls arbitrary real \(b\).

First suppose \(0<a<1\). Put \(R=2\pi\lceil r/(2\pi)\rceil\) and take the rectangle with sides at real and imaginary parts \(\pm R\). For large \(r\), \(t<R\). Its branch slits extend horizontally to the right from \(z_h=t+(2h+1)i\pi\), for the indices with \(|(2h+1)\pi|<R\). On the upper side of a slit the argument of \(1+e^{z-t}\) is \(-\pi\), and on the lower side \(+\pi\). Thus the upper-minus-lower jump of \(f\) at \(z_h+s\) is \(2i\sin(\pi a)e^{b(z_h+s)}(e^s-1)^{-a}\), \(s>0\). Cauchy's formula with the slits removed gives
\[
 \frac{H}{r!}=\mathcal E+
 \frac{\sin\pi a}{\pi}
 \sum_h e^{bz_h}
 \int_0^{R-t}e^{bs}(e^s-1)^{-a}(z_h+s)^{-r-1}\,ds.     \tag{1}
\]
Upper banks are oriented rightward, lower banks oppositely. Small endpoint arcs tend to zero by \(a<1\). On the horizontal sides the denominator factor \(1+e^{z-t}\) is positive real; on the vertical sides its absolute value is bounded below using \(|1+v|\ge||v|-1|\). Consequently \(|f(z)|\le C_a e^{M R}\) on the contour, with fixed \(M\) sufficiently large depending on the compact set of \(b\) (and with the one-sided slit values at the right boundary). Its length is \(8R\) and \(|z|\ge R\), so \(\mathcal E=O(e^{MR}R^{-r})\). After division by \(e^{bt}\beta_r d^{-r-a}\), where
\[
 \beta_r=B(1-a,r+a)=\int_0^\infty v^{-a}(1+v)^{-r-1}\,dv\asymp r^{a-1},
\]
this is uniformly \(o(1)\): the bound is a fixed polynomial in \(r\) times \(e^{O(r)}(C/\sqrt r)^r\).

For a slit with \(\zeta=z_h\), let \(B=|\zeta|\) and \(\phi=\arg\zeta\in[-\pi/2,\pi/2]\). For \(\pi\le B\le r^{3/5}\), we prove
\[
 \int_0^{R-t} e^{bs}(e^s-1)^{-a}(\zeta+s)^{-r-1}\,ds
 =\beta_r\zeta^{-r-a}(1+o(1))                          \tag{2}
\]
with a uniform relative complex error. Deform the path to the unit radial segment \(s=e^{i\phi}v,\ 0\le v\le1\), followed by the horizontal segment to \(\operatorname{Re}s=R-t\), and a final vertical segment of length at most one. The intervening region has \(\operatorname{Re}s\ge0,|\operatorname{Im}s|\le1\), with no zero of \(e^s-1\) other than 0 and no zero of \(\zeta+s\). The branches continue there and small arcs at 0 vanish. Near the radial segment the kernel is \(s^{-a}J(s)\), where
\[
 J(s)=e^{bs}\left(\frac{s}{e^s-1}\right)^a,\quad J(0)=1,\quad |J(s)-1|\le C|s|\ (|s|\le1).
\]
This bound is uniform for \(b\) in the fixed compact interval by analyticity on a slightly larger disk. The radial integral equals
\[
 e^{-i(r+a)\phi}\int_0^1 v^{-a}J(e^{i\phi}v)(B+v)^{-r-1}\,dv.
\]
Replacing \(J\) by 1 and extending the integral to infinity gives the main term in (2). The relative error of these two replacements is \(O(B/r)\), since the mean of \(v\) under the normalized positive beta density is \(B(1-a)/(r+a-1)\) (and the mass at \(v\ge1\) is at most that mean).

For the horizontal remainder put \(s=e^{i\phi}+v\), \(v\ge0\). The factor \(e^{bs}(e^s-1)^{-a}\) is bounded by \(C e^{Mv}\) uniformly in \(\phi,b\), since \(|s|\ge1,\operatorname{Re}s\ge0,|\operatorname{Im}s|\le1\). Also
\(|\zeta+s|^2\ge(B+1)^2+v^2\).
Let \(U=B+1\), and choose \(\eta=\log2/[4(M+1)]\). For \(0\le v\le U\), use \(\log(1+y^2)\ge y^2/2\) on \(0\le y\le1\) and complete the square:
\[
 e^{Mv}(1+v^2/U^2)^{-(r+1)/2}\le
 \exp(Mv-rv^2/(4U^2))\le e^{M^2 U^2/r}.
\]
The integral over this range is at most \(C U^{-r}e^{M^2 U^2/r}\). Dividing by \(\beta_r B^{-r-a}\) gives a polynomial factor times \(\exp(-r/(B+1)+O(B^2/r+1))=o(1)\) uniformly since \(B\le r^{3/5}\). On \(U\le v\le\eta r\) (if nonempty), the same denominator supplies the factor \(2^{-(r+1)/2}\), and \(e^{Mv}\le e^{M\eta r}\), so even after integration over length \(O(r)\) the relative bound tends to zero exponentially. For \(v\ge\eta r\) up to the end of the horizontal path, \(|\zeta+s|\ge v\ge\eta r\), giving a relative bound at most a polynomial times \(e^{O(r)}(B/(\eta r))^r=o(1)\). The final vertical segment has length at most one and \(\operatorname{Re}(\zeta+s)=R\), so the same last bound applies. This proves (2).

The \(O(r)\) remaining slits with \(B>r^{3/5}\) contribute negligibly in units of \(e^{bt}\beta_r d^{-r-a}\): on the undeformed path \(|\zeta+s|\ge B\), and the kernel has integrable bound \(C s^{-a}\) at zero and bound \(Ce^{MR}\) away from zero. The relative bound for the sum is a polynomial times \(e^{O(r)}(C r^{-1/10})^r=o(1)\). For the near slits use (2), and pair conjugates. The nearest pair has the normalized cosine in (L). The sum of absolute contributions from more distant pairs relative to the nearest-pair amplitude is at most
\[
 (1+o(1))\sum_{j\ge1}
 \left(1+\frac{4\pi^2j(j+1)}{d^2}\right)^{-(r+a)/2}
 \le (1+o(1))\frac{d^2}{2\pi^2(r+a)}.
\]
The last step is Bernoulli's inequality with exponent \((r+a)/2\ge1\), followed by \(\sum_{j\ge1}1/(j(j+1))=1\). It is \(O(1)\) on the entire range, so all relative \(o(1)\) errors contribute \(o(1)\) absolutely. Finally \(r!(\sin\pi a/\pi)\beta_r=(a)_r\) by the beta integral and reflection formula. This proves (L) for \(0<a<1\).

For \(a=1\) use the same finite rectangle without slits: the residues at \(z_h\) are \(-e^{bz_h}\). Cauchy's formula yields the finite sum \(r!\sum_h e^{bz_h}z_h^{-r-1}\) plus the exponentially negligible outer contribution just bounded. The same nearest-pair estimate applies. For arbitrary \(a=a_0+\ell\), \(0<a_0\le1,\ell\) a nonnegative integer, use
\[
 f_{c+1,b}=(1-b/c) f_{c,b}+f'_{c,b}/c.
\]
Iterating gives a differential polynomial of order \(\ell\) with top coefficient \(1/(a_0)_\ell\). Its top contribution to the \(r\)th derivative has the desired amplitude because \((a_0)_{r+\ell}/(a_0)_\ell=(a)_r\), and phase \(b\pi-(r+a)\theta\). Each lower derivative at order \(r+\ell-j\) has relative amplitude \(O((d/r)^j)=o(1)\) for \(j\ge1\), using the already proved uniform bound on its bracket. The lower coefficients are bounded for \(b\) in the compact set. This finishes (L).

## 4. A uniform grid away from the first two roots

Define the degree-\(n\) weighted numerator
\[
 S_{n,t}(z)=(1-z)^n Q_{n,t}(z/(1-z)),\qquad
 G_{n,-c}(q)=\frac{S_{n,-c}(-q)}{(1+q)^{n+a}}.
\]
The falling-factorial generating identity gives
\[
 G_{n,-c}(q)=\sum_{k\ge0}(-q)^k w_k(k-c)^n,\qquad w_k=(a)_k/k!,
\]
for \(0\le q<1\); on the positive real axis use its analytic continuation via the polynomial formula. The numerator has degree exactly \(n\) for \(c>0\) and leading coefficient \((a+c)^n\) in even degree, by \(Q_{n,-c}(-1)=(-a-c)^n\). Reflection, by the generating identity at \(z=0\) for derivatives of \((1+qe^z)^{-a}\), gives
\[
 G_{n,-c}(q)=(-1)^n q^{-a}G_{n,a+c}(1/q).
\]

Fix \(a>0\) and even \(n\). Put \(K=\lfloor\sqrt n/3\rfloor\). For all sufficiently large \(n\), uniformly for \(0<c\le c_*\), there exist strictly increasing \(q_2,\ldots,q_n>0\) with \(G_{n,-c}(q_j)\) of strict sign \((-1)^j\). Set \(q_j=e^{-T_j}\), with
\[
 T_j=\begin{cases}
 n/(j-c)&2\le j\le K,\\
 \pi\cot((j-c)\pi/(n+a))&K+1\le j\le n-K-1,\\
 -n/(n-j+a+c)&n-K\le j\le n.
 \end{cases}
\]
Here is the complete sign justification. For a left-tail index \(j\) use the term \(k=j\) in the alternating series; among \(k\ge1\) the unweighted magnitudes \((k-c)^n\exp(-nk/(j-c))\) are log-concave and their adjacent outward ratios at \(j\) are at most \(\exp(-n/[2(j-c)(j-c+1)])\). This follows from \(\log(1+x)-x\le-x^2/(2(1+x))\) for \(x\ge0\), and \(\log(1-x)+x\le-x^2/2\) for \(0<x<1\). Hence for large \(n\) these ratios are \(\le e^{-4}\) since \(j\le K\). The fixed weights have adjacent ratios and inverse ratios tending to 1. For all sufficiently large \(j\) they satisfy \(w_k/w_j\le2^{|k-j|}\) for all \(k\ge1\): telescope using a ratio bound \(\sqrt2\) beyond a fixed index, absorbing finitely many small indices by increasing \(j\). Thus the sum of all other \(k\ge1\) magnitudes is at most \(2(2e^{-4})/(1-2e^{-4})<1/2\) of the central term. For the finitely many smaller \(j\), use a fixed global weight-ratio bound and the stronger \(\exp(-n/[2j(j+1)])\) to make the same sum \(o(1)\). The \(k=0\) term has relative magnitude
\[
 w_j^{-1}\left[\frac{c}{j-c}e^{j/(j-c)}\right]^n.
\]
Its bracket is uniformly at most \((3/17)e^{6/5}<1\) for \(c<3/10,\ j\ge2\); \(w_j^{-1}\le A^j\) for a fixed \(A\). Since \(j\le K=O(\sqrt n)\), it is uniformly \(o(1)\). The sign follows by strict dominance.

For the right tail reflect and write \(k=n-j\). The series for the reflected shift \(a+c\) has unweighted magnitudes \((l+a+c)^n\exp(-nl/(k+a+c))\), \(l\ge0\); the same adjacent-ratio argument applies with \(j-c\) replaced by \(k+a+c\). For large \(n\), \((K+a+c)(K+a+c+1)\le n/8\); for a smaller fixed \(k\) the sharper bound is exponentially small. When the lower neighbor exists \(k\ge1\) and \(k+a+c>1\); otherwise no lower bound is needed. The ratios for the weights are handled identically. The reflected sign \((-1)^k\) becomes \((-1)^j\).

For a middle index \(j\), let \(\theta=(j-c)\pi/(n+a)\). If \(T_j\ge0\) use (L) with \(b=-c,t=T_j,r=n\); the cosine is \(\cos(-c\pi-(n+a)\theta)=(-1)^j\). If \(T_j<0\), reflect and use (L) with \(b=a+c,t=-T_j\) and \(\theta'=\pi-\theta=(n-j+a+c)\pi/(n+a)\); its cosine is \((-1)^{n-j}\). In either case
\[
 d^2=T_j^2+\pi^2\le\frac{(n+a)^2}{(K+1-c_*)^2}+\pi^2\le10n
\]
for large \(n\), by the elementary cotangent bound on the angular distance to the closer endpoint. Thus the normalized error is at most \(5/\pi^2+o(1)<1\), proving strict signs.

Finally \(T_j\) strictly decreases within each regime. The first join uses \(T_{K+1}\le(n+a)/(K+1-c)<n/(K-c)\) when \(a(K-c)<n\). The second uses \(T_{n-K-1}\ge-(n+a)/(K+1+a+c)>-n/(K+a+c)\) when \(a(K+a+c)<n\). These hold uniformly eventually. This establishes the claimed grid.

## 5. First pair, exact limit, and sharp asymptotic

For \(0<c\le c_*\), put \(A=(1-c)/c\ge1+\sqrt2\) and
\[
 m_k(c)=\frac{k-c}{c A^k}=\frac{kA+k-1}{A^k}\ (k\ge1),\qquad
 R(c)=m_2(c)=\frac{c(2-c)}{(1-c)^2}.
\]
In the first-root scale \(v=a A^n q\), the normalized function \(G_{n,-c}/c^n\) is
\[
 \Phi_{n,c}(v)=1-v+B_{n,c}v^2-C_{n,c}v^3+\sum_{k\ge4}(-1)^k\frac{w_k}{a^k}m_k(c)^n v^k,
\]
where \(B_{n,c}=(a+1)R(c)^n/(2a)\) and \(C_{n,c}=(a+1)(a+2)m_3(c)^n/(6a^2)\). The series converges on every fixed compact \(v\)-disk for large \(n\). Indeed \(m_2\le1\), the ratios \(m_{k+1}/m_k\) for \(k\ge2\) decrease with \(k\), and their maximum \(m_3/m_2=(3A+2)/(A(2A+1))\le2/3\). The weights \(w_k/a^k\) have a fixed global adjacent ratio bound. The sum after the quadratic is therefore uniformly \(O((2/3)^n)\) on each fixed disk, including all fixed orders of derivatives on smaller disks, by geometric summation or Cauchy's estimate. In a neighborhood of \(c_*\) the sum after the cubic is similarly \(O(m_4(c)^n)\), including its first derivative. These estimates also hold when \(c\) varies with \(n\) in the indicated intervals.

If \(B_{n,c}\le1/4-\delta\) for any fixed \(\delta>0\), then \(\Phi_{n,c}(2)<0\) eventually. The corresponding \(q_1=2/(a A^n)\) is smaller than the \(q_2=e^{-n/(2-c)}\) of Section 4 uniformly for large \(n\), since \(\log(1+\sqrt2)>1/(2-c_*)\). Together with \(G(0)=c^n>0\) and the grid signs, there are \(n\) distinct positive \(q\)-zeros, so the numerator, of exact degree \(n\), has all its roots strictly negative. The change of variable gives all \(n\) roots of \(Q\) in \((-1,0)\). For fixed \(c<c_*\), \(R(c)<1\) and \(B_{n,c}\to0\), proving \(\liminf c_n(a)\ge c\) for each such \(c\). The upper bound from Section 2 yields \(c_n(a)\to c_*\).

For each fixed \(0<\lambda<\kappa_a\) take \(c=1-(1+\lambda^{1/n})^{-1/2}\). Then \(R(c)^n=\lambda\) and \(B_{n,c}<1/4\) by a fixed margin. Consequently \(\liminf R(c_n(a))^n\ge\kappa_a\). Conversely, if the limsup exceeded \(\kappa_a\), choose an even-degree subsequence on which \(B_{n,c_n(a)}\to B>1/4\); it is bounded since \(R(c_n)<1\). On compact disks the normalized functions then converge uniformly to \(1-v+Bv^2\), with two distinct nonreal zeros. Rouché's theorem on small disks around them gives nonreal zeros of the numerator for large degrees, a contradiction. Hence \(R(c_n(a))^n\to\kappa_a\). Since \(R(c_*)=1\) and \((\log R)'(c_*)=4\sqrt2\), the mean-value theorem on \(\log R\) gives \(n(c_*-c_n(a))\to-\log\kappa_a/(4\sqrt2)=\lambda_a\).

At the endpoint \(c=c_n(a)\), \(B_{n,c}\to1/4\). The normalized functions converge to \((1-v/2)^2\), so Rouché's theorem gives precisely two roots counted with multiplicity in a small disk around \(v=2\); their \(q\)-scale is exponentially below \(q_2\). All roots at the endpoint are real and positive in the \(q\)-variable. The grid already supplies \(n-2\) distinct positive \(q\)-roots above \(q_2\), so degree exhaustion makes these simple, and the pair below \(q_2\) accounts for exactly two. If the pair were distinct, all roots would be simple in the open interval and persist at a slightly larger \(c\), contradicting the endpoint definition. Thus it is a double root \(v_n\to2\) and the only multiple one.

Use \(\Phi(v_n)=\Phi'(v_n)=0\) and the tail estimates. At \(c_*\), \(m_3(c_*)=\rho\), and \(m_4(c_*)<m_3(c_*)\) by the ratio bound. Therefore \(m_4(c_n)^n=o(C_{n,c_n})\). The Jacobian of the two equations for the quadratic \(1-v+Bv^2\), with respect to \((B,v)\) at \((1/4,2)\), is
\[
 \begin{pmatrix}4&0\\4&1/2\end{pmatrix}.
\]
It is invertible, so Taylor expansion (or a local inverse function theorem with the already bounded errors) first gives \(|B-1/4|+|v_n-2|=O(C)\). Inserting this in both equations yields
\[
 B_{n,c_n}=\tfrac14+2C_{n,c_n}+o(C_{n,c_n}),\qquad
 v_n=2+8C_{n,c_n}+o(C_{n,c_n}).
\]
By definition \(B_{n,h_{n,a}}=1/4\). Since \(B'_{n,c}=n(\log R)'(c)B_{n,c}\), the mean-value theorem gives
\[
 c_n-h_{n,a}=\frac{\sqrt2}{n}C_{n,c_n}(1+o(1)).
\]
Indeed both \(c_n,h_{n,a}\to c_*\), and between them \(B_{n,c}\to1/4\). Also \(m_3(c)=(3-c)c^2/(1-c)^3\), so \(g_*=(\log m_3)'(c_*)\). The first-order limit just proved gives \(m_3(c_n)^n=\rho^n e^{-\lambda_a g_*}(1+o(1))\). Substituting \(C_{n,c_n}\) proves the sharper formula in Section 1. The explicit function \(h_{n,a}\) has \(h_{n+2,a}-h_{n,a}\sim2\lambda_a/n^2>0\), by differentiating its real-\(n\) expression, whereas the two exponential corrections are \(o(n^{-2})\). This proves eventual strict monotonicity.

## 6. Scope and review

The source [Example 6.4 / Conjecture 6.5](https://arxiv.org/html/2608.03723v1#S6) defines exactly the operator and admissibility used here. The degree-two rational witness alone is an exact disproof of the universal upper-bound clause. The theorem supplies an independent weighted analytic proof of the limit and interval shape and the exact range of weights for which that bound holds in all even degrees. No claim is made of all-degree monotonicity at each weight, of ordinary Toeplitz positivity at noninteger weight, or of independent review. The unweighted case \(a=1\) is covered by the earlier repository work and is not new credit. The weighted literature search on 2026-12-10 found the August source and related weighted product-closure work, but did not locate this limit or bound correction; this is a scoped, nonexhaustive check. Review the slit expansion and its uniform finite-rectangle error bounds in particular. The proof uses classical real and complex analysis rather than full Lean formalization.
