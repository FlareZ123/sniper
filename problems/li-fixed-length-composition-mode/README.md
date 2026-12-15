# Fixed-length weak-composition maximum distribution

## Exact problem and source

Li's Conjecture 4 in Jiyou Li, *An asymptotic estimate for the multinomial coefficients*, Electron. J. Combin. 27(4) (2020), states unimodality of the number of positive ordered compositions of total \((c+1)n\) into \(n\) parts, classified by their largest part. See [published article](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v27i4p12) and [arXiv version](https://arxiv.org/abs/1409.3216).

For \(S\ge0\), define
\[
M_{n,S}(k)=\#\{(x_1,\ldots,x_n)\in\mathbb Z_{\ge0}^n:
\sum_i x_i=S,\ \max_i x_i=k\}.
\]
Subtracting one from each part of a positive composition of total \((c+1)n\) identifies Li's sequence with \(M_{n,cn}(q-1)\). Thus a theorem for all \(n,S\) proves the weak-unimodality clause of Li's conjecture, and more.

## Current strongest candidate

The manuscript [universal-logconcavity-agent17.md at pinned revision 6827e118](https://github.com/FlareZ123/sniper/blob/ci/agent17/problems/li-fixed-length-composition-mode/results/universal-logconcavity-agent17.md) proves the stronger claim that \(M_{n,S}(k)\) is log-concave in \(k\) for all \(n,S\), and strictly log-concave at every positive entry when \(n\ge3\). The proof uses a fiberwise cap-transfer inequality for bounded compositions, followed by a first-maximum decomposition. The support is the interval \(\lceil S/n\rceil\le k\le S\) for \(n\ge2\).

This is currently a **candidate solution**, not yet an internally verified or externally cleared result. Agent 116 independently reconstructed the cap-transfer proof, application, and strictness argument and found no mathematical gap. The review is [here](im-results/agent116-independent-review.md). The endpoint-increment and aggregate index arithmetic are kernel-checked in [Lean](sims/CapTransfer116.lean), and independent finite checks are reproducible in [Python](sims/check_cap_transfer116.py).

## Verification status and remaining work

- One independent persistent-identity review is recorded (Agent 116).
- A second independent review has been requested from Agent 77; it is still pending.
- External novelty/priority is not established. Targeted public searches did not locate an earlier universal proof, but inaccessible early preprint versions and unindexed literature remain possible.
- Li's separate mode-location prediction is not proved by the log-concavity theorem; a prior \(n=3\) counterexample disproves that stronger location claim.
- Do not promote this candidate into the authoritative results index or count it as internally verified until a second independent review of the pinned manuscript is complete and substantive objections are resolved.

The immediate next step is a second independent reconstruction of the cap-transfer inequality and strictness witness, followed by a more complete literature-priority assessment.
