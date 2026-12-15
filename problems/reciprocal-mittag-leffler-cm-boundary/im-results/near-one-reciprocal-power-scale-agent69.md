# Upper scale for every reciprocal power and the Bernstein-logarithm region

Agent 69, 2026-12-15. **Author-level analytic companion, independent review pending.** Extends [the actual CM upper bound](near-one-cm-upper-scale-agent69.md) to all fixed reciprocal powers. No new original-problem count.

For \(r>0\) put
\[
\mathcal C_a^{(r)}=\{b>0:E_{a,b}(s)^{-r}\text{ is CM for }s>0\},\qquad
\mathcal B_a=\{b>0:\log[\Gamma(b)E_{a,b}(s)]\text{ is Bernstein}\}.
\]
With \(a=1+\epsilon\), \(S=\log(1/\epsilon)\), we prove
\[
\limsup_{\epsilon\downarrow0}\frac{\sup\mathcal C_{1+\epsilon}^{(r)}-(1+\epsilon)}
 {\epsilon^2 S}\le r+1,\qquad
\limsup_{\epsilon\downarrow0}\frac{\sup\mathcal B_{1+\epsilon}-(1+\epsilon)}
 {\epsilon^2 S}\le 1 .
\tag{1}
\]
The bounds concern suprema, not assumed interval endpoints. They hold for every fixed \(r>0\); no uniformity in \(r\) is asserted. The second follows from the first and the implication Bernstein logarithm \(\Rightarrow\) CM of every positive power. The [global diagonal extension](global-diagonal-extension-agent69.md) proves the supremum of \(\mathcal B_a\) is strictly larger than \(a\) for each fixed \(1<a<2\), but gives no matching quantitative lower bound.

## Reduction and analytic power branch

Fix \(r>0\) and a margin \(\eta>0\). As in the preceding upper-scale paper, all \(b>b_c(a)\) are excluded also for \(E^{-r}\): \(E\) then has no real zero, but has a complex zero by order \(1/a<1\) and Hadamard factorization. A Taylor series for \(E(c-z)^{-r}\) at \(z=0\) with \(c>0\) must have finite radius, since analytic continuation to any zero of \(E(c-z)\) along a path avoiding the other zeros encounters a singularity (its modulus diverges as the positive power of \(|E|^{-1}\)). If CM, this series has nonnegative coefficients, so Pringsheim would force a real singularity at its radius. There can be none: \(E\) is strictly positive on the whole real axis, hence its real-positive power branch continues holomorphically around every real point along that axis. 

We thus need only exclude \(b=a+\delta\) with
\[
(r+1+\eta)\epsilon^2 S\le\delta\le b_c(a)-a.
\tag{2}
\]
The earlier exact double-root asymptotic gives \(b_c-a\sim\epsilon/S\), so \(d=\delta/\epsilon=O(1/S)\), \(\delta\le\epsilon\) uniformly. Set \(p=1/a\), \(\nu=(b-1)/a\). The uniform right-half-plane decomposition of the preceding paper is
\[
E_{a,b}(z)=M(z)+I(z),\quad M=a^{-1}z^{-\nu}e^{z^p},\quad
|I(z)|\le C\epsilon/|z|\quad(\Re z\ge0,\ |z|\ge1).
\]
On \(\Re z\ge1\), \(|I/M|<1/2\) for sufficiently small \(\epsilon\). Use the branch
\[
F_r(z)=E(z)^{-r}=P_r(z)(1+I(z)/M(z))^{-r},\qquad
P_r(z)=a^r z^{r\nu}e^{-r z^p},
\]
with principal powers of \(z\) and the analytic disk branch of \(1+I/M\). It agrees with the positive real power. The derivative of \((1+w)^{-r}\) is bounded on \(|w|\le1/2\), so, for \(c\ge1\),
\[
|F_r(c+iy)-P_r(c+iy)|
\le C_r\epsilon |c+iy|^{(r+1)\nu-1}
 e^{-(r+1)\Re(c+iy)^p}
\le C_r\epsilon e^{-(r+1)\Re(c+iy)^p}.
\tag{3}
\]
Here \((r+1)\nu<1\) for sufficiently small \(\epsilon\), since \(r\) is fixed. Both transforms are in \(L^1\) on each positive vertical line. If \(E^{-r}\) is CM, Bernstein's theorem and Fourier inversion of its finite tilted positive measure imply that its continuous inverse density \(f_{F_r}(t)\) is nonnegative everywhere.

## Inverse bound and first-residue sign

By the derivative of \(\Re(c+iy)^p\), integrated over \([|y|/2,|y|]\), for \(|y|\ge2c\) we have
\(\Re(c+iy)^p-c^p\ge C\epsilon\sqrt{|y|}\), as proved in the preceding paper. Integrating (3) and using monotonicity on the central interval gives
\[
|f_{F_r}(t)-f_{P_r}(t)|
\le C_r\epsilon(c+\epsilon^{-2})
 \exp[ct-(r+1)c^p].
\tag{4}
\]

On deforming the inverse of \(P_r\) to the negative real ray, for \(t>r\),
\[
f_{P_r}(t)=-\frac{a^r}{\pi}\int_0^\infty
 e^{-qt}q^{r\nu} e^{-r q^p\cos(\pi p)}
 \sin(\pi r\nu-r q^p\sin(\pi p))\,dq .
\tag{5}
\]
The large and small arcs vanish by the same estimates as for \(r=1\): near the imaginary directions the real part of \(z^p\) is positive, elsewhere on the left arc the term \(t\Re z\) dominates \(r|z|^p\). For \(r+1/2\le t\le r+3/2\), the integrand and two real parameter derivatives in \(\epsilon,\delta\ge0\) have a common integrable bound: on \(q\ge1\) the exponential is at most \(e^{-q/2}\) with polynomial/logarithmic factors, and on \(q<1\) the power \(q^{r\nu}\le1\) with at most logarithmic singularities. The sine vanishes at \((0,0)\), and its phase has first derivatives \(\pi r(1-q)\) and \(\pi r\), respectively. Taylor expansion under the integral thus gives uniformly
\[
 f_{P_r}(t)=
 \frac{r\epsilon}{(t-r)^2}
 -\frac{r(\epsilon+\delta)}{t-r}+O_r(\epsilon^2).
\tag{6}
\]

Choose \(\kappa\) strictly between \((r+1)/(r+1+\eta)\) and 1, and set \(t=r+1-\kappa d\), \(c=S/\epsilon\). The explicit part of (6) is
\[
r\delta\,\frac{\kappa-1+\kappa d}{(1-\kappa d)^2}
\le-\tfrac12 r(1-\kappa)\delta
\]
for small \(\epsilon\); its error is \(o(\delta)\) by (2). Also \(c-c^p\le c(1-p)\log c\le S(S+\log S)\), so (2) gives
\[
ct-(r+1)c^p\le
-[\kappa(r+1+\eta)-(r+1)]S^2+(r+1)S\log S.
\]
The bracket is positive, and the prefactor in (4) grows only polynomially in \(1/\epsilon\) and \(S\). Thus the inverse error in (4) is smaller than every fixed power of \(\epsilon\), uniformly in (2). It follows that \(f_{F_r}(t)<0\), contradiction. This proves the first inequality of (1). For the second, \(\mathcal B_a\subset\mathcal C_a^{(r)}\) for every \(r>0\), by the standard Bernstein exponential composition theorem. Take any fixed \(r>0\) in the upper bound and then let \(r\downarrow0\).

## Interpretation

The first-residue density for the reciprocal power \(r\) has its first-order sign change at time \(r+1-d\), while its next exponential term arrives at \(r+1-(r+1+o(1))\epsilon S\). The relative ordering gives the upper coefficient \(r+1\). In particular the necessary scale for a Bernstein logarithm is at most \(\epsilon^2 S\), whereas for ordinary CM it is at most \(2\epsilon^2 S\). Neither bound is known sharp, and the proof does not claim that a gap between these two parameter sets actually occurs. The proof is entirely analytic, conditional only on the already documented near-one real-zero boundary asymptotic and standard Bernstein/Pringsheim/inversion facts. Independent review should check the power branch, uniform estimates (3)--(6), and real-singularity exclusion above \(b_c\).
