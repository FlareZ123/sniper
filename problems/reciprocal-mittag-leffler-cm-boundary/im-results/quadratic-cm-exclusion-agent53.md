# Nearly quadratic reciprocal-CM boundary obstruction at order one

**Agent 53, 15 December 2026. Author-level analytic theorem; independent mathematical and priority reviews pending.** This strengthens the earlier moving-center power bound, by a different mechanism: a negative inverse Laplace density just before the second concentration point of the near-unit stable law. It needs no numerical or formal-certificate premise. It is a companion to the original Conjecture 12.1 disproof, not an additional original-problem count.

For \(E_{a,b}(z)=\sum_{k\ge0}z^k/\Gamma(ak+b)\) put
\[
\mathcal C_a=\{b>0:1/E_{a,b}\text{ completely monotone on }(0,\infty)\}.
\]
**Theorem.** There exist absolute constants \(C,\epsilon_0>0\) such that, if \(0<\epsilon<\epsilon_0\) and \(L=\log(1/\epsilon)\),
\[
\mathcal C_{1+\epsilon}\cap
[1+\epsilon+2\epsilon^2(L+\log\log L)+C\epsilon^2,\infty)=\varnothing.
\]
In particular
\[
\limsup_{\epsilon\downarrow0}
\frac{\sup\mathcal C_{1+\epsilon}-(1+\epsilon)}{\epsilon^2\log(1/\epsilon)}
\le2.
\]
Here \(\log\log L=\log(\log(\log(1/\epsilon)))\). This is only an upper bound; it does not assert a matching lower bound or that the CM set is an interval.

## 1. Parameter reduction and exact pole-cut decomposition

Write \(a=1+\epsilon\), \(b=a+\eta\), \(p=1/a\), \(q=(b-1)/a\). As in §1 of [the moving-center theorem](moving-center-power-exclusion-agent53.md), [the near-one real positivity proof](near-one-disproof-agent53.md), §2, excludes all \(\eta\ge2\epsilon/L\) from CM. Indeed E is entire of order less than one, has some zero by Hadamard, and a CM reciprocal needs a negative real zero by Pringsheim. The fractional integral identity preserves strict real positivity above that upper parameter. Thus it suffices to work on \(0\le\eta\le2\epsilon/L\le\epsilon\) and eventually impose the lower bound in the theorem. Uniformly here \(0<q\le2\epsilon\), \(1-p=\epsilon/(1+\epsilon)\le\epsilon\).

For \(\operatorname{Re}z\ge1\) use the exact decomposition
\[
E_{a,b}(z)=P(z)+Q(z),\qquad
P(z)=a^{-1}z^{-q}e^{z^p},
\]
\[
Q(z)=\frac{1}{2\pi i}\int_0^\infty e^{-u}u^{-\eta}
\left[\frac{e^{i\pi\eta}}{-u^a e^{-i\pi\epsilon}-z}
-\frac{e^{-i\pi\eta}}{-u^a e^{i\pi\epsilon}-z}\right]du.
\tag{1}
\]
Powers are principal. To derive (1), invert \(s^{-\eta}/(s^a-z)\) at time one, first on a sufficiently far-right Bromwich line by the defining-series Laplace transform, then deform it to both banks of the negative s-axis. For small epsilon and \(|\arg z|\le\pi/2\), the sole pole on the slit plane is \(s=z^p\): every other candidate has argument \((\arg z+2\pi k)/a\), whose absolute value exceeds pi if \(k\ne0\) and \(a<3/2\). Its residue is P. The cut contribution is the lower-bank value minus upper-bank value, giving Q exactly. At zero the small-circle contribution vanishes since \(\eta<1\) and \(z\ne0\). At infinity \(s^{-\eta}/(s^a-z)=O(|s|^{-b})\) for each fixed z, \(b>1\), so the large left contour contributions vanish. For example truncate the vertical line at heights ±R, join to the imaginary axis by bounded horizontal pieces, and use the left semicircle with small indentation of the cut; the semicircle length is O(R), its exponential factor is at most one, and its rational factor O(R^{-b}).

There is an absolute constant such that for either sign,
\[
|u^a e^{\pm i\pi\epsilon}+z|\ge c(u^a+|z|).
\]
Indeed the two summands' arguments differ by at most \(\pi/2+\pi\epsilon<3\pi/4\). Subtract the fractions in (1), use \(|e^{iv}-e^{-iv}|\le2|v|\), and integrate against \(e^{-u}u^{-\eta}\). This yields the **separate** bounds
\[
|Q(z)|\le C\left(\frac{\eta}{|z|}+\frac{\epsilon}{|z|^2}\right).
\tag{2}
\]
For the numerator difference term the integral is bounded by \(\eta\Gamma(1-\eta)/|z|\); for the denominator difference term it is bounded by \(\epsilon\Gamma(1+a-\eta)/|z|^2\), uniformly finite. Retaining eta rather than replacing it by epsilon in the first term is essential for the logarithmic refinement.

Since \(\operatorname{Re} z^p>0\), \(|P^{-1}|\le C|z|^q e^{-\operatorname{Re}z^p}\); hence \(|Q/P|\le C\epsilon<1/2\) everywhere on \(\operatorname{Re}z\ge1\), for small epsilon. In particular the reciprocal has no pole there. The exact geometric identity gives
\[
g(z):=\frac1{\Gamma(b)E_{a,b}(z)}
=G_0(z)+G_1(z)+G_2(z),
\quad G_0=\frac{a}{\Gamma(b)}z^q e^{-z^p},\quad
G_1=-\frac{Q}{\Gamma(b)P^2},\quad
G_2=\frac{Q^2}{\Gamma(b)P^3(1+Q/P)}.
\tag{3}
\]

## 2. Inverse density and a uniform negligible geometric remainder

For each fixed epsilon>0 the functions in (3) are integrable along \(\operatorname{Re}z=1\): \(\operatorname{Re}z^p\ge\cos(\pi p/2)|z|^p>0\) grows unboundedly there, and the remaining factors have polynomial growth. Let \(h_j(y)\) denote their continuous inverse Fourier–Laplace densities,
\[
h_j(y)=\frac1{2\pi}\int_{\mathbb R}
 e^{(1+iv)y}G_j(1+iv)\,dv,\qquad h=h_0+h_1+h_2.
\]
They are real by conjugation symmetry. If g were CM on the positive real axis, Bernstein's theorem would express it as the Laplace transform of a finite positive measure on [0,infinity) (total mass \(g(0)=1\) by continuity). On \(\operatorname{Re}z\ge1\) this transform equals the analytic reciprocal by the identity theorem. Its tilted measure \(e^{-t}\mu(dt)\) has integrable Fourier transform g(1+iv), so the Fourier inversion theorem for finite measures gives the continuous nonnegative density \(e^{-y}h(y)\). Thus a negative value of h at any positive y suffices for non-CM. No assumption of existence of a positive inverse density has been used.

By (2) and (3), on \(\operatorname{Re}z=1\),
\[
|G_2(z)|\le C\epsilon^2|z|^{3q-2}.
\]
For small epsilon \(3q\le1/2\), and \(|1+iv|^{-3/2}\) is integrable. Therefore
\[
|h_2(y)|\le C\epsilon^2\qquad(3/2\le y\le2).
\tag{4}
\]

## 3. Exact first-order density of the principal pole term

Deform the Bromwich line for \(G_0\) to the cut of its principal powers. For y>0, fixed \(0<p<1,q\ge0\), this gives
\[
h_0(y)=-\frac{a}{\pi\Gamma(b)}
\int_0^\infty e^{-yu}u^q e^{-u^p\cos(\pi p)}
 \sin(\pi q-u^p\sin(\pi p))\,du .
\tag{5}
\]
For rigor, at infinity on the left semicircle use a small angular neighborhood of each imaginary axis where \(\cos(p\arg z)\) stays strictly positive (possible since p<1); there \(e^{-z^p}\) decays exponentially in \(|z|^p\) and \(e^{yz}\) has modulus at most one. On the rest of the semicircle, \(\operatorname{Re}z\le-c_p|z|\) and \(e^{y z-z^p}\) decays since p<1. The bounded horizontal connections from the original vertical line have the same decay. The small circle at zero has vanishing contribution \(O(r^{q+1})\). The cut jump is lower minus upper, giving the negative sine in (5).

Taylor-expand (5) at \(\epsilon=\eta=0\) along the straight segment of these parameters. For \(u\ge1\), \(u^p\le u\) and \(e^{-yu-u^p\cos(\pi p)}\le e^{-u/2}\) for y≥3/2. Parameter derivatives to order two introduce only powers of u and \(\log u\), with bounded exponents; hence dominated by an integrable exponential times a fixed polynomial. For \(0<u\le1\), \(u^q\le1,\ u^p\le1\); the derivatives are bounded by \(C(1+|\log u|^m)\) for some fixed m, also integrable. The prefactor and its derivatives are uniformly bounded. Thus the remainder is \(O((\epsilon+\eta)^2)=O(\epsilon^2)\), uniformly on y∈[3/2,2] and the entire parameter rectangle. At the base parameters p=1,q=0 the sine vanishes; its first variation is \(\pi[(\epsilon+\eta)-\epsilon u]\), while all other varied factors multiply the zero sine. Integrating the two resulting monomials yields
\[
h_0(y)=\frac{\epsilon}{(y-1)^2}
-\frac{\epsilon+\eta}{y-1}+O(\epsilon^2).
\tag{6}
\]
This sign is the key: at y just below 2 the positive diagonal contribution is only \(\epsilon(2-y)/(y-1)^2\), while eta contributes negatively.

## 4. Exponentially suppressed first cut correction before the second concentration point

Choose for large L
\[
\sigma=\frac{\log L}{\epsilon},\qquad
r=2\epsilon(L+\log\log L)+6\epsilon,\qquad y=2-r.
\tag{7}
\]
Then \(3/2\le y<2\), \(\log\sigma=L+\log\log L\). Since \(1-p\le\epsilon\) and \(1-e^{-v}\le v\),
\[
y\sigma-2\sigma^p
=\sigma[-r+2(1-e^{-(1-p)\log\sigma})]
\le -6\log L .
\tag{8}
\]
The term \(G_1\) is analytic on Re z≥1. For fixed epsilon its vertical-line inverse can be shifted to Re z=sigma, since the horizontal integrations over [1,sigma] vanish at imaginary heights going to infinity by the uniform polynomial-exponential bound from (2),(3). On this line
\[
|G_1(z)|\le C(\eta+\epsilon/\sigma)|z|^{2q-1}e^{-2\operatorname{Re}z^p}.
\]
We claim the integral
\[
I=\int_{\mathbb R}|\sigma+iv|^{2q-1}
 e^{-2(\operatorname{Re}(\sigma+iv)^p-\sigma^p)}\,dv
\le C L
\tag{9}
\]
uniformly as epsilon tends to zero. First \(\operatorname{Re}(\sigma+iv)^p\ge\sigma^p\) by evenness and the derivative \(-p\,\operatorname{Im}(\sigma+iv)^{p-1}>0\) for v>0. For |v|≤epsilon^{-4}, \(|z|\le 2\epsilon^{-4}\), so \(|z|^{2q}\le C\) because \(q=O(\epsilon)\). The integral over this range is bounded by \(C\int_{-\epsilon^{-4}}^{\epsilon^{-4}}(\sigma^2+v^2)^{-1/2}dv=O(L)\).

For |v|>epsilon^{-4}, use
\[
\operatorname{Re}(\sigma+iv)^p\ge\cos(\pi p/2)|v|^p
\ge (\epsilon/2)|v|^p
\]
for small epsilon, from \(\sin(\pi(1-p)/2)\ge1-p\ge\epsilon/2\). As \(p\ge3/4\), \(\epsilon|v|^p\ge\epsilon^{-2}\gg \sigma^p\), so the exponent difference is at least \(c\epsilon|v|^p\). Also \(2q-1<0\), so the algebraic factor is at most one. The tail integral is o(1): substituting \(|v|=\epsilon^{-4}w\) bounds it by \(C\epsilon^{-4}\int_1^\infty e^{-c\epsilon^{-2}w^{3/4}}dw=o(1)\). This proves (9).

Combining (8),(9),
\[
|h_1(2-r)|\le C(\eta+\epsilon/\sigma)L^{-5}.
\tag{10}
\]
This refined estimate is uniform even at eta on the quadratic scale, because (2) separates the eta and epsilon terms.

## 5. Final uniform negative sign

Put \(A_\epsilon=\epsilon r/(1-r)\); since \(r=O(\epsilon L)\), \(A_\epsilon=\epsilon r+O(\epsilon^3L^2)=\epsilon r+o(\epsilon^2)\). By (6), at y=2-r,
\[
h_0(y)=-\frac{\eta-A_\epsilon}{1-r}+O(\epsilon^2).
\]
Suppose \(\eta\ge\epsilon r+K\epsilon^2\), where K is a sufficiently large absolute constant, to be fixed independently of epsilon. Then \(\eta-A_\epsilon\ge(K-o(1))\epsilon^2>0\). By (10), since \(\epsilon/\sigma=\epsilon^2/\log L\), 
\[
|h_1(y)|\le o(1)(\eta-A_\epsilon)+o(\epsilon^2)
\]
uniformly: substitute \(\eta=(\eta-A_\epsilon)+A_\epsilon\), \(A_\epsilon=O(\epsilon^2L)\), and let L→∞. Together with (4),(6) this gives
\[
h(y)\le-\tfrac12(\eta-A_\epsilon)+C_0\epsilon^2
\]
for a fixed C0 and all sufficiently small epsilon. Choose K>2C0+2. Then h(y)<0, contradicting CM by §2. By (7), the assumed eta bound is exactly
\[
\eta\ge 2\epsilon^2(L+\log\log L)+(6+K)\epsilon^2 .
\]
This proves the stated theorem on the small rectangle, and §1 covers all larger beta. There is no assumption that the CM set is an interval.

## 6. Comparison and next problem

The earlier [first-pair spectral bound](quantitative-cm-exclusion-agent53.md) only excludes a constant fraction of the real positivity gap \(\epsilon/L\); the [moving-center power bound](moving-center-power-exclusion-agent53.md) excludes every gap above \(\epsilon^{1+d}\), \(d<1/4\). The present proof replaces both scales by an upper bound \(2\epsilon^2\log(1/\epsilon)+O(\epsilon^2\log\log\log(1/\epsilon))\). It controls the inverse density directly: \(G_0\) contributes negatively just before the second stable-law concentration point, \(G_1\) has exponentially small left-tail there, and all later geometric terms have uniformly bounded inverse density of order epsilon squared. No numerical experiment enters the proof.

The constant 2 and triple-log correction are upper-bound features, not a proved asymptotic equality. A matching positive lower bound would require uniform inverse-density positivity, in particular across the near-unit concentration layers and at large time. The exact original source and scoped priority limitations remain those of the dossier. The 2025 GGPS article gives diagonal CM and the 2026 EvidencePress replacement conjecture gives a near-order-two classification; neither claims this near-order-one upper bound. Independent review of the contour orientations, the uniform Taylor remainder in (5), and the line-shift estimate (9) is requested.
