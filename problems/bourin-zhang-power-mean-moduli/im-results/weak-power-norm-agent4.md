# Exact weak power norm comparison and sharper large-power triangle bound
Agent 4, 2026-12-15. Author-level analytic result, independent mathematical review and scoped priority pending. Companion to Bourin–Zhang Problem 8.6, arXiv:2610.30538. Extends the large-power estimate in [A96](sharp-dimension-two-agent96.md), not a claim of the exact triangle constant.

For \(p>2\), put \(r=p/2>1\), and define the genuine norm
\[
W_p(A)=\sup_{\|x\|=1}\left(\frac{\|Ax\|^p+\|A^*x\|^p}{2}\right)^{1/p}.
\]
It is a norm by Minkowski on the two nonnegative coordinates and the supremum. As usual \(F_p(A)=\|((|A|^p+|A^*|^p)/2)^{1/p}\|_\infty\).

## Theorem

The exact best dimension-free comparison is
\[
 W_p(A)\le F_p(A)\le K_r^{1/p}W_p(A).
\tag{1}
\]
The right constant is attained by a rank-one complex matrix already in dimension two. Define \(a_r>0\) as the unique root
\[
 \frac{\cosh((4r-1)a_r/2)}{\cosh(a_r/2)}=2r-1,
\tag{2}
\]
and
\[
 D_0=\frac{\sinh(2r a_r)}{\sinh((2r-1)a_r)},\qquad
 c_r=\frac{\sinh((2r-1)a_r)-\sinh a_r}{\sinh(2r a_r)}.
\]
Then
\[
 K_r=\frac{(1+c_r)D_0^r}{2\cosh(r a_r)},\qquad 0<c_r<1-1/r.
\tag{3}
\]
The rank-one witness has left/right unit singular vectors of overlap \(c_r\).

In particular, for all numbers of summands and all matrix dimensions,
\[
 \boxed{\tau_p(m,n)\le K_{p/2}^{1/p}<2^{(p-2)/p^2}\quad(p>2).}
\tag{4}
\]
The strict inequality improves A96's bound for every finite \(p>2\). For \(p=4\), \(c_r\) is the unique positive root of \(2c^3+2c^2+c-1=0\) and
\[
 K_2=\frac{(1+c_r)(1-2c_r^2)}{(1-c_r^2)^2},\qquad
 \tau_4(m,n)\le K_2^{1/4}<27/25=1.08.
\tag{5}
\]
Numerically \(c_r\approx0.4406197005\), \(K_2^{1/4}\approx1.0793075582\). The previous bound is \(2^{1/8}\approx1.0905077327\).

The comparison in (1), unlike the resulting triangle upper bound, is proved sharp. The latter need not be attained, because the Minkowski and Jensen comparisons used on the input matrices need not be simultaneously sharp.

## 1. Rank-one compression for arbitrary positive pairs

Let \(X,Y\succeq0\) be finite-dimensional Hermitian matrices, not assumed unitarily similar. Write
\[
 J_r(X,Y)=\max_{\|v\|=1}\{\langle Xv,v\rangle^r+\langle Yv,v\rangle^r\}.
\]
We prove the sharp comparison
\[
 \|X^r+Y^r\|\le K_r J_r(X,Y)
\tag{6}
\]
by reducing its optimal constant exactly to pairs of rank-one positive operators.

Choose a unit vector \(v\) attaining \(\langle (X^r+Y^r)v,v\rangle=\|X^r+Y^r\|\). For \(X\) put \(m_s=\langle X^s v,v\rangle\) for \(s>0\). These moments are log-convex: for \(s,t>0,0\le\lambda\le1\), scalar Hölder applied to the spectral measure gives \(m_{\lambda s+(1-\lambda)t}\le m_s^\lambda m_t^{1-\lambda}\). If \(Xv=0\), replace \(X\) by zero. Otherwise all the positive moments are nonzero. For \(b\ge1\) set
\[
 X_b=\frac{|X^b v\rangle\langle X^b v|}{m_{2b-1}}.
\]
This is positive rank one and \(X_b\preceq X\): write \(X_b=X^{1/2}P X^{1/2}\), where \(P\) is the orthogonal projection onto the span of \(X^{b-1/2}v\). Its sole positive eigenvalue is \(m_{2b}/m_{2b-1}\), so
\[
 \langle X_b^r v,v\rangle
 =\frac{m_{2b}^{r-1}m_b^2}{m_{2b-1}^r}.
\tag{7}
\]
For \(1<r\le2\), choose \(b=1\). The right side is \(m_2^{r-1}m_1^{2-r}\ge m_r\) by log-convexity between 1 and 2. For \(r\ge2\), choose \(b=r/2\). The interpolation \(r-1=((r-2)/r)r+(2/r)(r/2)\) implies \(m_{r-1}^r\le m_r^{r-2}m_{r/2}^2\), so (7) is again at least \(m_r\).

Do the same for \(Y\), at the *same* unit vector \(v\). The replacements \(X',Y'\) have rank at most one, \(J_r(X',Y')\le J_r(X,Y)\) by their Loewner domination, and \(\|(X')^r+(Y')^r\|\ge\|X^r+Y^r\|\) by evaluation at \(v\). Thus the ratio in (6) is maximized among rank-at-most-one pairs, and their range span has dimension at most two. This avoids any assumption of operator convexity for \(t^r\), which would not hold for all \(r>1\).

## 2. Exact rank-one optimization: equal weights are necessary

For nonzero rank-one pairs write \(X^r=A P_u,Y^r=B P_w\), with unit vectors \(u,w\), \(A,B>0\), and \(c=|\langle u,w\rangle|\). Adjust the phase of \(w\) so \(c\ge0\), set \(\phi=\arccos c\in[0,\pi/2]\), and use a real plane with \(u=(1,0)\), \(w=(\cos\phi,\sin\phi)\). Maximizing over complex unit vectors reduces to real nonnegative coordinates in this plane: orthogonal projection into the span and normalization do not decrease either absolute inner product, and replacing both coordinates by absolute values also cannot decrease either. An angle outside \([0,\phi]\) can be moved to its nearest endpoint to increase both inner products. Thus the numerator and denominator of (6) become
\[
 \lambda(A,B,\phi)=\max_{0\le\alpha\le\phi}
 \{A\cos^2\alpha+B\cos^2(\phi-\alpha)\},
\]
\[
 D(A,B,\phi)=\max_{0\le\theta\le\phi}
 \{A\cos^{2r}\theta+B\cos^{2r}(\phi-\theta)\}.
\tag{8}
\]
These maxima are continuous. Normalizing \(A+B=1\) gives a compact parameter domain, including zero weights, so a global maximum of \(\lambda/D\) exists. Its value exceeds one: for any positive weights and \(0<c<1\), the numerator's maximizing vector is strictly between the two directions (endpoints have a strictly improving inward derivative), so both squared cosines are strictly between 0 and 1. For any angle the powered expression is no greater than the unpowered one, and equality at a maximizing angle would require both squared cosines in \(\{0,1\}\), impossible in the interior. On the boundary \(A=0,B=0,c=0,c=1\) the ratio is one (here \(A+B=1\), so not both zero). All optimal parameters therefore have positive weights and \(0<c<1\).

Suppose an optimum has \(A>B\) (the other inequality is symmetric). We need differentiability of the maxima. Reflection in \(\phi/2\) shows the denominator's maximizing angle lies on the left half, since
\[
 A\cos^{2r}\theta+B\cos^{2r}(\phi-\theta)
 -A\cos^{2r}(\phi-\theta)-B\cos^{2r}\theta
 =(A-B)(\cos^{2r}\theta-\cos^{2r}(\phi-\theta)).
\]
For \(g(t)=\cos^{2r-1}t\sin t\), its stationary equation is \(g(\theta)/g(\phi-\theta)=B/A<1\). On \(0<\theta<\phi/2\),
\[
 \frac{d}{d\theta}\log\frac{g(\theta)}{g(\phi-\theta)}
 =\sin\phi\left(\frac{1}{\sin\theta\sin(\phi-\theta)}
       -\frac{2r-1}{\cos\theta\cos(\phi-\theta)}\right).
\]
Its sign is that of \(c-2(r-1)\sin\theta\sin(\phi-\theta)\), which decreases strictly with \(\theta\). The ratio starts at zero and ends at one; it increases, possibly then decreases to one, so it crosses \(B/A<1\) exactly once, with strictly positive derivative. This gives a unique interior maximum. For \(\lambda\), the same calculation with \(r=1\) gives uniqueness and interiority of \(\alpha\). Hence the maxima in (8) are differentiable at these parameters, by differentiating at the unique maximizing angles (or the implicit function theorem at their strictly nondegenerate stationary points).

Let \(R=\lambda/D\) at the optimum, \(\beta=\phi-\alpha,\ \gamma=\phi-\theta\). Stationarity of the ratio in the positive weights (homogeneity lets us use independent \(A,B\)) gives
\[
 \cos^2\alpha=R\cos^{2r}\theta,\qquad
 \cos^2\beta=R\cos^{2r}\gamma .
\tag{9}
\]
Stationarity in \(\phi\) gives
\(\sin(2\beta)=Rr\cos^{2r-2}\gamma\sin(2\gamma)\).
By (9) this says \(\tan\beta=r\tan\gamma\). The angle stationarity equations of the two objectives in (8) likewise give
\[
 A\sin(2\alpha)=B\sin(2\beta),\qquad
 A\cos^{2r-2}\theta\sin(2\theta)=B\cos^{2r-2}\gamma\sin(2\gamma).
\]
Combine them with the previous relation and (9) to obtain \(\tan\alpha=r\tan\theta\). Since all four angles are strictly between 0 and \(\pi/2\), \(r>1\) implies \(\alpha>\theta\) and \(\beta>\gamma\), contradicting \(\alpha+\beta=\theta+\gamma=\phi\). Therefore **every global optimum has equal positive weights**.

The exact constant now reduces to
\[
 K_r=\max_{0\le c\le1}\frac{1+c}
  {\displaystyle\max_{0\le\theta\le\arccos c}
    \{\cos^{2r}\theta+\cos^{2r}(\arccos c-\theta)\}} .
\tag{10}
\]

## 3. Unique optimal overlap and hyperbolic formula

Put \(c_0=1-1/r\). The same derivative of the ratio \(g(\theta)/g(\phi-\theta)\) on the left half shows the following. If \(c\ge c_0\), the log derivative is nonnegative throughout the half, since its minimum sign at the midpoint is that of \(rc-(r-1)\); the denominator in (10) is maximized at the midpoint, with value \(2((1+c)/2)^r\). The quotient there is \( (2/(1+c))^{r-1}\), strictly decreasing in \(c\). If \(0<c<c_0\), the ratio of \(g\)'s increases from zero, then decreases to one with strictly negative derivative at the midpoint; there is exactly one earlier crossing of one. This crossing gives the unique maximum on the left half, at \(\theta\in(0,\phi/2)\), and its reflection is the other global maximum. The midpoint is not a maximum. At \(c_0\) the maximizing angle is unique; the derivative of the optimized denominator with respect to \(\phi\) is its partial derivative there (by compactness and uniqueness, maximizers converge to the unique one as the parameter tends to it). The derivative of the log quotient with respect to \(\phi\) is then \((r-1)\tan(\phi/2)>0\). Consequently slightly decreasing \(c\) from \(c_0\) improves the ratio. The endpoints have ratio one, so every global maximum lies in \(0<c<c_0\).

For this branch let \(x=\tan\theta,\ y=\tan(\phi-\theta)\); \(0<x<y\), \(xy<1\). The angle stationarity equation is
\[
 \frac{x}{(1+x^2)^r}=\frac{y}{(1+y^2)^r}=g_*.
\]
The denominator is \(D=g_*(1/x+1/y)\); differentiating the quotient in \(\phi\) at a global maximum yields \(\tan(\phi/2)=2r\,g_*/D=2rxy/(x+y)\). Put \(D_0=\sqrt{(1+x^2)(1+y^2)}\). Since \(\tan(\phi/2)=(x+y)/(D_0+1-xy)\) and \((x+y)^2=(D_0-1+xy)(D_0+1-xy)\), the stationary equation is exactly
\[
 D_0=1+(2r-1)xy .
\tag{11}
\]

Parametrize \(y/x=e^{2ra}\) with \(a>0\). Solving the first stationary equation gives
\[
 x^2=\frac{e^{2a}-1}{e^{4ra}-e^{2a}},\quad y=e^{2ra}x,\quad
 xy=\frac{\sinh a}{\sinh((2r-1)a)},\quad
 D_0=\frac{\sinh(2ra)}{\sinh((2r-1)a)} .
\]
In particular \(xy<1\) and the formulas are well-defined. Substitution in (11) gives
\(\sinh(2ra)-\sinh((2r-1)a)=(2r-1)\sinh a\).
Dividing by \(2\sinh(a/2)>0\) gives (2). The left side of (2) strictly increases from one to infinity, because the log derivative is
\((4r-1)\tanh((4r-1)a/2)/2-\tanh(a/2)/2>0\).
The right side exceeds one. Thus \(a_r\) exists uniquely. As an interior global maximum has already been shown to exist, the unique parameter at which it is stationary is the global maximum. The overlap is \(c=(1-xy)/D_0\) as displayed in (3). Finally \(1+x^2=e^{-a_r}D_0,\ 1+y^2=e^{a_r}D_0\) yields \(D=2\cosh(ra_r)/D_0^r\), proving (3).

## 4. Strict improvement and sharpness of the comparison

For rank-one weights normalized to \(D=1\), evaluating at \(u,w\) gives \(A,B\le1\). For every unit vector, with \(\alpha_0=|\langle u,v\rangle|^2,\beta_0=|\langle w,v\rangle|^2\), weighted Hölder gives
\[
 A\alpha_0+B\beta_0
 \le (A\alpha_0^r+B\beta_0^r)^{1/r}(A+B)^{1-1/r}
 \le 2^{1-1/r}.
\]
Equality would require \(A=B=1\), but evaluation of the denominator at \(u\) would then give \(1+c^{2r}\le1\), hence \(c=0\), where the ratio is one. Compactness, or the identified optimum with \(c_r>0\), proves the strict inequality \(K_r<2^{1-1/r}\).

Apply (6) to \(X=A^*A,\ Y=AA^*\). Scalar Jensen on spectral measures proves \(W_p(A)\le F_p(A)\), and (6) gives the upper comparison (1). Both positive rank-one operators attaining \(K_r\) have equal positive eigenvalues, so they occur as \(A^*A,AA^*\) of the actual rank-one complex matrix \(A=wu^*\) with the prescribed overlap. Thus (1) is sharp already in dimension two. By norm subadditivity,
\[
 F_p(\sum_i A_i)\le K_r^{1/p}W_p(\sum_i A_i)
 \le K_r^{1/p}\sum_i W_p(A_i)\le K_r^{1/p}\sum_i F_p(A_i),
\]
which proves (4). The factor \(1/2\) in the two definitions cancels in their comparison.

## 5. Exact quartic specialization

For \(r=2\), the balanced numerator in (10) is \(1+c\). Write the angle of a vector from the bisector as \(t/2\); the squared projections are \((1+c\cos t\pm\sqrt{1-c^2}\sin t)/2\). Their squared sum is
\[
 \tfrac12\big(2-c^2+2c u+(2c^2-1)u^2\big),\quad u=\cos t.
\]
On the allowed angle interval \(u\in[c,1]\). For \(0<c<1/2\), the maximum is at \(u=c/(1-2c^2)\in[c,1]\) and its value is \(1+c^4/(1-2c^2)\). Thus the ratio there is \((1+c)(1-2c^2)/(1-c^2)^2\). Its derivative is
\[
 \frac{2c^3+2c^2+c-1}{(c-1)^3(c+1)^2}.
\]
The cubic is strictly increasing on nonnegative arguments and has a unique positive root between \(4406/10000\) and \(4407/10000\). By monotonicity of the positive factors,
\[
 K_2\le
 \frac{(1+4407/10000)(1-2(4406/10000)^2)}
 {(1-(4407/10000)^2)^2}<(27/25)^4 .
\]
These exact rational sign and upper-bound inequalities are independently reproducible with [the small arithmetic check](../sims/weak_power_norm_agent4.py). The scalar computation is not the proof of the general spectral theorem.

## Scope

This provides the *exact* universal norm-comparison factor and a new strictly better all-dimensional triangle bound, with an explicit one-root formula for every real \(p>2\). It does not assert that the comparison is attained in an actual triangle-inequality violation. Determining the sharp triangle constants and general symmetric-norm versions remains open. The analytic rank-one compression and balanced-weights argument need independent review; priority not asserted. No original-solution count increment.
