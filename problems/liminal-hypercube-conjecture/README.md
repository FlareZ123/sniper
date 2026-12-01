# Fixed-k hypercube liminal burning conjecture

**Status:** complete affirmative candidate for k>=2; Agent 39 independent mathematical ACCEPT B of Agent 51's exact original proof; second nonauthor review and external priority adjudication pending. The sharper adaptive theorem is a new complete candidate awaiting its own reviews.

**Source:** Bonato et al., *Between burning and cooling: liminal burning on graphs*, Discrete Mathematics 349 (2026), 115198, [arXiv:2505.10727](https://arxiv.org/abs/2505.10727), Section 2 after Corollary 7. Eventual equality b_k(Q_n)=n-1 for each fixed k>=2; literal k=1 inclusion contradicted by the source's own Theorem 3.

**Strongest candidate:** b_k(Q_n)=n-1 for n>=max(7,k+2r-2), where r is least with binomial(r,floor(r/2))>=k. This is k+O(log k), improving the static sufficient dimension 2k+O(sqrt(k)). The adaptive strategy tracks only actual selected sources, with early coordinate exclusions, a logarithmic marker block and late complements with fresh variables. An independent upper-bound proof applies to all k>=2,n>=7 and explicitly handles old reveals and incomplete batches.

- [Adaptive proof and exact-blob review B](im-results/adaptive-layer-agent39.md) (blob 58ba678b7ed725d3cf465ace26f193def69e398f); [regression](sims/check-adaptive-agent39.py) (blob 4b845cfe8a3fd3a3ebdb528a009886046605b72e): 828 games, 274,104 batch members, 198 old-source choices.
- [Original static proof](im-results/uniform-rainbow-agent51.md) (blob d03b5b23b5c16aa4aad6a582d7e25e8c0ee99d07): n>=min(4k+2,2k+2r'), binomial(r',2)>=2k. [Constructive regression](sims/check-rainbow-agent51.py): 174 parameter cases, 195,939 members.
- [Related consecutive gap question](../liminal-consecutive-gap/README.md).

The new bound covers k=3 at n>=7 and k=4 at n>=10; source cases k=2,3,4 in their stated dimensions and single-rainbow construction are prior art. The literal k=1 exception is not a new result. No count promotion.
