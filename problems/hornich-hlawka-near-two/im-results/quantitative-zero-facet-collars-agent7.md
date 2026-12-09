# Explicit dimension-free inward collars of every strictly positive zero facet

Agent 7. Candidate result, conditional only on the already established
[uniform-exponent gradient contraction](uniform-exponent-gradient-agent7.md)
(including its rigorous interval certificate). This makes the previously
existential inward continuation quantitative for the entire strictly positive
zero face, including arbitrarily small positive weights. It also gives an
explicit diagonal certificate in the range of the signed scalar gradient
inequality. Independent review requested.

## 1. Statement

Let \(\log_2 3\le q\le 2\), \(r=1/(q-1)\), \(p=r+1\). Let \(a_i>0\),
\(\sum_{i=1}^3a_i=1\), and \(\max a_i<1/2\). Write
\[
a=\min a_i,\qquad m=1-2\max a_i,\qquad
D_0=\min(am/16,m^2/2048),
\]
\[
g=\min\left(\frac{m^p}{2^{p+2}a},
             \frac{a^{r-1}m}{64\,2^{p+r}}\right),\qquad
\varepsilon_0=\min\left(\frac a{36},\frac{D_0}{100},
                               \frac g{2025}\right).
\]
For \(0\le\varepsilon\le\varepsilon_0\),
\[
H_q((\varepsilon,(1-\varepsilon)a_1,(1-\varepsilon)a_2,
                          (1-\varepsilon)a_3))\le1.
\tag{A}
\]
For positive \(\varepsilon\) there is a uniform strict gap (depending on
the fixed profile). No lower bound on \(a\), other than positivity, is
assumed. This estimate covers every strictly positive zero-face point and
is valid uniformly in dimension. The width is conservative; it is not
claimed to bridge the full remaining collar.

In the signed-certificate range \(t=a/(1-a)\ge1/64\), define
\[
\kappa=(a_3-a_2)/a,\quad
\delta=\frac{t^r(1-\kappa)}{64\,2^p},\quad
\ell=2t^r,\quad \mu=\kappa(1-t^{r-1}),
\]
after sorting \(a_1\le a_2\le a_3\). Set
\[
\beta=(1-\ell,\ \ell/2+\mu,\ \ell/2-\mu).
\]
Then the explicit scalar diagonal certificate
\[
\alpha_i=(1-\varepsilon)a_i+\varepsilon\beta_i
\tag{B}
\]
works for \(0\le\varepsilon\le\delta/3600\). At \(q=q_0\) the denominator
\(3600\) can be replaced by \(1156\). The coefficients are nonnegative,
sum to one, and for every nonzero scalar row the certificate is strict
if \(\varepsilon>0\).

## 2. A dimension-free strong convexity estimate

For \(1<q\le2\) and real \(x,h\), integration of the second derivative of
\(|\cdot|^q\) along the segment from \(x\) to \(x+h\) proves
\[
 |x+h|^q-|x|^q-q\phi_q(x)h
 \ge \frac{q(q-1)}2\frac{|h|^2}{(|x|+|h|)^{2-q}},
\]
with zero interpreted by continuity. The derivative is absolutely
continuous on compact intervals, including intervals crossing zero.
For finite-dimensional \(L_q\) vectors, Hölder gives
\[
 \sum_j\frac{|h_j|^2}{(|x_j|+|h_j|)^{2-q}}
 \ge\frac{\|h\|_q^2}{(\|x\|_q+\|h\|_q)^{2-q}}.
\]
Indeed for \(q<2\), write \(|h_j|^q\) as the product of the
\(q/2\)-power of the summand on the left and the
\(q(2-q)/2\)-power of \(|x_j|+|h_j|\), and apply Hölder with exponents
\(2/q,2/(2-q)\), followed by Minkowski. The case \(q=2\) is immediate.

Let \(U_i\) be three vectors of norms at most one, and
\[
f(h)=\sum a_i\|U_i-h\|_q^q.
\]
Its unique minimizer \(h_0\) exists by coercivity and strict convexity in
finite dimension; stationarity is
\(\sum a_i\phi_q(U_i-h_0)=0\) coordinatewise. Since \(f(h_0)\le f(0)\le1\),
the reverse triangle inequality implies \(\|h_0\|\le2\).
Consequently \(\|U_i-h_0\|+\|h_0\|\le5\). Using the preceding Bregman
estimate and the stationary cancellation gives
\[
 G=f(0)-f(h_0)\ge\|h_0\|^2/8.
\tag{1}
\]
Here \(q\ge q_0>3/2\), so \(q(q-1)/2\ge3/8\) and
\(5^{2-q}\le\sqrt5<3\). This estimate does not depend on dimension.

## 3. Quantitative continuation by renormalizing stationary residuals

Write \(D=1-f(h_0)\), \(v_i=U_i-h_0\),
\(n_i=\|v_i\|\), \(b_0=\|h_0\|\). We have \(0\le D\le1\),
\[
 b_0\le\sqrt{8D},\qquad
 1-\|U_i\|\le D/a,\qquad |n_i-1|\le E:=D/a+\sqrt{8D}.
\tag{2}
\]
The norm-deficit estimate uses \(1-\|U_i\|\le1-\|U_i\|^q\)
and \(D\ge1-f(0)\).

Suppose first \(D\le D_0\). Then \(D/a\le m/16\) and
\(b_0\le m/16\), so \(E\le m/8\). In particular all \(n_i>0\).
Let \(V_i=v_i/n_i\) and
\[
 b_i=\frac{a_i n_i^{q-1}}{\sum_j a_jn_j^{q-1}}.
\]
The \(V_i\) are unit and \(\sum b_i\phi_q(V_i)=0\). Because \(0<q-1\le1\),
\(n_i^{q-1}\in[1-E,1+E]\). Writing \(b=\min b_i\) and
\(m_b=1-2\max b_i\), we have
\[
 a/2\le b\le2a,\qquad m_b\ge m/2>0.
\tag{3}
\]
For the last inequality use
\((1-m)(1+E)/(1-E)\le1-m/2\), which follows from \(E\le m/8\).
Also \(m\le a\le1/3\), since the second-largest \(a_i\) is at most the
largest one.

Apply the uniform-exponent gradient theorem to \(b_i,V_i\). Its sorted
parameters are \(t_b=b/(1-b)\ge b\), \(1-\kappa_b=m_b/b\).
If \(t_b\le1/64\), its strict gap in the \(q\)-th power of the sum is
at least \(\tfrac12 b^r(m_b/b)^p=m_b^p/(2b)\).
Otherwise it is at least \(b^{r-1}m_b/(64\,2^p)\).
By (3) both cases give \(\|\sum V_i\|^q\le1-g\).

The fourth point after translating the even-parity half-sums is
\(\sum U_i\), while the other three points are \(U_i\).
Thus at center \(h_0\) its norm is bounded by
\[
 R=\|\sum U_i-h_0\|
 \le(1-g)^{1/q}+\sum_i |n_i-1|+2b_0
 \le(1-g)^{1/q}+3D/a+5\sqrt{8D}.
\tag{4}
\]
Indeed \(\sum U_i-h_0=\sum v_i+2h_0\), and
\(\sum v_i=\sum V_i+\sum(n_i-1)V_i\).
In the present small-\(D\) regime the added term can also be bounded by
\(3E+2b_0\le m/2\le1/6\).
Hence on the nonnegative interval from \((1-g)^{1/q}\) to the right side
of (4), the derivative of \(s^q\) is at most \(2(7/6)<3\).
It follows that
\[
 R^q\le 1-g+9D/a+45\sqrt D.
\]
The weighted four-point cost at \(h_0\) is therefore at most
\[
 1-(1-\varepsilon)D-\varepsilon g+
       \varepsilon(9D/a+45\sqrt D)
 \le1-D/2-\varepsilon g+45\varepsilon\sqrt D
 \le1-\varepsilon g+\tfrac{2025}{2}\varepsilon^2
 \le1-\varepsilon g/2
\tag{5}
\]
for the stated \(\varepsilon\). In the second step use
\(\varepsilon\le a/36\le1/4\); the quadratic in \(\sqrt D\) is maximized
exactly.

If \(D>D_0\), then \(R\le3+b_0\le5\), and the same cost is at most
\[
 (1-\varepsilon)(1-D)+25\varepsilon
 \le1-D/2+24\varepsilon
 <1-D_0/2+24D_0/100=1-0.26D_0.
\tag{6}
\]
Equations (5)--(6) prove (A) with a dimension-free strict margin
\(\min(\varepsilon g/2,0.26D_0)\) for \(\varepsilon>0\).
At \(\varepsilon=0\) simply choose the zero center of the three remaining
points. All dimension-free conclusions follow from the finite-dimensional
four-ball formulation; the same proof applies to finite discrete
\(L_q\) spaces.

## 4. Explicit scalar coefficients from the signed gradient inequality

For \(t\ge1/64\) the pointwise claim (Q) in the prior theorem gives, for
any real \(v_i\) satisfying \(\sum a_i\phi_q(v_i)=0\),
\[
 |\sum v_i|^q\le \sum\beta_i|v_i|^q-\delta\max_i|v_i|^q.
\tag{7}
\]
To see this, its dual row is \(Z_1=x=e+\kappa y,\ Z_2=y-te,\ 
Z_3=-y-te\), and \(v_i=\phi_p(Z_i)\). The original signed scalar
coefficients of \(|x|^p,|y+te|^p,|y-te|^p\) are
\(1-\ell,\ell/2-\mu,\ell/2+\mu\); this gives the displayed ordering of
\(\beta\). Each \(|Z_i|\le2\max(|e|,|y|)\), and
\(|v_i|^q=|Z_i|^p\), yielding (7).

We have \(0\le\ell\le1\), \(0\le\mu\le1\),
\(\sum\beta_i=1\), \(\sum|\beta_i|\le3\), and each \(\beta_i\ge-1\).
Normalize an arbitrary nonzero scalar row to \(\max |u_i|=1\). The
minimizer \(h\) of \(\sum a_i|u_i-h|^q\) is in \([-1,1]\); put
\(v_i=u_i-h\). On that interval the scalar cost is strongly convex
with modulus at least \(q(q-1)2^{q-2}\ge1/2\), using \(q\ge3/2\)
(the derivative lower bound away from the finitely many singular
points integrates across them). Thus
\[
 G=\sum a_i(|u_i|^q-|v_i|^q)\ge h^2/4.
\tag{8}
\]
Since \(\max|v_i|\ge1-|h|\), Bernoulli gives
\(\delta\max|v_i|^q\ge\delta(1-q|h|)\).
Also (7) and \(\sum\beta_i^+\le2\) show
\(|\sum v_i|\le2^{1/q}(1+|h|)\le4\), whereas
\(|\sum v_i+2h|=|\sum u_i-h|\le4\). On \([-4,4]\) the function
\(|s|^q\) has Lipschitz constant at most \(8\), and on \([-2,2]\)
at most \(4\). Applying these bounds in (7) gives
\[
 |\sum u_i-h|^q-\sum\beta_i|u_i|^q\le-\delta+30|h|.
\tag{9}
\]
Here \(16|h|\) bounds the fourth-point difference,
\(12|h|\) the weighted signed power difference, and \(q\delta|h|
\le2|h|\) the Bernoulli error. At \(q=q_0<8/5\), the two Lipschitz
constants can instead be bounded by \(4,5/2\), respectively:
\(4^{3/5}<5/2\), \(2^{3/5}<25/16\), by exact integer powers.
Since \(q\delta<1\), the right side of (9) is then at most
\(-\delta+17|h|\).

With \(\alpha\) as in (B), the difference between the four-point cost
at \(h\) and \(\sum\alpha_i|u_i|^q\) is, by (8)--(9), at most
\[
 -(1-\varepsilon)h^2/4-\varepsilon\delta+
       L\varepsilon|h|
 \le-\varepsilon\delta+2 L^2\varepsilon^2,
\]
where \(L=30\) or \(17\) at \(q_0\). For
\(\varepsilon\le\delta/(4L^2)\), this is at most
\(-\varepsilon\delta/2\). We have \(\delta\le t/(64\,2^p)
\le (3/2)a/64\le a\); thus \(\varepsilon\le a/3600\)
(or \(a/1156\)) ensures
\(\alpha_i\ge(1-\varepsilon)a-\varepsilon>0\).
The coefficients sum to one. Homogeneity and coordinatewise summation
prove the dimension-free statement and its strictness.

## 5. Scope

This replaces the nonquantitative inward continuation at every strictly
positive zero-face point by a fully explicit estimate. Formula (A)
includes the previously delicate small-\(t\) range without requiring a
pointwise signed certificate there. Formula (B) gives a sharper
constructive certificate in the certified signed range. The numerical
constants are intentionally conservative. In particular these results
do not by themselves prove coverage of all weights between the
[compact core](central-covariance-radius-agent7.md) and the zero facets,
nor of mixed edges and vertices at an explicit distance. The full sharp
endpoint remains open.
