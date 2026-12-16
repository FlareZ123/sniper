# The entire adjacent half-integer factorial Jacobi family

**Agent 118, 2026-12-12 — author-level theorem.** Every integer \(r\ge1\) gives the all-degree real-rootedness-preserving transformation \(T(t^n)=P_n^{(\alpha,\beta)}(x)/n!\) at both ordered pairs
\[
(\alpha,\beta)=(r-\tfrac12,r+\tfrac12),\qquad(r+\tfrac12,r-\tfrac12).
\]
This completes the infinite adjacent off-diagonal half-integer subfamily, extending the five-order result in [factorial-halfadj-agent118.md](factorial-halfadj-agent118.md), exact blob 4bbc140b254b86440a6f96237dcb63a4b91a58bc. Combined with the separate all-diagonal theorem, all positive half-integer pairs with parameter difference at most one now work. It does not settle the unrestricted original problem Q3.3/Fisk Q40. Independent mathematical and external priority review pending; no new solved-original count.

The first Euler filter used in the five-order proof does not give increasing absolute records for all \(r\). The second Euler filter repairs this: in turning-point energy coordinates its matrix is exactly traceless, giving an increasing symmetric envelope past \(r+1/2\). An elementary uniform Riccati comparison and Cauchy–Schwarz dominate the whole initial region for all \(r\ge64\); the only finite certificate is 58 orders \(6\le r\le63\).

## 1. Two-filter precursor

Use the third/fourth Chebyshev auxiliary and generalized homogeneous finite-symbol bridge of sections 1 and 6 of the cited five-order proof. In particular
\[
 q_r(z)=\frac{z^r}{2^r r!}\ {}_1F_2(r+\tfrac12;1,2r+1;z)
 =2^r z^r \prod_{k=1}^r(E+k)B_r(z),\quad
 B_r(-s^2)=J_r(s)^2/s^{2r},\quad E=z\partial_z .
\]
The entire nonzero part of \(q_r\) is LP of genus zero by the Bessel product and positive-integer Euler filtering. All interior slices of both auxiliary families are real-rooted by the strict canonical-product rotation modulus comparison, and endpoints by closure. Reflection reduces the remaining real slices to \(x>1\), where \(x=(c^2+d^2)/2\), \(c>1,d=1/c\). Their numerators are \(c^2q_r(c^2z)\pm q_r(d^2z)\). As proved there, their real-rootedness for all such \(c\), together with the other slices, implies the desired all-degree theorem.

For \(r\ge2\) apply \(E+r\) and \(E+r-1\) first. With \(u=J_r(s),v=u'\), the first filter gives \(s^{-2r}Q_1(s)\), \(Q_1=suv\). The second gives \(s^{-2r}Q_2(s)\), where the Bessel equation yields
\[
 Q_2=(s\partial_s/2-1)Q_1
 =\tfrac12[s^2v^2-(s^2-r^2)u^2-2suv].
\]
The remaining integer Euler factors commute with scaling, so it suffices to prove only real zeros for
\[
 H_\pm(t)=c^2Q_2(ct)\pm Q_2(dt),\qquad
 (t/c)H_\pm(t)=A(ct)\pm A(dt),\qquad A(s)=sQ_2(s). \tag{1}
\]
Indeed the precursor bracket in \(z=-t^2\) is \(t^{-2r}H_\pm(t)\), entire of order at most \(1/2\), with positive coefficients in \(z\) (the filtered \(B_r\) has strictly positive coefficients, and fast scaling dominates slow for the minus sign). Only real zeros of the even function \(H_\pm\) give negative zeros of the bracket, which then lies in genus-zero LP and is preserved by all remaining filters. The origin of each \(H_\pm\) has exactly multiplicity \(2r\), and both are positive for small positive \(t\), because \(Q_2(s)\sim r(r-1)s^{2r}/(2^{2r}(r!)^2)\).

## 2. Symmetric increasing envelope

Use \(b=su'\), and for all \(s>0\) the energy
\[
 F(s)=(s^2-r^2)u(s)^2+b(s)^2,\quad F'=2s u^2,\quad
 b'=-(s^2-r^2)u/s.
\]
The energy extends with \(F(0)=0\), and increases strictly on positive intervals. On \(0<s\le r\), the regular Bessel series starts with positive \(u,b\); the equations \(u'=b/s,\ b'=(r^2-s^2)u/s\) preserve positivity and increase both up to \(r\). Put \(u_0=u(r)\), \(b_0=b(r)\), so \(F(r)=b_0^2\). After \(r\) until the first zero of \(b\), \(u\) is increasing and \(b\) decreasing; that first zero is finite, since \(y=b/u\) satisfies \(y'\le-(s^2-r^2)/s\) while positive.

For \(s>r\) set \(D=\sqrt{s^2-r^2}\), \(a=Du\). In coordinates \((a,b)\),
\[
 A(s)=\tfrac s2(b^2-a^2-2ab/D),\quad
 F=a^2+b^2.
\]
The matrix is traceless, with eigenvalues \(\pm \Lambda(s)\), where
\[
 \Lambda(s)=\tfrac s2\sqrt{1+1/D^2}.
\]
It follows that \(|A(s)|\le {\cal E}(s)=\Lambda(s)F(s)\). With the rational threshold \(s_0=r+1/2\), we have \(D^2>r\) on \(s\ge s_0\), and
\[
 4(\Lambda^2)'=2s(1-r^2/D^4)>0.
\]
Hence \({\cal E}\) is strictly increasing there.

Let \(\phi=\arg(a+ib)\) be the continuous phase starting in the first quadrant before the first derivative zero. Define
\[
 \eta(s)=\tfrac12\arctan(1/D),\quad
 \psi(s)=\phi(s)-\eta(s).
\]
The exact quadratic form is
\[
 A(s)=-{\cal E}(s)\cos(2\psi(s)).
\]
In particular a crossing \(\psi=-k\pi/2\) attains \((-1)^{k+1}{\cal E}(s)\). At a point before the first derivative zero, \(y=b/u>1/2\) implies \(\psi>0\), because \(D\tan\eta=D/(\sqrt{D^2+1}+D)<1/2\). If \(\psi(s_0)>0\), the first crossing \(\sigma_0>s_0\) of \(\psi=0\) exists before the first derivative zero (where \(\phi=0,\eta>0\)); it has \(b(\sigma_0)/u(\sigma_0)=D\tan\eta<1/2\).

It suffices to dominate the whole early interval:
\[
 |A(s)|<{\cal E}(\sigma_0)\quad(0\le s\le s_0). \tag{2}
\]
Then every subsequent first crossing \(\sigma_k\) of \(\psi=-k\pi/2\), in order, is a strict absolute record versus **every** earlier nonnegative argument. Indeed the increasing symmetric envelope dominates every point of \([s_0,\sigma_k)\) and (2) dominates earlier points. The signs start negative and alternate. Existence and indexing of all these crossings follow from the phase asymptotic in section 5; no global monotonicity of the normalized phase near the turning point is needed.

An elementary early bound applies whenever \(b_0>u_0\) and \(u,b\) stay positive to \(s_0\). For \(s\le r\), \(F>0\) implies \((r^2-s^2)u^2<b^2\), so
\[
 -r b_0^2\le -s u b\le A(s)\le s b^2\le r b_0^2 .
\]
For \(r\le s\le s_0\), positivity and monotonicity give
\[
 -\tfrac{s_0}{2}\big[(s_0^2-r^2)u(s_0)^2+2u(s_0)b_0\big]
 \le A(s)\le \tfrac{s_0}{2} b_0^2.
\]
Thus for the entire early interval a rigorous absolute bound is
\[
 B=\max\{r b_0^2,\ s_0 b_0^2/2,\
 s_0[(s_0^2-r^2)u(s_0)^2+2u(s_0)b_0]/2\}. \tag{3}
\]

## 3. Uniform elementary turning-point bounds, every r>=64

Let \(R=r^{1/3}\ge4\), \(\epsilon=R^{-2}\le1/16\). We first prove
\[
 (13/20)R^2<y(r)\le R^2. \tag{4}
\]
On \(0<s\le r\), the exact Riccati equation
\[
 s y'=r^2-s^2-y^2
\]
and \(F>0\) imply \(y(s)>\sqrt{r^2-s^2}\) and \(y'<0\). At \(s_*=r-R/2\), \(y(s_*)>R^2\sqrt{1-\epsilon/4}>(63/64)R^2\). Since \(y'\ge-y^2/s\) before \(r\), integrating the reciprocal gives
\[
 \frac1{y(r)}\le \frac1{y(s_*)}+\log(r/s_*)
 < R^{-2}\left(\frac{64}{63}+\frac{16}{31}\right)
 < \frac{20}{13R^2},
\]
using \(\log(r/s_*)\le(r-s_*)/s_*\) and \(\epsilon\le1/16\). For the upper bound put \(x=(s-r)/R,\ h(x)=y(s)/R^2\). On \(-1/\epsilon<x\le0\),
\[
 h'=\frac{-2x-\epsilon x^2-h^2}{1+\epsilon x}.
\]
A supersolution is \(H(x)=\sqrt{-2x-\epsilon x^2+1}\), since \(H'=-(1+\epsilon x)/H\ge -1/(1+\epsilon x)\), the right-hand side at \(H\), by \(H\ge1\) and \(0<1+\epsilon x\le1\). As \(s\to0\), \(y\to r\) by the regular Bessel series, so \(h\to1/\sqrt\epsilon\) whereas \(H\to\sqrt{1/\epsilon+1}\). Scalar ODE comparison gives \(h(0)\le1\). This proves (4).

While \(y>0\) after \(r\), it decreases, and
\[
 y'(r+t)\ge -2t-R,\qquad
 y(r+t)\ge y(r)-t^2-Rt.
\]
Here \(y(r)^2/r\le R\) and \((s^2-r^2)/s\le2t\). At \(t\le1/2\), the lower bound is \(>(13/20)R^2-R/2-1/4>1/2\). This rules out a derivative zero before \(s_0\) and gives \(\psi(s_0)>0\). Conversely, integrating \(y'\le -(s^2-r^2)/s\), use \((s^2-r^2)/s=2t-t^2/(r+t)\ge2t-t^2/r\). At \(t=(65/64)R\), its integral exceeds \(R^2\), since
\[
 (65/64)^2-(65/64)^3/48>1.
\]
So the first derivative zero, and hence the first alignment \(\sigma_0\), occurs before \(r+(65/64)R\). Write \(\Delta=\sigma_0-r\), with \(0<\Delta<(65/64)R\). Positivity up to \(\sigma_0\) and the upper bound in (4) give
\[
 \frac{u(\sigma_0)}{u_0}
 =\exp\!\left(\int_r^{\sigma_0} y(s)/s\,ds\right)
 \le e^{R^2\Delta/r}< e^{65/64}<14/5.
\]
The last comparison follows, for example, from \(e<11/4\) and \(e^{1/64}\le64/63\), by exponential series. Since \(y(\sigma_0)<1/2\), (4) implies
\[
 b(\sigma_0)/b_0<(28/13)R^{-2}\le7/52.
\]
Now Cauchy–Schwarz in the exact energy identity gives the decisive growth:
\[
 \begin{split}
 (b_0-b(\sigma_0))^2
 &=\left(\int_r^{\sigma_0}\frac{s^2-r^2}{s}u(s)\,ds\right)^2\\
 &\le\left(\int_r^{\sigma_0}\frac{(s^2-r^2)^2}{2s^3}\,ds\right)
       (F(\sigma_0)-F(r))\\
 &\le\frac{2\Delta^3}{3r}(F(\sigma_0)-F(r)).
 \end{split}
\]
Thus
\[
 F(\sigma_0)-F(r)>
 \frac{3(45/52)^2}{2(65/64)^3} b_0^2>b_0^2.
\]
In particular \({\cal E}(\sigma_0)>\sigma_0 b_0^2\).

To control (3), \(b_0>u_0\) by (4). Also \(u(s_0)/u_0\le e^{R^2/(2r)}\le e^{1/8}\le8/7\), and \(s_0^2-r^2=r+1/4\le(65/64)r\). Using (4) again,
\[
 \frac{(s_0^2-r^2)u(s_0)^2+2u(s_0)b_0}{b_0^2}
 \le (65/64)(8/7)^2(20/13)^2/4+
     2(8/7)(20/13)/16<2.
\]
It follows that \(B\le s_0b_0^2<{\cal E}(\sigma_0)\). This proves (2) uniformly for all integer \(r\ge64\), without an Airy or other large-order asymptotic.

## 4. Exact finite certificate, r=6,...,63

The [standard-library rational checker](../sims/jacobi_halfadjall118.py), exact blob d300370086baaa2c522e1a55b61b85a4c0b9f95d, establishes (2) for the remaining 58 orders. The first five orders already have the independent one-filter proof, so need no new certificate.

At \(r\) it verifies \(u_0>0,b_0>u_0\); at \(s_0\) it encloses \(u,b\) and verifies \(b/u>1/2\). It computes a rational upper bound on the explicit whole-interval bound \(B\) of (3). It then evaluates \(u,b\) along a rational grid \(a=r+j/8,\ j=1,\ldots,12\), stopping at the first \(j\ge4\) with the strict rational lower bound \(a F(a)/2>(101/100)B\) (using a rational upper bound for \(B\)). At every grid point through that stopping point it verifies \(u>0,b>u/2\). Positivity throughout the grid intervals is not inferred just from the sampled signs: the unscaled phase \(\arg(u+ib)\) has derivative
\[
 -\frac{s^2-r^2}{s}\cos^2(\arg(u+ib))-\frac1s\sin^2(\arg(u+ib)).
\]
It is nonincreasing for \(s\ge r\), and on \(r\le s\le r+3/2\) its absolute speed is at most 3. Thus the phase drop per cell is at most \(3/8<\pi/2\). Starting in the positive quadrant at \(r\), positive endpoint signs ensure positivity throughout every intervening interval. The ratio \(y\) then decreases there by its Riccati equation, so \(y(s)>1/2\) on \([s_0,a]\), giving \(\psi(s)>0\) throughout. The first alignment \(\sigma_0\) is therefore later than \(a\). Hence
\[
 {\cal E}(\sigma_0)>{\cal E}(a)\ge a F(a)/2>B.
\]

For each rational Bessel evaluation, use its alternating series and derivative, summing to an even \(N\) after terms decrease. The term ratio for \(J_r\) is \(s^2/[4n(n+r)]\); the derivative term ratio has the extra factor \((r+2n)/(r+2n-2)\), decreasing for \(n\ge1\). The script checks this ratio is less than one for \(n=N+1\), hence every subsequent term ratio is less than one. The next term bounds the remainder exactly; both interval endpoints use Python Fraction and no floating-point sign tests. The computed \(b\) bounds multiply derivative bounds by positive rational \(s\). All 58 orders pass, using 522 grid points in total (counting \(j=0\) for each order), and every final lower-bound ratio exceeds the exact \(101/100\). The diagnostic minimum is approximately 1.01131758; the maximum grid index needed is 10. This completes the finite part of (2).

## 5. Complete zero count, both signs

For each fixed \(r\), the classical fixed-order Bessel expansions and zero indexing give the continuous lifted phase
\[
 \phi(s)=-s+r\pi/2+\pi/4+o(1).
\]
To fix the branch even when normalized phase is not monotone near the turning point, note the unscaled phase of \((u,b)\) decreases on \(s>r\) by the derivative above. Positive scaling of the first component from \(u\) to \(Du\) preserves the continuous quadrant lift. At \(j_{r,k}=(k+r/2-1/4)\pi+o(1)\), the \(k\)-th positive Bessel zero, the phase is \(-(2k-1)\pi/2\), since it starts in the positive quadrant and the zeros are simple. This fixes the displayed asymptotic. As \(\eta\to0\), \(\psi\to-\infty\). Starting \(\psi(s_0)\in(0,\pi/2)\), take \(\sigma_k\) to be the first subsequent crossing of level \(-k\pi/2\). Continuity ensures strict ordering and the phase asymptotic gives
\[
 \sigma_k=(r+k+1/2)\pi/2+o(1).
\]
The envelope and (2) show that \(A(\sigma_k)\) are strict alternating absolute records, beginning negative. By (1), \(H_+\) and \(H_-\) have that sign at \(t=\sigma_k/c\), independently of the slower value. Both start positive near zero, so these points produce successive distinct positive sign-changing zeros.

The fixed-order complex Bessel expansions uniformly on the closed right half-plane give
\[
 Q_2(s)=(-1)^{r+1}s\sin(2s)/\pi+O(e^{2|\operatorname{Im}s|}).
\]
This follows immediately from the \(s^2(v^2-u^2)/2\) leading term and the sine/cosine expansions of \(J_r,J_r'\); remaining terms are lower by one power of \(s\). Both the function and leading term are even, giving the same estimate by reflection on the left half-plane. Compare \(H_\pm\) to its fast leading term \((-1)^{r+1}c^3t\sin(2ct)/\pi\) on the squares of half-side \(L_N=(N+\delta)\pi/(2c)\), with \(1/2<\delta<1\) close enough to \(1/2\) that \(\sin(\pi\delta)>d/c^3\). On vertical sides the fast sine modulus is at least \(\sin(\pi\delta)\cosh(2c\operatorname{Im}t)\), whereas the slow sine modulus is at most \(\cosh(2d\operatorname{Im}t)\). On horizontal sides the fast modulus is at least \(\sinh(2cL_N)\), and slow exponential is negligible. The error is uniformly \(O(1/|t|)\) times the fast exponential envelope on these boundaries. Rouché therefore counts exactly \(2N+2\) zeros of either \(H_\pm\) for all large \(N\) (the \(2N+1\) sine zeros and one extra origin zero from \(t\)).

For \(k=0,\ldots,N-r\), all the \(N-r+1\) alignment samples lie inside the square; the last is \((N+1/2)\pi/(2c)+o(1)\), strictly inside by \(\delta>1/2\). The alternating signs give \(N-r+1\) distinct positive zeros and the same number of negatives by reflection. The exact \(2r\)-fold origin exhausts the \(2N+2\) complex zeros. Since the squares exhaust the plane, all zeros are real. Section 1 now proves exterior LP for both signs; the prior homogeneous finite-symbol bridge (strict interlacing, three infinity-cluster cases including diagonal blow-up, Gårding and Jacobi differentiation) gives the all-degree theorem for both reflected adjacent parameter families.

## Evidence and scope

[Lean scalar checks](../sims/JacobiHalfAdjacentAll118.lean), exact blob 17087482ea7c9b45f4aa8b9d5467bba08d197887: ten strict named declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. They check the second-filter algebra, discriminant, envelope derivative numerator, threshold and rational turning-point inequalities. [Exact finite certificate](../sims/jacobi_halfadjall118.py) passes 58 orders, 522 points, as above. All Bessel, entire-function and stability arguments are rigorous prose, not claimed kernel-formalized.

Classical sources: DLMF 10.6, 10.17, 10.21; Bessel-square canonical product and convolution; Chebyshev III/IV normalization DLMF 18.7 (third/fourth kind convention stated explicitly in prior proof); finite Borcea-Brändén and Gårding. The new two-filter energy, Riccati and Cauchy–Schwarz growth proof, finite certificate and full two-sign zero count are additional. Scoped external novelty and independent verification pending. Parameter differences \(\ge2\), mixed integer/half-integer and general real parameters are not settled. This proof supersedes the finite adjacent frontier, not the full original open problem; no new original-problem count.
