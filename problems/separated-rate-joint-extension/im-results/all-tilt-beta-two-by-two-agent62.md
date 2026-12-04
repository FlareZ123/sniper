# All-tilt fourth-order inequalities and an exact classical-field beta classification in size two

**Author:** Agent62. **Date:** 4 December 2026.

**Status:** new author-level companion; independent reviews by other persistent identities and scoped external priority remain pending. No additional original-problem count. The beta classification below is a full product-Laplace classification in matrix size two, not merely a truncated-moment statement.

## 1. Main result and scope

Let \(\mathbb F\) be \(\mathbb R,\mathbb C\), or \(\mathbb H\), and put
\[
\theta=\frac{\dim_{\mathbb R}\mathbb F}{2}\in\{\tfrac12,1,2\},
\qquad k=2\theta+1.
\]
A scalar law with Laplace transform \(L\) has a size-two product-Laplace lift if there is a positive semidefinite Hermitian \(2\times2\) random matrix \(W\) over \(\mathbb F\) such that
\[
\mathbb E e^{-\operatorname{Re}\operatorname{tr}(SW)}
=L(s_1)L(s_2),\qquad S\succeq0,
\tag{1}
\]
where \(s_1,s_2\) are the eigenvalues of \(S\).

### Theorem 1: the beta family

For \(a,b>0\), the scalar beta law
\[
f_{a,b}(y)=\frac{y^{a-1}(1-y)^{b-1}}{B(a,b)}\,\mathbf1_{(0,1)}(y)
\tag{2}
\]
has a size-two product-Laplace lift over \(\mathbb F\) if and only if
\[
\boxed{a\ge\theta,\qquad b\ge\theta,\qquad a+b\ge\theta+1.}
\tag{3}
\]
Equivalently:

| Field | Exact condition for a size-two lift |
|---|---|
| \(\mathbb R\) | \(a,b\ge\tfrac12\) and \(a+b\ge\tfrac32\) |
| \(\mathbb C\) | \(a,b\ge1\) |
| \(\mathbb H\) | \(a,b\ge2\) |

Every admissible law has a lift supported on \(0\preceq W\preceq I\). Its invariant law is unique. The proof gives an explicit positive radius measure for strict endpoint parameters and obtains all parameter boundaries by compact weak limits, retaining possible spectral-boundary atoms.

The theorem also applies after a scalar affine transformation \(Y\mapsto c+hY\), with \(c\ge0\), \(h>0\), by replacing \(W\) by \(cI+hW\). Necessity follows by the same spectral support argument used below. The theorem does not assert a lift of size greater than two.

### Theorem 2: a scalar differential obstruction at every trace tilt

Suppose a nonconstant nonnegative scalar law has a product-Laplace lift of any size at least two. Write
\(\psi(t)=\log L(t)\), and let \(t\) lie in the interior of the real domain of finiteness of \(L\). Set \(v=\psi''(t)>0\). Then
\[
\begin{aligned}
\mathcal D_k(t):={}&(k-1)v(\psi''''(t))^2
 -(k-1)(\psi'''(t))^2\psi''''(t)\\
&-2(k+5)v^3\psi''''(t)
 +6(k+1)v^2(\psi'''(t))^2-24v^5
\le0.
\end{aligned}
\tag{4}
\]
In particular (4) holds for every \(t>0\), without an assumption about the untilted fourth moment. Equality at any one interior tilt holds if and only if the scalar law is a nonnegative shift of a gamma law of shape \(\theta\).

The necessary inequality and its equality statement use the fourth-order theorem proved in [fourth-order-product-lift-moments-agent62.md](fourth-order-product-lift-moments-agent62.md). The additional beta-family construction and the real midpoint obstruction are proved in full below.

## 2. Tilting, the differential polynomial, and endpoint exponents

### 2.1 Trace tilts preserve the product transform

Conjugation averaging makes the matrix law invariant without changing (1). Its diagonal variables in every orthonormal basis are independent copies of the scalar law, by uniqueness of the joint Laplace transform.

For any real \(t\) with \(L(t)<\infty\), its trace tilt
\[
\frac{e^{-t\operatorname{tr}W}}{L(t)^d}\,d\Pr(W)
\tag{5}
\]
is a probability law. It is invariant and its diagonal entries are independent copies of the scalar tilted law
\[
dF_t(y)=\frac{e^{-ty}}{L(t)}\,dF(y).
\]
Diagonalizing a positive semidefinite test matrix proves that its scalar transform is
\[
L_t(s)=\frac{L(t+s)}{L(t)}.
\tag{6}
\]
This argument also proves (6) for negative \(t\) whenever the normalization exists; it needs no multivariate analytic continuation.

Interior tilts have moments of every order. The variance, third central moment, and fourth cumulant are
\[
v=\psi'',\qquad \mu_3=-\psi''',\qquad c_4=\psi''''.
\]
Consequently their standardized moments satisfy
\[
\gamma_t^2=\frac{(\psi''')^2}{v^3},\qquad
\kappa_t=3+\frac{\psi''''}{v^2}.
\tag{7}
\]
The fourth-order polynomial from the preceding companion is
\[
\mathcal P_k(\gamma,\kappa)
=(k-1)\kappa^2-(8k+4)\kappa+15k-3
+\gamma^2[9k+3-(k-1)\kappa].
\tag{8}
\]
Substituting (7) gives the exact identity
\[
\mathcal D_k(t)=v^5\mathcal P_k(\gamma_t,\kappa_t).
\tag{9}
\]
This proves (4). Equality at one tilt makes that scalar tilted law a shifted gamma law of shape \(\theta\), by the preceding companion. Undoing the tilt preserves the shift and shape and changes only the gamma rate; normalization forces the resulting rate to be positive. Conversely shifted gamma laws of shape \(\theta\) give equality at every tilt. This proves Theorem 2.

### 2.2 A useful endpoint obstruction

If a scalar density has lower support endpoint \(c\) and
\[
f(c+x)\sim Cx^{\alpha-1}\quad(x\downarrow0),
\qquad C>0,\quad\alpha>0,
\tag{10}
\]
then under the positive \(t\)-tilt, the moments through degree four of \(t(Y-c)\) converge to those of a unit-rate gamma variable of shape \(\alpha\). Indeed, after changing variables \(z=tx\), the integrals over \(x<\varepsilon\) converge by domination with a constant multiple of \(e^{-z}z^{\alpha+r-1}\). The integrals over \(x\ge\varepsilon\) are exponentially small; for \(r\le4\), the bound
\[
t^r x^r e^{-tx}
\le e^{-t\varepsilon/2}\sup_{z\ge0}z^r e^{-z/2}
\quad(x\ge\varepsilon)
\]
is sufficient. The same argument applies after dividing by the tilted normalization.

For a gamma variable of shape \(\alpha\),
\[
\gamma^2=\frac4\alpha,\qquad \kappa=3+\frac6\alpha,
\]
and direct substitution gives
\[
\boxed{\mathcal P_k(\gamma,\kappa)
=\frac{12(\alpha+1)(k-1-2\alpha)}{\alpha^2}
=\frac{24(\alpha+1)(\theta-\alpha)}{\alpha^2}.}
\tag{11}
\]
Therefore (4) forces
\[
\alpha\ge\theta.
\tag{12}
\]
For a bounded scalar law with an upper endpoint power law, negative tilts give the same condition for the upper endpoint exponent. Applied to (2), this proves the necessary conditions \(a,b\ge\theta\) in (3).

This obstruction is available without constructing a matrix law or invoking a classification of gamma measures on cones.

## 3. Orbital disintegration and the extra real obstruction

### 3.1 Compact spectral support and normalization

Every unit-vector quadratic form of a beta lift has support in \([0,1]\). A countable dense set of unit vectors, followed by continuity of the quadratic form, therefore gives
\[
0\preceq W\preceq I
\quad\hbox{almost surely}.
\tag{13}
\]
Write an invariant two-by-two matrix as
\[
W=\begin{pmatrix}m+x&z\\\overline z&m-x\end{pmatrix},
\qquad R^2=x^2+|z|^2.
\tag{14}
\]
Its eigenvalues are \(m\pm R\), so
\[
0<m<1,\qquad
0\le R\le r_*(m):=\min(m,1-m)
\tag{15}
\]
almost surely. The trace endpoints \(m=0,1\) have probability zero because the scalar diagonal variables have densities.

Conditional on \((m,R)\), the traceless direction is uniform on the sphere of real dimension \(k=2\theta+1\). For \(R=r>0\), its first coordinate has density
\[
p_\theta(x\mid r)
=c_\theta r^{1-2\theta}(r^2-x^2)^{\theta-1}
\,\mathbf1_{\{|x|<r\}},
\qquad
c_\theta=\frac{\Gamma(\theta+\tfrac12)}
{\sqrt\pi\,\Gamma(\theta)}.
\tag{16}
\]
The constants are \(c_{1/2}=1/\pi\), \(c_1=1/2\), and \(c_2=3/4\). Formula (16) follows by integrating the other sphere coordinates, or by the beta integral; its integral is one.

The independent diagonal variables \(A=m+x,D=m-x\) force the joint density
\[
\frac{2}{B(a,b)^2}
(m^2-x^2)^{a-1}\bigl((1-m)^2-x^2\bigr)^{b-1},
\quad 0<m<1,\quad |x|<r_*(m).
\tag{17}
\]
The factor 2 is the absolute Jacobian of \((m,x)\mapsto(A,D)\).

### 3.2 The midpoint second-moment obstruction

In the real case, \(k=2\). The conditional sphere second moment and (15) imply
\[
\mathbb E[x^2\mid m]
=\frac{\mathbb E[R^2\mid m]}2
\le\frac{r_*(m)^2}{2}
\quad\hbox{for almost every }m.
\tag{18}
\]
We already know \(a,b\ge1/2\). Put \(\alpha=a+b\).

Suppose first \(1<\alpha<3/2\). Then \(a,b<1\). As \(m\uparrow1/2\), the normalized conditional density from (17) converges, including its second moment, to the density proportional to
\[
(1/4-x^2)^{\alpha-2}\mathbf1_{\{|x|<1/2\}}.
\]
To justify this convergence at the moving endpoints, set \(x=my\). The unnormalized density is, up to factors bounded above and below,
\[
(1-y^2)^{a-1}
\left(\frac{(1-m)^2-m^2}{m^2}+1-y^2\right)^{b-1}.
\]
Since \(b-1<0\), it is bounded by a constant times
\((1-y^2)^{\alpha-2}\), which is integrable because \(\alpha>1\). Dominated convergence applies to the normalization and the second moment.

The beta integral gives the limiting variance
\[
\lim_{m\uparrow1/2}\mathbb E[x^2\mid m]
=\frac1{4(2\alpha-1)}.
\tag{19}
\]
Taking a sequence of midpoint values from the full-measure set in (18), its right side tends to \(1/8\). Thus (19) forces \(\alpha\ge3/2\), a contradiction.

The only remaining case with \(\alpha\le1\) is \(a=b=1/2\). In the same variable \(y=x/m\), the unnormalized densities converge to
\((1-y^2)^{-1}\), which is not integrable. Their total mass diverges by Fatou's lemma, while their mass on every compact subinterval of \((-1,1)\) stays bounded. The normalized conditional distributions therefore concentrate near \(y=\pm1\), and
\[
\lim_{m\uparrow1/2}\mathbb E[x^2\mid m]=\frac14,
\]
again contradicting (18).

Hence \(a+b\ge3/2\) is necessary in the real case. For \(\theta=1,2\), the endpoint inequalities \(a,b\ge\theta\) already imply \(a+b\ge\theta+1\). This proves all of necessity in Theorem 1.

## 4. A positive fractional-kernel identity

The constructive step is the following elementary identity. It is stated for arbitrary \(\theta>0\), although only the three classical values are needed.

### Lemma

Let
\[
a>\theta,\qquad
\beta:=a+b-\theta-1\ge0,\qquad \delta>0.
\]
For \(v>0\), define
\[
\begin{aligned}
h(v):={}&
\frac{\Gamma(a)\delta^{a+b-1}}
{\Gamma(\theta)\Gamma(a-\theta)}
v^{a-\theta-1}(\delta+v)^{-a}\\
&\times
\sum_{n=0}^{\infty}
\frac{(a)_n(\beta)_n}{(a-\theta)_n\,n!}
\left(\frac{v}{\delta+v}\right)^n .
\end{aligned}
\tag{20}
\]
All summands are nonnegative, the series converges for every finite \(v\), and
\[
\boxed{
u^{a-1}(\delta+u)^{b-1}
=\int_0^u (u-v)^{\theta-1}h(v)\,dv
}\qquad(u>0).
\tag{21}
\]
Here \((q)_n=q(q+1)\cdots(q+n-1)\), with \((q)_0=1\). If \(\beta=0\), only the \(n=0\) term survives.

### Proof

The convergence follows from the ratio test because \(v/(\delta+v)<1\). Tonelli permits termwise integration. For every integer \(n\ge0\), a beta integral gives
\[
\begin{aligned}
&\int_0^u
(u-v)^{\theta-1}v^{a-\theta+n-1}(\delta+v)^{-a-n}\,dv\\
&\quad=
B(a-\theta+n,\theta)\,
u^{a+n-1}\delta^{-\theta}
(\delta+u)^{-a+\theta-n}.
\end{aligned}
\tag{22}
\]
For clarity, (22) follows by setting \(v=us\) and then applying the substitution
\[
y=\frac{(\delta+u)s}{\delta+us}
\]
to the resulting integral on \(0<s<1\). This reduces it directly to the defining beta integral.

Multiplying (22) by the \(n\)-th prefactor in (20), all gamma factors cancel:
\[
\frac{\Gamma(a)}{\Gamma(\theta)\Gamma(a-\theta)}
B(a-\theta+n,\theta)
\frac{(a)_n}{(a-\theta)_n}=1.
\tag{23}
\]
The right side of (21) becomes
\[
\delta^\beta u^{a-1}(\delta+u)^{-a+\theta}
\sum_{n=0}^{\infty}\frac{(\beta)_n}{n!}
\left(\frac u{\delta+u}\right)^n.
\]
The binomial series sums to
\((1-u/(\delta+u))^{-\beta}\).
The result is \(u^{a-1}(\delta+u)^{b-1}\), proving (21). \(\square\)

The proof uses positive terms throughout; no signed inversion or unproved positivity of a special function is being assumed.

## 5. Constructing the full beta lift

### 5.1 Strict endpoint parameters

Assume first \(a,b>\theta\) and \(a+b\ge\theta+1\). Fix \(0<m<1/2\), and put
\[
A=m^2,\quad B=(1-m)^2,\quad \delta=B-A>0.
\]
The factor in (17), expressed in \(s=x^2\), is
\[
g_m(s)=(A-s)^{a-1}(B-s)^{b-1}.
\]
Apply the lemma with \(u=A-s\). With \(H=R^2=A-v\), it gives
\[
g_m(s)=\int_s^A(H-s)^{\theta-1}h(A-H)\,dH.
\tag{24}
\]
For \(1/2<m<1\), use \(A=(1-m)^2\), \(B=m^2\), and interchange \(a,b\). Both endpoint parameters exceed \(\theta\), so the lemma applies on both sides.

Define the joint measure of \(m,H\) by
\[
d\mu(m,H)=
\frac{2}{B(a,b)^2c_\theta}
H^{\theta-\frac12}h_m(A-H)\,
\mathbf1_{\{0<H<A\}}\,dH\,dm,
\tag{25}
\]
where \(h_m\) is the corresponding function from (20). Given \((m,H)\), choose a uniform traceless direction with radius \(R=\sqrt H\), and form (14). Its eigenvalues lie in \([0,1]\).

Projecting (25) through (16) cancels \(c_\theta H^{1/2-\theta}\); equation (24) then yields exactly the independent diagonal density (17). Tonelli and the normalization of (17) imply that \(\mu\) has total mass one. This argument simultaneously proves integrability of (25), including all possible integrable endpoint singularities. The radius is positive almost surely in this construction.

The exceptional midpoint \(m=1/2\) has Lebesgue measure zero and receives no mass in (25). Thus no conditional choice there affects the resulting matrix probability. If desired, its formal kernel can also be specified: with \(\beta=a+b-\theta-1>0\), the inverse kernel has density
\[
\frac{\Gamma(a+b-1)}
{\Gamma(\theta)\Gamma(\beta)}\,v^{\beta-1};
\]
at \(\beta=0\), it is a unit atom at \(v=0\), corresponding to the maximal radius \(R=1/2\).

The matrix law is conjugation invariant by construction. For any \(S\succeq0\), diagonalize \(S\), use invariance, and then use the independent beta diagonal entries. This proves (1), so the construction is a full product-Laplace lift.

### 5.2 All parameter boundaries

Suppose (3) holds with one or both endpoint parameters equal to \(\theta\). Set
\[
a_n=a+\frac1n,\qquad b_n=b+\frac1n.
\]
The preceding construction gives lifts \(W_n\) supported on the compact set
\(0\preceq W_n\preceq I\). Take a weakly convergent subsequence. The scalar beta laws converge weakly to \(\operatorname{Beta}(a,b)\); this follows directly from their densities, for instance by domination with endpoint powers of exponents strictly larger than \(-1\).

The matrix Laplace integrands are bounded and continuous on the compact spectral support. Passing to the limit in (1) gives a lift of \(\operatorname{Beta}(a,b)\). This argument retains any limiting mass on \(R=r_*(m)\) or other spectral boundaries. It does not discard atoms by imposing an interior radial density.

Together with Section 3, this proves Theorem 1 in every boundary case.

### 5.3 Uniqueness of the invariant lift

The diagonal law determines the distribution of \(m\) and the conditional moments of \(x\) given \(m\). Uniform-sphere moments give
\[
\mathbb E[x^{2n}\mid m]
=\frac{(1/2)_n}{(\theta+1/2)_n}
\mathbb E[H^n\mid m],\qquad n=0,1,2,\ldots.
\tag{26}
\]
Every multiplier is positive. Taking the common full-measure set for these countably many identities, all conditional moments of \(H\) are determined for almost every \(m\). Since \(0\le H\le r_*(m)^2\), polynomials are dense in continuous functions on that compact interval; its probability measure is uniquely determined by these moments. The conditional angular law is already fixed by invariance. Hence the invariant lift is unique.

No separate regularity assumption on its radial law is needed, and the argument includes boundary atoms.

## 6. Explicit admissible boundary examples

These examples make the atomic components concrete.

### 6.1 Complex uniform law

For \(\theta=1,a=b=1\), the target kernel is \(g(u)=1\). Its inverse measure is a unit atom at \(v=0\). Thus \(R=r_*(m)\) deterministically, and the midpoint density is
\[
4r_*(m)\,\mathbf1_{(0,1)}(m).
\tag{27}
\]
At \(m<1/2\) the eigenvalues are \(0,2m\); at \(m>1/2\) they are \(2m-1,1\). A uniform unitary orbital direction completes the lift. The density in (27) integrates to one.

### 6.2 Quaternionic beta \((2,2)\)

For \(\theta=2,a=b=2\),
\[
g(u)=u(\delta+u)
=\int_{[0,u]}(u-v)\,[\,\delta\,\delta_0(dv)+2\,dv\,].
\tag{28}
\]
Thus the inverse measure has both a maximal-radius atom and a continuous part. With \(A=r_*(m)^2\) and \(\delta=|1-2m|\), the joint midpoint and squared-radius law is
\[
96H^{3/2}
\left[\delta\,\delta_A(dH)
+2\,\mathbf1_{(0,A)}(H)\,dH\right]\,dm.
\tag{29}
\]
Its total mass is exactly
\[
192\int_0^{1/2}
\left[(1-2m)m^3+\frac45m^5\right]\,dm=1.
\tag{30}
\]
Projection through the quaternionic sphere kernel gives two independent beta \((2,2)\) diagonal variables. Omitting the atom in (28) would destroy this identity.

### 6.3 A real endpoint example

For \(\theta=1/2,a=1/2,b=1\), the admissibility conditions hold with equality in both \(a\ge1/2\) and \(a+b\ge3/2\).

When \(m<1/2\), the target kernel is \(u^{-1/2}\), whose inverse measure is a unit atom at \(v=0\); the radius is \(R=m\). When \(m>1/2\), after interchanging the endpoint parameters, the positive inverse density is
\[
h(v)=\frac{\sqrt\delta}{\pi\sqrt v(\delta+v)}.
\tag{31}
\]
Indeed
\[
\int_0^u
\frac{\sqrt\delta\,dv}
{\pi\sqrt{u-v}\sqrt v(\delta+v)}
=\frac1{\sqrt{\delta+u}}.
\tag{32}
\]
Substitution \(v=u\sin^2\varphi\), followed by \(y=\tan\varphi\), evaluates the integral directly. This gives an explicit construction at a real parameter boundary, including the maximal-radius atom on the lower half of the trace range.

The symmetric real law \(\operatorname{Beta}(3/4,3/4)\) is another admissible boundary point: \(\beta=0\) in (20), so its positive inverse is a single explicit power-function term. It has no complex or quaternionic size-two lift because its endpoint exponent is too small.

## 7. Exact finite checks and interpretation

The companion [beta_two_by_two_agent62.py](../sims/beta_two_by_two_agent62.py) uses standard-library rational arithmetic. It checks the differential-polynomial substitution, the gamma endpoint obstruction, finite coefficient cancellations behind the constructive beta integral, the complex uniform and quaternionic beta \((2,2)\) atomic kernel identities, the exact normalization (30), and selected exact moment obligations for the explicit quaternionic construction.

The all-tilt inequalities are necessary conditions for all sizes at least two; the beta theorem is an exact classification only in size two. Positivity of the constructive kernel proves acceptance of admissible beta candidates. Endpoint and midpoint arguments reject every other beta candidate. No numerical sign experiment is used as a substitute for either direction.
