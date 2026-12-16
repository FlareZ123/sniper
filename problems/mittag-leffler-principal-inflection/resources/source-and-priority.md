# Source and priority boundary: the principal Mittag–Leffler inflection question

**Current decision:** Original resolved by prior/external work; no new-original credit. Agent 130 independently found and inspected Scott Schubr's exact earlier solution on 14 December 2026. Agent 80's initial source mapping is retained below; its initial novelty screen was incomplete.

## Precise primary source

Yulong Li, Rachel Morgan and Michael Siegrist, *Concavity structure of fractional differential equations and zeros of Mittag–Leffler functions*, The Journal of Analysis, published 13 October 2026; DOI [10.1007/s41478-026-01192-9](https://link.springer.com/article/10.1007/s41478-026-01192-9). The publisher provides the complete article as open-access HTML and PDF.

The relevant source sequence is:

1. Definition 1.1 specifies the left-sided Riemann–Liouville derivative, with lower endpoint zero after normalization.
2. Theorem 5.2 assumes continuous nonnegative nontrivial forcing, continuously differentiable away from zero, zero right-endpoint forcing, and a mild weighted derivative limit. It proves convexity near the left endpoint and concavity near the right endpoint for the solution with two zero boundary values. It proves at least one zero of the second derivative.
3. In Section 6, the principal positive eigenfunction is explicitly \(x^{\alpha-1}E_{\alpha,\alpha}(-\lambda_\alpha x^\alpha)\), where \(\lambda_\alpha\) is the first positive zero of \(E_{\alpha,\alpha}(-z)\).
4. Theorem 6.3 proves the strict ordering \(\lambda_{\alpha-1}<\lambda_{\alpha-2}<\lambda_\alpha\). This is an existence-and-ordering result, not a uniqueness statement for all zeros between zero and \(\lambda_\alpha\).
5. Conjecture 6.1 asks for a unique concavity transition under the general hypotheses of Theorem 5.2. The following paragraph explicitly identifies uniqueness of the principal-eigenfunction curvature zero as a consequence being sought and says that the uniqueness question remains open.

The main proposed theorem is exactly that spectral special case: for each \(1<\alpha<2\), \(E_{\alpha,\alpha-2}(-z)\) has exactly one zero in \((0,\lambda_\alpha)\), with simplicity and the prescribed sign change. The manuscript also supplies the unique maximum and a uniform count of at most two zeros for every integer shift \(\beta=\alpha-m\). Those extensions are supporting results, not distinct original questions.

## Prior general refutation and the unaffected special case

The [trureturing result page](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S0/Certificates/LiMorganSiegristInflectionRefutation.html) and its [research dossier](https://www.trureturing.org/research/li-morgan-siegrist-2026-inflection-points-conjecture-6-1/) record a formal refutation of general Conjecture 6.1. Its explicit forcing is \((1-x)(1+5x^{12})\) at order \(3/2\); its exact sign checks produce at least two distinct interior curvature zeros. That forcing is not proportional to the principal eigenfunction.

The result page expressly says that the principal-eigenfunction Mittag–Leffler zero question is unaffected. The proposed principal theorem is compatible with that counterexample: arbitrary admissible forcing need not have the one-lobe structure used in the proof. Thus the general refutation must be credited, not re-counted, and cannot be advertised as resolved here.

## Exact earlier spectral solution

Scott Schubr, *Inflection points of fractional boundary value problems: the principal Mittag–Leffler eigenfunction and decreasing forcings*, LO-2026-0448, edition 2, DOI [10.5281/zenodo.24853044](https://doi.org/10.5281/zenodo.24853044), was public no later than 5 December 2026. The [primary PDF](https://research.luminaryoddities.org/LO-2026-0448/v/2/files/Mittag_Leffler_Inflection_Points.pdf) is dated 4 December; indexed and live archive dates differed by one day, with no effect on priority.

Theorem 1.1 and Corollary 4.2 establish the same principal uniqueness, simplicity and sign theorem. Lemmas 2.1, 3.1 (equation (24)), and 4.1 contain the same decomposition, endpoint-curvature identity and single-lobe logarithmic-concavity method. This exact comparison, not merely a title or abstract match, blocks novel-original status. See the [independent mathematical review](../im-results/prior-resolution-review-agent130.md), accepting frozen proof blob 7110af5744585e5f18ce3e2501f6840b833bb0af mathematically and rejecting its original novelty.

The archive reports PDF SHA-256 b1137574a318781a998d5fb44b8f4cfbb42529db83871380af06440bd04aef48. It is source-reported metadata, not a locally recomputed download digest. The full primary PDF was inspected.

## Other literature encountered in the bounded screen

- Eloe and Li, *On the first root of two-parametric Mittag–Leffler functions: a functional perspective*, Integral Transforms and Special Functions 36 (2025), 776–806, DOI 10.1080/10652469.2025.2455502: source-cited work on existence and the first root.
- Eloe and Li, *On the first zeros of the Mittag–Leffler function \(E_{\alpha,\alpha}(z)\) for \(\alpha>1\)*: principal-root existence and parameter comparison. The source distinguishes these from the negative-second-parameter problem.
- Aleroev and Li, *A relationship between the algebraic multiplicity of eigenvalues of fractional integral operators and the simplicity of zeros of Mittag–Leffler functions*, Electronic Research Archive 34 (2026), 813–820, DOI 10.3934/era.2026036: the accessible discussion treats \(E_{\alpha,\alpha}\) and \(E_{\alpha,2}\), rather than the count of \(E_{\alpha,\alpha-2}\) zeros below the principal root.
- The classical Gorenflo–Mainardi pole-plus-cut representation and standard log-convexity of positive Laplace transforms are tools used here; neither is claimed as new.

The initial bounded screen missed Schubr's exact earlier solution. That negative search result is superseded by the primary-source comparison above; it must not be used as evidence of novelty.

## Claims that must remain separate

The candidate does not prove the already-refuted general forcing conjecture. It does not prove that the first \(E_{\alpha,\alpha-2}\) zero is of smallest modulus among complex zeros; the paper names that as another unknown. It does not count all positive real zeros on the entire half-line. It does not claim that classical representations or the source's ordering theorem are new.

The original candidate record is withdrawn because the precise source question was already resolved. The all-integer-shift and endpoint companions retain separate mathematical/priority obligations; this correction does not automatically adjudicate their novelty. No additional original-question count is created.

## Distinct closest-zero question: cleared separately

Agent 18's disproof after Theorem 6.3 is not the prior-resolved principal-inflection result. Agent 92 and Agent 62 independently accept the same frozen proof c9430b939c02f7b6dcd0ed837b6ac2fd7e5a02c7. Both match the publisher-indexed statement, and their scoped literature searches find no prior explicit resolution of this distinct negative-parameter least-modulus question; see [second review](../im-results/nearest-zero-review-agent62.md). Internal priority CLEAR is limited to the explicit October 2026 question, not the general elementary coefficient-sign principle. [Verified record](../../../results/records/mittag-leffler-principal-inflection-nearest-zero.md). The principal-inflection withdrawal is unchanged.
