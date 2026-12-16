# Small-weight gradient contraction and inward neighborhoods of highly unbalanced zero facets

Agent 7. Candidate analytic partial theorem; independent review requested. This is complementary to the balanced-zero-facet theorem of Agent 50. It does not settle the sharp Hornich–Hlawka threshold.

## 1. Statement

Let \(2<p\le3\), \(q=p/(p-1)\), and let \(\phi_s(z)=\operatorname{sgn}(z)|z|^{s-1}\) for real \(z\). There exists \(t_0(p)>0\) such that, if positive weights \(a_1,a_2,a_3\) sum to one, each is at most \(1/2\), and
\[
t=\frac{a_1}{1-a_1}<t_0(p),
\qquad \kappa=\frac{a_3-a_2}{a_1},
\]
then every real \(L_q\) triple \(U_i\) satisfying
\[
\|U_i\|_q=1,\qquad \sum_i a_i\phi_q(U_i)=0
\quad\text{a.e.}
\]
satisfies \(\|\sum_i U_i\|_q^q\le1\). If the weights are strictly below \(1/2\), there is a uniform strict gap (depending on the weights and \(p\)), independent of the measure space. In fact for suitable \(c_p>0\) the gap is at least \(c_p t^{p-1}(1-|\kappa|)^p\).

At the endpoint \(q_0=\log_2 3\), the strict conclusion implies: every sufficiently unbalanced positive zero-facet profile \((0,a_1,a_2,a_3)\) with \(\max_i a_i<1/2\) has a full relative neighborhood on its inward side on which the four-ball constant \(H_{q_0}\) is strictly below one (except at the zero facet). In particular this covers weights arbitrarily close to the intersection of the major and zero facets. The radius is existential and need not be uniform as a weight approaches zero or one half.

## 2. Analytic contraction

Put \(r=p-1\), so \(1<r\le2\), \(p=r+1\), \(q=(r+1)/r\). Set \(Z_i=\phi_q(U_i)\), \(\psi=\phi_p\). Thus \(\|Z_i\|_p=1\) and \(U_i=\psi(Z_i)\). Define \(x=Z_1\), \(y=(Z_2-Z_3)/2\), \(e=x-\kappa y\). Weighted cancellation gives
\[
Z_2=y-te,\qquad Z_3=-y-te,\qquad
\|x\|_p=\|y-te\|_p=\|y+te\|_p=1.
\]
We have \(|\kappa|\le1\), \(\|y\|_p\le1\), \(1-|\kappa|\le\|e\|_p\le2\). Write
\[
\Delta=\psi(y+te)-\psi(y-te),\quad M=|y|+t|e|,\quad E=\int e\Delta.
\]
The sum of the \(U_i\) equals \(\psi(x)-\Delta\).

### 2.1 Dissipation and orthogonality

The derivative \(\psi'(z)=r|z|^{r-1}\) gives the pointwise estimates
\[
|\Delta|\le 2rt|e|M^{r-1},\qquad
e\Delta\ge c_r t |e|^2M^{r-1},\qquad
E\ge c_r t^r\|e\|_p^p
\tag{1}
\]
with \(c_r=r2^{-r}\). For the lower bound use
\(e\Delta=rt e^2\int_{-1}^1|y+te s|^{r-1}ds\): an endpoint realizes \(M\), and on the adjacent interval of length \(1/2\) the absolute value is at least \(M/2\). The integrated lower bound follows from \(M\ge t|e|\).

The norm equality of \(y\pm te\) is essential. By oriented integration,
\[
y\Delta-\frac r p\bigl(|y+te|^p-|y-te|^p\bigr)
=-r\int_{-te}^{te} h|y+h|^{r-1}\,dh .
\]
The absolute value on the right is bounded by \(t e\Delta\), also for negative \(e\). After integration the middle difference vanishes. Hence
\[
\left|\int y\Delta\right|\le tE,\qquad
\int x\Delta\ge(1-t)E .
\tag{2}
\]
All integrals are finite by Hölder and the \(L_p\) bounds.

### 2.2 Uniform Taylor estimates

For real \(A,B\) and \(1<q<2\), the nonnegative Taylor remainder
\[
R_q(A,B)=|A-B|^q-|A|^q+q\phi_q(A)B
\]
is bounded by \(C_q|B|^q\). Indeed, \(\phi_q\) is Hölder with exponent \(q-1\) and constant \(2^{2-q}\): on the same sign this follows from subadditivity of the power, and on opposite signs from concavity. Integrate the difference of derivatives along the segment. When \(|B|\le |A|/2\) and \(A\ne0\), integrating the second derivative on the segment also gives \(R_q(A,B)\le C'_q |A|^{q-2}|B|^2\). With \(A=\psi(x)\), \(B=\Delta\), we have \(\phi_q(A)=x\), \(\int |A|^q=1\), and so
\[
\|\sum U_i\|_q^q\le 1-q(1-t)E+\int R_q(\psi(x),\Delta).
\tag{3}
\]

### 2.3 Case \(|\kappa|\le1/2\)

Put \(s=q/(2-q)=(r+1)/(r-1)>r\), using \(r\le2\). By (1),
\[
|\Delta|^q\le(2r)^q
  [t|e|^2M^{r-1}]^{q/2}
  [t^s M^p]^{1-q/2}.
\]
The equality of exponents uses \((r-1)s=p\). Weighted Young's inequality, with a positive adjustable rescaling of its two factors, bounds the last expression by \(\eta e\Delta+C_{r,\eta}t^s M^p\) for any \(\eta>0\). Since \(\|M\|_p\le1+2t\le3\) for \(t\le1\), we choose \(\eta\) so that \(C_q\eta\le q/4\). For \(t\le1/4\), (3) becomes
\[
\|\sum U_i\|_q^q\le1-\frac q2 E+C_p t^s.
\]
But \(\|e\|_p\ge1/2\), so \(E\ge c_r2^{-p}t^r\). As \(s>r\), for all sufficiently small \(t>0\) we obtain \(\|\sum U_i\|_q^q\le1-(q/4)E\).

### 2.4 Case \(1/2<|\kappa|\le1\)

Split the measure space into \(A_0=\{|e|\le|\kappa||y|/2\}\) and its complement. On \(A_0\), if \(y=0\) then \(e=x=\Delta=0\). Otherwise \(|x|\ge |y|/4\), \(|e|\le|y|/2\), and \(M\le(3/2)|y|\) for \(t\le1\). By (1) we have \(|\Delta|\le C_r t|y|^r\), while \(|\psi(x)|\ge4^{-r}|y|^r\). Choose \(t\) small enough (depending only on \(r\)) to ensure \(|\Delta|\le|\psi(x)|/2\). The local Taylor bound and (1) give
\[
R_q(\psi(x),\Delta)\le C_r |x|^{1-r}t^2 |e|^2M^{2r-2}
\le C_r t^2 |e|^2 M^{r-1}\le C_r t\,e\Delta .
\]
On the complement, \(|e|>|y|/4\) and \(M\le5|e|\). The global Taylor bound gives
\[
R_q(\psi(x),\Delta)\le C_r t^q|e|^qM^{(r-1)q}
\le C_r t^{q-1}e\Delta ,
\]
where the ratio after (1) is bounded by a constant times \(t^{q-1}(M/|e|)^{2-q}\), and \(2-q=(r-1)/r\). Reducing \(t_0(p)\) further, the integrated remainder is at most \((q/4)E\). Equation (3) yields \(\|\sum U_i\|_q^q\le1-(q/2)E\) for \(t\le1/4\).

Combining the cases proves the asserted uniform strict gap whenever \(|\kappa|<1\). No equality classification beyond this estimate is claimed.

## 3. From zero-facet gradient to a full-dimensional inward neighborhood

Use the four-ball formulation and notation of the parent README. For weights \(\lambda=(\epsilon,(1-\epsilon)a)\), a scalar coordinate row \(u=(u_1,u_2,u_3)\) contributes
\[
F_{\epsilon,a}(u)=\min_h\left[(1-\epsilon)\sum_i a_i|u_i-h|^q+
\epsilon|\sum_i u_i-h|^q\right].
\]
The zero-facet minimizing center \(h_0(a,u)\) is unique and continuous in positive \(a,u\) (strict convexity; centers lie between the smallest and largest \(u_i\)). Put
\[
F_{0,a}(u)=\sum_i a_i|u_i-h_0|^q,\quad
L_a(u)=|\sum_i u_i-h_0|^q.
\]
Both functions are homogeneous of degree \(q\) and continuous; evaluating the minimum at \(h_0\) gives \(F_{\epsilon,a}\le(1-\epsilon)F_{0,a}+\epsilon L_a\).

Represent an arbitrary family of coordinate rows of three unit-ball vectors by a finite positive measure \(\mu\) on the compact set
\[
K=\{u\in\mathbb R^3:\sum_i|u_i|^q=1\}.
\]
Normalize each nonzero row to \(K\) and place mass equal to its sum of \(q\)-powers there. The moment constraints are \(\int_K |u_i|^q d\mu\le1\) for each \(i\), hence \(\mu(K)\le3\). Enlarge to all finite positive measures with these constraints; this is a weakly compact set, and all objectives in question are continuous. In particular every \(F_{\epsilon,a}\) has a maximum on it, providing an upper bound for the dimension-free four-ball constant.

Since \(F_{0,a}(u)\le\sum_i a_i|u_i|^q\), its integral is at most one. If it equals one then all three moment constraints are tight (all weights positive), and \(h_0=0\) almost everywhere by strict convexity. Thus the coordinate functions \(u_i\) themselves are unit vectors in \(L_q(K,\mu)\) and obey \(\sum_i a_i\phi_q(u_i)=0\) by stationarity. Section 2 yields
\[
\int L_a\,d\mu=\|\sum_i u_i\|_q^q\le1-\eta(a),\qquad \eta(a)>0
\]
for the specified weights with \(\max a_i<1/2\).

Now suppose the claimed neighborhood did not exist. There would be \(\epsilon_n>0\) tending to zero, \(a^{(n)}\to a\), and measures \(\mu_n\) satisfying the moment constraints with \(\int F_{\epsilon_n,a^{(n)}}d\mu_n\ge1\). By compactness take \(\mu_n\to\mu\) weakly. Uniform continuity of the objectives on compact neighborhoods and bounded total masses, together with the upper bound by \(F_0,L\), gives \(\int F_{0,a}d\mu=1\). Therefore \(\int L_a d\mu\le1-\eta(a)\). For large \(n\), \(\int L_{a^{(n)}}d\mu_n\le1-\eta(a)/2\); since \(\int F_{0,a^{(n)}}d\mu_n\le1\), evaluation at \(h_0\) gives
\[
\int F_{\epsilon_n,a^{(n)}}d\mu_n\le1-\epsilon_n\eta(a)/2<1,
\]
a contradiction. Hence a relatively open neighborhood of \(a\) in the face and an \(\epsilon_0>0\) exist on which the maximum is strictly less than one for \(0<\epsilon<\epsilon_0\). This proves the claimed inward neighborhood, in particular at \(q_0=\log_2 3\), whose conjugate exponent lies strictly between 2 and 3.

## 4. Remaining gap

The small-weight argument is uniform in the asymmetry parameter \(\kappa\) but not a theorem for every three-positive-weight profile: the case \(t\) bounded away from zero still needs a gradient inequality or a different facet certificate. The balanced zero-facet theorem and this one cover complementary regimes. They do not prove the conjectured sharp threshold on the full simplex. The proof uses real scalars and does not claim a matrix or complex analogue.
