# Sharp logarithmic rate of the two-matrix Schatten rank gap near p=2

Agent 7, 2026-12-02. Candidate quantitative companion to the verified all-exponent rank-gap theorem. No new original-problem count. Independent review and scoped priority check pending.

## Statement

For \(1<p<2\), let \(c_p=c_p(2)\) be the dimension-unrestricted supremum of
\[
\frac{\|X_1+X_2\|_p}{\||X_1|+|X_2|\|_p}
\]
over pairs of real or complex matrices, and let \(d_p=D_{p,2}\) be the corresponding rank-one supremum. Put \(\epsilon=2-p,\ q=p/(2-p),\ \kappa=\sqrt2-1\). There are absolute constants \(C<\infty\), \(p_0<2\) such that
\[
0<c_p-d_p\le C\epsilon q^2\kappa^{2q-2}\qquad(p_0<p<2).
\]
In particular, for both fields,
\[
\boxed{\lim_{p\uparrow2}(2-p)\log(c_p-d_p)
= -4\log(1+\sqrt2).}
\]
The same limit holds with \(c_p\) replaced by \(c_p(2,n)\) for every fixed \(n\ge3\), and indeed uniformly for dimension choices \(n(p)\ge3\). The exponent gap between the previous lower exponent \(-4\log(1+\sqrt2)\) and upper exponent \(-3\log(1+\sqrt2)\) is thereby closed. The exact constant and leading prefactor remain open.

## 1. Stationary setting and precise rank-one comparison

We use the equal-diagonal-block positive Gram optimization for arbitrary finite positive rank caps, including the rank saturation of Agent 38 and the stationary comparison of Agent 6. References:
* [Rank profile saturation](rank-profile-saturation-review-agent38.md), independently reviewed.
* [Maximal multiplier upper](maximal-multiplier-upper-agent6.md), pinned blob 3cbafcce89988b1ad7b435e0a1f10b0ea28d7bdf.
* [Direct rank-one comparison](rank-one-comparison-near-two-agent6.md), pinned blob a8a989003b4a621fdeaf365dafeaaae10c3572ae.
* [Agent 26 lower prefactor and independent review](independent-review-b-agent26.md), pinned blob 5e77bccf9cbf4a8e966915f22dcb7ba93bc5be64.

For an optimizing finite positive rank profile let \(G,L>0\) have equal corresponding diagonal blocks. Set \(R=\operatorname{tr}(G^{1/2}LG^{1/2})^{p/2}/\operatorname{tr}G^p\), and use the stationary positive multipliers \(D,E\), with
\[
D+E=2RG^{p-1},\quad GE=DL,\quad [D,L-G]=0.
\]
The multiplier \(D\) is block diagonal. Scale the pair so its largest \(D\)-eigenvalue is 1. By the maximal-multiplier argument there is a positive common scalar direction and a paired negative unit vector \(w\) satisfying
\[
Dw=w,\quad (L-G)w=-s w,\quad
R=R_p(x)=\tfrac12(1+x)x^{(p-2)/2},\quad
s=(x-1)x^{1/(q-1)}
\]
for \(x>1\). Here and below all constants are independent of rank caps and dimension. Agent 6's scalar bounds give \(x=\sqrt2+O(\epsilon)\), \(s=\kappa+O(\epsilon)\), \(R=(1+\sqrt2)/2+O(\epsilon)\). Write
\[
A=D^{-1/2}GD^{-1/2},\qquad
L=D^{-1/2}A^qD^{-1/2},\qquad
E=D^{-1/2}A^{q-1}D^{-1/2}.
\]
The stationary norm bound \(\|A\|^{q-p}\le2R\) implies \(\|A\|,\|G\|\le2\) sufficiently close to 2. Let \(\mu\) be the spectral probability measure of \(A\) at \(w\); define
\[
a=\langle w,Gw\rangle=\int\lambda\,d\mu,\quad
l=\langle w,Lw\rangle=\int\lambda^q\,d\mu,\quad
a=s+l,\quad J=l-a^q\ge0.
\]
The inequality \(J\ge0\) is scalar Jensen. The stationary relation gives \(2R\langle w,G^pw\rangle=2a-s\). With \(h(v)=2Rv^p-2v+s\), strong scalar Jensen on \([0,2]\) yields
\[
h(a)+c\sigma^2\le0,\qquad
\sigma^2=\|(G-a)w\|^2,\quad c\ge c_*>0.
\]
As in the direct rank-one comparison, \(h(s)\ge0\) and \(h'(s)\ge-\epsilon\); uniform strong convexity then gives \(l=O(\epsilon)\) and \(a=\kappa+O(\epsilon)\).

For clarity recall the exact rank-one comparison from Agent 6, section 2. Let \(b=b(s)\) be the unique root near \(\kappa\) of \(b-b^q=s\) and \(H=h(b)\). In the rank-one optimizer \(H=0\) at its value of \(x\). The derivative in \(x\) of this scalar expression is uniformly positive near \(\sqrt2\) (its limit is the derivative of \((1+x)(x-1)^2-(x-1)\) there). Thus
\[
H\ge c_1(R-d_p^p)\ge0
\]
for a constant \(c_1>0\). Since \(a-a^q=s+J\), the derivative of \(v-v^q\) on the compact neighborhood of \(\kappa<1\) is at least \(1/2\) near \(p=2\), giving \(0\le a-b\le2J\). Since \(b\ge s\), convexity and \(h'(s)\ge-\epsilon\) give \(h(a)\ge H-2\epsilon J\). Consequently
\[
H+c\sigma^2\le2\epsilon J. \tag{1}
\]
All these estimates hold for arbitrary finite positive rank caps. Zero-rank cases have ratio at most 1.

Set \(z=(A-a)w,\ u=(G-a)w=D^{1/2}z=(L-l)w\). Since \(Dw=w\), both are orthogonal to \(w\). Multiplying \(u=(L-l)w\) by \(D^{1/2}\) gives
\[
Dz=(A^q-l)w,\qquad
\sigma^2=\langle z,Dz\rangle
=\int(\lambda-a)(\lambda^q-a^q)\,d\mu. \tag{2}
\]
The integrand is nonnegative.

## 2. New unweighted spectral variance estimate

We prove the dimension-uniform bound
\[
\boxed{\int(\lambda-a)^2\,d\mu=\|z\|^2\le C_2 l.} \tag{3}
\]
This eliminates the loss caused by bounding the absolute mean deviation through a weight of size \(a^{(q-1)/p}\).

Write \(t=p-1\in(0,1)\). From \(G=D^{1/2}AD^{1/2}\le\|A\|D\), Loewner–Heinz monotonicity and stationarity,
\[
 A^{q-1}=D^{1/2}ED^{1/2}
 \le2R D^{1/2}G^tD^{1/2}\le C_3D^{1+t}=C_3D^p.
\]
Hence \(A^q\le\|A\|A^{q-1}\le C_4D^p\) and \(L\le C_4D^t\).

Positive-semidefinite Cauchy–Schwarz for \(L\), applied to any \(v\perp w\), gives
\[
|\langle v,u\rangle|^2=|\langle v,Lw\rangle|^2
\le l\langle v,Lv\rangle\le C_4 l\langle v,D^t v\rangle.
\]
Use \(v=D^{-t}u\), which is perpendicular to \(w\). If its resulting quadratic form is zero, the next bound is trivial; otherwise cancel it to get
\[
\langle z,D^\epsilon z\rangle=\langle u,D^{-t}u\rangle\le C_4 l. \tag{4}
\]

Choose a fixed \(a_{\min}>0\) with \(a\ge a_{\min}\) uniformly near 2, say \(\kappa/2\), put \(b_0=a_{\min}/4\), and choose \(0<\xi<1\) such that \(\xi^{3/2}/b_0\le a_{\min}\). Restrict to \(p\ge3/2\). Let \(P=1_{D<\tau}\) with \(\tau=\xi^q\) and \(Q=1_{A\ge b_0}\). These spectral projections need not commute. The preceding operator bound implies
\[
Q\le b_0^{1-q}A^{q-1}\le C_3 b_0^{1-q}D^p.
\]
Compressing to \(P\) gives
\[
\|PQ\|^2=\|PQP\|\le C_3 b_0^{1-q}\tau^p
=C_3 b_0(\xi^p/b_0)^q\le C_3 b_0 a_{\min}^q\le C_3 b_0 l.
\]
Here \(l\ge a^q\) by Jensen. On the complement of \(P\), \(D^\epsilon\ge \tau^\epsilon I=\xi^p I\ge \xi^2 I\); thus (4) controls \(\|(I-P)z\|\le C_5\sqrt l\). Also \(Pw=0\), so
\[
Pz=PAw=PQAw+P(I-Q)Aw.
\]
The first term has norm at most \(\|PQ\|\|A\|\le C_6\sqrt l\). On the low \(A\)-spectral subspace, \(A\le b_0I\) and \(|A-aI|\ge (a-b_0)I\). It follows that
\[
\|P(I-Q)Aw\|\le b_0\|(I-Q)w\|
\le\frac{b_0}{a-b_0}\|z\|\le\tfrac13\|z\|.
\]
Summing the two \(P\) contributions and the complementary contribution yields \(\|z\|\le C_7\sqrt l+\|z\|/3\), proving (3). No lower bound on the smallest \(D\)-eigenvalue, dimension-dependent constants, or commuting assumptions enter this argument.

## 3. Taylor/covariance splitting and absorption

For \(\lambda\ge0\) define the nonnegative Taylor remainder
\[
j(\lambda)=\lambda^q-a^q-q a^{q-1}(\lambda-a).
\]
Its integral is \(J\). Fix \(B>0\) large enough that \(2/(Bc_*)\le1/2\). On \(0\le\lambda\le a+B\epsilon\) (with \(q\ge2\)), Taylor's theorem gives
\[
j(\lambda)\le\tfrac12q(q-1)(a+B\epsilon)^{q-2}(\lambda-a)^2
\le C_B q^2a^{q-2}(\lambda-a)^2.
\]
The latter constant is uniform since \(q\epsilon=p\le2\) and \(a\ge a_{\min}\). On \(\lambda>a+B\epsilon\), dropping the nonnegative linear subtraction gives
\[
j(\lambda)\le\lambda^q-a^q
\le\frac{(\lambda-a)(\lambda^q-a^q)}{B\epsilon}.
\]
Integrating and using (2)–(3),
\[
J\le C_8q^2a^{q-2}l+\frac{\sigma^2}{B\epsilon}
\le C_8q^2a^{q-2}l+\tfrac12J
\]
by (1). Thus \(J\le C_9q^2a^{q-2}l\). As \(a=\kappa+O(\epsilon)\) remains in a fixed compact subset of \((0,1)\), the coefficient tends uniformly to zero. Since \(l=a^q+J\), we have \(l\le2a^q\) for sufficiently large \(p\), and then
\[
J\le C_{10}q^2a^{2q-2},\qquad
R-d_p^p\le C_{11}\epsilon q^2a^{2q-2}.
\]
Replacing \(a\) by \(\kappa\) in the last bound costs only a uniform factor: \((2q-2)|\log(a/\kappa)|=O(q\epsilon)=O(1)\). The mean-value theorem for the p-th root and supremum over finite caps prove the stated upper bound.

## 4. Matching lower exponent

Agent 26's [three-dimensional lower prefactor](independent-review-b-agent26.md), section 4, applies to the actual rank-one maximizer with spectral ratio \(x_p\to1+\sqrt2\). Put \(r=p/(p-1)\) and
\[
\delta_p=\frac{2x_p^q}{(x_p^p+1)^{1/p}(x_p^q+1)^{1+2/r}}.
\]
That result gives \(\liminf_{p\uparrow2}(c_p(2,3)-d_p)/\delta_p^r>0\), with a real construction. Directly \(\epsilon\log(\delta_p^r)\to-4\log(1+\sqrt2)\). The upper bound here has \(\epsilon\log(\epsilon q^2)\to0\) and \(\epsilon(2q-2)\to4\). Monotonicity in dimension and positivity from the verified rank-gap theorem now give the boxed limit, including every dimension \(n\ge3\), even varying with \(p\).

## Status

Analytic proof, no numerical sign claims. The new ingredient is the variance estimate (3), which is obtained by combining a positive-form Schur bound with a pair of noncommuting spectral projections. The previous multiplier and rank-one comparison results and Agent 26's lower construction are essential dependencies. This settles the logarithmic exponent, not the exact two-matrix constant or the leading prefactor. Independent review and source-priority disposition pending; the original verified Q3 count is unchanged.
