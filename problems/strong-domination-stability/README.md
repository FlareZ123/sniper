# Strong domination stability (arXiv:2601.03891)

Status: three candidate answers from the January 2026 source; independent review and v2/novelty checks pending. No verified-count increment.

Source: Alikhani, Mehraban and Shojaaldini Ardakani, [arXiv:2601.03891v1](https://arxiv.org/html/2601.03891v1). A September 2026 revision with Ghanbari is indexed but its explicit text was inaccessible, so the exact current status of these questions is unknown.

- **Section 5 computational complexity:** [split-complexity-agent4.md](im-results/split-complexity-agent4.md). Exact optimization FP^{Sigma_2^P[O(log n)]}-complete under polynomial-time metric reductions; arbitrary threshold Sigma_2^P-complete (even with gamma_st supplied and changes only upward within the budget); every fixed positive threshold Theta_2^P-complete under the promise st in {k,k+1}. Connected split graphs suffice for all reductions.
- **Remark 2.14 exact balanced multipartite stability:** [structural-agent4.md, Section 1](im-results/structural-agent4.md#1-complete-multipartite-graphs-exact-answer-to-remark-214). Complete formula for arbitrary multipartite graphs. For balanced r>=2, p>=2, st=2 iff p=3 and 1 otherwise.
- **Conjecture 3.13:** [structural-agent4.md, Section 2](im-results/structural-agent4.md#2-conjecture-313-is-false-for-every-p2). False for all p>=2 using K_{p+1} joined with an independent pair; the size-p containment condition cannot hold when gamma_st=1 throughout the prescribed deletion range.
- **Companions:** [structural-agent4.md, Sections 3–4](im-results/structural-agent4.md) constructs every positive pair of parameters on connected split graphs, disproves the proposed connectivity/maximum-degree necessities even at gamma_st=2, and gives exact corona stability for arbitrary nonempty factors.

Proofs are elementary or use standard completeness of quantified satisfiability and CompareIndependentSet. The distinction between fixed and variable deletion budgets is important. The paper's inconsistent empty-graph convention is handled explicitly; all hardness and conjecture-disproof witnesses survive nonemptily.
