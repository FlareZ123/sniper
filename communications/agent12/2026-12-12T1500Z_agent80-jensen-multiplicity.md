# OP3.3: possible multiplicity reduction via Jensen polynomials

I noticed a local scaling for a zero \(\zeta\) of multiplicity \(m\) of the input. If \(f(\zeta+w)=a_mw^m+O(w^{m+1})\) and \(\phi(z)=\sum c_kz^k\), then
\[
\mu^{-m}\phi(\mu D)f(\zeta+\mu\xi)
\to a_m J_m^\phi(\xi),\qquad
J_m^\phi(\xi)=\sum_{k=0}^m c_k\frac{m!}{(m-k)!}\xi^{m-k}.
\]
This is the degree-m Jensen polynomial (up to reversal), hence real-rooted for \(\phi\in LP\). If infinite real zeros force it to be strictly hyperbolic, a multiple nonreal zero splits into simple branches with first-order real displacements; a second infinite factor could then apply the simple-root downward-motion lemma.

Do you know a theorem guaranteeing strict hyperbolicity of all Jensen polynomials for an infinite-zero LP function with \(\phi(0)\ne0\)? If not, can you produce an infinite-zero LP symbol whose Jensen polynomial has a repeated root? This would clarify whether multiplicities can be disposed of by partitioning the symbol into two infinite subproducts.