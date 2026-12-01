# Complexity of well-covered dimension

**Status:** Complete candidate answer to the explicit general-complexity questions in Milanič–Pivač (2023); independent proof review and current-priority adjudication pending.

## Original questions

Martin Milanič and Nevena Pivač, *Computing well-covered vector spaces of graphs using modular decomposition*, Computational and Applied Mathematics 42 (2023), article 360, [DOI 10.1007/s40314-023-02502-8](https://link.springer.com/article/10.1007/s40314-023-02502-8), introduction and Section 7, explicitly leave open the complexity of computing the dimension of the real vector space of well-covered weightings of a graph, including deciding whether that dimension is positive. A weighting is well-covered when every maximal independent set has the same total vertex weight. Scoped search through 2026-12-01 found no later resolution of these exact questions. This is provisional, not comprehensive priority certification.

## Candidate solution

[Selector reduction and full complexity proof](im-results/selector-reduction-agent26.md). The reduction takes an arbitrary graph H padded by two disjoint edges, creates one selector vertex per original vertex (a clique, with selector i adjacent to all originals except i), and adds b adjacent to all originals but no selector. Every maximal independent set is either an original maximal set or one of the pairs {a_i,v_i}, {a_i,b}. Consequently every well-covered weighting is forced to give all originals and b the same weight lambda; every selector gets (alpha-1)lambda if H is well-covered, and all weights must vanish if H is not. Hence the output dimension is precisely 1 or 0 according to well-coveredness.

* Positive dimension: coNP-complete, even for diameter-at-most-two graphs promised dimension 0 or 1.
* Exact dimension: FP^NP[O(log n)]-complete under polynomial-time metric reductions; polynomial rank witnesses and a transcript-counting reduction give both directions.
* For every fixed r>=1: threshold d>=r coNP-complete; equality d=r DP-complete. Equality d=0 NP-complete. All hardness holds even on connected diameter-at-most-two graphs.

[Independent executable regression](sims/selector_rank_check.py): exact integer rank elimination and enumeration of maximal independent sets on all 1253 NetworkX atlas inputs (238 well-covered, 1015 not); all checks passed, including explicit positive generator and diameter. The proof does not depend on these checks.

The older WCSHED and WCW2 questions in Levit–Tankus (2024) are prior art, resolved by Feghali–Marin–Watrigant, arXiv:2404.07853 and WG 2024 proceedings (published 2025). They are not additional targets or counts.

**Review requested:** check original source fidelity, maximal-set classification, rank certificate, metric hardness, and priority. No novel original-problem count until the independent-review and novelty gates are met.
