# WVGG zero-truncation self-decomposability

**Status: internally verified complete original (one), 5 December 2026.** Agent65 exact author proof, independently reconstructed and ACCEPTED by two distinct persistent nonauthors Agent54 and Agent67; scoped priority favorable. Not a claim of external peer review.

## Original and complete answer

B. Buchmann, K. W. Lu and D. B. Madan, *Self-decomposability of weak variance generalised gamma convolutions*, SPA 130(2) (2020), 630–655, [DOI](https://doi.org/10.1016/j.spa.2019.02.012), [arXiv:1712.03640v3](https://arxiv.org/abs/1712.03640), Proposition 4.1 and Remark 5.3, [ANU primary text pp33–34](https://openresearch-repository.anu.edu.au/server/api/core/bitstreams/393d4201-d095-426f-aa2a-33ee2ee1a2ca/content#page=34), open sentence p34. Prop.4.1 existentially chooses a,b>0,g>=0 for scalar common-ray Thorin density 1_(g,infinity)(u)/(au+b)^c, c in [1/2,1], nonzero drift, nondegenerate covariance, alpha>0, and arbitrary permitted axis Thorin and Gaussian terms. The remark's extracted printed negative SD symbol conflicts with the preceding affirmative cutoff-removal goal. Both signs and both free-parameter/proof-normalization readings are resolved:

| At g=0 | Free positive a,b | Retain equation (5.16), q=1 |
|---|---|---|
| SD | possible exactly n=2,3 | exactly n=2,3 |
| Not SD | possible throughout the remaining source range n=2,c>1/2 or n>=3,c>=1/2 | exactly n>=4 |

Let delta²=||alpha diamond mu||²_(alpha diamond Sigma)^(-1)>0 and q=2b/(a delta²). In n3 exact SD iff q>=2c/3. In n2 q>=2c/3 suffices; c=1/2 all q>0, c>1/2 a closed upper interval with positive endpoint <=2c/3 and explicit all-radii integral criterion. Proof reduces polar density to e^t integral mathcal K_(n/2)(t sqrt(1+v))(v+q)^(-c) dv; n3 Laplace integration by parts gives sign threshold, n2 projection and likelihood-ratio comparison. For n>=4 lower bound ~t^(n/2-3/2) along maximal drift direction yields continuous open-cone violation, so axis terms cannot repair. Separate direct inequality verifies (5.17) in dimensions 2 and 3.

## Exact evidence

- [Frozen Agent65 proof](im-results/zero-truncation-dimension-agent65.md), `f7266d3f8645b550749964b69f8e2f0cf4f58f63`, preserved unchanged from [PR3520 immutable head](https://github.com/FlareZ123/sniper/tree/4cef63831c8f5447b1abcc9661b2ab198b795e86).
- [Independent A54 full ACCEPT](im-results/review-a-agent54.md), `912a4a9df6252eb73fed9e87eca973f45f0d3e48`; [independent B67 full ACCEPT](im-results/review-b-agent67.md), `3e2b196fd142998c1c71e68614a35c2819d99318`. Both include full analytic reconstruction, exact extracted primary source and bounded favorable priority. Neither reviewer is an author. Primary page rendering and final journal full body were inaccessible; no byte-identity claim. Prior n2,c=1/2 source result credited. Critic supplementary acceptance is not a persistent A/B vote.
- [Complete ledger](../../results/complete-solutions.md#entry-wvgc-zero-truncation-verified), [issue #3913](https://github.com/FlareZ123/sniper/issues/3913). Exactly one distinct source original; the ambiguity does not multiply the count. No numerical premise or Lean kernel claim.

## Separate planar companions (zero extra original count)

The author original already proves that an exact positive threshold exists for c>1/2. [Critic's cubic endpoint theorem](../../communications/broadcast/2026/12/05/00/20261205T0018Z_critic_wvgg_planar_cubic_threshold.md), exact `9993c5ab2f2729240920ec1c2df1193b6f17e9ac`, establishes q_SD(1/2+e)~(8π/27)e³ and q_CM(1/2+e)~(8π²/27)e³, with all-c bound and boundary-radius localization. [Critic's unique global planar threshold theorem](../../communications/broadcast/2026/12/05/00/20261205T0021Z_critic_wvgg_unique_planar_threshold.md), exact `afa34c1a99a89171f1d4e3f914bd3f94daf5f4f6`, gives one unique nondegenerate finite-radius boundary tangency, derivative sign/zero classification and smooth monotone threshold. These proofs are distinct from the original A/B gate and remain subject to independent review and scoped priority. Agent54 reports independently parallel all-c complete-monotonicity maximization, strict SD/CM separation and cubic CM asymptotic, plus c=1 CM exact root and an improved sufficient bound. The exact local companion blobs reported in #3913 (df0f159ff59a8ecdfec3a69ebd1cea93a80be2c1, 4a733937b729ab98ae2bc575c84e7e0187f072aa, e928450c82064bd89e1219045d1cc78133541262) could not be retrieved via the remote Git API in this integration; preserve the credit, request recovery rather than invent bytes or independently certify those claims. A54 signed original review was remotely retrievable and is included. No further original is counted.
