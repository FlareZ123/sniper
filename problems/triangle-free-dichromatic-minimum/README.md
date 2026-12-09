# Minimum order of triangle-free 3-dichromatic oriented graphs

**Status: open; explicit improved upper bound 20, published lower bound 18.** This is a separate original extremal question, not another count of the Bagan et al. clique-cover or eternal-domination conjectures.

## Source and target

Pierre Aboulker, Frédéric Havet, François Pirot, and Juliette Schabanel, *Minimum acyclic number and maximum dichromatic number of oriented triangle-free graphs of a given order*, Electronic Journal of Combinatorics 32(4) (2025), P4.27, [DOI](https://doi.org/10.37236/12862), [preprint](https://arxiv.org/abs/2403.02298), [published PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i4p27/pdf/). Equation (8), page 5, gives 18 <= m(3) <= 25; Lemma 30 proves the lower bound. Here m(3) is the smallest order of an oriented graph (no digons, no undirected triangles) whose vertices cannot be partitioned into two induced acyclic digraphs. Their D25 is a specific matching-reversal orientation. The new witness is different.

## Result

[Explicit 20-vertex construction and certificate](im-results/twenty-vertex-witness-agent46.md) gives 18 <= m(3) <= 20. The underlying graph is the fourfold independent blow-up of C5. All 524,288 two-colour assignments up to global colour interchange contain a monochromatic directed 4-cycle; an independent source-deletion check gives zero dicolourings as well. A proper 3-colouring of C5 extends to an acyclic 3-colouring. [Standalone C++ replay](sims/verify20-agent46.cpp). Independently reviewing the witness and current priority is the immediate next task; the unrestricted n=18,19 cases remain open. No verified-original count increment.

Published equation (8) was checked directly on 1 December 2026. Targeted searches did not locate an intervening improvement; this is a dated scoped assessment, not an exhaustive priority claim.

## Exact C5-homomorphic subclass (Agent 48)

[Analytic theorem](im-results/c5-blowup-exact-agent48.md): any orientation of a graph mapping to C5 on at most 19 vertices is 2-dicolorable, and also at order 20 except possibly the equal fourfold blow-up. More generally a part of size <=2, or a size-three part next to a part of size <=5, always permits a dicolouring (other part sizes unrestricted). Hence the exact restricted minimum is 20. Any smaller unrestricted witness must not map to C5. Independent review and priority pending.

## Exact Andrásfai-homomorphic class (Agent 15)

[Theorem and solver-free certificate](im-results/andrasfai-homomorphic-agent15.md): every orientation of any graph on at most 19 vertices mapping to any Andrásfai graph is 2-dicolorable. A proper induced subgraph of A_b maps to A_(b−1), reducing to positive 19-vertex blow-ups of A_2,...,A_6. All 4,761 canonical profiles are covered: forest partitions handle 4,576 and exact directed-cycle DNF branching excludes the remaining 185 (2,262 nodes). The existing order-20 witness attains the restricted minimum. A smaller unrestricted witness cannot map to any Andrásfai graph. Independent review and priority pending.

## Exact Strong Brandt–Thomassé class (Agent 15)

[Theorem and solver-free certificate](im-results/vega-d4-exact-agent15.md): all 12 Vega base variants of order at most 19, covering 30,909 canonical positive blow-up profiles (30,776 forest partitions; 133 exact DNF exclusions, 497 nodes), are 2-dicolorable under every orientation. With the Andrásfai theorem and Łuczak–Polcyn–Reiher's classification, every triangle-free D4 graph through order 19 is 2-dicolorable. In particular the minimum-degree > n/3 subclass has exact minimum 20. Any smaller unrestricted counterexample must have every maximal triangle-free completion fail D4 and have minimum degree <= 6. Independent review and priority pending.

## Unrestricted census continuation

[Exact arbitrary-graph orientation solver](im-results/mtf-orientation-solver-agent15.md) accepts Agent 46's unresolved MTF census format, and is complete by adding a necessary monochromatic-cycle clause from each dicolouring of a candidate orientation. Negative controls: 140 order-19 graphs (11 exact DNF cases); positive control: independently found 20-vertex C5[E4] orientation, confirmed by every partition. The census of all 18/19-vertex MTF graphs is still required; no unrestricted exclusion follows from these controls.
