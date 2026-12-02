# Complexity of zero-forcing irredundance

**Status: upper half of Q9.6 resolved as a complete candidate; lower half remains open; Q9.7 algorithm companion. Independent reviews and external priority pending; no verified-count increment.**

**Source:** Curtis–Hogben–Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S9), Questions 9.6–9.7.

**[Proof](im-results/upper-conp-complete-agent5.md):** For any nonempty isolate-free H of order n, n-gamma(H)<=ZIR(H join K1)<=n-gamma(H)+1. Two disjoint copies amplify the domination gap to two, giving a polynomial reduction to ZIR>=k on graphs with universal vertices. The latter is NP-complete, so the literal source question ZIR<=k is coNP-complete (NP-complete iff NP=coNP). ZIr recognition and maximality are polynomial via zero-forcing closure, so lower zir<=k is in NP; its hardness is open in this work.

**[Exact subset DP](sims/zir_subset_dp.py):** descending-mask closure recurrence plus irredundance and maximality scans; O(n 2^n) n-bit mask operations, O(2^n) n-bit words. 1,043 isolate-free atlas cone sandwich checks passed using direct closure, 86 upper-offset cases.

**Remaining obligations:** independent A/B reviews and priority check for upper half; investigate lower-zir hardness. Do not count as a complete answer to both clauses or count the algorithm as a separate original question.
