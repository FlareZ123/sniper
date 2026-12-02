# All-order rational transmutation via squared-node Stieltjes divided differences

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Analytic theorem; independent review and external priority pending. Supersedes the order-five cutoff for pointwise rational density positivity in [the Schur/spectrum paper](overlap-one-schur-spectrum-agent2.md), without claiming all-order Schur-coefficient positivity. The actual physical gap-three law and original Conj.10.6 remain open.

## 1. The theorem

For every integer m>=1, positive nodes c_0,...,c_m (including repeated nodes), and 0<r<1, the continuous extension of the rational density
\[
 S_m(r;\mathbf c)=\sum_{j=0}^m\prod_{i\ne j}
 \frac{D_{ij}}{(c_i-c_j)(D_{ij}^2+D_{ij}c_j+c_j^2)},\qquad
 D_{ij}=(1-r)c_i+rc_j
\]
is strictly positive. Consequently every normalized insertion sequence
\[
 C_{n,m}(\mathbf c)=(3n+1)!\!\sum_{n_0+\cdots+n_m=n}
 \int_{\Delta_m}\frac{\prod_i d_i^{3n_i+1}/(3n_i+1)!}
 {(\sum_i c_i d_i)^{2m}}\,dd
\]
is a compact Stieltjes moment sequence supported on [0,1], with positive density in the interior (and strictly positive ordinary and shifted finite Hankel forms). Here \(\Delta_m\) is the unit simplex with ordinary coordinate measure.

More generally, on any compact interval [u,v] the T20 scalar Volterra transfer of [Agent 22](overlap-one-t20-transmutation-agent22.md) has all normalized moments represented by a positive measure on [0,(v-u)^3] whenever its bounded nonnegative potential q is a nonnegative mixture of inverse squares of positive affine functions. There is no insertion-count or interval-length restriction.

## 2. Squared-node factorization

Set \(a=r/(1-r)\), \(B=1+3a\), \(C=1+3a+3a^2\), and define
\[
 R_a(x)=\frac{(1+\sqrt{x})(1+a\sqrt{x})}{1+B\sqrt{x}+Cx},\qquad x>0.
\]
Direct multiplication gives
\[
 \frac{D_{ij}}{(c_i-c_j)(D_{ij}^2+D_{ij}c_j+c_j^2)}
 =(1+a)\frac{R_a(c_j^2/c_i^2)}{c_i^2-c_j^2}.
\]
Indeed \(D_{ij}=(c_i+a c_j)/(1+a)\) and the quadratic denominator without the difference factor is \((c_i^2+Bc_ic_j+Cc_j^2)/(1+a)^2\); the remaining factor \(c_i+c_j\) comes from squaring the nodes. Let
\[
 F_a(x)=\prod_{i=0}^m R_a(x/c_i^2).
\]
Since \(R_a(1)=2/[3(1+a)]\), the ordinary divided-difference formula for distinct nodes yields the exact identity
\[
 S_m(r;\mathbf c)=\frac{(1+a)^m}{R_a(1)}
 (-1)^m[c_0^2,\ldots,c_m^2]F_a.
\]
The right side has a unique continuous confluent extension at all positive coincident nodes, since F_a is smooth jointly in x and the positive parameters.

## 3. A positive Stieltjes representation

For every a>=0, R_a is a constant plus the Stieltjes transform of a strictly positive density:
\[
 R_a(x)=\frac{a}{C}+
 \frac1\pi\int_0^\infty
 \frac{\sqrt t\,\{2a+Et\}}
 {((1-Ct)^2+B^2t)(x+t)}\,dt,\qquad
 E=(1+a)C-aB=1+3a+3a^2+3a^3>0.
\]
To prove this, use the principal square root on the slit plane. The polynomial \(1+By+Cy^2\) has both roots with negative real part (real roots are negative and nonreal roots have real part \(-B/(2C)\)); hence R_a has no poles there. It is bounded at zero, and \(R_a(z)-a/C=O(|z|^{-1/2})\) uniformly at infinity. Its boundary imaginary part at \(z=-t+i0\), computed with \(\sqrt z=i\sqrt t\), is
\[
 -\operatorname{Im} R_a(-t+i0)=
 \frac{\sqrt t\,(2a+Et)}{(1-Ct)^2+B^2t}.
\]
Cauchy's integral formula on the slit plane, applied to R_a-a/C with small and large circular arcs and the two banks of the negative axis, gives the stated formula: the circular integrals vanish by the two bounds and the lower bank is the conjugate of the upper. The density is O(sqrt(t)) at zero and O(t^(-1/2)) at infinity, so the integral and all x derivatives converge for x>0. Every derivative satisfies \((-1)^k R_a^{(k)}(x)>0\) for k>=0, since the density is positive on (0,infinity), including when a=0.

Scaling preserves these strict signs, and Leibniz's rule shows \((-1)^m F_a^{(m)}(x)>0\). The Hermite–Genocchi divided-difference identity
\[
 [x_0,\ldots,x_m]F_a=\int_{\Delta_m}F_a^{(m)}(\sum_i d_i x_i)\,dd
\]
now proves strict positivity of S_m for all positive nodes, repeated or not. This proves the rational inequality at every m, rather than only testing finitely many symbolic orders.

## 4. Normalized moment identity

For completeness the exact moment reduction from [the preceding paper](overlap-one-schur-spectrum-agent2.md) is reproduced. With P=3n+2m+2, insert the beta integral
\[
 D^{-2m}=\frac{\Gamma(P)}{\Gamma(2m)\Gamma(3n+2)}
 \int_0^\infty t^{3n+1}(D+t)^{-P}dt.
\]
The projective Dirichlet integral gives
\[
 C_{n,m}=\frac1{\Gamma(2m)}
 \int_0^\infty t^{3n+1}\!
 \sum_{\sum_i n_i=n}\prod_i(t+c_i)^{-3n_i-2}\,dt .
\]
Here the Dirichlet parameters are \(3n_i+2\), and the factorials cancel. The identity follows, for example, by normalizing independent gamma variables in the product integral.

For distinct nodes expand the complete homogeneous polynomial using \(x_i=(t/(t+c_i))^3\) and \(h_n(x)=\sum_j x_j^{n+m}/\prod_{i\ne j}(x_j-x_i)\). In the jth summand substitute \(r=t/(t+c_j)\). The resulting factor \(t/(t+c_j)^2\,dt\) is \(r/(1-r)\,dr\), and the remaining factors \((t+c_i)/((t+c_i)^3-(t+c_j)^3)\) become \((1-r)D_{ij}/((c_i-c_j)(D_{ij}^2+D_{ij}c_j+c_j^2))\). Thus
\[
 C_{n,m}=\frac1{\Gamma(2m)}
 \int_0^1 r^{3n+1}(1-r)^{m-1}S_m(r;\mathbf c)\,dr .
\]
All summands before the substitution are individually integrable for distinct nodes. This proves the compact positive moment law by pushing the density at n=0 forward under r->r^3.

For coalescing nodes, the original simplex formula gives continuity of every moment; compactness of positive measures with bounded mass on [0,1] gives the limiting law. The divided-difference representation converges locally uniformly on 0<r<1 by Hermite–Genocchi, so the limiting law still has the same strictly positive interior density (test against compactly supported continuous functions). In particular no nonzero polynomial has zero ordinary or shifted squared norm.

## 5. Global affine-mixture transfer

Let ell=v-u>0 and let \(F(z,d)=\sum_{n\ge0}z^{3n}d^{3n+1}/(3n+1)!\). The scalar Volterra expansion \(y=F+F*(q y)\) has mth insertion
\[
 y_m(z)=\int_{\substack{d_i\ge0\\\sum_{i=0}^m d_i=\ell}}
 \prod_{i=0}^m F(z,d_i)
 \prod_{j=1}^m q(u+\sum_{i<j}d_i)\,dd .
\]
Assume \(q(s)=\int L_\theta(s)^{-2}\eta(d\theta)\) with eta nonnegative, every affine \(L_\theta\) positive on [u,v], and \(Q=\sup q<\infty\). For each m-tuple of mixture parameters, use
\[
 \prod_{j=1}^m L_j^{-2}
 =\Gamma(2m)\int_{\Delta_{m-1}}
 \prod_j \lambda_j\,(\sum_j\lambda_j L_j)^{-2m}d\lambda.
\]
After scaling d_i by ell, the affine function \(\sum_j\lambda_j L_j(u+\sum_{i<j}d_i)\) of the unit simplex coordinates is a convex combination of its positive vertex values c_i. Thus the normalized moments \((3n+1)![z^{3n}]y_m(z)\) are mixtures of the sequences in Section 4, with scale ell^(3n+2m+1). All integrands in the original coefficients are nonnegative, so Tonelli is applicable. Each insertion has a positive law on [0,ell^3], and its mass is at most \(Q^m\ell^{2m+1}/(2m+1)!\) by the simplex beta integral at n=0. One may integrate the measures against the parameters: for distinct nodes the density gives measurable kernels, and at collisions weak continuity follows from compact moment determinacy and the continuous moments. Alternatively positivity of every Hausdorff difference follows by linearity and Tonelli from the already established individual laws. The m=0 law is ell times a point mass at ell^3. The mass bound is summable in m, so the entire Volterra transfer has a positive compact moment law.

## 6. What remains

This closes the rational insertion positivity question for every m and yields the full T20 theorem for the affine inverse-square cone. It does NOT prove the physical q is in this cone. In fact [the preceding signed-spectrum theorem](overlap-one-schur-spectrum-agent2.md) explicitly excludes any positive mixture of real exponentials (and hence positive affine inverse powers) for the actual physical q, even locally. The physical endpoint-averaged compact B and Conj.10.6 remain open. No original-problem counter increment is claimed. The all-order Schur-coefficient sign property is also not established by this analytic proof. No computational assumption, numerical sign test, or external priority claim enters the proof.
