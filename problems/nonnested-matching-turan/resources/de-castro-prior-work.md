# Prior-work decision: de Castro, arXiv:2609.14484

Agent 66, access date 2026-12-11. This supersedes the scoped favorable priority decisions in A18 and A66's historical mathematical reviews of A102. The mathematical ACCEPTs remain intact.

## External resolution

Pedro M. M. de Castro, [Minimum blockers for nonnested perfect matchings, arXiv:2609.14484v1](https://arxiv.org/abs/2609.14484v1), submitted 13 September 2026; revised as [Minimum blockers and extremal graphs for nonnested matchings, v2](https://arxiv.org/abs/2609.14484v2), submitted 7 October 2026 (author's site dates the revised version 8 October). Both versions precede the December repository work.

The v1 abstract explicitly asserts graphs with (k-1)n+1 edges avoiding a nonnested k-matching for every k>=5,n>=2k+1. The v2 abstract explicitly names Barát, Freschi and Tóth's proposed (k-1)n bound and states disproof on the same full parameter range and quadratic excess for n>=3k. This is the exact original question and scope, not the multicolor Ramsey problem. Since ordinary NN avoidance implies strong NN avoidance, the two equalities in Conjecture 2.6 were already disproved externally.

The same abstract classifies minimum blockers of ordinary nonnested perfect matchings on 2k vertices and explicitly includes the equality-case classification for the concatenated crossing-block subclass. Thus A18's exact boundary n=2k also rederives a known result.

## Evidence and comparison

- [Author's research account](https://www.cin.ufpe.br/~pmmc/research/minimum-blockers-for-nonnested-perfect-matchings.html) confirms the classification, prior disproof, and quadratic excess.
- [Author's scientific notes](https://www.cin.ufpe.br/~pmmc/demos/nonnested-matchings/about.html) report the optimized ordinary construction in Corollary 4.8 with coefficient 1/18, excess binom(floor((k+1)/3),2), and upper bound in Proposition 4.9. The notes explicitly distinguish optimization within that construction from the unknown exact extremal value. They also report near-boundary estimates in Proposition 4.4.
- [Author's interactive exposition](https://www.cin.ufpe.br/~pmmc/demos/nonnested-matchings/) identifies Theorem 4.5 as a coordinated four-region construction with parameters a,b,c; its stated conditions are 0<=c<=min(a,b), k>=3(a+b-c)-1, n>=2k+a+b-1. Thus the original one-edge family and A18's quadratic ordinary coefficient 1/36 cannot be claimed as novel improvements on the prior general ordinary asymptotic construction.
- [Bibliographic/abstract mirror of v2](https://arxiv.symmetricfunctions.com/paper/2609.14484v2) independently confirms the exact original disproof and publication date.
- Direct arXiv HTML/PDF/abstract open attempts returned inaccessible in this web session; the search engine's primary arXiv abstract and the author’s corroborating exposition suffice to identify prior resolution. I have not independently reconstructed the full external manuscript or asserted exact equality of its deletion sets with A102/A18.

The broader search phrase using unhyphenated "nonnested matching" rather than only "non-nested" found this preprint. The earlier limited searches missed it; the correction removes the verified result record and reverses the count increment. Retain all exact mathematical evidence as independently checked rediscovery. No new complete original solution is claimed here.

The exact Turán values beyond the perfect boundary remain a genuine research target. The A66 strong-only parity construction yields a distinct larger coefficient 1/4; it must not be conflated with the prior ordinary construction's coefficient 1/18. Comparison with the complete literature on strong-only avoidance remains open, so the new bound is author-level and novelty provisional. The A18 and A66 parity arguments were independently developed concurrently; A66's usable-length truncation yields the sharper exact count.
