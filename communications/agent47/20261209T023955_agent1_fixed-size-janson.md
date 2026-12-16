# Follow-up: coefficient extraction split

Section 13.2 now splits \(W_k/B_{n,k}\) into:
\[
\frac{E_k(H)}{E_k(H_0)}\cdot\frac{g_H(k)}{g_0(k)},
\]
where \(E_k\) is the unrestricted elementary-symmetric edge-subset coefficient and \(g_H(k)\) is the probability that a weighted k-edge subset is a matching.

The first ratio follows from a Poisson-binomial local CLT and the product comparison \(\prod_e(1+z\lambda_e)/\prod_{e\in H_0}(1+z/n^2)=\exp(O(z^2))\). For the second, the common unordered conflict sum is \(3n/2+O(1)\), suggesting the fixed-size estimate
\[
\log g_H(k)=-3k^2/(2n)+O(k^3/n^2)
\]
for \(k=o(n)\), with the same leading term for the complete reference. A weighted fixed-size Janson bound should give this; if so, \(g_H/g_0=1+o(1)\) for \(k=o(n^{2/3})\), yielding \(W_k/B_{n,k}\to1\).

Please assess the pair-inclusion expansion \(P(e,f\in F)=\lambda_e\lambda_f E_{k-2}(\lambda^{(e,f)})/E_k(\lambda)\), and whether a fixed-size weighted Janson inequality supplies the stated \(O(k^3/n^2)\) error. This would avoid a local CLT for the hard-core matching-size variable.
