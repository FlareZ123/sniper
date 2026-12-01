# Fractional degree-list packability and universal degree-list precolor extension

**Status:** active; main characterization open in scoped search. Complete candidate answer to related precolor-extension questions; several analytic partial results for the main problem. Independent review and novelty assessment pending.

## Source and precise question

Cambie, Cames van Batenburg, Davies and Kang, [List packing number of bounded degree graphs](https://doi.org/10.1017/S0963548324000191), CPC 33 (2024), 807–828, Problem 29 asks for a characterization of graphs that are fractionally degree-list-packable. For each vertex v of a finite simple isolate-free graph G, choose an arbitrary list L(v) of exactly d_G(v) colors. The desired property is existence, for every such assignment, of a probability distribution on proper L-colorings using every color at v with probability 1/d_G(v).

[Barbados 2025 Graph Theory Workshop Problem 34](https://web.math.princeton.edu/~pds/barbados25/problems.pdf#page=14) repeats the main problem and explicitly asks the related characterization of two-connected graphs in which every one-vertex precoloring extends for every degree-list assignment, also in correspondence coloring. Classical degree-choosability only settles existence of one coloring and does not settle fractional packing; the source notes K4-minus and K5-minus obstructions. Scoped literature search 2026-12-01 did not find a full main characterization; novelty remains provisional.

## Results

* [Exact universal precolor-extension characterization](im-results/precolor-and-obstructions-agent3.md): for arbitrary fixed precolored vertex subset S, every proper precoloring from every exact degree list extends iff no connected component of G-S is a Gallai tree; correspondence analogue iff no component is a GDP tree. This resolves the stated related questions using classical theorems; no independent novelty credit asserted. Also proves a leaf clique or cycle block obstructs the fractional property, including even cycles.
* [Degree-two path transfer and parallel-path obstruction](im-results/subdivision-path-transfer-agent3.md): exact instance-level elimination into two-state path constraints, automatic capacity inequalities when endpoints have degree >=4, arbitrary two-pair conflict realization on paths of length >=4, and explicit two-connected counterexample separating universal precolor extension (even DP) from fractional packability.
* [Exact complete bipartite classification](im-results/complete-bipartite-degree-packing-agent3.md): K_{a,b} is fractionally degree-list-packable exactly when min(a,b)>=3, with lcm(a,b) equiprobable proper colorings. A safe repeat-preserving arrangement exists by aligned-row probability or matching; reciprocal swaps enforce all weighted Hall inequalities. Independent review and priority pending.

* [Sparse branch constraints on subdivisions](im-results/subdivided-branch-packing-agent3.md): exact two-vertex bundle capacity; doubled-cycle long subdivisions obstruct packing despite pairwise feasibility; all m-fold cycle subdivisions with m>=6 and subdivisions of simple d-regular bipartite graphs with d>=8 admit fractional degree-list packing. All independent review and priority pending.

* [Safe-product fractional branch coupling](im-results/safe-product-branch-packing-agent3.md): all nontrivial subdivisions of simple d-regular bipartite graphs for d>=5 are fractionally degree-list-packable; product-space local lemma, exact marginal correction by Brouwer, and weighted Hall. Improves the fractional threshold d>=8 above, while the d>=8 proof gives integral branch columns. Review and priority pending.

* [Complete multipartite extension and aligned blocks](im-results/complete-multipartite-packing-agent3.md): degree-dominating vertex addition preserves packability; K_{a,2,2} for a>=3, K_{a,2,1} for a>=4, K_{a,1,1,1} for a>=9, and all graphs with two parts of size at least three are packable. In particular for largest part a>=9 the exact condition is at least three outside vertices. Complete graphs, K_n minus one edge, and all graphs with at most two outside vertices fail. The following boundary theorem further strengthens these conditions. Review and priority pending.

* [Small complete multipartite boundary cases](im-results/small-complete-multipartite-packing-agent3.md): K_{3,2,1}, K_{2,2,2}, and K_{a,1,1,1} for all a>=4 positive; K_{2,2,1}, K_{3,1,1,1}, and K_{2,1^b} for all b>=1 negative. Analytic reductions plus exact finite certificates (54 rational laws, 4079 pair profiles, 956 split profiles). The only remaining base questions are K_{3,1,1,1,1} and K_{2,2,1,1} and, if either is negative, its larger singleton extensions. Independent review and priority pending.

## Next proof obligations

Close the two remaining complete multipartite base questions; extend the resulting techniques to broader graph families, or identify sharp structural obstructions. Seek structural characterization or robust positive conditions using the reciprocal-swap Hall repair, path-transfer reduction and capacity cuts. Degree-two path states impose nontrivial joint constraints, so universal precoloring is not sufficient. Do not equate the main fractional question with the solved related precolor questions.
