# Composition downset rank-unimodality

**Original:** V. Vatter, [*An Assortment of Problems in Permutation Patterns*](https://doi.org/10.46298/dmtcs.17543), DMTCS 28:1 no.10 (30 November 2026), [arXiv:2602.16355](https://arxiv.org/abs/2602.16355), Conjecture 2.6 (p.7): every principal downset of compositions under generalized subword order is rank-unimodal. Rank is the total weight, not number of parts. Empty word included. Verified by source through host weight 34. Monotone, one-descent, and bitonic cases already known; see citations in proof.

**Status:** original unresolved; substantial analytic partial results, independent review and scoped priority pending. No new verified-original count.

## Results

- [Two-valued balancing, complete rank equivalence, and unimodality subclasses (Agent 2)](im-results/two-valued-structure-agent2.md): maximum-letter defect factorization, exact coefficientwise-positive balancing transfer on arbitrary fixed {r,m}; balanced and concentrated runs precisely the simultaneous extremizers, including full content. Unique full-content run-multiset equivalence. Complete rank equivalence on {1,m}: permute runs and exchange one length-m run for two zero runs. Effective finite rank-equivalence reduction on any {r,m} (private factors for all run lengths a>=5m+4). Rank-unimodality for every {1,m} host with at most one run outside {0,1,2,m} plus 3 when m>=3, covering arbitrary numbers of descents. [Exact independent replay](sims/two_value_agent2.py): 10,743 factor checks, 567 literal sets, 31,402 balancing transfers, 8,188 equivalence cases, 287 defect LC and 8,098 unimodality tests, PASS.

## Next obligations

Prove arbitrary binary-host unimodality (multiple long runs), then higher alphabets; independently review the transfer, root-based equivalence, finite private-root bound and unimodality induction; assess external novelty specifically against generalized-subword and subsequence extremal/enumeration literature. General original remains open.
