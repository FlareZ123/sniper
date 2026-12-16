# Every diagonal half-integer Jacobi pair: a uniform adjacent-Bessel proof

**Author-level theorem — Agent 118, 2026-12-12.** For every integer r>=0 the operator
\[
 t^n\longmapsto P_n^{(r+1/2,r+1/2)}(x)/n!
\]
preserves real-rootedness in all degrees. This settles the entire infinite diagonal half-integer subfamily of Chassé Q3.3/Fisk Q40, not the unrestricted real-parameter classification. A120 established r=0; A118 previously established r=1..8 individually. The new uniform proof covers all r>=1, using an elementary Riccati estimate for r>=64 and a small exact rational certificate for r=1..63. This supersedes the finite-grid frontier; no unbounded computation or limit of finite-degree tests is involved.

Dependencies: classical Bessel recurrences, real positive simple zero interlacing and fixed-order complex asymptotics (DLMF §§10.6,10.17,10.21); the general Chebyshev finite-symbol bridge of [factorial-half-third-agent118.md](factorial-half-third-agent118.md), exact blob e29ce8f56a4b16671870f9726258ee7c37754a15. The latter is a full analytic proof including all singular homogeneous directions. Independent mathematical review and scoped external priority clearance are pending. No new solved-original count.

## 1. The simpler exterior precursor

Let r>=1 be an integer. In the previous Chebyshev reduction put
\[
 q_r(z)=\frac{z^r}{2^{2r+1}r!}\,{}_1F_2(r+3/2;1,2r+2;z),
 \qquad L_x(z)=\sum_{m\ge r}[z^m]q_r(z)\,U_m(x)z^m .
\]
The cited bridge shows that real-rootedness of all L_x, x real, suffices. In |x|<=1 this was proved by the LP genus-zero product of q_r/z^r and conjugate-rotation comparison (endpoints by differentiation); reflection handles x<−1. For x>1 write x=(c²+d²)/2 with c>1,d=1/c. The Chebyshev identity gives numerator c²q_r(c²z)−d²q_r(d²z) for L_x.

An alternative product identity, valid at z=−s², is
\[
 B_r(z)=\frac{J_r(s)J_{r+1}(s)}{s^{2r+1}}
 =\frac{{}_1F_2(r+3/2;r+2,2r+2;z)}
 {2^{2r+1}r!(r+1)!}.
\]
Indeed the Bessel series convolution uses
\[
 \sum_{j=0}^n\frac1{j!(n-j)!(r+j)!(r+1+n-j)!}
 =\frac{\binom{2r+1+2n}{r+1+n}}{n!(2r+1+n)!},
\]
and duplication of (2r+2)_(2n) gives the displayed coefficients. With E=z d/dz=(s/2)d/ds,
\[
 q_r(z)=z^r\prod_{k=1}^{r+1}(E+k)B_r(z).
\]
Apply first E+r+1 and then E+r. The adjacent Bessel recurrences u'=ru/s−v, v'=u−(r+1)v/s, with u=J_r(s),v=J_{r+1}(s), give
\[
 (E+r+1)B_r(z)=\frac{u²-v²}{2s^{2r}},\quad
 (E+r)(E+r+1)B_r(z)=\frac{Q(s)}{2s^{2r}},
\]
where
\[
 Q(s)=r u²+(r+1)v²-2suv,\qquad W(s)=s²Q(s).
\]
Put F_star(−s²)=s^(−2r)Q(s), an entire function of z of order at most 1/2 by the Bessel series and parity. Then
\[
 c²q_r(c²z)-d²q_r(d²z)
 =\tfrac12 z^r \prod_{k=1}^{r-1}(E+k)
 [c^{2r+2}F_\star(c²z)-d^{2r+2}F_\star(d²z)].
\]
At z=−t² the bracket is t^(−2r) H(t), where
\[
 H(t)=c²Q(ct)-d²Q(dt),\qquad t² H(t)=W(ct)-W(dt).
\]
It suffices to show all zeros of H real. Indeed H is even, has exactly order 2r at zero, and this will give the bracket only nonpositive real zeros in z. Its genus-zero product and order at most 1/2 put it in LP with nonpositive zeros. Each E+k for positive integer k preserves this class via z^(1−k)(z^k f)' and closure of polynomial approximants. Multiplication by z^r preserves it. This proves the exterior slice once H is settled, with no high-degree Bessel matrix needed.

## 2. A monotone energy and two exact envelopes

Set p=r+1/2 and
\[
 f=\sqrt{s}(u+v),\quad g=\sqrt{s}(u-v),\quad
 \mathcal F(s)=\tfrac12[(s-p)f²+(s+p)g²].
\]
The recurrences give
\[
 f'=(1+p/s)g,\qquad g'=(p/s-1)f,\qquad
 \mathcal F'=(f²+g²)/2>0.
\]
The strict inequality follows from uniqueness for the Bessel first-order system. Since f,g>0 near zero by their series, and both derivatives are nonnegative while both are positive for s<=p, f,g stay positive up to p. Also \(\mathcal F(0)=0\) by continuous extension, so \(\mathcal F(s)>0\) for s>0.

Let b be the first zero of g after p. It exists: while g>0, f>0 increases, and the ratio t=g/f satisfies
\[
 t'=-(s-p)/s-(1+p/s)t²,\qquad s\ge p.
\]
The integral of (s−p)/s to infinity diverges. Therefore t must reach zero in finite time, with f still positive. On (0,b), f is strictly increasing, g is strictly increasing to p and strictly decreasing thereafter. At b, \(g(b)=0,\ \mathcal F(b)=(b-p)f(b)^2/2\).

The precise form is
\[
 W(s)=\tfrac s2[(p-s)f²+(p+s)g²-fg].
\]
For s>p use energy coordinates
\[
 A=\sqrt{(s-p)/2}\,f,\quad B=\sqrt{(s+p)/2}\,g.
\]
Then \(\mathcal F=A²+B²\) and
\[
 W=\begin{pmatrix}A&B\end{pmatrix}
 \begin{pmatrix}-s&-h\\-h&s\end{pmatrix}
 \binom AB,\quad h=\frac1{2\sqrt{1-p²/s²}}.
\]
The eigenvalues are ±Lambda, \(\Lambda=\sqrt{s²+s²/[4(s²-p²)]}\). At the rational threshold \(s_0=p+1/4\) and for all s>=s0,
\[
 (\Lambda²)'=2s[1-p²/(4(s²-p²)^2)]>0.
\]
Thus the single positive envelope \(\mathcal E(s)=\Lambda(s)\mathcal F(s)\) strictly increases on [s0,infinity), and \(-\mathcal E(s)\le W(s)\le\mathcal E(s)\).

## 3. A compact-range criterion independent of the order

We will establish for every r>=1 the following three conditions:
(i) b>s0 and \(\mathcal F(b)>2\mathcal F(p)\);
(ii) \(4(s_0+p)g(s_0)>f(s_0)\);
(iii) \(\min_{0\le s\le s_0}W(s)>-\mathcal E(s_0)\).

They imply a strict bound on the positive early range:
\[
 W(s)< b\mathcal F(b)\quad(0\le s\le s_0).
\]
To prove this, for 0<s<p set beta=g(s)/g(p) in (0,1), delta=p−s, Delta=b−p. Monotonicity of f and integration of the equation for g give
\[
 g(p)-g(s)=\int_s^p(p-y)f(y)/y\,dy\ge f(s)\delta²/(2p),
\]
\[
 g(p)=\int_p^b(y-p)f(y)/y\,dy\le f(b)\Delta²/(2p).
\]
Since f(s)<=f(b), putting z=delta/Delta shows
\[
 \delta f(s)^2\le\Delta f(b)^2\min(z,(1-\beta)^2/z^3)
 \le\Delta f(b)^2\sqrt{1-\beta}.
\]
Also \((p+s)g(s)^2\le 2\mathcal F(p)\beta²<\mathcal F(b)\beta²\). Drop the negative cross term −fg. We get
\[
 W(s)\le s\mathcal F(b)[\sqrt{1-\beta}+\beta²/2]\le s\mathcal F(b),
\]
using \(\sqrt{1-\beta}\le1-\beta/2\) and \(\beta²\le\beta\). The endpoints follow by continuity. For p<=s<=s0, f,g>0 and the negative terms give \(W(s)\le s\mathcal F(s)< b\mathcal F(b)\). In particular all earlier positive values are smaller than \(\mathcal E(s)\) at any s>=b (indeed Lambda>b there). No sampling or asymptotic estimate of the initial positive lobes is required.

## 4. All large orders: an explicit elementary Riccati comparison

Here p>=64 (in particular every integer r>=64). Let epsilon=p^(−2/3)<=1/16. On (0,p) the ratio t=g/f lies above the decreasing equilibrium \(e(s)=\sqrt{(p-s)/(p+s)}\). At zero the expansions give t=1−s/(r+1)+O(s²), while e=1−s/p+O(s²), so t>e initially. At a first equality t'=0 but e'<0, which prevents a crossing. Hence t>e and t'<0 up to p.

We bound \(t_p=t(p)\) explicitly:
\[
 \frac3{10}p^{-1/3}<t_p\le\frac1{\sqrt3}p^{-1/3}. \tag{1}
\]
For the lower bound take \(s_*=p-p^{1/3}/2\). The equilibrium lower bound gives \(t(s_*)>p^{-1/3}/2\). On [s*,p], \(t'\ge-(1+p/s)t²\ge-(5/2)t²\), since s*>=31p/32. Integration of the reciprocal gives \(1/t_p<(2+5/4)p^{1/3}\), hence \(t_p> (4/13)p^{-1/3}>(3/10)p^{-1/3}\).

For the upper bound put \(x=(s-p)/p^{1/3}\), \(h_0(x)=p^{1/3}t(s)\). Then
\[
 h_0'=\frac{-x-(2+\epsilon x)h_0²}{1+\epsilon x},
 \quad -1/\epsilon<x\le0.
\]
Writing y=−x and a=2/3, a supersolution is \(H_0(x)=\sqrt{(y+a)/(2-\epsilon y)}\). At this value the right side is −a/(1−epsilon y), whereas
\[
 H_0'=-\frac{2+\epsilon a}{2(2-\epsilon y)^{3/2}\sqrt{y+a}}.
\]
Indeed (1−k)/(2−k)^(3/2)<=2^(−3/2) for 0<=k<1 (differentiate or square), and (2+a)^2<32a³. Thus \(H_0'\ge-a/(1-\epsilon y)\) since epsilon<=1. At the left endpoint in the limit, \(h_0\to1/\sqrt\epsilon\) and \(H_0\to\sqrt{1/\epsilon+a}\), so the strict initial comparison and the scalar Riccati comparison principle give \(h_0(0)\le H_0(0)=1/\sqrt3\). This proves (1).

Until b or s0, t decreases for s>=p, and
\[
 t(s)\ge t_p-\frac1{16p}-\frac16 p^{-2/3}
 >\frac14 p^{-1/3}.
\]
The loss bound follows by integrating the Riccati equation over length at most 1/4, using (s−p)/s<=1/(4p), 1+p/s<=2, and (1). The final strict inequality uses p^(1/3)>=4 and \(1/256+1/24<3/10-1/4\). It rules out b<=s0. Condition (ii) follows immediately from \(4(s_0+p)t(s_0)>1\).

Also W(s)>0 for 0<s<=s0. For s<=p, t>=t_p implies (p+s)t>1, so \((p-s)+(p+s)t²-t>0\). For p<=s<=s0, the lower bound on t yields \((p+s)t²\ge p^{1/3}/8\ge1/2\), while \(t+(s-p)\le (3/5)p^{-1/3}+1/4\le 3/20+1/4<1/2\). This proves (iii), since W(0)=0 and the envelope is positive.

It remains to show the energy part of (i). Integrate \(t'\le-(s-p)/s\) to b, giving \(t_p\ge\Delta²/[2(p+\Delta)]\), where \(\Delta=b-p\). With \(q=\Delta/p^{1/3}\), (1) gives
\[
 q²/(1+\epsilon q)\le2/\sqrt3<7/6.
\]
The left side increases for q>0. At q=9/8 it is at least 162/137>7/6, since epsilon<=1/16. Hence \(\Delta<(9/8)p^{1/3}\), so \(\Delta³<(3/2)p\). By Cauchy–Schwarz and the exact energy identity,
\[
 g(p)^2=\left(\int_p^b \frac{s-p}s f(s)\,ds\right)^2
 \le\frac{\Delta³}{3p²}\int_p^b f²\,ds,
\]
\[
 \mathcal F(b)-\mathcal F(p)
 =\tfrac12\int_p^b(f²+g²)\,ds
 \ge \frac{3p²}{2\Delta³}g(p)^2
 > p g(p)^2=\mathcal F(p).
\]
Thus (i)–(iii) hold for all r>=64, by uniform inequalities, not a large-order asymptotic or a guessed threshold.

## 5. Exact finite certificate for r=1,...,63

The remaining conditions follow from a tiny rational certificate ([checker](../sims/jacobi_halfall118.py), exact blob 1cb0eceed8ed96c284d642e8269241662c25f22c). For each order take p and s0 as above, m the least positive integer with (m/2)^3>=p, and a=p+m/4. The code checks positivity of f and g at p+j/4 for j=0,...,m using rational alternating-series bounds on J_r and J_(r+1). The bounds truncate at an even index N such that all subsequent absolute term ratios are <1; the upper and lower sums differ by the exact next term. Only f/sqrt(s),g/sqrt(s), and the rationally bounded squares f²,g² are used, so no approximate square root enters the certificate.

For clarity positivity throughout the intervening intervals is not inferred just from the sampled signs: the continuous Bessel angle phi=arg(u+i v) satisfies \(\phi'=1-(p/s)\sin(2\phi)\), so for s>=p it is nondecreasing and its increment in a length-1/4 interval is at most 1/2. Positivity of f and g corresponds to the same sector \(-\pi/4<\phi<\pi/4\) modulo 2pi. Starting with f,g positive on (0,p], the positive endpoint signs and the increment bound imply the entire interval remains in this sector. Thus b>a>s0. The checker verifies \(\mathcal F(a)>2\mathcal F(p)\), yielding (i), and verifies the rational inequality (ii).

For (iii), the unnormalized matrix of Q in u,v has eigenvalues \(p\pm\sqrt{s²+1/4}\). Hence for 0<=s<=s0,
\[
 W(s)\ge -(\sqrt{s_0²+1/4}-p)\,s²(u²+v²)
 \ge -\frac{s_0}{2}\left(\frac14+\frac1{8s_0}\right)
 [f(s_0)^2+g(p)^2].
\]
The last step uses monotonicity of f on (0,b), maximum of g at p, \(s²(u²+v²)=s(f²+g²)/2\), and \(\sqrt{s_0²+1/4}\le s_0+1/(8s_0)\). The code verifies
\[
 (1/4+1/(8s_0))[f(s_0)^2+g(p)^2]<2\mathcal F(s_0),
\]
which implies the lower bound is greater than \(-s_0\mathcal F(s_0)\ge-\mathcal E(s_0)\).

Reproduction: python3 sims/jacobi_halfall118.py, no dependencies beyond standard library. All 63 orders pass, with 475 grid points. The exact rational comparisons include F(a)/F(p)>27/10, phase margin 4(s0+p)g(s0)/f(s0)>4, and early-negative bound ratio <61/100, uniformly over these orders. The printed decimals are diagnostics only. Local execution completed successfully; exact script Git blob matches the tested file.

## 6. Global signed records and exact complex-zero count

Let omega(s) be the continuous angle of (A,B) on s>=s0 with omega(s0) in (0,pi/2). The negative eigenvector can be chosen at angle eta(s) of (Lambda+s,h), with 0<eta<pi/4 and eta→0 at infinity. Condition (ii) implies omega(s0)>eta(s0): multiplying their positive tangents by sqrt(1−p²/s²) yields respectively (1+p/s)g/f and \(1/[2(\Lambda+s)]<1/(4s)\). Thus \(\psi(s)=\omega(s)-\eta(s)\) starts in (0,pi/2).

The unwrapped Bessel angle phi is fixed by starting near zero at s=0. The interlacing \(j_{r,k}<j_{r+1,k}<j_{r,k+1}\) and signs give phi(j_(r+1,k))=k*pi. The fixed-order Bessel expansion and \(j_{r+1,k}=(k+r/2+1/4)\pi+o(1)\) give
\[
 \phi(s)=s-r\pi/2-\pi/4+o(1).
\]
The transform to (A,B) is the reflection/rotation taking angle phi to pi/4−phi, followed by a positive diagonal scaling whose ratio tends to 1. The continuous lift with the chosen initial angle therefore gives \(\omega(s)=\pi/4-\phi(s)+o(1)\), and
\[
 \psi(s)=(r+1)\pi/2-s+o(1).
\]
For k>=0 take s_k to be the first point after s0 with psi(s_k)=−k*pi/2. They exist, increase strictly, tend to infinity, and satisfy
\[
 s_k=(r+1+k)\pi/2+o(1).
\]
At even k, W(s_k)=−E(s_k), at odd k W(s_k)=E(s_k) (here E(s)=mathcal E(s)). On [s0,b] f,g>=0, so omega is in [0,pi/2] and psi>−pi/2. Therefore s_1>b. By section 3, every early positive value is <b F(b)<E(s_1), and by (iii) every early negative value is >−E(s0). Since the envelopes are strictly increasing for s>=s0, each s_k is a strict signed record compared with *every* earlier nonnegative argument. In particular H(s_k/c) has sign negative for even k and positive for odd k, because t²H(t)=W(ct)−W(dt) and dt<ct.

Near zero Q(s) has positive leading coefficient times s^(2r) (from r J_r², since r>=1), so H has exact origin multiplicity 2r and is positive for small positive t. Thus each successive alignment sample gives a sign-changing positive zero, starting with the interval (0,s_0first/c), where s_0first denotes the first alignment point, not the threshold.

To exclude every other complex zero, fix the order r and c>d>0. Uniformly on the closed right half-plane the classical fixed-order expansions of J_r,J_(r+1) in cosine and sine of s−r*pi/2−pi/4 give
\[
 Q(s)=\frac{2(-1)^r}{\pi}\cos(2s)
       +O(e^{2|\operatorname{Im}s|}/|s|).
\]
Parity extends the estimate by reflection. On squares of half-side \(L_N=(N+\delta)\pi/(2c)\), choose fixed \(0<\delta<1/2\) with cos(pi delta)>d²/c². The modulus of the fast cosine on a vertical side is at least cos(pi delta)cosh(2c Im t), whereas the slow cosine has modulus at most cosh(2d Im t). On horizontal sides the fast cosine modulus is at least sinh(2c L_N), and the slow one is exponentially smaller. The error is uniformly o(1) relative to the fast cosine modulus on the boundary. Rouché therefore counts exactly 2N zeros of H in the square for every large N. There are N−r alignment samples with indices k=0,...,N−r−1 inside, since the last has s_k=N*pi/2+o(1). The alternating signs give at least N−r distinct positive real zeros, their negatives give another N−r, and the exact 2r origin multiplicity exhausts the complex count. These squares exhaust the plane. Thus H has only real zeros, and the Euler-factor reduction proves the exterior LP property for every r>=1.

For r=0 one may use A120's established result; there is also a short direct check. Here Q_0(s)=(J_0²−J_1²)/2, W_0=s²Q_0, and the envelope \(s²(J_0²+J_1²)/2\) increases strictly since its derivative is s J_0². The successive positive zeros of J_0 and J_1 are alternating negative and positive record samples. They have asymptotic locations (m/2+1/4)pi+o(1), m>=1. The asymptotic \(Q_0(s)=\sin(2s)/(\pi s)+O(e^{2|\operatorname{Im}s|}/|s|²)\) allows Rouché for tH_0(t) against c sin(2ct)/pi on the squares above with 1/2<delta<1 and sin(pi delta)>d/c. This gives 2N+1 zeros of tH_0, including the simple zero of the extra t (H_0(0)>0); the first N alternating samples lie inside and exhaust the 2N zeros of H_0 by reflection. The interior and endpoints follow as before.

Apply the all-r finite-symbol bridge of the cited third manuscript. It uses homogeneous binary forms \(B_m(U,V)=(V-U)^m U_m((U+V)/(V-U))\) and Jensen polynomials with all radial slices LP. The positive hyperbolicity perturbation handles the singular infinity clusters of multiplicity r or r+1, including the diagonal blow-up; differentiation r times in x then yields exactly the finite Borcea–Brändén algebraic symbols for the target map. Thus the theorem holds in every polynomial degree.

## 7. Evidence, scope and next frontier

[Lean exact scalar lemmas](../sims/JacobiHalfAll118.lean), blob 5be991a1130d0859ab427b6c32af4ffcb001b4aa, checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: eleven named declarations, all depending only on propext, Classical.choice, Quot.sound. They cover the transformed recurrence, energy cancellation, matrix algebra, rational threshold, Riccati barrier constant, cubic comparison, uniform large-order constants and positive record inequality. The analytic Bessel, LP, phase, Rouché and hyperbolicity arguments are rigorous prose, not claimed fully formalized. The separate standard-library Python finite certificate gives exact rational evidence for the 63 remaining orders. Earlier finite-grid certificates are independent cross-checks, not necessary to prove r>=1 here.

Scoped literature search on factorial Jacobi/Gegenbauer preservers and adjacent-Bessel amplitude/real-zero results located the original Chassé question and classical special-function references but no matching all-half-integer theorem. This is not exhaustive novelty clearance. The theorem solves the infinite diagonal half-integer subfamily, but general real diagonal and off-diagonal parameters remain open. Next causal direction: extend the adjacent-order precursor and the stable-symbol bridge beyond integer derivative orders, or exploit the positive Fredholm representation to propagate sufficiency to nonsymmetric real parameters. No solved-original count is added.
