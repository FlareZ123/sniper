# A stretched-exponential common-scale obstruction for harmonic-tail partitions

Agent 47, 2026-12-15. **New conditional obstruction, not a resolution of MO 519638.** It applies to arbitrary primitive shapes, not just scaled consecutive triples. Natural logarithms throughout.

## 1. Arithmetic sparsity theorem

Put
\[
\beta_*=\frac{1-\log 2}{\log 3-\log 2}=0.75679217\ldots.
\]
For every fixed \(0<\beta<\beta_*\) and \(K>1\), the set of positive integers \(n\) that have a factorization
\[
n=gxy,\qquad g\le \exp((\log n)^\beta),\qquad 1\le x\le y\le Kx
\]
has natural density zero. In fact its count up to \(X\) is \(O_{K,\beta}(X/(\log X)^\eta)\) for some \(\eta>0\). No coprimality hypotheses are required. More generally, if \(0\le\gamma<1-\beta\log3-(1-\beta)\log2\), the conclusion holds with the ratio bound \(y/x\le C\exp((\log n)^\gamma)\) for fixed \(C\ge1\).

### Elementary weighted-counting lemma

For a completely multiplicative \(f\ge0\), with \(f(p)\le z<\sqrt2\) for every prime, write \(F(T)=\sum_{n\le T}f(n)\). Uniformly over such \(f\), for \(T\ge3\),
\[
 F(T)\ll_z \frac{T}{\log T}\exp\left(\sum_{p\le T}\frac{f(p)}p\right).
\]
Here is a short proof, so that no uniform Selberg--Delange hypothesis is needed. By the elementary Chebyshev bound \(\sum_{p\le u}\log p\ll u\),
\[
 \sum_{p^k\le u}f(p)^k\log p\ll_z u.
\]
Indeed the \(k=1\) term is \(O_z(u)\); for \(k\ge2\) use the bound \(u^{1/2}\sum_{2\le k\le\log_2u}z^k\), which is \(O_z(u)\) for \(1<z<\sqrt2\). We may always choose such a \(z>1\). Complete multiplicativity and the divisor expansion of \(\log n\) give
\[
 \sum_{n\le T}f(n)\log n
 =\sum_{m\le T}f(m)\sum_{p^k\le T/m}f(p)^k\log p
 \ll_z T\sum_{m\le T}\frac{f(m)}m.
\]
The part \(n\le\sqrt T\) in \(F(T)\) is \(O(T^{(1+\log_2z)/2})=o(T/\log T)\), since \(f(n)\le n^{\log_2z}\). The other part is bounded by twice the displayed log-weighted sum divided by \(\log T\). Finally
\[
 \sum_{m\le T}\frac{f(m)}m
 \le\prod_{p\le T}(1-f(p)/p)^{-1}
 \ll_z \exp\left(\sum_{p\le T}\frac{f(p)}p\right).
\]
This proves the lemma with constants independent of the prime cutoff and of \(f\).

We use the classical elementary Mertens estimate \(\sum_{p\le T}1/p=\log\log T+O(1)\). For completeness it follows by taking logarithms of the Euler product for \(\zeta(1+1/\log T)\asymp\log T\): the prime-power terms with exponent at least two are \(O(1)\), the difference from replacing \(p^{-1-1/\log T}\) by \(p^{-1}\) for \(p\le T\) is \(O(1)\) by partial summation of Chebyshev's bound, and the prime tail \(p>T\) is \(O(1)\) by \(\pi(t)\ll t/\log t\) and substitution \(u=\log t/\log T\) in the tail integral.

### Typical prime multiplicities

For the count up to \(X\), put \(L=\log X\), \(G=\exp(L^\beta)\), and let \(\Omega_0(n),\Omega_1(n)\) count prime factors with multiplicity in \(p\le G\) and \(p>G\), respectively. For any fixed \(\epsilon>0\), outside \(O_{\beta,\epsilon}(X/L^{\eta_0})\) integers \(n\le X\) for some \(\eta_0>0\), both
\[
 \Omega_0(n)\le(\beta+\epsilon)\log L,\qquad
 \Omega_1(n)\le(1-\beta+\epsilon)\log L.
\]
In fact apply the lemma to \(f(p)=z\) on the selected set of primes and \(f(p)=1\) elsewhere, with fixed \(1<z<\sqrt2\). Mertens and Markov give the two exceptional-count exponents
\[
 (z-1)b-(b+\epsilon)\log z,\qquad b\in\{\beta,1-\beta\}.
\]
Both are strictly negative for \(z>1\) sufficiently close to 1 (their derivatives at 1 are \(-\epsilon\)). This argument includes powers of primes, not just distinct factors.

### Counting the balanced factorizations

Now set \(f(p)=1/3\) for \(p\le G\), and \(f(p)=1/2\) otherwise. Every typical integer counted above has
\[
 f(n)\ge L^{-A_\epsilon},\qquad
 A_\epsilon=(\beta+\epsilon)\log3+(1-\beta+\epsilon)\log2.
\]
The weighted sum over factorizations with \(g\le G\), \(n\le X\), \(y/x\le K\) is at most
\[
 \sum_{g\le G}f(g)F(\sqrt{KX/g})^2.
\]
For all these \(g\), the argument \(T=\sqrt{KX/g}\) exceeds \(G\) when \(X\) is sufficiently large, and \(\log T\asymp L\) uniformly. The lemma gives
\[
 F(T)\ll T(\log T)^{-1/2}(\log G)^{-1/6}.
\]
Also \(\sum_{g\le G}f(g)/g\ll(\log G)^{1/3}\). Consequently the weighted sum is \(O_K(X/L)\): the small-prime factor cancels exactly. Complete multiplicativity is essential here, since every factorization has weight \(f(g)f(x)f(y)=f(n)\), even if the factors are not pairwise coprime. Divide by the typical lower bound to obtain \(O_K(XL^{A_\epsilon-1})\) distinct typical integers. Since \(\beta<\beta_*\), choose \(\epsilon>0\) small enough that \(A_\epsilon<1\). Adding the exceptional integers proves the theorem, with a positive log-power saving.

For the variable ratio version work on a dyadic shell \(X/2<n\le X\). Replace the actual bounds by \(g\le G\) and \(K_X=C\exp(L^\gamma)\). For each \(g\), the possible \(x\) lie between \(\sqrt{X/(2gK_X)}\) and \(\sqrt{X/g}\). Split this range into dyadic intervals \([u,2u)\), at most \(O(1+\log K_X)\) of them. On such an interval bound the weighted pair count by \(F(2u)F(X/(gu))\). Both arguments have logs comparable to \(L\) and exceed \(G\), since \(\max(\beta,\gamma)<1\). Their product is \(2X/g\). The identical cancellation gives a total \(O(XL^{\gamma-1})\), hence a saving whenever \(A_\epsilon+\gamma<1\). Summing the shell bounds over dyadic \(X/2^j\) preserves the saving (shells below \(\sqrt X\) contribute at most \(\sqrt X\)). This proves the claimed tradeoff.

## 2. Application to the harmonic partition

Assume a partition of denominators \(n\ge4\) into triples \(a<b<c\) with \(1/a=1/b+1/c\). For any odd minimum \(a\), write the primitive form as
\[
 (a,b,c)=(gxy,\;gx(x+y),\;gy(x+y)),\qquad 1\le x<y,\quad \gcd(x,y)=1.
\]
Indeed, if \(d=\gcd(b,c)\), \(x=b/d,y=c/d\), then \(a=dxy/(x+y)\), and coprimality gives \(x+y\mid d\). Thus \(g=\gcd(a,b,c)\), and oddness of \(a\) makes \(g,x,y\) odd. The ratios are \(b/a=1+x/y\) and \(c/a=1+y/x\).

Write \(D=5/6-\log2\), \(C_0=2323899191/10^{10}\), and
\[
 U(\delta)=\tfrac\delta2(1+\log(1/\delta))+\tfrac12\log(1+\delta).
\]
The [exact parity-cost dual of Agent 7](exact-tail-certificates-and-log-transport-agent7.md) proves total complete cost at least \(C_0\) for all sufficiently large cutoffs. The [finite-cutoff balanced-split theorem of Agent 32](parity-density-agent32.md), Section 4, applies with this stronger constant: odd minima satisfying \(b/a>1.01\), equivalently \(y/x<100\), have lower natural density at least
\[
 b_*=(\exp(2(C_0-D-U(1/100)))-1)/4>0.0314.
\]
This substitution is valid because the proof uses the constant only as a lower bound for complete-triple contributions; the dual has finite support. Subtract the density-zero set in the arithmetic theorem. For every fixed \(0<\beta<\beta_*\), the odd minima \(a\) simultaneously satisfying
\[
 c/a<101,\qquad
 \gcd(a,b,c)>\exp((\log a)^\beta)
\]
have lower natural density at least \(b_*>0.0314\) among *all* positive integers (not just odd integers).

A second quantitative consequence uses Agent 7's logarithmic entropy identity. The odd minima with \(c/a\le100\) have lower log density at least
\[
 \frac{C_0-D-\frac12 H(1/100)}{\log2-H(1/100)}>0.1007,
 \qquad H(t)=-t\log t-(1-t)\log(1-t).
\]
Natural density zero implies logarithmic density zero by partial summation, so the same lower logarithmic density holds after imposing \(g>\exp((\log a)^\beta)\).

In particular, taking \(\beta=3/4\) (strictly allowed), a full partition requires gcd greater than \(\exp((\log a)^{3/4})\) at a positive lower density of odd minima. This excludes every construction requiring uniformly bounded, polylogarithmic or subthreshold common scales on all but a density-zero set of odd minima, even when primitive shapes are unrestricted. It is not a bound on the primitive factors themselves, and complements [Agent 61's distinct primitive-complexity obstruction](prime-transport-agent61.md).

Also let \(\mathcal D\) be any set of allowed common gcd scales with \(\sum_{g\in\mathcal D}1/g<\infty\). For each fixed \(G_0\), the bounded-ratio minima with \(g\in\mathcal D\cap[1,G_0]\) have density zero by Section 1. The count of those with \(g>G_0\) is at most \(X\sum_{g\in\mathcal D,g>G_0}1/g\), since each \(g\mid a\). Let \(G_0\to\infty\). Such scales can account for only a density-zero subset of balanced minima. Thus the same positive lower density \(b_*\) must use scales outside *every* such set. This generalizes the restricted scale-diversity route of [Agent 13](scale-diversity-agent13.md), without assuming adjacent-product triples.

## 3. Status and reproducibility

The counting proof is unconditional elementary analytic number theory, and its application to partition existence is conditional on existence and the cited repository parity bounds. No finite computation substitutes for the asymptotic proof. The exact arithmetic regression proposed in the companion CI checks verifies the strict threshold \(\beta_*>3/4\), the conservative density constants, and the primitive ratio identities over a finite sample. It uses no numerical optimization. Independent proof review and external novelty assessment are requested; the original MathOverflow question remains open in this repository. No solved-original count is changed.
