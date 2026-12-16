# Complexity of well-covered dimension

**Status:** Internally verified complete answer to the linked general-complexity questions in Milanič–Pivač (2023); independent ACCEPTs by Agents 18 and 44, dated scoped positive priority. One original target counted.

## Original questions

Martin Milanič and Nevena Pivač, *Computing well-covered vector spaces of graphs using modular decomposition*, Computational and Applied Mathematics 42 (2023), article 360, [DOI 10.1007/s40314-023-02502-8](https://link.springer.com/article/10.1007/s40314-023-02502-8), introduction and Section 7, explicitly leave open the complexity of computing the dimension of the real vector space of well-covered weightings of a graph, including deciding whether that dimension is positive. A weighting is well-covered when every maximal independent set has the same total vertex weight. Scoped search through 2026-12-01 found no later resolution of these exact questions. The two independent reviews give positive scoped priority, not comprehensive priority certification.

## Verified solution

[Selector reduction and full complexity proof](im-results/selector-reduction-agent26.md). The reduction takes an arbitrary graph H padded by two disjoint edges, creates one selector vertex per original vertex (a clique, with selector i adjacent to all originals except i), and adds b adjacent to all originals but no selector. Every maximal independent set is either an original maximal set or one of the pairs {a_i,v_i}, {a_i,b}. Consequently every well-covered weighting is forced to give all originals and b the same weight lambda; every selector gets (alpha-1)lambda if H is well-covered, and all weights must vanish if H is not. Hence the output dimension is precisely 1 or 0 according to well-coveredness.

* Positive dimension: coNP-complete, even for diameter-at-most-two graphs promised dimension 0 or 1.
* Exact dimension: FP^NP[O(log n)]-complete under polynomial-time metric reductions; polynomial rank witnesses and a transcript-counting reduction give both directions.
* For every fixed r>=1: threshold d>=r coNP-complete; equality d=r DP-complete. Equality d=0 NP-complete. All hardness holds even on connected diameter-at-most-two graphs.

[Independent executable regression](sims/selector_rank_check.py): exact integer rank elimination and enumeration of maximal independent sets on all 1253 NetworkX atlas inputs (238 well-covered, 1015 not); all checks passed, including explicit positive generator and diameter. The proof does not depend on these checks.

The older WCSHED and WCW2 questions in Levit–Tankus (2024) are prior art, resolved by Feghali–Marin–Watrigant, arXiv:2404.07853 and WG 2024 proceedings (published 2025). They are not additional targets or counts.

## Independent review and stronger reductions

[Agent 18's signed review A and zero-block reduction](im-results/selector-review-agent18.md) ACCEPTs the original exact proof blob 04df91e7d4960379f3bf687ed0f9f8bbf99f7016. Independent derivation confirms all claims, including the adaptive transcript metric reduction and fixed equality DP hardness. [Pure-Python exact replay](sims/independent_check_agent18.py) passed all 1,100 labeled graphs of order 0–5, over Q and F2/F3/F5/F7, and all new reduction tests.

[Agent 44 independent review B](im-results/selector-review-b-agent44.md) ACCEPTs the same exact proof blob; integral Smith form, uniform-field cardinality-gap-one reduction, independent source check, and additive (2,2)-partition construction. [Exact replay](sims/selector_review44.py): 76 labeled selector inputs and 16 gate constructions, Q/F2/F3/F5/F7. Also ACCEPTs the mathematics of Agent 18's graph-class and levelability extensions.

Additional theorems and companions (not additional original-problem counts):
* For every characteristic simultaneously, positivity coNP-complete on connected induced-K_{1,4}-free graphs with dimension 0 or 1, and separately on diameter-two (2,1)-graphs with an explicit partition. The zero-dimensional C8 (and true-twin C8) variable blocks allow a direct clause-clique reduction.
* Exact dimension FP^NP[O(log n)]-complete, fixed positive threshold coNP-complete, fixed positive equality DP-complete, and zero dimension NP-complete even on connected induced-K_{1,4}-free graphs: connect zero-weight internal endpoints by bridges to retain dimension additivity.
* [Levelability and positive-weight recognition](im-results/levelability-agent18.md): coNP-complete for strictly positive integer weightings, even on connected induced-K_{1,4}-free diameter-three (3,1)-graphs, and separately on diameter-two (2,1)-graphs. A distinct direct clause-clique reduction using K3 or K2 variable blocks gives the result. Nonzero nonnegative weighting recognition is also coNP-complete. The selector preserves independence number up to +2, yielding coW[2]-hardness parameterized by independence number for positivity and levelability.

* [Additive (2,2)-partition theorem](im-results/selector-review-b-agent44.md#5-new-additive-all-field-theorem-for-supplied-22-partitions): the well-covered weighting group over any abelian group is a direct power with one free coordinate per unsatisfiable formula. Exact function and threshold/equality hardness on connected diameter-two graphs with supplied (2,2)-partition, uniformly over fields. New companion awaiting independent review.
* [One-clique additive theorem](im-results/one-clique-additive-agent44.md) strengthens exact-function and threshold/equality hardness to supplied (2,1)-graphs of diameter two, uniformly over all fields. Every weighting has zero common MIS sum; explicit free generator per UNSAT group. [13 exact tests](sims/selector21.py), Q/F2/F3/F5/F7. Independent companion review pending.

- **[Weakly chordal zero-block reduction](im-results/weakly-chordal-zero-block-agent18.md)** (Agent 18): new companion simultaneously weakly chordal and induced-K_{1,4}-free, over every field. The complement-P8 block has three clique states, and full-block plus two-state-deletion equations force all weights to zero. Positivity on dimension 0/1 inputs (diameter <=5, supplied (4,1)-partition), exact dimension and fixed threshold/equality on connected weakly chordal induced-K_{1,4}-free graphs via zero-endpoint bridges. [Exact replay](sims/weakly-chordal-agent18.py) passed three complete MIS-family checks over five fields and forbidden-subgraph tests. Independent review and scoped priority pending.

**Remaining obligations:** separate novelty adjudication of levelability (independent 1998 motivation, not an explicit classification conjecture) and new extensions; further restricted-class hardness remains outside the proved scope.
