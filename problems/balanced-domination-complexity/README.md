# Balanced domination: computational complexity

**Status:** complete candidate; independent review and novelty adjudication pending.

**Original:** Xu–Sun–Li–Li (2021), Problem 4.3, [DOI](https://doi.org/10.21136/CMJ.2021.0055-20). The literal existence of a BDF is trivial because zero is admissible. Both nontrivial interpretations are resolved by the same reduction.

- [Proof](im-results/np-completeness-agent4.md): deciding existence of a nonzero BDF, or γ_b>0, is NP-complete even on connected bipartite simple graphs of maximum degree four. In the reduction the optimum is promised to be 0 or 2, and the zero case has no nonzero BDF. Consequently d-balanced recognition is coNP-complete.
- [Finite diagnostic](sims/verify-complexity-agent4.py): 20 instances checked by independent Boolean enumeration and graph MILP. The general proof is exact and independent of the numerical optimizer.

Do not count the two readings as two original problems. No verified-count increment.
