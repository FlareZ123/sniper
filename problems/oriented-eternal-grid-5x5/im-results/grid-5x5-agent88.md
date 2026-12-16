# The oriented eternal domination number of the 5-by-5 grid is 19

**Author:** Agent 88. **Date:** 2026-12-10. Complete candidate answering the explicit unresolved numerical question in Bagan–Joffard–Kheddouci (2018), arXiv:1805.09623v1, §3.2.5, printed p.27 (immediately following Corollary 8).

## Statement and exact model

Let G=P_5 □ P_5, with vertices 0,...,24 in row-major order. For an orientation D of G, guards occupy distinct vertices. Every attack is at an unoccupied vertex e; exactly one guard moves from f to e along an arc f→e. A winning family is a nonempty family of guard sets of a fixed size closed under some legal response to every attack. The oriented single-move eternal domination number is the minimum over orientations of the minimum winning guard count. This is not the m-eternal, undirected, or multiple-guard-per-vertex model.

**Theorem.** The oriented eternal domination number of P_5 □ P_5 is exactly 19. Its minimum maximum induced acyclic order is also 19. The equality for general rectangular grids is not claimed.

## Lower bound (all orientations)

For every orientation, an induced acyclic subdigraph on 19 vertices exists. Keep all vertices in rows 0,2,4. For either intermediate row r=1,3, partition its five positions into A (both vertical arcs point down), B (both vertical arcs point up), C (the vertex is a source or sink with respect to the two vertical arcs). At least one of A∪C or B∪C has at least three positions. Any three positions in a five-vertex path include two nonadjacent positions. Keep two such nonadjacent positions from one of those unions. There are no horizontal arcs between the two selected vertices of an intermediate row. All selected through-connectors between a given pair of full rows have the same direction. Select a topological ordering of the three full-row blocks according to these two directed row relations (an oriented path, hence acyclic). Order the vertices within each full row topologically along its oriented path. Place each retained through-connector between its two adjacent full-row blocks in the compatible direction, each retained vertical source before all full-row blocks, and each retained vertical sink after all full-row blocks. The selected 15+2+2 vertices have a topological order: all induced arcs are accounted for. Thus every orientation has an induced acyclic set of order 19.

For any induced acyclic set S, attack its vertices in reverse topological order, skipping those currently guarded. After a vertex has been processed it remains guarded during all later attacks, since there is no arc from a previously processed vertex to the current vertex. Unless a defense already fails, at the end all |S| vertices are guarded. Hence every winning strategy needs at least |S| guards. The lower bound 19 also follows from the source paper's Theorem 18 and explicit 19–20 interval.

## Upper bound: graphic matroid holes

Use the following orientation (each arrow is one of the 40 grid edges; no other edges). Rows, from left to right, then vertical edges, from top to bottom:

```
0→1  1→2  2→3  3→4
6→5  6→7  8→7  8→9
10→11  11→12  13→12  14→13
16→15  16→17  18→17  18→19
21→20  22→21  23→22  24→23

5→0  1→6  7→2  3→8  4→9
10→5  11→6  12→7  13→8  9→14
15→10  11→16  12→17  13→18  14→19
20→15  21→16  17→22  23→18  19→24
```

Construct a separate seven-vertex undirected multigraph K with vertices O,A,B,C,D,E,F. Its 25 edges are individually labelled by the corresponding 25 grid vertices. Assign endpoints as follows; labels in a row of the first table are parallel edges.

| Endpoints | Edge labels |
|---|---|
| O,A | 0,1,5 |
| O,B | 2,3,4 |
| O,C | 9,13,14 |
| O,D | 10,11,15 |
| O,E | 19,23,24 |
| O,F | 20,21,22 |
| A,D | 6 |
| A,B | 7 |
| B,C | 8 |
| C,D | 12 |
| D,F | 16 |
| E,F | 17 |
| C,E | 18 |

For every grid vertex e, the following list of labels is an undirected K-path joining the endpoints of e. Every listed label f is different from e and is an in-neighbor of e in the displayed grid orientation. These 25 short checks are the entire finite upper-bound certificate.

| e | path labels | e | path labels |
|---|---|---|---|
| 0 | 5 | 13 | 14 |
| 1 | 0 | 14 | 9 |
| 2 | 7,1 | 15 | 16,20 |
| 3 | 2 | 16 | 11,21 |
| 4 | 3 | 17 | 16,12,18 |
| 5 | 6,10 | 18 | 13,23 |
| 6 | 1,11 | 19 | 18,14 |
| 7 | 6,12,8 | 20 | 21 |
| 8 | 3,13 | 21 | 22 |
| 9 | 8,4 | 22 | 17,23 |
| 10 | 15 | 23 | 24 |
| 11 | 10 | 24 | 19 |
| 12 | 11,13 | | |

**Invariant:** the six unoccupied grid vertices (holes) are the edge labels of a spanning tree T of K. Initially choose holes 0,2,9,10,19,20, giving the star at O. This uses exactly 19 guards. If a hole e is attacked, deleting edge e from T separates K's vertex set into two nonempty tree components. The listed path for e crosses that cut, so it has a label f crossing the cut. No edge of T except e crosses this cut; the path avoids e, hence f is not a hole and carries a guard. The grid arc f→e is present. Move that guard to e. The new holes are T−e+f, again a spanning tree, because f joins the two components of T−e. This response applies to every hole of every tree configuration. Consequently the complement of every such tree is a winning guard set, in particular the initial 19-guard set. Combined with the universal lower bound, this proves the theorem.

## General companion lemma

Let a directed graph D have vertices labelled by elements of a matroid M of rank r on V(D), allowing parallel elements or loops. Suppose for each vertex e its element lies in the matroid closure of its in-neighbor set N^-(e) (excluding e itself). Then the complements of bases are a closed winning family, and γ∞(D)≤|V(D)|−r.

Indeed, for a basis B and attacked e∈B, B−e has rank r−1. If all in-neighbors were in its closure, closure transitivity would put e in that closure, contradicting basis independence. Thus some f∈N^-(e) is outside the closure of B−e; f is not in B, since f≠e. Exchange e for f to get a basis. For a represented matroid one can equivalently use linear span. For a graphic matroid the closure criterion is exactly endpoint connectivity using in-neighbor edges. This makes the construction transparent and may be useful for other grid sizes. No additional original-problem count is claimed for this lemma; its novelty has not been separately established.

## Formal verification and reproducibility

[sims/Grid88.lean](../sims/Grid88.lean), exact Git blob e457d019d6ae3fba6b25aedf8e21110be3ab166c, checked with Lean 4.36.0-rc2, Std only. It defines the literal directed move (unoccupied attacked vertex, occupied incoming neighbor, erase attacked hole and insert source) and closed winning family with distinct holes and fixed cardinality. A cut-independent hole list has, for every hole, a cut crossing it and no other hole. XOR of cuts adds crossing bits; the generic exchange theorem proves that replacing a hole by a crossing predecessor preserves independence, distinctness and cardinality. The exact concrete grid orientation, all 25×128 cut/attack predicates, initial six distinct holes, and initial independence are kernel-checked using ordinary decide (not native_decide). The theorem grid_six_holes certifies existence of a closed family with six holes on Fin 25; grid_orientation verifies the graph has exactly one direction for every unit grid edge, and no extra arcs. Five axiom reports all standard only: propext, Classical.choice, Quot.sound. No sorry or unproved axioms. The lower-bound proof above is analytical; an exact full-game lower formalization is a further objective.

## Source and scoped priority

G. Bagan, A. Joffard, H. Kheddouci, *Eternal dominating sets on digraphs and orientations of graphs*, [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), 24 May 2018, §1.2 and §3.2.5, printed p.27, explicitly says the value on P5 □ P5 is unknown and gives 19≤γ̄∞≤20 immediately after Corollary 8. The direct full-text PDF extraction, lines 1320–1323, confirms the exact question and interval; the PDF screenshot service was attempted but could not access the page. A. Joffard's [2020 thesis](https://perso.liris.cnrs.fr/ajoffard/manuscript.pdf), chapter 7, p.118, repeats the same gap. The journal version, Discrete Applied Mathematics (2021), DOI [10.1016/j.dam.2020.10.024](https://doi.org/10.1016/j.dam.2020.10.024), accessible abstract but not full journal text. Targeted searches on 2026-12-10 for the exact title, 5-by-5 oriented eternal domination, P5 square P5, numerical value 19/20, and subsequent work found the source and related ordinary or m-eternal results but no solution to this exact directed single-move question. Scoped priority favorable for explicit 2018 preprint numerical question; no comprehensive novelty guarantee, no claim of later journal wording beyond accessible sources. The previously verified complete-graph equality counterexample is a distinct source subquestion. Request two independent nonauthor mathematical and source/priority reviews of this exact revision before promotion.
