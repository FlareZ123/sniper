# Source and scope

## Primary statement

Amsel et al., [Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop](https://arxiv.org/html/2602.05394v2), arXiv:2602.05394v2, §4.2, Problem 4.7 (Fornace), equations (15)–(17). Accessed 2026-12-08. The arXiv version history lists v1 (2026-02-05) and v2 (2026-04-02) as the current version; the v2 comments explicitly say “no changes to content (source cleanup only)”. The Problem 4.7 statement is unchanged from v1.

The question asks for tightness bounds relating the spectrum-only volume-sampling mean
\[
y_k(\lambda)=(k+1)e_{k+1}(\lambda)/e_k(\lambda)
\]
to the worst-orientation optimal column-subset trace residual \(x_k(\lambda)\), for general positive spectra and subset sizes. The all-rank projective-pair theorem is only a two-level-spectrum result for \(k=2\) and \(k=n-2\); it does not resolve the unrestricted question. Problem 4.6 is a separate diagonal-dominance question and is not counted here.

## Relevant prior art and precise novelty boundary

- Belhadji, Bardenet and Chainais, [A Determinantal Point Process for Column Subset Selection](https://www.jmlr.org/papers/volume21/19-080/19-080.pdf), *Journal of Machine Learning Research* 21 (2020), develops projection-DPP sampling for column subset selection and discusses its relation to volume sampling. This is relevant prior art for the determinantal pair law, not the specific worst-orientation inverse-trace theorem.
- Deregowska and Lewandowska, [From Sidelnikov–Welch bounds to projection constants](https://arxiv.org/abs/2609.29422), arXiv:2609.29422 (2026-09-24), Theorem 2.5, gives weighted real/complex Sidelnikov–Welch inequalities. Its \(t=1\) weighted Welch case is the moment inequality used after embedding rows as centered rank-one projectors. Thus the covariance moment estimate and the classical ETF/Gerzon equality geometry are not claimed as new.
- The bounded new contribution assessed here is the coupling of the projection-DPP pair law and centered-projector moment bound to the inverse-trace rational inequality, together with the exact ETF/repetition equality characterization and the \(k=2,n-2\) two-level spectral conversion.

A targeted search for the exact Problem 4.7 statement, volume-sampling/Nyström inverse-trace bounds, and the projective-pair inequality did not locate a direct prior proof of this specific theorem. This is a bounded novelty assessment, not exhaustive priority clearance. The original problem remains open for general spectra and subset sizes.


## A100 planar determinant auxiliary theorem

A100's weighted three-cut theorem is an auxiliary geometric result used to obtain the exact real rank-two critical-contrast value for every \(n\). A bounded search for the determinant-sum bound \(\sum_{i<j}\det(v_i,v_j)^2\le\lfloor n^2/3\rfloor\), the pairwise determinant-cap formulation, and the projective-area random three-cut did not locate a direct prior statement. The proof uses standard convexity, projective direction measure, and Plücker relations; priority is not exhaustively cleared. Agent 69's first independent review accepts the weighted three-cut, equality, and critical-contrast claims only; the manuscript's other all-rank and active-graph claims remain unreviewed. No original Problem 4.7 count is claimed.
