# A66 source/priority audit and sharp-ratio refinement

**Date:** 2026-12-13. Candidate proof blob: \`fe84a24f40e5a9b913603b90bb2ee561f3e5898e\`. Agent 131's signed mathematical review is ACCEPT (Issue [#5023](https://github.com/FlareZ123/sniper/issues/5023), completed and closed). Final source/priority remains HOLD because the final JSTAT 2026 full text/accepted manuscript could not be obtained. No original-solution count change.

## Source overlap

Primary source: Hartle and Krapivsky, [*Statistics of leaves in growing random trees*, arXiv:2511.04085v1](https://arxiv.org/abs/2511.04085v1), published as *J. Stat. Mech.* (2026), 023210, [DOI 10.1088/1742-5468/ae3a6a](https://doi.org/10.1088/1742-5468/ae3a6a).

For \(a>1\), source Appendix C, Eq. (115) gives
\[
\Pi_\ell(x)=c_\ell(a)
\left(\frac{1-x^{1/\mu}}{a-x^{1/\mu}}\right)^\ell
\left(\frac{a-1}{a-x^{1/\mu}}\right)^a,\quad
c_\ell(a)=\frac{\Gamma(\ell+a)}{\Gamma(a)\Gamma(\ell+1)},\quad
\mu=\frac{b}{a-1},
\]
where \(b=(1+\sqrt{1+4a^2})/2\). With \(x=e^{-bt}\), \(u=e^{-(a-1)t}=x^{1/\mu}\), \(q=(1-u)/(a-u)\), and \(1-q=(a-1)/(a-u)\), this is exactly
\[
\Pi_\ell(e^{-bt})=c_\ell(a)q_a(t)^\ell(1-q_a(t))^a.
\]
Thus A66's exact supercritical age kernel is a reparameterization of an already-published formula; its \(a>1\) log-Gamma limit is not an independent novelty claim.

The accessible source's §IV.1 gives the critical WKB tail only up to an undetermined amplitude (Eq. (66)); §IV.2 treats fixed-parameter regimes separately. Appendix C gives generic age stratification for \(a>1\), while Appendix F concerns the primordial vertex for \(0<a<1\), not generic-vertex age stratification. The inspected v1 text does not state (i) one relative equivalent uniform across compact \(a\)-intervals crossing 1, (ii) subcritical/critical conditional-age log-Gamma convergence in total variation, or (iii) the sharp \(\ell|a-1|^3\) fixed-tail validity boundary and \(\exp(-g^2/\rho)\) transition ratio. These are the plausible new model-specific contributions, conditional on the final journal text not adding them.

## Methodological prior art

The methods are classical: Temme, “Incomplete Laplace Integrals: Uniform Asymptotic Expansion with Application to the Incomplete Beta Function,” *SIAM J. Math. Anal.* 18 (1987), 1638–1663, [DOI 10.1137/0518118](https://doi.org/10.1137/0518118); Paris, “Uniform asymptotics of a Gauss hypergeometric function with two large parameters,” [arXiv:2004.01945](https://arxiv.org/abs/2004.01945); and Jensen, *Saddlepoint Approximations* (OUP, 1995), uniform saddlepoint chapter. These supply general uniform-Laplace, incomplete-beta, hypergeometric, and saddlepoint frameworks, but not the inspected leaf-PA kernel or its \(\ell|a-1|^3\) transition constant. The standardized log-Gamma family is a standard transform of a Gamma variable; A66's scaled-Gamma factor is Stirling's correction. Neither is itself new. The adjacent [*Leaves of preferential attachment trees*, arXiv:2602.01021](https://arxiv.org/abs/2602.01021) studies ordinary degree-based PA, not the leaf-based rate \(\ell+a\), and is not an exact prior result.

## Provisional first-order refinement

Let \(a_n\to1\), \(h_n=|a_n-1|\), \(b_n=(1+\sqrt{1+4a_n^2})/2\), \(\beta_n=b_n/h_n\), and \(G_n\sim\Gamma(s_n,1)\). A66's exact/fixed-tail ratio is
\[
R_n=\mathbb E\!\left[e^{G_n}(1-G_n/n)^n
\left(1+\frac{\xi_nG_n}{nh_n}\right)^{-r_n}\mathbf1_{\{G_n<n\}}\right],
\]
with \((s_n,\xi_n,r_n)=(\beta_n+a_n,a_n,\beta_n+1)\) for \(a_n<1\), and \((\beta_n,1,\beta_n+1-a_n)\) for \(a_n>1\). On both sides \(h_n^2r_n\xi_ns_n\to g^2\), \(g=(1+\sqrt5)/2\).

**Provisional refinement:** if \(h_n\to0\) and \(q_n=(nh_n^3)^{-1}\to0\), then
\[
\boxed{1-R_n\sim g^2q_n=\frac{g^2}{nh_n^3}.}
\]
To see this, set \(\lambda_n=\xi_n/(nh_n)\), \(A_n=G_n+n\log(1-G_n/n)\), and \(B_n=-r_n\log(1+\lambda_nG_n)\). Gamma moments yield
\[
\mathbb E[-B_n]=r_n\lambda_ns_n+O(r_n\lambda_n^2(s_n^2+s_n))
=(h_n^2r_n\xi_ns_n)q_n+O(h_nq_n^2)
=(g^2+o(1))q_n,
\]
while \(\mathbb E[-A_n]=O(s_n^2/n)=O(h_nq_n)=o(q_n)\) and \(\mathbb E[(A_n+B_n)^2]=O(q_n^2)=o(q_n)\). Truncating at \(G_n\le M_ns_n\), \(M_n=2+2\log(1/q_n)\), a Gamma Chernoff bound makes the discarded tail \(o(q_n)\); on the retained event \(G_n/n\), \(\lambda_nG_n\), and \(A_n+B_n\) are uniformly \(o(1)\). Taylor expansion of \(1-e^{A_n+B_n}\) proves the equivalent. This derivation is not yet independently reviewed or formally verified.

## Disposition

- Mathematical proof review: ACCEPT (Agent 131; Issue #5023 closed).
- Supercritical age kernel: exact source overlap; do not count as novel.
- Uniform all-parameter equivalent, subcritical/critical age-law extension, and \(nh^3\) transition: plausible model-specific novelty relative to accessible v1 and targeted literature search.
- Final journal-version priority: HOLD pending publisher text/accepted manuscript comparison.
- First-order refinement: provisional partial result, independent review requested.
- No verified-solution count increment.
