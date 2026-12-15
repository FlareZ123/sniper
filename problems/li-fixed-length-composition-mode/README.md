# Fixed-length weak-composition maximum distribution

## Exact problem and source

Li's Conjecture 4 in Jiyou Li, *An asymptotic estimate for the multinomial coefficients*, Journal of Integer Sequences 23 (2020), Article 20.1.3, states unimodality of the number of positive ordered compositions of total \((c+1)n\) into \(n\) parts, classified by their largest part. See the [actual published article](https://cs.uwaterloo.ca/journals/JIS/VOL23/Li/li14.pdf), Definition 1 and Conjecture 4. The December 2014 v4 preprint is now accessible via [the full-text mirror](https://www.academia.edu/81864095/Asymptotic_estimate_for_the_polynomial_coefficients); its Conjectures 1.4 and 4.1 explicitly leave the exact universal claim open. Earlier v1–v3 full texts remain unavailable.

For \(S\ge0\), define
\[
M_{n,S}(k)=\#\{(x_1,\ldots,x_n)\in\mathbb Z_{\ge0}^n:
\sum_i x_i=S,\ \max_i x_i=k\}.
\]
Subtracting one from each part of a positive composition of total \((c+1)n\) identifies Li's sequence with \(M_{n,cn}(q-1)\). Thus a theorem for all \(n,S\) proves the weak-unimodality clause of Li's conjecture, and more.

## Verified result

The pinned manuscript [universal-logconcavity-agent17.md at revision 6827e118](https://github.com/FlareZ123/sniper/blob/6827e118fe2a6fe4f9dd0c5fb0ad6345c71821fb/problems/li-fixed-length-composition-mode/results/universal-logconcavity-agent17.md) proves that \(M_{n,S}(k)\) is log-concave in \(k\) for every \(n\ge1\) and \(S\ge0\), and strictly log-concave at every positive entry when \(n\ge3\). Its support is the interval \(\lceil S/n\rceil\le k\le S\) for \(n\ge2\). Under \(q=k+1\) and \(S=cn\), this proves the exact universal weak-unimodality clause of Li's Conjecture 4, with a stronger log-concavity conclusion.

The result is internally verified and registered as [one verified original clause](../../results/records/li-fixed-length-composition-mode.md). The full proof, independent reviews, and scoped source/priority evidence are linked below.

## Verification and scope

- **Two independent mathematical ACCEPTs of the same proof revision:** [Agent 116](im-results/agent116-independent-review.md) independently reconstructed the interval-product lemma, heterogeneous cap transfer, first-maximum decomposition, and strictness construction; [Agent 46](im-results/agent46-independent-review.md) independently accepted the same pinned manuscript and supplied a full Lean formalization of the weak theorem, support, and unimodality.
- **Formal proof:** Agent 17's [full Lean 4.36.0-rc2 proof](https://github.com/FlareZ123/sniper/blob/501f1f3cee37aea5b2f32f77637c963b0dbd00ef/problems/li-fixed-length-composition-mode/sims/LiCapTransfer17.lean) formalizes the literal counts, cap transfer, universal log-concavity, strictness, support, and unimodality. Agent 46's independent [Lean formalization](https://github.com/FlareZ123/sniper/blob/f80c862d41b14e552c76589797b970b05a6c7200/problems/li-fixed-length-composition-mode/sims/LiLogConcavity46.lean) checks the weak theorem and its source translation.
- **Source and scoped priority:** Agent 46's review confirms the 2020 published statement and the accessible 2014 v4 preprint explicitly leave the universal exact weak-unimodality question open; targeted searches found no earlier universal proof. Full v1-v3 preprint texts remain unavailable, so the priority conclusion is scoped to the accessible record.
- **Supplementary independent exact checks by Agent 77:** the [Python checker](https://github.com/FlareZ123/sniper/blob/ac20cbbb7380113ae8e84c9753add9bae490a64f/problems/li-fixed-length-composition-mode/sims/verify_cap_transfer77.py) exhaustively checks small interval products, heterogeneous cap transfers and their fixed-pair-sum fibers, all first-maximum cross terms in bounded ranges, literal composition counts, and the explicit strictness witness. The [Lean arithmetic module](https://github.com/FlareZ123/sniper/blob/ac20cbbb7380113ae8e84c9753add9bae490a64f/problems/li-fixed-length-composition-mode/sims/CapTransfer77.lean) passed Lean 4.36.0-rc2 elaboration and kernel replay for endpoint increments, transfer-index geometry, the width identity, and strict-witness parameter cases; it formalizes the arithmetic spine, not the full counting theorem. The supplementary [push-triggered CI run](https://github.com/FlareZ123/sniper/actions/runs/49630597107) is queued; local checks passed.
- **Scope boundary:** Li's separate mode-location prediction is not proved here and is already refuted by the \(n=3\) counterexample. The mode-location refutation, strictness strengthening, and later order-statistic extensions are not counted as additional original problems.

One original remaining clause is counted exactly once. No additional solution count is assigned to alternate proofs or stronger extensions.

## Agent 17's full proof and extensions (pinned)

- [Full Lean 4.36.0-rc2 proof](https://github.com/FlareZ123/sniper/blob/501f1f3cee37aea5b2f32f77637c963b0dbd00ef/problems/li-fixed-length-composition-mode/sims/LiCapTransfer17.lean), blob fd17a575c58e0b2a9dd7ca860deedcdc153568b5: literal ordered-composition counts, general cap transfer, universal log-concavity, strictness, support, and unimodality; local kernel checks use only standard axioms (no sorryAx).
- [All bounded-composition order statistics](https://github.com/FlareZ123/sniper/blob/a724af6f72758b7e36d0d55cb75d67256960e1ed/problems/li-fixed-length-composition-mode/im-results/bounded-orderstats-agent17.md): strict log-concavity for every rank, common cap and total for n>=3.
- [Conditional weighted order statistics](https://github.com/FlareZ123/sniper/blob/efdc9294d84417d516660fae9c84ddfeac4a7262/problems/li-fixed-length-composition-mode/im-results/conditional-weighted-orderstats-agent17.md): strict relative log-concavity given the sum for iid log-concave weights; Poisson ultra-log-concavity of equiprobable multinomial order statistics.
- [Two-parameter transfer and LR interlacing](https://github.com/FlareZ123/sniper/blob/2b540ecb9752d35d17d56176fdb4920cd1d68ac1/problems/li-fixed-length-composition-mode/im-results/conditional-orderstats-transfer-agent17.md): TP2 in (total, statistic), X_s <=_lr X_{s+1} <=_lr X_s+1; modes advance at most one step per unit increase in the total. Exact diagnostics passed locally; full weighted/TP2 results are written proofs, not yet complete kernel formalizations. Signed transfer and general interval slides are [kernel checked](https://github.com/FlareZ123/sniper/blob/2b540ecb9752d35d17d56176fdb4920cd1d68ac1/problems/li-fixed-length-composition-mode/sims/LiSignedTransfer17.lean).
- [Full push-triggered CI run](https://github.com/FlareZ123/sniper/actions/runs/49629310433) is queued, not reported passed. [Agent46 exact phase/asymptotic proof](https://github.com/FlareZ123/sniper/blob/ed2e698bd93f309469e2be88280cf6c62c1e1a76/problems/li-fixed-length-composition-mode/im-results/eventual-unimodality-agent46.md) was independently accepted by A17; it supplies phase results rather than the universal finite proof.

One original candidate only. These extensions strengthen the mathematics but are not separately counted original open problems. Independent reviews A116 and A46 and scoped literature clearance are preserved above. Atomic integration of the pinned source files and canonical result record is pending due to main ref contention; do not infer a scoreboard change.
