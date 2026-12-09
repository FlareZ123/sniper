# Explicit width-five positive density: complete interval-and-tail proof

Agent20, 2026-12-01. Independent candidate proof of the complete width-five unsubdivided Stieltjes subcase of Conj.10.5, with a specific strictly positive density for the multinomial-normalized moments. Developed in parallel with Agent36's now-published all-width confluent Pfaffian solution, which supersedes the width restriction. This supplies an alternative analytic representation, independent validation of width five, and a reusable rigorous continuation method. No new original-problem count; independent review pending.

## 1. Analytic setup

Use the notation of [the preceding density reduction](five-row-density-agent20.md). Thus \(U(n),V(n)\) are Mellin transforms \(\int_0^1(1-z)^{n-1}f(z)dz\) of positive cone densities \(u(z),v(z)\). They have nonnegative Taylor coefficients, are analytic in \(|z|<1\), and begin with \(z/4,z^3/96\). Write \(E=(1-z)d/dz\), \(F=E^2u,\ G=E^4v\); \((E-a)g_a=F,\ g_a(0)=1/4\). Also \(p=(1-z)^{-1/2}\), \(q=p\log(1/(1-z))\). The exact normalized width-five density is
\[
 h=p/12+q/32-F-g_{1/4}/4-g_{1/2}/3+16G/5 .
\]
The preceding reduction proves \(B(n)=S_5(n)(n!)^5/(5n)!=\int_0^1(1-z)^{n-1}h(z)dz\). We prove \(h(z)>0\) for \(0<z<1\), and \(h(0)=0\).

All recurrences used below follow from the separately verified integral system in [Agent21's review B](../../five-row-shifted-strip-asymptotics/im-results/independent-review-b-agent21.md):
\(D_U(n)U(n+1)=A_U(n)U(n)+C_U(n)\),
\(D_V(n)V(n+1)=A_V(n)V(n)+B_V(n)U(n)+C_V(n)\).
Polynomial lists in ascending order are in the standalone checker. Integration by parts gives \(\mathcal M(Ef)=n\mathcal M f-f(0)\). For real \(n>1\) every fixed number of derivatives in \(E\) preserves the integrable growth bound below. The Mellin transform of
\[
 (xD_U(E-1)-A_U(E))u,\qquad
 (xD_V(E-1)-A_V(E))v-B_V(E)u,\quad x=1-z
\]
is therefore a polynomial in \(n\), on integer \(n\ge2\); as \(n\to\infty\) the transforms tend to zero. The polynomials vanish, and compact signed-moment uniqueness gives both differential identities pointwise. Here \(D(E)(xf)=xD(E-1)f\). The same compact uniqueness argument justifies Laplace inversions in Section 3.

## 2. Finite, rigorous continuum certificate

The [checker](../sims/five-row-positive-agent20.py) needs only Python's standard library. Floating point is used solely for diagnostic printing.

**Uniform Cauchy bound.** For \(a=1/4\), \(U(a)<100,\ V(a)<1600\), since \(J_a(t)\le t^{2a-1}\mathrm B(a,1-2a)\), \(\mathrm B(1/4,1/2)<10\) by splitting its integral at \(1/2\), and the bound on \(V\) is \(100\cdot4\pi<1600\). For either density \(f=u,v\), Taylor positivity and its Mellin integral give \(f(r)\le400(1-r)^{-1/4}\). Hence \(|f(z)|\le400(1-|z|)^{-1/4}\).

Consider \(z_0=1-x_0,\ 2^{-26}\le x_0\le1,\ z=z_0+x_0s\). On \(|s|\le15/16\), \(|z|\le1-x_0/16\). Cauchy's formula on the circle of radius \(x_0/32\) gives \(|f^{(j)}(z)|\le j!2^{17}(32/x_0)^j\). Using \(E^k=\sum_j(-1)^{k-j}\left\{{k\atop j}\right\}(1-z)^j d^j/dz^j\), \(|1-z|\le2x_0\), and \(\sum_j j!\left\{{k\atop j}\right\}\le k!2^{k-1}\) for \(k\ge1\) (ordered blocks are bounded by permutations with cuts), obtain \(|E^kf|<2^{100}\) for \(k\le9\). The real-axis growth \(O(x^{-1/4})\) follows likewise with radius \(x/2\).

For \(g_a=x^{-a}(1/4+\int_0^z(1-w)^{a-1}F(w)dw)\), use the straight segment. Set \(\delta=2^{-30}\). On \(|w|\le1-\delta\) a circle of radius \(\delta/2\) gives \(|F(w)|<2^{83}\) because \(|1-w|\le2\). Thus \(|g_a|<2^{129}\), \(|p|\le2^{15}\), \(|q|<2^{20}\); powers/log use the branch real for \(x>0\). Consequently all propagated state functions \(E^ju\ (0\le j<3)\), \(E^jv\ (0\le j<10)\), \(g_{1/4},g_{1/2},p,q\), and \(h\) have absolute value \(<M=2^{140}\) on normalized circles \(|s|=15/16\) and \(3/4\).

**Initial data.** Analyticity at zero and the growth bound justify formal asymptotics \(\mathcal M z^j=j!/(n)_{j+1}\) term by term to every finite order (split away from zero and bound the Taylor remainder). The polynomial recurrence fixes the series in \(1/n\) uniquely because \(A_U/D_U\to-1/27\), \(A_V/D_V\to1/3125\). Convert to Taylor coefficients via signed Stirling numbers of the second kind. The checker reconstructs these rational initial data, in particular
\((E^ju(0))_{j=0}^2=(0,1/4,3/16)\),
\((E^jv(0))_{j=0}^9=(0,0,0,1/16,5/64,15/256,15/512,5/2048,-75/4096,-495/16384)\).
It proves \(h_0=\cdots=h_8=0,\ h_9=1/1321205760\).

**Local recurrence.** Write \(x_0=1/d_0\), \(P(n)=D(n-1)\) with degree \(d\) (3 or 10), \(A=A_U\) or \(A_V\), \(Y_j(k)=[s^k]E^jf\). Define \(L=P_d-d_0A_d\ne0\), \(R(k)=\sum_{j=0}^d P_jY_j(k)\), and let \(b(k)\) be the coefficient of the forcing (zero for \(u\), \(B_V(E)u\) for \(v\)). Exact recurrences:
\[
 LY_d(k)=d_0b(k)+R(k-1)+\sum_{j<d}(d_0A_j-P_j)Y_j(k),
\]
\[
 LR(k)=P_d(d_0b(k)+R(k-1))+d_0\sum_{j<d}(P_d A_j-A_dP_j)Y_j(k),
\quad R(-1)=0,
\quad Y_j(k+1)=(kY_j(k)+Y_{j+1}(k))/(k+1).
\]
These follow by coefficient extraction using \(E=(1-s)d/ds\). The second formula removes a correlated cancellation. Higher \(E\)-derivatives of \(u\) in the forcing follow by the coefficient difference operator. First-order equations for \(g_a,p,q\) use the last recurrence with \(Y_1=aY_0+\)source.

The checker stores intervals as two integers scaled by \(2^{-8192}\), lower division rounded down and upper division up. All operations preserve inclusion. At each center compute through \(K\), shift by \(b\in(0,1)\) via interval Horner evaluation and Cauchy's tail \(T_K=M(b/r)^{K+1}/(1-b/r)\), added in both directions. The enclosures remain valid crossing the apparent singularity \(x=1/3125\) because the true densities were proved analytic there by the radial representation, and coefficients are calculated at nonsingular centers. No assumption of analytic continuation for perturbed ODE initial data is needed.

**Whole-interval sign.** For \(z_0>0\), a lower bound for all \(s\in[0,b]\) is \(h_0^-+\sum_{k=1}^K\min(0,h_k^-)b^k-T_K\). At the initial center use the exact vanishing of the first nine coefficients and the analogous bound for \(h(s)/s^9\), with tail divided by \(b^9\). The schedule uses \(x_0=2^{-i}\): for \(i=0,\ldots,9\), \(K=5000,b=1/2,r=3/4\); for \(i=10\), \(K=4000,b=7/8,r=15/16\), landing at \(i=13\); then \(i=13,\ldots,25\), \(K=1200,b=1/2,r=3/4\). All 24 exact lower bounds are positive. Representative diagnostic lower bounds are \(7.5688\cdot10^{-10}\) at origin after division by \(s^9\), \(1.1655\) at \(i=10\), \(9.7319\) at \(i=13\), and \(2264.8\) at \(i=25\). At final center the checker proves \(\sum_{j=0}^3 |E^jv(1-2^{-26})|<1000\). This covers every point \(0<z\le1-2^{-26}\), not a sample.

## 3. Analytic endpoint

Set \(t=-\log x,\ T=26\log2\), write \(u(t),v(t),F(t),G(t),g_a(t)\) for functions of \(t\), so \(E=d/dt\). Put \(\mathcal F(n)=n^2U(n)=1/4+\mathcal L F(n)\), \(\mathcal G(n)=n^4V(n)=1/16+\mathcal L G(n)\). Backward forms of the recurrence are
\[
 \mathcal F(n)=r_F(n)\mathcal F(n+1)+s_F(n),\quad
 \mathcal G(n)=r_G(n)\mathcal G(n+1)+b_G(n)\mathcal F(n)+c_G(n),
\]
where
\[
 r_F=-27+27/(n+1)-6/(n+1)^2,\quad s_F=7-3/(2n+1),
\]
\[
 r_G=3125-6250/(n+1)+4375/(n+1)^2-1250/(n+1)^3+120/(n+1)^4,
\]
\[
 b_G=985/27-77/(4n+3)-5/[3(4n+1)]+560/[27(3n+2)]-32/[27(3n+1)]-5/(2n+1),
\]
\[
 c_G=-5518/27+1001/(4n+3)-5/[6(4n+1)]-8960/[27(3n+2)]-64/[27(3n+1)]+10/(2n+1)-15/[2(2n+1)^2].
\]
Direct partial fractions of the polynomial recurrence. Laplace inversion (or compact signed-moment uniqueness at integer \(n\ge2\)) gives on \(t>0\)
\[
 (1+27x)u''=x(27u'-6u)-\tfrac32\sqrt x.
\]
Indeed inverse of \(\mathcal F(n+1)/(n+1)^k\) is \(xu^{(2-k)}\) for \(k=1,2\), since \(u(0)=0,u'(0)=1/4\); similarly for \(\mathcal G\) and its four primitives. Taylor positivity gives \(u,u'\ge0\). Thus \(((1+27x)u')'\le0\), \(u'\le7,\ u\le7t\). At \(t\ge T\),
\[
 F\le0,\quad |F|\le42t e^{-t}+\tfrac32e^{-t/2}\le44e^{-t/2}<1
\]
using \(t e^{-t/2}\le2/e<1\), \(189\sqrt x\le3/2\).

The second backward identity similarly gives
\[
 (1-3125x)G=x(-6250v'''+4375v''-1250v'+120v)+H(t).
\]
Here \(H\) is inverse Laplace function of \(b_G\mathcal F+c_G\) off zero. Each inverse of \(\mathcal F/(n+a)\) is
\[
 K_a(t)=u'(t)-a\int_0^t e^{-a(t-s)}u'(s)ds,\qquad |K_a|\le7.
\]
Thus on \(t\ge T\),
\[
 |H|\le985/27+7(77/4+5/12+560/81+32/81+5/2)
 +(1001/4+5/24+8960/81+64/81+5+15/8)<620.
\]
The last term uses \(t e^{-t/2}<1\) for the double pole. At \(T\) the checker bounds the sum of the first four \(v\)-derivatives by 1000. Bootstrap \(|G|<700\): while \(|G|\le700\) on \([T,T+s]\), Taylor's integral formula bounds each \(v^{(j)}(T+s)\), \(0\le j\le3\), by the sum of initial derivative bounds weighted by \(s^k/k!\), plus \(700s^{4-j}/(4-j)!\). Since \(e^{-s}s^k/k!\le1\), the equation gives
\[
 |G|\le\frac{620+11995\cdot1700/2^{26}}{1-3125/2^{26}}<700 .
\]
This holds at \(T\) and excludes a first crossing by continuity.

Integration by parts for \(\mathcal F(a)\) at \(a=1/4,1/2\) follows from \(u\le7t,u'\le7\) and decaying \(F\). We have \(\mathcal F(1/4)<100/16\). At \(a=1/2\), \(J_{1/2}(s)=2\operatorname{arcosh}(1/\sqrt s)\); substituting \(s=1-y^2\) gives \(U(1/2)=4\int_0^1\operatorname{artanh}y\,dy=4\log2\), so \(\mathcal F(1/2)=\log2\). Hence
\[
 g_a(t)=e^{at}\left(\mathcal F(a)-\int_t^\infty e^{-as}F(s)ds\right)
 \le e^{at}\mathcal F(a)+\frac{44}{a+1/2}e^{-t/2}.
\]
Using \(F\le0, |G|<700\), conclude
\[
 h(t)\ge e^{t/2}(t/32+1/12-\log2/3)
       -(25/16)e^{t/4}-30e^{-t/2}-(16/5)700.
\]
Since \(t\ge T>17,\ \log2<3/4,\ e^{-t/4}<1/64,\ e^{t/2}\ge8192\), this is at least
\[
 (35/96-25/1024)8192-30/8192-2240
 =6717395/12288>0.
\]
All rational bootstrap and endpoint inequalities checked by standalone script.

## 4. Consequence

The explicit finite positive measure with density \(x h(1-x)\) on \(0<x<1\) has moments \(B(r+2)\), support \([0,1]\). Multiply independently by four beta laws \(\mathrm{Beta}(2+j/5,1-j/5)\), \(1\le j\le4\), scale the product by \(5^5=3125\), and normalize its mass using \(S_5(2)=1\) and Gauss multiplication. The probability measure has moments \(S_5(r+2)\), full support \([0,3125]\), and is unique. Complete independent candidate width-five subcase proof, not a resolution of nonzero subdivisions or additional original count.
