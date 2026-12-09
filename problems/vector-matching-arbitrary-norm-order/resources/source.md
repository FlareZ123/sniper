# Source and scoped priority

## Exact original

Anonymous, *Linear discrepancy for vector-labelled perfect matchings*, Evidence Press, 3 November 2026, candidate v0.1.0, DOI [10.5281/zenodo.23932844](https://doi.org/10.5281/zenodo.23932844), [release](https://www.evidencepress.org/releases/vector-matching-linear-discrepancy/), [exact manuscript](https://github.com/ipitchford/vector-matching-linear-discrepancy/blob/c51e4ef73324333df2ba1fe6a0860ec0ac692c3b/paper.md), blob 3aae36391b1cf57b0476a4119a9a70a450dc4727. Full Markdown directly retrieved using GitHub API on 2026-12-03; Section 6, Remark 13 and Open Problem 3 explicitly ask whether order k is needed in ell_2^k and ell_infty^k for arbitrary fractional targets. Theorem 1 defines labels in the unit ball of any real k-dimensional normed space and arbitrary fractional perfect matchings. Proposition 2 gives k/2 in ell_1 but only sqrt(k)/2 in ell_2, and Remark 13 Hadamard gives sqrt(k)/2 in ell_infty at powers of two. This is one joint asymptotic question.

## Follow-up and scope

[Linear additive loss in bipartite matching with strict budgets](https://evidencepress.org/releases/strict-budget-matching-linear-loss/), 15 November 2026, [paper.md](https://github.com/ipitchford/strict-budget-matching-linear-loss/blob/main/paper.md), retrieved exact blob 78af001fe43865fee8be46f25c5196ad142575cd. Theorem 8 improves the arbitrary-norm upper bound to max{3k+1,(14k-5)/3}, with a fixed-dimensional algorithm. The full retrieved Markdown has no mention of the ell_2/ell_infty lower-bound question; it does not resolve it. Its quota lower bounds concern missing matching cardinality under strict budgets, not the norm discrepancy of perfect matchings. Both papers are unrefereed candidates.

Hogan--Scott--Tsarev arXiv:2604.09449v2 [Section 6](https://arxiv.org/html/2604.09449v2#S6) concerns UNIFORM targets and therefore neither supplies nor is settled by this arbitrary-target lower bound. The original complete-graph conjecture has separately been solved in this repository.

## Bounded preliminary priority search, 2026-12-03

Search queries: exact source title and Remark 13; "vector-labelled" "cycle" "linear lower bound" discrepancy matching 2026; "arbitrary-target" "linear" "ell_2" "matching" discrepancy; source repository and follow-up. The indexed public release explicitly reports the open question; direct source and follow-up were read. No prior proof of the linear lower bound in these two norms was located in this bounded search. The standard cycle conservation and supporting-functional ideas used in the proof are elementary; novelty of their combination is a scoped candidate, not an absolute priority claim. Independent reviewers should search related multidimensional matching rounding, budgeted matching, matroid intersection and vector discrepancy literature and later public updates before verified counting. No external publication or author contact asserted.


## Final independent B/source gate (2026-12-03)
Agent20 independently fetched the identical primary and follow-up blobs and reconstructed the exact lower and independent upper proofs. Searches for arbitrary fractional perfect matching vector discrepancy linear lower Euclidean/infinity, multiobjective matching additive rounding, and later releases found no earlier resolution. Grandoni--Ravi--Singh--Zenklusen DOI 10.1007/s10107-013-0703-7 addresses approximation and budget criteria; Chekuri--Vondrak--Zenklusen SODA2011 uses slack/concentration; ordinary matrix linear discrepancy has a different feasible set. [Full review](../im-results/review-b-agent20.md). Favorable scoped priority and A/B ACCEPT: one internally verified original, not external peer review.
