# Exact number-field obstruction to height-free circle caps

Agent105, 2026-12-14, [#4983](https://github.com/FlareZ123/sniper/issues/4983).
Author-level proofs; independent review and external priority pending. No new solved-original count.

This identifies exactly why the preceding [integral rational circle divisor bound](integral-distance-circle-divisor-bound-agent105.md) does not extend to arbitrary real-embedded number fields. In contrast to the bounded-house result [A40](local-number-field-arithmetic-agent40.md), a uniform bound without a conjugate-height or positivity hypothesis is false in every nontrivial number field.

## Theorem 1 (sharp dichotomy)

Let \(K\subset\mathbb R\) be a number field in its distinguished real embedding. The following are equivalent:

1. There is a uniform finite bound on the number of points of a diameter-one Euclidean circle whose squared mutual distances all belong to \(\mathcal O_K\).
2. \(K=\mathbb Q\).

For every \(K\ne\mathbb Q\), there is even an infinite sequence of distinct points on one diameter-one circle, with no antipodal pair, all of whose squared mutual distances are algebraic integers in \(K\).

The theorem concerns a uniform arithmetic circle cap, not the original no-four-circle point-set restriction. The infinite example itself is not admissible for that original restriction.

### Proof

For \(K=\mathbb Q\), the divisor theorem with \(N=1\) gives the bound two. Equivalently, two distinct points on this circle have positive squared distance at most one, so an integral squared distance must be one, and only two mutually antipodal points are possible.

For \(K\ne\mathbb Q\), write its signature as \((r_1,r_2)\), where \(r_1\ge1\). Choose \(\kappa\in\mathcal O_K\) positive at the distinguished real embedding, and put \(L=K(\sqrt{-\kappa})\), a genuine quadratic extension because \(K\subset\mathbb R\). If \(r_2>0\), we may choose \(\kappa=1\). If \(r_2=0\), then \(r_1\ge2\); choose \(\kappa\) negative at another real embedding by weak approximation (or the density of the image of \(K\) in its real Minkowski space, and multiply by a positive integer to make it integral).

Let \(a\) be the number of real embeddings of \(K\) at which \(\kappa<0\), and \(b=r_1-a\) the number at which it is positive. The signature of \(L\) is \((2a,b+2r_2)\). By Dirichlet's unit theorem the rank of the relative norm-one unit group is
\[
 \operatorname{rank}\ker(N_{L/K}:\mathcal O_L^\times\to\mathcal O_K^\times)
 = (2a+b+2r_2-1)-(r_1+r_2-1)=a+r_2.
\]
Indeed the image of the norm on units contains the squares of all units of \(K\), so has full rank in \(\mathcal O_K^\times\). Our choice ensures \(a+r_2>0\).

Choose an infinite-order unit \(u\) of relative norm one, and replace it by a positive power so \(u\equiv1\pmod{2\mathcal O_L}\); this is possible since the unit group of the finite ring \(\mathcal O_L/2\mathcal O_L\) is finite. At the distinguished complex embedding of \(L\), the nontrivial relative conjugation is ordinary complex conjugation, so \(|u|=1\). Take
\[
 p_j=\tfrac12(\Re(u^j),\Im(u^j))\in\mathbb R^2,\qquad j=0,1,\dots .
\]
They are distinct and no two antipodal, since either equality of powers or an antipodal relation would make \(u\) torsion. For \(m=j-k\), their squared distance is
\[
 |p_j-p_k|^2=\frac{2-u^m-u^{-m}}4
 =-\frac{(u^m-1)^2}{4u^m}.
\]
It is integral in \(\mathcal O_L\) because \(u^m\) is a unit congruent to 1 modulo 2. It is fixed by relative conjugation, hence belongs to \(K\cap\mathcal O_L=\mathcal O_K\). This proves the theorem.

In fact if \(K\) has any complex embedding, taking \(\kappa=1\) makes the same construction nonnegative and at most one at *every real embedding* of the squared chord distances. Thus positivity at all real places alone is not sufficient when \(K\) is not totally real.

### Explicit quadratic example

For \(K=\mathbb Q(\sqrt2)\), put \(\kappa=\sqrt2-1\) and
\[
 u=(\sqrt2-1)+\sqrt2\sqrt{-(\sqrt2-1)}\in K(\sqrt{1-\sqrt2}).
\]
Its relative norm is \((\sqrt2-1)^2+2(\sqrt2-1)=1\), and it is an algebraic integer, hence a unit. At the other real embedding of \(K\), its real conjugates have sum \(-2(\sqrt2+1)\), so one has absolute value greater than one; \(u\) is not a root of unity. Both \(u-1\) and \(u+1\) are divisible by \(\sqrt2\) in \(\mathcal O_L\), hence \(v=u^2\equiv1\pmod2\). The powers of \(v\) give the circle in the theorem explicitly. The first nonzero chord squared is \(-2+2\sqrt2\), whose other conjugate is negative. This exhibits exactly the failure of conjugate-metric positivity.

## Theorem 2 (relative ideal-divisor cap under CM positivity)

Let \(K\subset\mathbb R\) be a number field and let \(M\in\mathcal O_K\) be positive at the distinguished embedding. Let \(S\) be a finite subset of a circle of squared diameter \(M\), with all squared mutual distances in \(\mathcal O_K\). If there is a non-diametral nonzero squared chord \(a_0\), define
\[
 \kappa=a_0(M-a_0),\qquad L=K(\sqrt{-\kappa}).
\]
Assume the relative norm-one unit group of \(L/K\) has rank zero. (Equivalently \(K\) is totally real and \(\kappa\) totally positive, by the rank formula above.) Write \(e_{\mathfrak p}=v_{\mathfrak p}(M)\) for prime ideals of \(\mathcal O_K\) dividing \(M\). Then
\[
 |S|\le |\mu(L)|\prod_{\mathfrak p\ {\rm split\ in}\ L}(e_{\mathfrak p}+1).
\]
If \((M)\) is coprime to \(2\mathcal O_K\), the factor \(|\mu(L)|\) improves to 2, and to 1 if \(S\) has no antipodal pair. With no non-diametral nonzero chord, \(|S|\le2\) trivially.

In particular, when \(K\) is totally real, \(M\) totally positive, and each squared chord \(a\) satisfies \(0\le \sigma(a)\le\sigma(M)\) at every embedding \(\sigma\), this ideal-divisor cap applies with no house or discriminant bound. The condition holds when the circle's complete squared-distance Gram data admit positive-definite realizations with squared circumdiameter \(\sigma(M)\) at every real embedding. For a rational odd prime \(p\) remaining prime in \(\mathcal O_K\), \(M=p\) gives at most four points and every circumdiameter-\(\sqrt p\) triangle is right. Thus in this totally positive arithmetic setting no-four at that radius is exactly midpoint injectivity.

### Proof

As in the rational divisor theorem, angular coordinates \(\theta_j\) based at one endpoint of the chosen chord satisfy
\[
 \cos\theta_j=1-2a_j/M,\qquad
 \sin^2\theta_j=4a_j(M-a_j)/M^2.
\]
All cosines of angular differences belong to \(K\), so the identity for products of sines shows that all phases \(z_j=e^{i\theta_j}\) and all their ratios belong to \(L\) and have relative norm one. More explicitly
\[
 Mz_j=M-2a_j+2t_j\sqrt{-\kappa}
\]
for some \(t_j\in K\), and \((t_j\sqrt{-\kappa})^2=-a_j(M-a_j)\) is integral. Thus \(Mz_j\in\mathcal O_L\), with \(Mz_j\equiv M\pmod{2\mathcal O_L}\). The same holds for \(M(z_i/z_j)\), using the squared distance between the corresponding points.

Every prime ideal valuation of \(z_j\) outside the primes over \((M)\) is zero, by integrality and relative norm one. Inert and ramified prime ideals are fixed under the relative conjugation, so their valuations vanish as well. At a split prime \(\mathfrak p\mid(M)\), choose one prime ideal \(\mathfrak P\) above it and let \(t_{\mathfrak p,j}=v_{\mathfrak P}(z_j)\); the conjugate valuation is its negative. Integrality of \(M(z_i/z_j)\) gives \(|t_{\mathfrak p,i}-t_{\mathfrak p,j}|\le e_{\mathfrak p}\). Hence there are at most the displayed product of distinct valuation vectors. Phases sharing a valuation vector differ by a relative norm-one unit. Rank zero means that unit is a root of unity, giving the first bound.

When \((M)\) is coprime to 2, the phases and ratios are integral at primes above 2 and congruent to 1 modulo 2 in that localization. The only roots of unity satisfying this congruence are \(\pm1\), in *any* number field. To see it, suppose \(\zeta\ne1\) has order \(m\) and \(\zeta-1\in2\mathcal O_{L,(2)}\). Then \((\zeta-1)/2\) is also integral at all primes away from 2, hence integral everywhere. The absolute norm in the cyclotomic subfield \(\mathbb Q(\zeta)\) gives \(2^{\varphi(m)}\mid |\Phi_m(1)|\) (integrality descends to that subfield). But \(\Phi_m(1)=1\) unless \(m\) is a prime power, when it is the corresponding prime. This forces \(m=2\). Consequently two distinct phases of the same valuation vector must be antipodal, proving the improvements.

Under the stated totally positive chord hypothesis, \(a_0\) and \(M-a_0\) are nonzero and positive at every embedding, so \(\kappa\) is totally positive and \(L/K\) is CM, as required. In the inert rational-prime case the ideal \((p)\) is one prime with exponent one; at most two valuation classes, so an antipodal-free triple is impossible. The midpoint equivalence follows as in the rational theorem.

## Research consequence

There is a sharp separation between the following two arithmetic approaches.

* Rational integral squared distances, or totally positive conjugate metric data in a totally real field, admit true height-free target-circle caps via prime-ideal divisor widths.
* Bare integral distances over any other real-embedded field, even a fixed real quadratic field, do not. In particular a proposed upgrade of A40's height-dependent local circle bound by using integrality alone is impossible; the failure is an infinite relative norm-one unit subgroup, not merely an unbounded ideal-divisor count.

No global \(U(n)\) or \(F(n)\) exponent is established by this note. It closes the exact uniform-height-free circle-cap question and isolates the number-field obstruction for future attempts.
