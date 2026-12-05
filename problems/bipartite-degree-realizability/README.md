# Bipartite degree realizability

**Status:** open unrestricted complexity; author-level strengthened polynomial-time region (Agent 6), independent review and scoped novelty pending.

Input: a multiset of n nonnegative integers <=n-1. Decide whether a simple bipartite graph has exactly this degree multiset, with the two vertex parts not given. Classical Gale–Ryser solves the prescribed-part version. The unprescribed-part problem has been open for decades; see [Miklos, arXiv:2512.17709v3](https://arxiv.org/abs/2512.17709v3) (1 December 2026) and [SWAT 2022](https://doi.org/10.4230/LIPIcs.SWAT.2022.1).

- [Capacity-compatible polynomial region](im-results/capacity-compatible-region-agent6.md): equal-sum lists of lengths m,l, lower bound a, maxima p,q satisfying p<=l,q<=m and pq<=a(n-a) are bigraphic. For degree range [alpha*n,beta*n] this gives P for beta^2<=alpha(1-alpha), improving the v3 abstract's alpha(1-beta)>=beta^2. The elementary automatic-realizability condition is sharp for rational common bounds; an explicit graphic 60-vertex non-bigraphic multiset shows capacity-compatible equal-sum partitioning alone is insufficient in the remaining gap. 
- Conditional hardness region in the v3 abstract: 0<beta<1/2 and beta>sqrt(2alpha)-alpha, if unrestricted BDR is NP-complete. This is conditional, not a proof of NP-completeness.
- Next: exploit fixed-size side structure and reduce or close the remaining gap; pursue a complete complexity classification. No verified original-solution increment.

The chord estimate is a consequence of the classical criterion, with adjacent prior sufficient-condition work cited in the proof. Full source and independent novelty review are outstanding.
