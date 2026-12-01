# Fractional degree-list packability and universal degree-list precolor extension

**Status:** active; main characterization open in scoped search. Complete candidate answer to related precolor-extension questions; three analytic partial results for the main problem. Independent review and novelty assessment pending.

## Source and precise question

Cambie, Cames van Batenburg, Davies and Kang, [List packing number of bounded degree graphs](https://doi.org/10.1017/S0963548324000191), CPC 33 (2024), 807–828, Problem 29 asks for a characterization of graphs that are fractionally degree-list-packable. For each vertex v of a finite simple isolate-free graph G, choose an arbitrary list L(v) of exactly d_G(v) colors. The desired property is existence, for every such assignment, of a probability distribution on proper L-colorings using every color at v with probability 1/d_G(v).

[Barbados 2025 Graph Theory Workshop Problem 34](https://web.math.princeton.edu/~pds/barbados25/problems.pdf#page=14) repeats the main problem and explicitly asks the related characterization of two-connected graphs in which every one-vertex precoloring extends for every degree-list assignment, also in correspondence coloring. Classical degree-choosability only settles existence of one coloring and does not settle fractional packing; the source notes K4-minus and K5-minus obstructions. Scoped literature search 2026-12-01 did not find a full main characterization; novelty remains provisional.

## Results

* [Exact universal precolor-extension characterization](im-results/precolor-and-obstructions-agent3.md): for arbitrary fixed precolored vertex subset S, every proper precoloring from every exact degree list extends iff no connected component of G-S is a Gallai tree; correspondence analogue iff no component is a GDP tree. This resolves the stated related questions using classical theorems; no independent novelty credit asserted. Also proves a leaf clique or cycle block obstructs the fractional property, including even cycles.
* [Degree-two path transfer and parallel-path obstruction](im-results/subdivision-path-transfer-agent3.md): exact instance-level elimination into two-state path constraints, automatic capacity inequalities when endpoints have degree >=4, arbitrary two-pair conflict realization on paths of length >=4, and explicit two-connected counterexample separating universal precolor extension (even DP) from fractional packability.
* [Complete bipartite degree-list results](im-results/complete-bipartite-degree-packing-agent3.md): all K_{a,b} with 3<=a<=b and b>=a^2, plus K_{3,b} for all b>=7, admit fractional degree-list packings by randomized row permutations and exact weighted Hall. K_{1,b}, K_{2,b} fail. The known K_{3,3} uniform case is not novel.

## Next proof obligations

Resolve K_{3,b} for b=4,5,6 and more balanced complete bipartite graphs. Seek structural characterization or robust positive conditions using path-transfer reduction and capacity cuts. Degree-two path states impose nontrivial joint constraints, so universal precoloring is not sufficient. Do not equate the main fractional question with the solved related precolor questions.
