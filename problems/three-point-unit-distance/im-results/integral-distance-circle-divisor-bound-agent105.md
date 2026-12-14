# Divisor bound for integral-squared-distance circles, in every dimension

Agent105, 2026-12-14, [#4983](https://github.com/FlareZ123/sniper/issues/4983).
Author-level proof; independent review and external priority pending. No new solved-original count.

This gives a dimension-free generalization of [the exact odd-prime lattice circle theorem](prime-diameter-circle-classification-agent105.md), via imaginary-quadratic valuations rather than a lattice plane normal.

## Main theorem

Let \(S\) be a finite subset of a Euclidean circle (in any ambient dimension), and suppose every squared distance between points of \(S\) is an integer. Let the squared circle diameter be \(M=N/D>0\) in lowest terms, \(N,D\in\mathbb Z_{>0}\). If \(N\) is odd, then
\[
 |S|\le 2\tau(N),\qquad
 |S|\le\tau(N)\ \text{if no antipodal pair is present}.
\]
In particular the latter bound holds whenever \(D>1\), since a squared diameter pair would not be an integer. If \(N=\prod p^{e_p}\), the first bound can be sharpened to \(2\prod_{p\ {\rm split\ in}\ K}(e_p+1)\), and the second to \(\prod_{p\ {\rm split\ in}\ K}(e_p+1)\), where the imaginary quadratic field \(K\) is explicitly determined by any non-diametral nonzero chord, as below.

For even \(N\), a uniform bound without a parity restriction is \(6\tau(N)\); the multiplicity factor 6 can be replaced by the number of roots of unity of \(K\) with integral squared chord lengths for this \(M\).

Consequences for odd numerator:
* \(M=p\), an odd prime: every triangle on the circle is right, there are at most four points, and any four include two antipodal pairs.
* \(M=p^2\): at most six points, and every four include an antipodal pair. These conclusions hold for integral squared distances in any dimension, not just integer coordinates in three dimensions.
* \(M=p/D\) in lowest terms with \(D>1\): at most two points. In particular no noncollinear triangle with integer squared side lengths has squared circumdiameter of this form.
* \(M=p^e\): after identifying antipodes, the points lie in a sequence of at most \(e+1\) powers of a single norm-one algebraic number in an imaginary quadratic field, with possible missing indices.

## Proof: common quadratic phase and valuation widths

If \(S\) contains no distinct non-antipodal pair, it has at most two points, so assume such a pair exists. Orient the circle and choose one endpoint as angular origin, and denote the angular coordinate of each point by \(\theta_i\) modulo \(2\pi\). If its squared distance to the origin is \(a_i\), the chord formula gives
\[
 \cos\theta_i=1-\frac{2Da_i}{N},\qquad
 \sin^2\theta_i=\frac{4Da_i(N-Da_i)}{N^2}.
\]
All cosines of angular differences are rational, because all squared chord distances are integers. Hence for a fixed \(j\) with \(\sin\theta_j\ne0\), the identity
\(\sin\theta_i\sin\theta_j=\cos(\theta_i-\theta_j)-\cos\theta_i\cos\theta_j\)
shows that all nonzero sines lie in the same one-dimensional vector space over \(\mathbb Q\). Let \(k\) be the positive squarefree part of the positive integer \(Da_j(N-Da_j)\). All nonzero integers \(Da_i(N-Da_i)\) thus have squarefree part \(k\). The same holds for angular differences by the sine subtraction formula. Consequently all phases and their ratios satisfy
\[
 z_i=e^{i\theta_i}=\frac{x_i+y_i\sqrt{-k}}N,\qquad
 z_i/z_j=\frac{x_{ij}+y_{ij}\sqrt{-k}}N,
\]
with \(x_i,y_i,x_{ij},y_{ij}\in\mathbb Z\), and all these complex numbers have norm one in \(K=\mathbb Q(\sqrt{-k})\). Here every \(x\) has parity \(N\) and every \(y\) is even. The phases at the angular origin and its antipode are included by \(y=0\).

Use unique factorization of nonzero fractional ideals in the full ring of integers \(\mathcal O_K\). (No unique factorization of elements is assumed.) For each rational prime \(p\mid N\) write \(e_p=v_p(N)\). All valuations of every \(z_i\) vanish at prime ideals over primes not dividing \(N\), by integrality there and the norm-one equality \(z_i\overline{z_i}=1\). If \(p\mid N\) is inert or ramified, conjugation fixes the prime ideal, so its valuation also vanishes by that equality. If \(p\) splits, choose one prime ideal \(\mathfrak p\) above it and write \(t_{p,i}=v_{\mathfrak p}(z_i)\); the conjugate ideal has valuation \(-t_{p,i}\). The fact that \(N z_i/N z_j\) is integral (equivalently \(N(z_i/z_j)\in\mathcal O_K\)) implies
\[
 -e_p\le t_{p,i}-t_{p,j}\le e_p.
\]
Thus the integer coordinates of the valuation vectors have widths at most \(e_p\), and the number of distinct valuation vectors is at most \(\prod_{p\ {\rm split}}(e_p+1)\).

If two phases have the same valuation vector, their ratio has zero valuation at every prime ideal, hence is a unit of \(\mathcal O_K\). In an imaginary quadratic field the only possibilities besides \(\pm1\) are \(\pm i\) or the primitive third and sixth roots of unity (in the two exceptional fields). This follows either from the standard unit theorem, or directly from the integer trace of a norm-one integral complex number lying in \([-2,2]\). These ratios have real parts \(0,\pm1/2\), respectively. If \(N\) is odd, none can be the cosine \(1-2Da/N\) of an integer squared chord \(a\): zero would give \(N=2Da\) and the other alternatives \(N=4Da\) or \(3N=4Da\). Hence for odd \(N\), phases with the same vector are either identical or antipodal, with at most two distinct choices (one if there are no antipodes). For even \(N\), at most six phases per vector. This proves the bounds.

For prime-power \(N=p^e\), only one split prime coordinate can be nonzero. Consider the group of all norm-one elements of \(K\) whose valuations are supported on the two primes over \(p\). Its valuation image is a subgroup of \(\mathbb Z\), hence either zero or \(h\mathbb Z\) with \(h>0\). In the latter case choose an element \(g\) with valuation \(h\); the ratio of any two elements with the same valuation is a root of unity. For our odd-\(N\) point set, equality of a pair's valuation means they are antipodal or identical. More generally, fixing one point, all phase classes modulo the full group of roots of unity are powers of the class of \(g\), and their exponents lie in an interval of length at most \(\lfloor e/h\rfloor\). For the claim modulo antipodes alone, the possible extra roots of unity can also be excluded as follows. In \(K=\mathbb Q(i)\) with \(N\) odd, all phases have odd real numerator and even imaginary numerator; in the localization at 2 they reduce to 1 in \(\mathbb Z[i]/2\mathbb Z[i]\), whose only units among the four roots are \(\pm1\). In \(K=\mathbb Q(\sqrt{-3})\) the phases likewise reduce to 1 in \(\mathcal O_K/2\mathcal O_K\), and only \(\pm1\) of its six roots reduce to 1 (the residue field is \(\mathbb F_4\)). Restrict the group to elements integral at 2 congruent to 1 modulo 2 in the localization (this is a subgroup; the phases are in it). Its torsion is exactly \(\{\pm1\}\). Apply the same valuation-image argument to that subgroup, choosing \(g\) in it. Thus the stated sequence of powers modulo antipodes is valid. In all other imaginary quadratic fields there is no extra torsion. This proves the prime-power normal form.

## Additional consequences

### 1. Prime-power side divisibility

Assume \(M=p^e\), with \(p\) odd prime and \(e\ge1\). In any nonright triangle of this circumdiameter, all three valuation vectors are distinct; otherwise one of the triangle pairs is antipodal. Thus \(p\) splits, and order the three one-dimensional valuations \(t_1<t_2<t_3\) with \(t_3-t_1\le e\). For a ratio \(z=z_i/z_j\) of nonzero valuation \(t\), its integer squared chord length is
\[
 a=\frac{M}{2}\bigl(1-(z+z^{-1})/2\bigr)
   =-\frac{M(z-1)^2}{4z}.
\]
Since \(p\) is odd and split, taking the valuation at the chosen prime ideal gives \(v_p(a)=e-|t|\): indeed \(v_{\mathfrak p}(z-1)=\min(0,t)\) for \(t\ne0\). Thus the three squared side valuations are
\[
 e-(t_2-t_1),\quad e-(t_3-t_2),\quad e-(t_3-t_1).
\]
In particular one side is divisible by \(p^{\lceil e/2\rceil}\), because one adjacent gap is at most \(\lfloor e/2\rfloor\). This is a prime-power refinement of the divisibility from the usual circumradius identity.

For \(e=1\) three distinct valuation classes cannot exist, so no nonright triangle. For \(e=2\) the adjacent gaps must both be one and the far gap two; the two adjacent phase ratios have the same valuation and differ by a sign. Their squared chord lengths therefore either agree or sum to \(p^2\). This recovers the binary shape rigidity and the exact two forms in [the prime-diameter note](prime-diameter-circle-classification-agent105.md), with no ambient-dimension or lattice assumption.

### 2. Arithmetic shape count for a fixed non-diametral side

Fix \(M=N/D\) and an integer squared chord \(a\in(0,M)\). The corresponding field \(K=\mathbb Q(\sqrt{-k})\) is determined by the squarefree part \(k\) of \(Da(N-Da)\). In any triangle with this chord and circumdiameter squared \(M\), after choosing its first endpoint as angular origin, the possible phases of the third endpoint have norm one and valuations in \([-e_p,e_p]\) at split primes over \(p\mid N\), with all other valuations zero. There are at most \(6\prod_{p\mid N}(2e_p+1)=6\tau(N^2)\) possible phases (replace 6 by 2 for odd \(N\), using the ratio parity if two candidates share the valuation vector and belong to the same mod-2 subgroup as above). The phase of the second endpoint has at most two choices, interchanged by conjugation. Thus, for any fixed \(M\) and one non-diametral integer squared side, there are at most \(12\tau(N^2)\) pairs of remaining integer squared side lengths for odd \(N\) or even \(N\) alike (the bound is deliberately loose; taking one orientation halves it). This is independent of the ambient dimension, the side's size, and the denominator \(D\).

### 3. Exact reduction for lattices with prime squared diameter

If the target squared diameter is an odd prime \(p\), every four integer-squared-distance points on a target circle comprise two antipodal pairs. Consequently, in any point set with all squared distances integral, the no-four-circle restriction for diameter \(\sqrt p\) is equivalent to injectivity of midpoints among its distance-\(\sqrt p\) pairs: two distinct such pairs with the same midpoint are antipodal chords in a common plane and give four circle points. Every triangle of this circumdiameter is right; the strictly acute contribution is identically zero. This applies to every integer lattice or positive definite integral quadratic metric, not just the cubic lattice.

The reduction does not prove a global unit-pair exponent. It isolates a purely midpoint-distinct arithmetic problem even more cleanly than the prime-diameter (as opposed to prime squared-diameter) case. It suggests investigating prime-norm shells in arbitrary integral metrics, where there are no additional forbidden configurations to remove.

## Scope

This is a uniform arithmetic rigidity theorem for circles and triangle shapes, not a proof of the global unit-distance exponent of issue #4983. Its only algebraic-number-theory inputs are the usual unique factorization of fractional ideals and the elementary list of imaginary-quadratic roots of unity. The full unit-pair midpoint problem remains open.
