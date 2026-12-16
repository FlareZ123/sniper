# Boundary obstruction at modulus \(m=n+1\)

**Classification:** rigorous obstruction for the linearized product-assignment model; applicability to the source problem depends on its exact admissible-modulus hypothesis.

Let \(n\) be even and let \(p=n+1\) be prime. Work in \(\mathbb F_p\) with the input set
\[
X=\mathbb F_p^\times=\{1,2,\ldots,n\}.
\]
Suppose a permutation \(\sigma\) assigned the multipliers \(1,\ldots,n\) to \(X\) so that the products
\[
i\,x_{\sigma(i)}\pmod p
\]
were pairwise distinct. Since there are \(n=p-1\) products and all are nonzero, they would have to be exactly the elements of \(\mathbb F_p^\times\).

Let \(P=\prod_{x\in\mathbb F_p^\times}x\). The product of the proposed outputs would be
\[
\prod_{i=1}^{n} i\,x_{\sigma(i)}
=\left(\prod_{i=1}^{n}i\right)
 \left(\prod_{x\in\mathbb F_p^\times}x\right)
=P^2.
\]
But the outputs are assumed to be a permutation of \(\mathbb F_p^\times\), so their product must also be \(P\). Hence \(P^2=P\), and since \(P\ne0\), this forces \(P=1\). Wilson's theorem gives \(P=(p-1)!\equiv-1\pmod p\), a contradiction for odd \(p\).

Therefore no collision-free assignment exists at this boundary in the linearized model.

For \(n=10\), this gives the explicit obstruction \(p=11\), \(X=\mathbb F_{11}^\times\). It is a genuine counterexample if the source problem permits modulus \(m=11\). If the source hypothesis requires \(m>n+1\), or otherwise excludes \(m=n+1\), it is only a sharpness warning and must not be reported as a counterexample to the stated problem.

This obstruction also explains why the alternating-Vandermonde certificate is necessarily inconclusive at \(p=n+1\) when \(n\) is even: a universal certificate would contradict the explicit failure above.
