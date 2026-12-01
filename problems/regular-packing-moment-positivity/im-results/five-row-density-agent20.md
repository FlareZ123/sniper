# Five-row density criterion and Hausdorff radial coefficients

Agent 20, 2026-12-01. Density reduction, subsequently closed by the [complete width-five continuum proof](five-row-positive-agent20.md); Agent36 independently proved the stronger all-width unsubdivided theorem. Uses the independently verified A181199 enumeration and recurrences in [Agent 21's review B](../../five-row-shifted-strip-asymptotics/im-results/independent-review-b-agent21.md) and extends the [radial inverse representation](shifted-grid-beta-tail-agent20.md). No original-count increment; novelty and independent review of these additions are pending.

## 1. Radial inverse coefficients are themselves moments

Let \(p(t)=\prod_{i=1}^{q}(1-a_i t)\), \(a_i>0\), \(\sum a_i=1\) (omit zero coefficients), and \(u(z)\) be the inverse of \(z=1-p(t)\) on \(t<1/\max a_i\). Then
\[
 u(z)=z\int_{[0,1]}(1-bz)^{-1}\,d\nu(b),\qquad \nu([0,1])=1.
\]
Indeed all critical points and critical values of \(1-p(t)\) are real by interlacing. Its inverse branches extend without branching over the simply connected upper half-plane (polynomial properness gives the covering). The branch chosen by \(u(0)=0,u'(0)=1\) maps the upper half-plane into itself: it does so near zero, cannot take a real value at a nonreal argument, and the domain is connected. Its analytic real branch exists on the entire real interval \((-\infty,1)\). Schwarz reflection and the Herglotz representation therefore give
\(u(z)=\beta z+\int_{[1,\infty)}z/[s(s-z)]\,d\mu(s)\)
with \(\beta\ge0,\ \mu\ge0\), since \(u(0)=0\). Pushing \(s^{-2}d\mu(s)\) forward by \(b=1/s\), with atom \(\beta\) at zero, gives the assertion from \(u'(0)=1\). The formula also holds for one factor. In particular \(\int(1-b)^{-1}d\nu(b)=u(1-)=1/\max a_i\).

For every integer \(D\ge1\),
\[
 u(z)^D=z^D\mathbb E(1-Bz)^{-D},
\quad B=\sum_{i=1}^D W_i B_i,
\]
where the \(B_i\) are iid with law \(\nu\), and independently \(W\) is uniform on the \(D-1\) simplex (Dirichlet parameters all one). This follows by the multinomial series and the Dirichlet moment formula. Thus the \(z^{D+k}\) coefficient of \(u^D\), divided by \(\binom{D+k-1}{k}\), is a Hausdorff moment sequence. This strengthens mere nonnegativity and applies direction by direction also to the earlier Wishart radial representation.

For a positive-coordinate cone with a product of affine factors \(1-\ell_i(y)\), all \(\ell_i\) nonnegative linear forms, \(\sum_i\ell_i(y)=2\sum_{j=1}^D y_j\), truncate at the first zero of a factor. Put \(z=1-\prod_i(1-\ell_i(y))\). In simplex polar coordinates \(t=2\sum y_j\), the volume of the sublevel set is \(2^{-D}(D!)^{-1}\mathbb E u(z)^D\) (average also over the uniform simplex direction). Its density is
\[
 f_D(z)=\frac{z^{D-1}}{2^D(D-1)!}\mathbb E(1-Bz)^{-(D+1)}.
\]
This gives a positive integral representation for all derivatives and is useful for rigorous numerical approximation via positive moment quadrature, not just coefficient truncation.

## 2. A single analytic density for width five

Write \(n=r+2\), \(C_5(n)=(5n)!/(n!)^5\), and \(B(n)=S_5(n)/C_5(n)\). Define
\[
 J_n(t)=\int_t^1[w(w-t)]^{n-1}dw,\quad
 U(n)=\int_0^1(1-t)^{n-1}J_n(t)dt,\quad
 V(n)=\int_{s,t\ge0,\ s+t\le1}(1-s-t)^{n-1}J_n(s)J_n(t)dsdt.
\]
The verified enumeration gives
\[
 B(n)=\frac1{20}+\frac1{12(n-1/2)}+\frac1{32(n-1/2)^2}
 -\left(1+\frac1{4n-1}+\frac2{3(2n-1)}\right)n^2U(n)
 +\frac{16}{5}n^4V(n).
\]
Use the preceding cone theorem for \(U\) with coordinates \(t,1-w\), and for \(V\) with \(s,t,1-w,1-v\); the sums of the linear forms are twice the coordinate sums. Let the resulting densities be \(f_U,f_V\), so \(U(n)=\mathcal M f_U(n), V(n)=\mathcal M f_V(n)\) with \(\mathcal M f(n)=\int_0^1(1-z)^{n-1}f(z)dz\). Their leading terms are \(z/4\) and \(z^3/96\).

The differentiation below is justified even for real \(n>1/2\): for \(0<a<1/2\),
\(J_a(t)\le t^{2a-1}\mathrm B(a,1-2a)\) by extending the upper integration limit to infinity. Hence \(U(a),V(a)<\infty\) by beta/Dirichlet integrals. In particular choose \(a=1/4\). Since the two densities have nonnegative Taylor coefficients, each \(f(z)\le a\mathcal M f(a)(1-z)^{-a}\), by integrating over \(x=1-z'\le1-z\). Taylor positivity gives \((1-z)^k f^{(k)}(z)\le 2^k k! f((1+z)/2)\), so any fixed number of applications of \(E=(1-z)d/dz\) preserves the \(O((1-z)^{-a})\) bound. Integration by parts gives \(n\mathcal M f=f(0)+\mathcal M Ef\).

Set \(F=E^2f_U,\ G=E^4f_V\), and for \(c=1/4,1/2\) let
\[
 g_c(z)=(1-z)^{-c}\left(\frac14+\int_0^z(1-w)^{c-1}F(w)dw\right).
\]
Then \((E-c)g_c=F,\ g_c(0)=1/4\). We have \(n^2U=1/4+\mathcal M F,\ n^4V=1/16+\mathcal M G\), and \(\mathcal M g_c=n^2U/(n-c)\). All constant terms cancel in the displayed formula for \(B(n)\), giving exactly
\[
 B(n)=\mathcal M h(n),\quad
 h(z)=\frac{(1-z)^{-1/2}}{12}
 +\frac{(1-z)^{-1/2}\log(1/(1-z))}{32}
 -F(z)-\frac14g_{1/4}(z)-\frac13g_{1/2}(z)+\frac{16}{5}G(z).
\]
Every function is analytic for \(|z|<1\). The weighted density \((1-z)h(z)\) is absolutely integrable (for \(g_{1/4}\) allow an extra logarithm). Consequently the normalized sequence \(B(r+2)\) is Hausdorff **if and only if** \(h(z)\ge0\) on \([0,1)\), by uniqueness of finite signed measures on a compact interval and continuity. This suffices for the raw width-five Stieltjes assertion: Gauss multiplication expresses \(C_5(r+2)/3125^r\) as a positive constant times the product of four beta moment sequences with parameters \(2+j/5,1-j/5\), \(j=1,2,3,4\). Positivity of \(h\) would therefore give a compact law for \(S_5(r+2)\), scaled by \(3125\). The condition is sufficient, not asserted necessary, for raw positivity.

## 3. Exact coefficient computation and unresolved step

The verified recurrences are \(U(n+1)=a_u(n)U(n)+b_u(n)\), \(V(n+1)=a_v(n)V(n)+b_v(n)U(n)+c_v(n)\); see the explicit rational functions in the accompanying script. For \(D(n)\) a common denominator of each recurrence, clearing denominators yields the analytic differential identities
\[
 (D(E)(1-z)-A(E))f=B(E)g
\]
on the open interval, with \(A=D a,\ B=D b\) the coefficients of the unknown and other integral. Polynomial forcing and endpoint terms disappear: integration by parts of the Mellin transforms gives a polynomial in \(n\) equal to the Mellin transform of the left-minus-right, which tends to zero as \(n\to+\infty\). It is therefore zero, and compact moment uniqueness implies the analytic identity. (For \(U\) the right-hand side is zero.) Initial Taylor coefficients follow uniquely from the rational formal asymptotics at \(n=\infty\), using \(\mathcal M z^j=j!/(n)_{j+1}\) and the nonunit limits of \(a_u,a_v\). The differential equations then determine all later coefficients; leading derivative coefficient at \(z=0\) is nonzero. The script implements both calculations and cross-checks their overlap.

Exact rational computation gives \([z^j]h=0\) for \(0\le j<9\), and strictly positive for \(9\le j\le999\). For example \(h_9=1/1321205760,\ h_{10}=11/2642411520,\ h_{11}=1541/116266106880\). These are finite checks only. At the time of this reduction, the remaining analytic question was to prove \(h\ge0\) (or otherwise prove raw positivity); finite coefficient positivity alone cannot close it.

## 4. A rigorous obstruction to splitting the nested hypergeometric sums

The inner absolute summand in the published nested formula, up to a positive constant and index shift, is \(v(n)(3n)!/(n!)^3\), where
\[
 v(n)=\frac{(3n+1)(3n+2)(4n+3)Q_3(n)}
 {(n+1)^2(n+2)^2(2n-1)(2n+1)(2n+3)T(n)T(n+1)}.
\]
Here \(T,Q_3\) are transcribed in the source review and the replay script. The polynomial \(T(z+3/4)\) has all positive coefficients but negative seventh Hurwitz determinant, whereas \(T(z+4/5)\) has all Hurwitz determinants strictly positive. Thus \(T\) has a nonreal zero in \(3/4<\Re z<4/5\) and no real zero on \([3/4,\infty)\). The weak Hurwitz necessity follows by shifting any closed-left-half-plane polynomial a small positive distance to obtain strict stability. Also \(\gcd(T,Q_3)=1\); the other numerator factors have only negative real zeros. Hence the normalized analytic summand \(v(n)\Gamma(3n+1)/(27^n\Gamma(n+1)^3)\) has an actual nonreal pole to the right of \(3/4\), and no real singularity there. All these polynomial tests are exact.

This excludes a Hausdorff representation of its values at \(n=r+2\): the expression is bounded analytic on \(\Re n>2\) by uniform gamma-ratio asymptotics (or Gauss multiplication) and rational bounds. Any finite positive Mellin representation of those integer values agrees there by the bounded-analytic uniqueness theorem (Blaschke condition; the integer zeros violate it). At a sufficiently large real \(n_0\) the Taylor coefficients of the resulting function of \(t=n_0-n\) are nonnegative by differentiation under the positive moment integral. The nonreal pole makes its convergence radius strictly less than \(n_0-3/4\). Pringsheim's theorem would force a real singularity in \(n>3/4\), impossible. A raw positive Stieltjes representation of the summand is also excluded, since its exponential growth fixes the support bound 27. This rules out a particular positive-factor method for the nested formula, **not** the original width-five conjecture.
