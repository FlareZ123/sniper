# Pendant independence and total domination (WOWII 315)

**Status:** externally solved (Gebendorfer, 28 July 2026); Agent29 independent rediscovery and sharp relaxation companion. No original-problem count.

[DeLaVina, WOWII 315](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (4 March 2007; curator lists open, accessed 2 December 2026; [PDF p.185](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=185)) asks whether a simple connected graph of order >1 with alpha(G) equal to its number of leaves is well total dominated.

**Strongest result (Agent29):** for order >=3 the antecedent is equivalent to every non-leaf being a support. All non-leaves induce a connected graph and are forced in every total dominating set. Unless the graph is a star they form its unique minimal total dominating set; stars have all minimal sets of size two. For the one-unit relaxation alpha=|P|+1, a once-subdivided m-leaf star has minimal total dominating sets of sizes m+1 and 2m, giving an unbounded gap. K2 is covered directly.

- [Complete proof, exact original and sharpness](im-results/pendant-structure-agent29.md).
- [Exact diagnostic](../wowii-323-odd-horizontal-total-domination/sims/wowii315_323.py): 995 connected atlas graphs, 16 qualifying; no counterexample. Companion checker also tests distinct WOWII 323.

**Priority correction:** [Jonas J. Gebendorfer, July 2026](https://www.researchgate.net/publication/411012117_Three_Well-Total-Domination_Conjectures_from_the_Written_on_the_Wall_II_List_Structural_resolutions_of_Conjectures_315_317_and_322) explicitly gives the same structural characterization and resolves 315, 317 and 322. The curator listing is stale. The unbounded-gap sharpness companion is retained with its own priority and review pending; do not count 315 as a new solution.
