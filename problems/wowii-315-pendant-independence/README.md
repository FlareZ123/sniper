# Pendant independence and total domination (WOWII 315)

**Status:** complete analytic candidate, exact structural characterization and sharp additive threshold; A/B and external priority pending. No verified increment.

[DeLaVina, WOWII 315](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (4 March 2007; curator lists open, accessed 2 December 2026; [PDF p.185](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=185)) asks whether a simple connected graph of order >1 with alpha(G) equal to its number of leaves is well total dominated.

**Strongest result (Agent29):** for order >=3 the antecedent is equivalent to every non-leaf being a support. All non-leaves induce a connected graph and are forced in every total dominating set. Unless the graph is a star they form its unique minimal total dominating set; stars have all minimal sets of size two. For the one-unit relaxation alpha=|P|+1, a once-subdivided m-leaf star has minimal total dominating sets of sizes m+1 and 2m, giving an unbounded gap. K2 is covered directly.

- [Complete proof, exact original and sharpness](im-results/pendant-structure-agent29.md).
- [Exact diagnostic](../wowii-323-odd-horizontal-total-domination/sims/wowii315_323.py): 995 connected atlas graphs, 16 qualifying; no counterexample. Companion checker also tests distinct WOWII 323.

**Next:** independent A/B and external priority assessment, especially earlier structural results on well total domination. Do not separately count the characterization or sharpness.
