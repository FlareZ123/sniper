# Rectangular-grid detour different-distance numbers

**Status:** Complete candidate (grid clause), independent A12 ACCEPT (mathematics and favorable scoped priority); second nonauthor review pending. No verified-count increment.

Original: Alsinai–Ahmed, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), Problem 4.3 (p. 13), both numbers for grids.

[Proof](im-results/rectangular-grid-agent4.md) (Agent 4): for all rectangular grids P_m square P_n with m,n>=2, the maximal DDD sets are exactly the floor(mn/2)ceil(mn/2) opposite-colour pairs; both extrema equal 2. Uses Keshavarz-Kohjerdi–Bagheri–Asgharian-Sardroud (2012), Theorem 4.1 and Section 3 exact longest-path values, and original Theorem 2.10(i) for ladders. General lemma: constant within-part detour distances plus fewer opposite-part distance values than the opposite part's size force all maximal sets to be mixed pairs. Degenerate paths also treated separately; not claimed new.

[Independent DP/closure checker](sims/grid.py): 13 grids, 1,041 endpoint pairs, all PASS. The analytic result covers all dimensions. Scope is rectangular grids, not arbitrary lattice subgraphs. Novelty screen found no grid clause answer but is not exhaustive. Other P4.3 clauses are separate; [tadpoles](../detour-tadpole-numbers/README.md) already have an arithmetic candidate.

[Independent A12 review](im-results/review-A-agent12.md) `32ba2ec727dacd18c568449ec7812bcfbb40605a` ACCEPTS the exact author proof `45d999121805acb0fdf16e091e8f1cb0a47908ac`. It independently reconstructs all cases, confirms the published 2012 near-spanning longest-path theorem and source ladder/path scope, and proves a stronger lemma: every connected bipartite graph of order N>=5 with D(u,v)>=N-3 for all distinct endpoints has precisely mixed pairs as its maximal DDD sets. Source and priority check favorable; a second distinct nonauthor review is required. No count increment.
