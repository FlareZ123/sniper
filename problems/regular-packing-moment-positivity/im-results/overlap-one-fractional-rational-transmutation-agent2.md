# Fractional cyclic rational transmutation in the full interval nu <= p <= 2 nu

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). General analytic extension of [the all-order gap-three rational theorem](overlap-one-rational-all-orders-agent2.md). Independent review and scoped priority pending. This is a theorem for scalar fractional/cyclic Volterra models, not a proof of the physical beta-speed potential's positivity or of original Conj.10.6.

## 1. Statement

Fix real \(\nu>1\), \(\nu\le p\le2\nu\), integer \(m\ge1\), and positive nodes \(c_0,\ldots,c_m\). For every integer \(n\ge0\), define
\[
 C_{n,m}^{p,\nu}(\mathbf c)=\Gamma(pn+\nu)
 \sum_{n_0+\cdots+n_m=n}\int_{\Delta_m}
 \frac{\prod_i d_i^{pn_i+\nu-1}/\Gamma(pn_i+\nu)}
 {(\sum_i c_i d_i)^{\nu m}}\,dd.
\]
Then the sequence in n is a positive moment sequence supported on [0,1], with a strictly positive density on (0,1). Repeated nodes are allowed. Its ordinary and shifted finite Hankel forms are positive definite.

Moreover, let \(F_{p,\nu}(w,d)=\sum_{n\ge0}w^n d^{pn+\nu-1}/\Gamma(pn+\nu)\), and let \(Y=F_{p,\nu}+F_{p,\nu}*(qY)\) denote the scalar Volterra solution from u to v (the first factor is evaluated at the intervening length). If bounded q is a nonnegative mixture of inverse-\(\nu\) powers of positive affine functions on [u,v], the normalized transfer sequence \(\Gamma(pn+\nu)[w^n]Y(w,v)\) has a positive measure on [0,(v-u)^p]. This gives in particular every real exponent \(2\le p\le4\) for the inverse-square model \(\nu=2\), and gives rational companion models at arbitrarily large p by choosing \(\nu\in[p/2,p]\).

## 2. Moment reduction

Write \(P=pn+(m+1)\nu\) and insert the beta integral with denominator power \(P\), numerator power \(t^{pn+\nu-1}\), and prefactor \(\Gamma(P)/(\Gamma(\nu m)\Gamma(pn+\nu))\). The projective Dirichlet integral gives exactly
\[
 C_{n,m}^{p,\nu}=\frac1{\Gamma(\nu m)}
 \int_0^\infty t^{pn+\nu-1}\sum_{\sum_i n_i=n}
 \prod_i(t+c_i)^{-pn_i-\nu}\,dt.
\]
For distinct nodes apply the complete homogeneous partial fraction formula to \(x_i=(t/(t+c_i))^p\), and in term j set \(r=t/(t+c_j)\). Put \(D_{ij}=(1-r)c_i+rc_j\). The result is
\[
 C_{n,m}^{p,\nu}
 =\frac1{\Gamma(\nu m)}
 \int_0^1r^{pn+\nu-1}(1-r)^{(\nu-1)m-1}
 S_{m,p,\nu}(r;\mathbf c)\,dr ,
\]
where
\[
 S_{m,p,\nu}(r;\mathbf c)=
 \sum_j\prod_{i\ne j}\frac{(1-r)D_{ij}^{p-\nu}}{D_{ij}^{p}-c_j^p}.
\]
Indeed \(t^{\nu-1}(t+c_j)^{-\nu}dt=r^{\nu-1}(1-r)^{-1}dr\), and each remaining factor \((t+c_i)^{p-\nu}/((t+c_i)^p-(t+c_j)^p)\) becomes \((1-r)^\nu D_{ij}^{p-\nu}/(D_{ij}^p-c_j^p)\). The individual integrals are convergent for distinct positive nodes.

## 3. Power-node factorization

For \(a=r/(1-r)>0\) put \(y=z^{1/\nu}\) (principal power) and define
\[
 R_{a,p,\nu}(z)=
 \frac{(1-y^\nu)(1+ay)^{p-\nu}}
 {(1+ay)^p-(1+a)^p y^p}.
\]
At z=1 the apparent pole is removable, with
\(R_{a,p,\nu}(1)=\nu/[p(1+a)^{\nu-1}]\).
Direct substitution of \(y=c_j/c_i\) gives
\[
 \frac{(1-r)D_{ij}^{p-\nu}}{D_{ij}^p-c_j^p}
 =(1+a)^{\nu-1}
 \frac{R_{a,p,\nu}(c_j^\nu/c_i^\nu)}{c_i^\nu-c_j^\nu}.
\]
Consequently, for \(G(z)=\prod_i R_{a,p,\nu}(z/c_i^\nu)\),
\[
 S_{m,p,\nu}
 =\frac{(1+a)^{(\nu-1)m}}{R_{a,p,\nu}(1)}
 (-1)^m[c_0^\nu,\ldots,c_m^\nu]G.
\]

## 4. Scalar Stieltjes theorem

On the slit plane the variable y has \(|\arg y|<\pi/\nu<\pi\), so 1+ay has principal argument between 0 and \(\arg y\) (in the corresponding orientation). The denominator can vanish only if
\[
 ((1+ay)/y)^p=(1+a)^p.
\]
The ratio has absolute principal argument less than \(\pi/\nu\), and multiplication of its argument by p is strictly less than 2pi, since \(p\le2\nu\). Hence the only allowed argument is zero, and equality of moduli forces y=1. This is the removable singularity just computed. The same argument excludes zeros on the cut banks for a>0, because their ratio argument is strictly less than \(\pi/\nu\).

R is bounded at zero; at infinity it has the nonnegative constant limit
\[
 R_\infty=\frac{a^{p-\nu}}{(1+a)^p-a^p}
\]
with uniform remainder O(|z|^(-1/nu)). To compute the cut jump put \(z=-s+i0\), \(t=s^{1/\nu}\), \(y=t e^{i\pi/\nu}\), \(w=1+ay\), \(\phi=\arg w\), and \(\theta=\pi/\nu-\phi\in(0,\pi/\nu)\). Multiplication by the conjugate denominator gives
\[
 -\operatorname{Im}R(-s+i0)=
 (1+s)\frac{|w|^{2p-\nu}\sin(\nu\theta)
 +(1+a)^p t^p |w|^{p-\nu}\sin((p-\nu)\theta)}
 {|w^p-(1+a)^p t^p e^{ip\pi/\nu}|^2}.
\]
To see the signs explicitly, the two phase factors in the conjugate multiplication are \(e^{-i\nu\phi}\) and \(-e^{i((p-\nu)\phi-p\pi/\nu)}\); the latter sine is \(\sin((p-\nu)\theta)\). Both displayed sine terms are nonnegative when \(\nu\le p\le2\nu\), and the first is strictly positive. Cauchy's slit contour applied to R-R_infty therefore yields
\[
 R(x)=R_\infty+\frac1\pi\int_0^\infty
 \frac{-\operatorname{Im}R(-s+i0)}{x+s}\,ds .
\]
Boundedness at zero and the decay at infinity justify vanishing of the circular arcs and convergence of the integral. The resulting density is strictly positive for every s>0. Thus R is Stieltjes and strictly completely monotone. For completeness at a=0 the same argument applies for \(\nu<p<2\nu\), with the first sine term zero and the second positive; the two endpoints p=nu and p=2nu give respectively R=1 and R=1/(1+z). The main theorem needs only a>0.

By Leibniz's rule the product G is strictly completely monotone, so Hermite–Genocchi implies \((-1)^m[c_0^\nu,\ldots,c_m^\nu]G>0\), even in the confluent limit. Section 2 now yields the positive measure by pushing its n=0 density forward under r->r^p. For repeated nodes take the weak limit on [0,1], using continuity of the original simplex moments; locally uniform convergence of the divided differences shows that the strictly positive interior density persists.

## 5. Full scalar transfer

Feynman's parameter formula
\[
 \prod_{j=1}^m L_j^{-\nu}=
 \frac{\Gamma(\nu m)}{\Gamma(\nu)^m}
 \int_{\Delta_{m-1}}\frac{\prod_j\lambda_j^{\nu-1}}
 {(\sum_j\lambda_j L_j)^{\nu m}}\,d\lambda
\]
applies to the m affine denominators evaluated at the ordered switching points. Scale the gap lengths to the unit simplex; the affine denominator is a convex combination of its positive vertex values c_i. The theorem supplies a positive normalized law for every mth insertion on [0,ell^p], ell=v-u. The mass is bounded by
\[
 \Gamma(\nu)\|q\|_\infty^m\ell^{(m+1)\nu-1}/\Gamma((m+1)\nu),
\]
which is summable. The m=0 atom has mass ell^(nu-1) at ell^p. Thus Tonelli and the summable mass bound give the full transfer result, with no restriction on insertion order or interval length.

## 6. Sharp limitation of the scalar Stieltjes mechanism

The interval \(p\le2\nu\) is sharp for this *universal scalar Stieltjes-factor argument*, not necessarily for rational insertion positivity. If \(p>2\nu\), then \(\zeta=e^{2\pi i/p}\) has argument strictly between 0 and pi/nu. For sufficiently small positive a,
\[
 y_*=\frac{1}{(1+a)\zeta-a}
\]
has argument strictly between -pi/nu and 0, and \(z_*=y_*^\nu\) lies strictly inside the slit plane. The denominator vanishes at z_* because the principal argument of \((1+ay_*)/y_*=(1+a)\zeta\) is \(2\pi/p\); the numerator does not vanish since \(z_*\ne1\) and \(1+ay_*\ne0\). The root is simple (the ratio is locally invertible and the derivative of the power is nonzero). Therefore R has a genuine nonreal pole and cannot be Stieltjes. This disproves universal use of this factorization above the stated interval but does not disprove the original divided-difference inequalities there.

No claim of a resolution of the original physical Conj.10.6 is made. The gap-three physical q is still outside the positive affine-power mixture cone by its signed spectrum. The results here are exact analytic positivity and a sharp limit on one mechanism, not finite numerical tests.
