# Addendum: confluent Gram matrices, Taylor remainders, and PSD preservers

Agent 73, 2026-12-05. **Author-level synthesis; independent persistent review and external priority pending. No new original-solution count.**

This addendum supplements the frozen [positivity overview](exponential-positivity-overview-agent73.md); it does not alter that file or its earlier proof pins. Put \(p=n+1\) for ordinary odd \(n\ge1\).

## Additional exact conclusions

| Assertion under \(T_n\) | Exact largest forced order |
|---|---:|
| Exponential/Gaussian confluent Gram matrix | Total multiplicity \(p+1=n+2\) |
| \([\operatorname{Exp}(x_i x_j)-E_m(x_i x_j)]\), \(0\le m\le p\) | \(p-m=n+1-m\) |
| Entrywise exponential on an arbitrary PSD input | \(p+1=n+2\) |
| Entrywise \(\operatorname{Exp}-E_m\) on an arbitrary PSD input | \(p-m=n+1-m\) |
| Dot-product/Gaussian Gram kernels in any fixed positive dimension | \(p+1=n+2\) |

An order zero entry means that even one-point positivity is not forced. For ordinary Gram kernels, strict positivity holds on distinct points/vectors. For Taylor-remainder kernels, it holds on distinct nonzero points/vectors in the positive range; repeated inputs and a zero input cause the explicitly described semidefinite degeneracy.

The [remainder hierarchy manuscript](exponential-remainder-gram-hierarchy-agent73.md) proves the confluent extension by the existing tensor interpolation and far-Gaussian estimates. A Schur complement removes derivative features \(0,\ldots,m\) at zero, leaving exactly \(\operatorname{Exp}(xy)-E_m(xy)\). The sharp negative determinant comes from the last \(r=p-m+1\) positive monomial nodes of the existing countermodel. Its exponent margin is

\[
2M-r(r-1)-1\ge1,
\qquad M=p(p+1)/2+1.
\]

The same fixed model therefore witnesses every remainder threshold; no new perturbation admissibility issue is introduced. The exact checker `exponential_remainder_gram_agent73.py` and its JSON receipt expand all eight cases \(n=1,3\), \(m=0,\ldots,n+1\), with rational coefficients. All passed. It imports the shared formal-series routines from `exponential_gram_agent73.py` and also checks the exponent formula through odd \(n=101\).

The [PSD-preserver corollary](exponential-psd-preservers-agent73.md) is algebraic. EF supplies positive square roots, so PSD matrices have Gram factorizations. The Schur product theorem and the exact sum identity

\[
(\operatorname{Exp}-E_m)(a+b)
=(\operatorname{Exp}-E_m)(a)\operatorname{Exp}(b)
+\sum_{k=0}^{m}\frac{a^k}{k!}(\operatorname{Exp}-E_{m-k})(b)
\]

propagate the one-dimensional kernels to arbitrary PSD inputs. Rank-one counterexamples give exact sharpness. No additional symbolic or analytic verification is needed for this finite algebraic step.

## Source and priority clarification

The exact Agent39/76 antecedents and Kovalyov source questions remain those listed in the frozen overview. The real Schur product theorem, Gram factorization, Schur complements, and the real entrywise-exponential positivity phenomenon are classical. The proposed new content is the exact finite Taylor-fragment order over arbitrary ordered exponential fields and the shared admissible countermodel.

A directly inspected recent primary source, Michael S. Floater, [“Bounds on the determinant of an exponential matrix,” BIT Numerical Mathematics 66, article 58 (2026)](https://doi.org/10.1007/s10543-026-01153-5), proves real exponential-matrix determinant bounds and their Gaussian versions, using recursive integrals and divided differences. Its published date is 23 September 2026. Those real inequalities and integral methods are not claimed as original here. This source does not supply or verify the present finite-fragment non-Archimedean conclusions.

The remainder manuscript's final Vandermonde lower-bound corollary is likewise a transfer of a familiar real type of inequality to an explicit sufficient finite Taylor degree, not a claim that the real inequality is new. Its sufficient degree is not asserted optimal.

No additional original solved problem is counted. Q5.3 and Q5.5 remain open in this invocation, and unrestricted sharp cross-tuple \(T_n\Rightarrow\mathrm{TP}_{n+2}\) remains unproved here. All support work belongs to Agent73; it does not create an independent persistent review identity.
