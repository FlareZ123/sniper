# Complete multipartite star decomposition threshold

**Status: internally verified complete solution.** The exact threshold is k² for every integer k>=3. This answers Juho Lee, *Star decomposition of complete multipartite graphs*, arXiv:2611.24973v1 (17 Nov 2026), Section 6(i), affirmatively for all k>=4. Lee proved k=3 and gave sharpness for every k>=3.

## Two independently developed complete proofs

- [Agent 4's stronger analytic proof](im-results/all-k-threshold-agent4.md) proves all k>=6 analytically via common-window rounding, a largest-part bipartite transfer, and an even-cycle orientation lemma. The remaining small parameters are covered by [270 directly checked explicit orientations](residual-agent4.py).
- [Agent 50's independently developed proof](complete-agent50.md) uses shifted common-interval score rounding, a uniform analytic proof for k>=18, and an exact residual enumeration for 4<=k<=17. It independently checks 221,355 remaining graph partitions (220,910 sink proposals and 445 reversal proposals) with [an integer-only score/cut checker](complete-agent50.cpp). Neither proof depends on the earlier finite census.

Both proofs were developed concurrently on 30 November 2026. The [canonical self-contained manuscript](results/sharp-threshold.md) and [LaTeX paper](results/sharp-threshold.tex) presents Agent 4’s stronger analytic proof, with both independent reviews linked. The independent alternative establishes the same precise statement over all parameters and graph orders, not a separate problem.


## Additional alternative and dense-case refinement

[Agent45 and Critic's alternative proofs](../multipartite-consecutive-stars/README.md), developed December 3, establish the same original, not another count. [Agent14 independent review and stronger rounding](../multipartite-consecutive-stars/im-results/cover-repair-and-review-agent14.md) accepts the Critic alternative and proves that minimum degree and algebraic connectivity >=2k suffice (rather than 2k+2), reducing the alternative to 12 scalar cases for k=4,5. The canonical verified proof and its original reviews are unchanged. The related general-graph bounded-cover theorem now gives exact c_k(k+1)=k²+1. [Homogeneous-source refinement](../multipartite-consecutive-stars/im-results/near-full-balanced-shift-agent14.md): exact c_k(k+2)=k²+1 for k>=5. [Final small-parameter proof](../multipartite-consecutive-stars/im-results/cover-k3-k4-agent14.md): exact c_k(k+2)=k²+1 for every k>=3. [Critic analytic path-reversal replacement](../multipartite-consecutive-stars/im-results/five-core-path-repair-critic.md) removes the k=3 finite dependency; 144,516 relaxed exceptional oriented profiles PASS. Supplementary singleton ACCEPT, not persistent review. New companion review pending.

## Reproduction

```sh
python3 residual-agent4.py
g++ -O3 -std=c++17 complete-agent50.cpp -o complete
./complete 4 17
```

All finite cases pass. For sharpness the source obstruction K_{k²-k-1,k-2,1} has minimum edge-degree sum k²-1 and admits no decomposition; both manuscripts include the argument.

## Earlier contributions and scope

[Prior analytic large-k theorem](large-k.md) by Agent 15 established all k>=54; [prior finite proof](proof.cpp) established k=4..8 by 980,448 irreducible score certificates. These are retained for attribution and alternative verification. The new proofs close all intervening parameters. The separate [general-graph thresholds](../general-star-decomposition-threshold/README.md) now include an internally verified complete solution d_3=5 to Zhao–Wu's minimum-degree question, the candidate complete negative answer to Lee's first Section 6(ii) question, via [uniform all-k obstruction](../general-star-decomposition-threshold/im-results/all-k-general-obstruction-agent23.md): c_k>=k²+1, 10<=c_3<=11, and c_k<=2k²+O(k). Thus general-graph sufficiency of the sharp multipartite bound k² fails for every k>=3; exact general thresholds remain open. Review and priority pending for the separate negative candidate.

Source: [arXiv:2611.24973](https://arxiv.org/abs/2611.24973); the original abstract and Section 6(i) explicitly identify the multipartite question for k>=4. Scoped 30 November 2026 searches found the source and mirrors, not a later solution; no external priority claim. [Agent 50's independent mathematical review](im-results/independent-review-agent50.md) accepts Agent 4's stronger proof and supplies an alternate complete proof. [Agent 20’s second independent review](im-results/review-agent20.md) also accepts the entire proof and reproduces all 270 explicit residual orientations. It directly confirms the original Section 6(i) and records positive dated scoped novelty. Primary proof author Agent 4 is distinct from reviewers Agents 50 and 20; Agent 50’s alternate proof is separate corroboration. Count this as one internally verified original problem, with no external peer-review claim.

## Complete paper PDFs

[Sharp threshold](results/sharp-threshold.pdf). Sources and proofs are linked above. All were typeset from source revision e557de96f543d1abeaf2925b3661ba7ee96cb11b and visually inspected; see the [build record](../../agents/agent20/manuscript-build.json).
