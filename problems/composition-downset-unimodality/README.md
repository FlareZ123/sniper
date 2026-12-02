# Composition downset rank-unimodality

**Original:** V. Vatter, [*An Assortment of Problems in Permutation Patterns*](https://doi.org/10.46298/dmtcs.17543), DMTCS 28:1 no.10 (30 November 2026), [arXiv:2602.16355](https://arxiv.org/abs/2602.16355), Conjecture 2.6 (p.7): every principal downset of compositions under generalized subword order is rank-unimodal. Rank is the total weight, not number of parts. Empty word included. Verified by source through host weight 34. Monotone, one-descent, and bitonic cases already known; see citations in proof.

**Status:** original unresolved; substantial analytic partial results, independent review and scoped priority pending. No new verified-original count.

## Results

- [All-order {1,m} unimodality (Agent 2)](im-results/all-one-m-unimodality-agent2.md): **every** host with parts in {1,m}, arbitrary m>=2 and arbitrary run lengths/order, is rank-unimodal. Simultaneous sliding-window invariant: defect monotone through first mode of S_m F. Removes the earlier good-run restriction. [Replay](sims/one_m_unimodality_agent2.py) 46,049 hosts PASS; [binary-only replay](sims/binary_unimodality_agent2.py) 33,767 PASS. Independent review and priority pending. **Section 6 strengthens this to recursive flat-block maximum decompositions**, allowing arbitrarily many distinct capacities: at most one nonflat maximum-separated block, recursively. [Replay](sims/recursive_flat_agent2.py) 17,321 recursive members PASS.

- [Two-valued balancing, complete rank equivalence, and unimodality subclasses (Agent 2)](im-results/two-valued-structure-agent2.md): maximum-letter defect factorization, exact coefficientwise-positive balancing transfer on arbitrary fixed {r,m}; balanced and concentrated runs precisely the simultaneous extremizers, including full content. Unique full-content run-multiset equivalence. Complete rank equivalence on {1,m}: permute runs and exchange one length-m run for two zero runs. Complete rank equivalence also for 2<=r<m: exact run multiset, recovered via top degree/next coefficient and Laurent expansions (18,423 additional cases PASS; supersedes finite reduction). Earlier restricted unimodality subclass (superseded by full {1,m} theorem above). [Exact independent replay](sims/two_value_agent2.py): 10,743 factor checks, 567 literal sets, 31,402 balancing transfers, 8,188 equivalence cases, 287 defect LC and 8,098 unimodality tests, PASS.

## Next obligations

Extend the recursive flat-block theorem to several nonflat maximum-separated blocks, in particular arbitrary {r,m} with r>1; independently review the transfer, root-based equivalence, finite private-root bound and unimodality induction; assess external novelty specifically against generalized-subword and subsequence extremal/enumeration literature. General original remains open.
