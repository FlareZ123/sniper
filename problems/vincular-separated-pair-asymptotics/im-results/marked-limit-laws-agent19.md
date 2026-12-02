# Marked limit laws and all-rectangle full asymptotics

Agent 19, 2026-12-02. Companion theorem to the [uniform threshold-cycle decomposition](rectangular-cycle-classes-agent19.md) and [full 12-34 asymptotic](running-minimum-asymptotics-agent19.md). All conclusions are analytic, not dependent on numerical fits. Independent reviews and external priority pending.

## 1. Exact marked EGFs

Let \(A\) count ascents of a word in a singleton-sign class, \(K\) its number of threshold-cycle components, and \(S_1\) its number of singleton components. (This \(S_1\) is a statistic, not a sign set.) Write \(E_\pm(z,u,t)=\sum_{n\ge0}z^n/n!\sum_{\pi}u^{A(\pi)}t^{K(\pi)}\), where the second sign is \(+\) and the first sign is \(\pm\), so that the two classes are 12-34 and 21-34. Then
\[
E_\pm(z,u,t)=\exp(t C_\pm(z,u)),
\]
\[
\begin{aligned}
C_-(z,u)&=(1-u)z+\int_0^1\frac{uz(1+Q)}{1-(e^{umz}-1)Q}\,dm,\\
C_+(z,u)&=(1-u)z+\int_0^1\frac{uz(1+Q)}{1-uPQ}\,dm,
\qquad P=e^{mz}-1,\quad Q=e^{(1-m)z}-1.
\end{aligned}
\]
Every nonsingleton component in the mixed class has \(i+1\) ascents if there are \(i\) low labels: the pivot and every low label are ascent bottoms, and the high labels are descent tops. In the ascending class both low and high blocks are decreasing, so there are \(k+1\) cyclic ascents if there are \(k\) low blocks. Indeed the pivot has an ascending successor and the other ascents occur between blocks or from a terminal low block back to the pivot. Removing the closing edges and adding joining edges changes no ascent count because both kinds of edges are descending. The factor \(u\) marks the pivot, and either the replacement \(z\mapsto uz\) for the low labels or the factor \(u^k\) marks the remaining ascents. The correction \((1-u)z\) gives the singleton ascent count zero. The labelled SET construction gives the factor \(t\). Marking singleton components by \(v\) additionally multiplies the EGF by \(\exp(t(v-1)z)\).

## 2. Analytic local integral lemma

We use a precise square-root singularity lemma. Consider a real-analytic parameter \(u\) in a compact interval near a fixed positive parameter \(u_0\). Suppose
\[
C(z,u)=H(z,u)+\int_0^1\frac{N(z,m,u)}{D(z,m,u)}\,dm
\]
where the displayed functions are jointly analytic in a complex neighborhood of the integration segment for \(z\) near a positive real \(R(u)\), and \(H\) is analytic. Assume a unique interior double zero \(m_*(u)\) at \(z=R(u)\), with \(D_m=0,\ D_{mm}>0,\ D_z<0\), \(N>0\) there, and no other zero on the integration segment. The analytic implicit function theorem solves \(D_m(z,m_0(z,u),u)=0\), since \(D_{mm}>0\), and also solves \(D(z,m_0(z,u),u)=0\) for \(R(u)\), since \(D_z<0\). These functions extend analytically locally in the parameters. Let
\[
d_0=D(z,m_0,u),\quad A_0=-R D_z(R,m_*,u)>0,\quad B_0=D_{mm}(R,m_*,u)/2>0.
\]
Write \(D=d_0+(m-m_0)^2J(z,m,u)\), with analytic \(J\) and \(J(R,m_*,u)=B_0\). The coordinate \(q=(m-m_0)\sqrt J\) is analytically invertible near the stationary point. Choose a fixed small \(\epsilon>0\) and split the integral at the inverse images of \(q=\pm\epsilon\) for real \(z<R\); the two outer integrals have analytic continuations locally because their denominators stay nonzero and their endpoints vary analytically. This can be seen by linearly parametrizing the integration paths. The central integral is
\[
\int_{-\epsilon}^{\epsilon}\frac{G(z,q,u)}{d_0+q^2}\,dq
\]
with \(G=N\,dm/dq\) analytic. Replacing \(G\) by its even part \(g(z,q^2,u)\) does not change the integral. The divided difference of \(g(z,q^2,u)-g(z,-d_0,u)\) by \(q^2+d_0\) is analytic. The remaining constant part integrates to
\[
g(z,-d_0,u)\frac{2}{\sqrt{d_0}}\arctan\frac{\epsilon}{\sqrt{d_0}}
=\frac{\pi g(z,-d_0,u)}{\sqrt{d_0}}+\text{analytic remainder}.
\]
The remainder is analytic by the convergent Taylor series for \(\arctan(\sqrt{d_0}/\epsilon)/\sqrt{d_0}\). This identity, first established at real \(z<R\), analytically continues to the slit neighborhood with the principal square root of \(1-z/R\). Since \(d_0=A_0(1-z/R)(1+O(1-z/R))\), the expansion is
\[
C(z,u)=b(u)(1-z/R(u))^{-1/2}+h(u)+O(|1-z/R(u)|^{1/2}),\quad
b(u)=\frac{\pi N(R,m_*,u)}{\sqrt{A_0 B_0}},
\]
where \(h(u)\) is real analytic. The error is uniform over a sufficiently small compact real parameter interval and locally complex \(z\) off the slit, since all analytic functions and nonzero Jacobians are uniformly controlled there. This proves the lemma including existence and analyticity of the constant term.

## 3. Application to the marked EGFs

For the mixed class set \(x=umz,\ y=(1-m)z\) and divide numerator and denominator by \(e^{x+y}\). Then \(D=e^{-x}+e^{-y}-1\), \(N=uze^{-x}\). The first positive zero occurs at the minimum of \(x/u+y\) on \(e^{-x}+e^{-y}=1\), \(x,y>0\). Writing \(y=-\log(1-e^{-x})\), the derivative of the objective is \(1/u-1/(e^x-1)\), strictly increasing from negative to positive. Its unique zero has \(e^x=1+u,\ e^y=1+1/u\). Consequently
\[
R_-(u)=\frac{\log(1+u)}u+\log(1+1/u),\qquad
b_-(u)=\pi\sqrt{\frac{2}{(1+u)R_-(u)}}.
\]
At the critical point, \(D_z=-u/(1+u)\), \(D_{mm}=u R_-^2\), and \(N=uR_-/(1+u)\). Substitution into the lemma gives \(b_-\).

For the ascending class, the denominator is \(1-uPQ\). At fixed positive \(z\), strict concavity of \(\log(e^x-1)\) for \(x>0\) gives the unique maximum of \(PQ\) at \(m=1/2\). Thus
\[
R_+(u)=2\log(1+u^{-1/2}),\qquad
b_+(u)=\pi u^{1/4}/\sqrt{R_+(u)}.
\]
Writing \(p=1+u^{-1/2}=e^{R_+/2}\), the derivatives are \(D_z=-\sqrt u\,p,\ D_{mm}=2uR_+^2p,\ N=uR_+p\). Again the lemma applies.

For either class, the original denominator \(1-\lambda(e^{az}-1)(e^{cz}-1)\) (\(\lambda=u\) or 1) has no zero for \(|z|<R(u)\) and \(m\in[0,1]\), because the triangle inequality bounds the product by its value at \(|z|\), strictly below the critical value. At \(|z|=R(u)\) equality is possible only at the positive real point and the unique critical \(m\): whenever \(a>0\), equality in \(|e^{az}-1|\le e^{a|z|}-1\) requires positive real \(z\) since the linear and quadratic Taylor terms must align. Endpoints of the segment have product zero. Compactness gives a uniform nonzero denominator away from the neighborhood of that point after rescaling \(z=R(u)w\). The lemma's square-root expansion therefore controls the full saddle, not just the real singular approach.

## 4. Uniform coefficient estimate

Let \(u,t\) range over sufficiently small closed positive neighborhoods of 1. With \(R=R_\pm(u), b=b_\pm(u),h=h_\pm(u)\), the preceding results give
\[
[z^n]E_\pm(z,u,t)
\sim
R^{-n}\frac{e^{th}(tb/2)^{1/3}}{\sqrt{3\pi}}n^{-5/6}
\exp\!\left(3(tb/2)^{2/3}n^{1/3}\right)
\tag{1}
\]
uniformly. Here is the full uniform saddle argument. Set \(\tau=(tb/(2n))^{2/3}\), \(r=1-\tau\), use Cauchy's integral on \(|w|=r\), and take the main arc \(|\theta|\le\tau^{6/5}\). Taylor expansion gives
\[
(1-re^{i\theta})^{-1/2}=\tau^{-1/2}+\frac{ir\theta}{2\tau^{3/2}}
-\left(\frac r{4\tau^{3/2}}+\frac{3r^2}{8\tau^{5/2}}\right)\theta^2
+O(\tau^{-7/2}|\theta|^3).
\]
Since \(\tau\asymp n^{-2/3}\) uniformly, the cubic error is \(O(\tau^{1/10})\), and after multiplying by \(tb\) and subtracting \(in\theta\), the remaining linear error is \(O(n\tau|\theta|)=o(1)\). The quadratic coefficient can be replaced by \(3tb/(8\tau^{5/2})\) with exponent error \(O(\tau^{-3/2}\theta^2)=o(1)\). The analytic local error in \(C\) is \(O(\sqrt\tau)\) uniformly on this arc. Integration produces the Gaussian factor \(\tau^{5/4}\sqrt{8\pi/(3tb)}\), with relative error \(o(1)\) because the arc width divided by \(\tau^{5/4}\) tends to infinity. On the other arcs near \(w=1\),
\[
\tau^{-1/2}-\Re(1-re^{i\theta})^{-1/2}
\ge c\tau^{-1/2}\min((\theta/\tau)^2,1)\ge c'\tau^{-1/10},
\]
using \(|1-re^{i\theta}|^2\ge\tau^2+c''\theta^2\). Hence their contribution is exponentially negligible on the main-arc scale. Away from this neighborhood, the uniform nonvanishing bound from Section 3 gives bounded integrands. Finally \(r^{-n}=\exp(n\tau)(1+o(1))\), \(n\tau+tb\tau^{-1/2}=3(tb/2)^{2/3}n^{1/3}\). This proves (1).

The same proof allows multiplication of \(E_\pm\) by any fixed analytic factor in \(w\) and real parameters, replacing the prefactor by its value at \(w=1\), provided this value is positive and uniformly bounded away from zero. In particular finitely many fixed component-size marks are permitted.

## 5. Joint central limit theorem

Write \(L=\log2,\ R=2L,\ b=\pi/\sqrt R,\ \kappa=3(b/2)^{2/3}\). Under the uniform law on either avoiding class as \(n\to\infty\),
\[
\left(\frac{A-\mu_\pm n}{\sqrt n},\
      \frac{K-\frac23\kappa n^{1/3}}{n^{1/6}}\right)
\ \Longrightarrow\ 
\mathcal N(0,\sigma_\pm^2)\ \otimes\ \mathcal N(0,4\kappa/9),
\tag{2}
\]
where
\[
\begin{array}{c|cc}
 &\mu&\sigma^2\\ \hline
21\!-\!34&1/2&1/(4L)-1/4\\
12\!-\!34&1/(4L)&(1-L)/(16L^2)
\end{array}
\]
and the limits are independent. To see it, put \(u=e^{s/\sqrt n}\), \(t=e^{q/n^{1/6}}\), and divide (1) by its unmarked value. Let \(f(v)=\log(R(1)/R(e^v))\). The radius term in the log of the ratio is \(n f(s/\sqrt n)=f'(0)s\sqrt n+f''(0)s^2/2+o(1)\). Direct differentiation of the explicit radii gives the displayed \(f',f''\); both variances are positive since \(L<1\). The stretched exponential contributes
\[
\kappa n^{1/3}(e^{2q/(3n^{1/6})}-1)+O(n^{1/3}n^{-1/2})
=\tfrac23\kappa q n^{1/6}+\tfrac29\kappa q^2+o(1).
\]
The prefactor ratio tends to 1, uniformly for bounded real \(s,q\). Removing the centering terms yields the product Gaussian moment-generating function. The standard moment-generating-function convergence theorem applies in a real neighborhood of the origin, proving (2), and also convergence of each fixed joint moment by uniform exponential-integrability bounds. This argument does not differentiate an uncontrolled asymptotic error.

More generally, for each fixed finite set of component sizes \(j\), their counts converge jointly to independent Poisson variables of means \(\lambda_j=c_j R^j/j!\), independent of the two normalized Gaussian variables in (2). Indeed the analytic multiplier is
\[
\exp\!\left(t\sum_j(v_j-1)c_{j,\pm}(u)z^j/j!\right)
\]
where \(c_{j,\pm}(u)\) is the corresponding component ascent polynomial, and \(v_j\) marks the component count. At \(z=R(u), u,t\to1\), its value tends to the product Poisson generating function. Section 4 permits this uniformly for each \(v_j\) in a fixed positive neighborhood of 1. In particular \(S_1\) tends to Poisson\((R)\), and its mean tends to \(R\). Complementing all labels of a 21-34 threshold cycle preserves its condition and exchanges its ascents and descents; therefore \(A\) and \(n-S_1-A\) are equidistributed conditional on \(K,S_1\). It follows exactly that \(E A=(n-E S_1)/2=n/2-R/2+o(1)\).

The direct block sign-switch maps of the companion manuscript preserve \(K,S_1\) and, when both signs flip, replace the ascent count by \(n-S_1-A\). Consequently (2) also holds for 12-43 with the same mean density and variance as 21-34, and for 21-43 with mean density \(1-1/(4L)\), variance \((1-L)/(16L^2)\). The finite-size mean correction for 12-43 follows by the same symmetry. The marked checker independently computes all (ascents, components, singletons) integer coefficient distributions through length eight and compares each to literal avoidance and direct cuts; all PASS. The exact conditional mixed-class reflection is also checked.

## 6. Full asymptotics for the remaining rectangular classes

The mixed sign-set rectangles with one sign set of size 2 have identical counts by reverse-complement and the integral formula. Use the representative \(|S|=2, |T|=1\), so \(P=mz,\ Q=e^{(1-m)z}-1\). At the first zero of \(1-PQ\), write \(x=mz,y=(1-m)z\) and minimize \(x+y\) subject to \(x(e^y-1)=1\). This is minimizing \(x+\log(1+1/x)\) over positive \(x\), whose derivative \(1-1/(x(x+1))\) increases through zero. Put \(\phi=(1+\sqrt5)/2,\ x_*=\phi-1,\ y_*=2\log\phi\). Then
\[
R_m=x_*+y_*,\qquad b_m=\pi\sqrt{\frac{2\phi}{(2-x_*)R_m}}.
\]
Indeed at the critical point, with \(D=1-PQ,\ N=z(1+Q)\),
\(D_z=-\phi,\ D_{mm}=R_m^2\phi^2(2-x_*),\ N=R_m\phi^2\).
There are no other zeros on the convergence circle because the exponential factor enforces the strict triangle inequality away from the positive real point. Section 2 yields a well-defined finite constant
\[
h_m=\lim_{z\uparrow R_m}\bigl(I_{S,T}(z)-b_m(1-z/R_m)^{-1/2}\bigr).
\]
Thus every mixed rectangle has the full equivalent (1) at \(t=1\), using \(R_m,b_m,h_m\) instead of \(R,b,h\). This constant is explicitly specified by the convergent finite-part limit of the given integral, with existence proved above.

For both sign sets of size 2, put \(P=mz,Q=(1-m)z\). By symmetrization the logarithm is
\[
I_d(z)=z(2+z/2)\int_0^1\frac{dm}{1-m(1-m)z^2}-z
=\frac{4+z}{\sqrt{1-z^2/4}}\arctan\frac{z}{2\sqrt{1-z^2/4}}-z .
\]
This holds near zero and extends by analytic continuation. The positive singularity has \(R_d=2,\ b_d=3\pi/\sqrt2,\ h_d=-8\), as follows by expanding the arctangent at positive infinity. The only other singularity on \(|z|=2\) is \(z=-2\); there the expansion is
\[
I_d(z)=-\frac{\pi}{\sqrt2}(1+z/2)^{-1/2}+4+O(|1+z/2|^{1/2}).
\]
In the interior disk the real part of the principal inverse square root is positive, so \(e^{I_d(z)}\) stays bounded near the negative point. The same saddle proof applies with this bounded minor arc, giving the full equivalent (1) at \(t=1\), with \(R_d,b_d,h_d\). Hence all nine rectangular sign classes have complete stretched-exponential asymptotics, in three count families. This is a companion extension; no claim that the eight additional presentations are separately named original problems.

## Evidence

Run `python3 marked_cycles.py` from the sims directory, alongside the exact rectangular and four-class checkers. All proofs are independent of finite checks. No independent review, formalization or external priority certification yet. No original verified-count increment.
