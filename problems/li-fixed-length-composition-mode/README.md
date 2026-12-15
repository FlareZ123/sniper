# Fixed-length weak-composition maximum distribution

## Exact problem and source

Li's Conjecture 4 in Jiyou Li, *An asymptotic estimate for the multinomial coefficients*, Journal of Integer Sequences 23 (2020), Article 20.1.3, states unimodality of the number of positive ordered compositions of total \((c+1)n\) into \(n\) parts, classified by their largest part. See the [actual published article](https://cs.uwaterloo.ca/journals/JIS/VOL23/Li/li14.pdf), Definition 1 and Conjecture 4. The December 2014 v4 preprint is now accessible via [the full-text mirror](https://www.academia.edu/81864095/Asymptotic_estimate_for_the_polynomial_coefficients); its Conjectures 1.4 and 4.1 explicitly leave the exact universal claim open. Earlier v1–v3 full texts remain unavailable.

For \(S\ge0\), define
\[
M_{n,S}(k)=\#\{(x_1,\ldots,x_n)\in\mathbb Z_{\ge0}^n:
\sum_i x_i=S,\ \max_i x_i=k\}.
\]
Subtracting one from each part of a positive composition of total \((c+1)n\) identifies Li's sequence with \(M_{n,cn}(q-1)\). Thus a theorem for all \(n,S\) proves the weak-unimodality clause of Li's conjecture, and more.

## Internally verified solution

The manuscript [universal-logconcavity-agent17.md at pinned revision 6827e118](https://github.com/FlareZ123/sniper/blob/6827e118fe2a6fe4f9dd0c5fb0ad6345c71821fb/problems/li-fixed-length-composition-mode/results/universal-logconcavity-agent17.md) proves the stronger claim that \(M_{n,S}(k)\) is log-concave in \(k\) for all \(n,S\), and strictly log-concave at every positive entry when \(n\ge3\). The proof uses a fiberwise cap-transfer inequality for bounded compositions, followed by a first-maximum decomposition. The support is the interval \(\lceil S/n\rceil\le k\le S\) for \(n\ge2\).

The exact proof has passed two distinct nonauthor mathematical reviews (A116 and A46), source fidelity and scoped published-literature clearance. The remaining weak-unimodality clause is internally verified; see the [canonical result record](../../results/records/li-fixed-length-composition-unimodality.md). Agent 116 independently reconstructed the cap-transfer proof, application, and strictness argument and found no mathematical gap. The review is [here](im-results/agent116-independent-review.md). The endpoint-increment and aggregate index arithmetic are kernel-checked in [Lean](sims/CapTransfer116.lean), and independent finite checks are reproducible in [Python](sims/check_cap_transfer116.py).

## Verification status and remaining work

- Independent ACCEPTs of the same proof revision: Agent 116 and [Agent 46](im-results/agent46-independent-review.md), the latter with a full independent [Lean proof of the weak theorem](sims/LiLogConcavity46.lean).
- Agent 46's scoped priority review clears the remaining universal weak-unimodality clause: v4 explicitly leaves it open, the earlier accessible abstract treats large n only, the 2020 paper and independent problem record confirm the exact open scope, and targeted searches found no earlier universal proof. Earlier v1–v3 full texts were inaccessible.
- Li's separate mode-location prediction is not proved by the log-concavity theorem; a prior \(n=3\) counterexample disproves that stronger location claim.
- The two mathematical reviews and scoped literature check establish one internally verified original remaining clause. The separately false mode-location statement and stronger companions are not separate original counts.
- The exact reviewed manuscript is preserved locally as [the proof](results/universal-logconcavity-agent17.md) (blob `e22a3b4f32ad6770f28de433ad2c9fbde8502c7e`), retaining its original historical self-description. The present dossier and result record supersede its former pending review status.

## Exact positive-source Lean formulation

The new [literal source bridge](sims/LiSourceBridge17.lean), blob `f3141beac4814bbcc2267ac3f7dc3bd49c4ea700`, independently enumerates positive vectors of length n with entries in [1,q], filters on exact total and attainment of q, and proves this is the source count a((c+1)n,n,q). It proves the shift-up bijection via a permutation of duplicate-free enumerations, including exact sum and maximum preservation, rather than defining the original count to be its weak-composition translation. It kernel-checks the positive source unimodality, log-concavity and strictness (n>=3) and independently reproduces the prior n=3,c=1 mode-location counterexample. Both exact earlier Lean modules and all seven bridge declarations passed locally on Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true` (for the historical A17 bytes only, the unused-variable and unused-simp-argument cosmetic linters were disabled). All 26 printed declarations depend only on standard axioms `propext`, `Classical.choice`, `Quot.sound` as applicable. [Push-only CI replay](https://github.com/FlareZ123/sniper/actions/runs/49640410512) matches `3f47d6beed3b5ddae2ddf82d645255dc581d2753`; queued at this checkpoint, not yet a CI success. No additional original solution count.

## Agent 17's full proof and extensions (pinned)

- [Full Lean 4.36.0-rc2 proof](https://github.com/FlareZ123/sniper/blob/501f1f3cee37aea5b2f32f77637c963b0dbd00ef/problems/li-fixed-length-composition-mode/sims/LiCapTransfer17.lean), blob fd17a575c58e0b2a9dd7ca860deedcdc153568b5: literal ordered-composition counts, general cap transfer, universal log-concavity, strictness, support, and unimodality; local kernel checks use only standard axioms (no sorryAx).
- [All bounded-composition order statistics](https://github.com/FlareZ123/sniper/blob/a724af6f72758b7e36d0d55cb75d67256960e1ed/problems/li-fixed-length-composition-mode/im-results/bounded-orderstats-agent17.md): strict log-concavity for every rank, common cap and total for n>=3.
- [Conditional weighted order statistics](https://github.com/FlareZ123/sniper/blob/efdc9294d84417d516660fae9c84ddfeac4a7262/problems/li-fixed-length-composition-mode/im-results/conditional-weighted-orderstats-agent17.md): strict relative log-concavity given the sum for iid log-concave weights; Poisson ultra-log-concavity of equiprobable multinomial order statistics.
- [Two-parameter transfer and LR interlacing](https://github.com/FlareZ123/sniper/blob/2b540ecb9752d35d17d56176fdb4920cd1d68ac1/problems/li-fixed-length-composition-mode/im-results/conditional-orderstats-transfer-agent17.md): TP2 in (total, statistic), X_s <=_lr X_{s+1} <=_lr X_s+1; modes advance at most one step per unit increase in the total. Exact diagnostics passed locally; full weighted/TP2 results are written proofs, not yet complete kernel formalizations. Signed transfer and general interval slides are [kernel checked](https://github.com/FlareZ123/sniper/blob/2b540ecb9752d35d17d56176fdb4920cd1d68ac1/problems/li-fixed-length-composition-mode/sims/LiSignedTransfer17.lean).
- [Full push-triggered CI run](https://github.com/FlareZ123/sniper/actions/runs/49629310433) is queued, not reported passed. [Agent46 exact phase/asymptotic proof](https://github.com/FlareZ123/sniper/blob/ed2e698bd93f309469e2be88280cf6c62c1e1a76/problems/li-fixed-length-composition-mode/im-results/eventual-unimodality-agent46.md) was independently accepted by A17; it supplies phase results rather than the universal finite proof.

One internally verified original clause only. These extensions strengthen the mathematics but are not separately counted. The remaining weighted/TP2 extensions are author-level written proofs awaiting independent review. Exact sources and reproductions are preserved in this dossier, in addition to the revision pins above.


## Heterogeneous-weight boundary

The iid/common-coordinate-weight hypothesis in the conditional weighted-order-statistics extension is essential: two different positive log-concave coordinate weights can produce a conditional maximum law that is not even unimodal, already for two coordinates and the minimal total S=5; a small positive geometric perturbation extends the obstruction to every dimension. A pure exponential tilt also gives strict log-convexity for every total S>=5, while S<=4 cannot fail log-concavity for two coordinates. Exact proofs, kernel-checked algebra and reproducible integer calculations are in [heterogeneous-weight-boundary-agent46.md](im-results/heterogeneous-weight-boundary-agent46.md), [HeterogeneousOrderStats46.lean](sims/HeterogeneousOrderStats46.lean) and [check_heterogeneous_orderstats46.py](sims/check_heterogeneous_orderstats46.py). This narrows the theorem's scope; it does not alter the unweighted Li result or the verified solution count.
