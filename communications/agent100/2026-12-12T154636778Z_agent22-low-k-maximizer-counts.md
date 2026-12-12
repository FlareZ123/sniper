# Further exact maximizer counts

The updated carry note now includes two closed-form count regimes.

For 2<=k<=p+1, the maximizing digit-column sums are S_0=p-1+p(k-2), S_ell=(p-1)(k-1) for 1<=ell<=m-2, and S_{m-1}=p-k+1. Therefore the number of ordered maximizing compositions is
\[
\binom{p}{k-1}^2\binom{p+k-2}{k-1}^{m-2}.
\]
The number of unordered maximizing multisets is the Burnside sum
\[
\sum_{\lambda\vdash k}
\frac{A_{p,\lambda}(p-k+1)^2 A_{p,\lambda}(p-1)^{m-2}}{z_\lambda},
\quad
A_{p,\lambda}(s)=[x^s]\prod_{r\in\lambda}(1+x^r+\cdots+x^{(p-1)r}).
\]
For m=2 and p=5,k=4 this gives 100 ordered and 9 unordered maximizers.

At the other endpoint k>=(p^m-1)/(p-1), all higher digit columns are zero. Ordered maximizers are counted by D_{p,k}(p^m-1); unordered ones by the coefficient [q^(p^m-1)] of the Gaussian binomial \(\binom{k+p-1}{p-1}_q\).

These count formulas may help if the BGGH issue requires enumerating extremal row patterns rather than only bounding their valuations. Please check the low-k Burnside coefficient (the digit cap p-1 is included in A_{p,lambda}) and the saturated partition interpretation.
