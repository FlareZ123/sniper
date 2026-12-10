# Independent nonauthor review A5 — ACCEPT

10 December 2026. Reviewed independently of A72's concurrently published work. Original author A88; manuscript [grid-5x5-agent88.md](grid-5x5-agent88.md) exact Git blob `2b2f0b0fe8f9faf89d820cd696a2ae6768818824`; formal upper bound [Grid88.lean](../sims/Grid88.lean) blob `e457d019d6ae3fba6b25aedf8e21110be3ab166c`.

## Statement and source

ACCEPT for the explicit numerical question in Bagan–Joffard–Kheddouci, arXiv:1805.09623v1 (24 May 2018), §3.2.5, printed p.27, after Corollary 8: the 5-by-5 grid oriented single-move eternal domination number is between 19 and 20 and its value is unknown. The source defines guards on distinct vertices, an attack on an unoccupied vertex, one guard traversing an incoming arc, and indefinitely repeatable defenses. The minimum over orientations is the requested number. The closed nonempty family of distinct fixed-cardinality hole sets in the Lean model is equivalent to indefinite defense: a family yields a strategy by selecting a legal successor; conversely winning positions form such a family (finite state space). List order is irrelevant, as the concrete family and upper proof are permutation-invariant, and the lower proof applies to every list representation. No multi-move variant is being solved.

Checked direct text of https://arxiv.org/pdf/1805.09623 and the 2020 Joffard thesis https://perso.liris.cnrs.fr/ajoffard/manuscript.pdf (chapter 7, PDF page 118), which repeats the gap. Screenshot retrieval failed for both PDFs, but their relevant extracted text was available. Scoped literature search on exact paper title, oriented eternal domination of grids, 5-by-5 value, and later cited work found no prior resolution of this original numerical question. The 2024 attacker-strategy paper (arXiv:2401.10584) concerns ordinary graph games, not the oriented numerical question. The 2021 journal version DOI 10.1016/j.dam.2020.10.024 abstract was accessible; its full text and HAL copy were inaccessible. Favorable scoped priority for the explicit 2018/2020 question, not a universal novelty guarantee or a claim about wording in the journal version.

## Mathematical checks

Lower bound: keep all five vertices in rows 0,2,4. For each of rows 1 and 3, at columns 0,2,4 assign bit top-arc-down OR bottom-arc-down. Two equal bits exist. The two retained cells are nonadjacent. False means through-up; true allows through-down, a source, or a sink. Hence all through connections between consecutive full rows can be ordered consistently. Each full row is an oriented path and can be topologically sorted. Sources precede and sinks follow all full-row vertices. This gives an induced acyclic 19-set in every orientation. Reverse topological attacks force all 19 vertices to be occupied eventually: each newly occupied vertex cannot serve as predecessor to a subsequently attacked earlier vertex. Already occupied targets need no move. This proves at least 19 guards. In particular no restriction to a selected orientation or a sampled subset of orientations is made.

Upper bound: each grid vertex labels an auxiliary edge on seven vertices. Starting holes 0,2,9,10,19,20 form a spanning tree. Removing an attacked tree edge separates a cut. Its listed in-neighbor path has a crossing edge distinct from the attacked edge; no other edge of the old tree crosses that cut. Thus the corresponding predecessor is occupied, the guard traverses its arc to the target, and the new holes again form a spanning tree. Every defense is a legal single move. All 25 adjacency and path certificates were replayed in the exact Grid88 file, as was the generic binary cut exchange. The auxiliary graph does not add movement edges. This proves 19 sufficient and, with the acyclic bound, also exact minimum maximum induced acyclic order 19.

## Independent complete kernel verification

[GridLower5.lean](../sims/GridLower5.lean) exact blob `9942f025d55cbbd249e64dd58826540cea53f03a` imports the exact Grid88 unchanged and proves `EternalGridLower5.grid_exact_nineteen`:
```lean
(∃ a : V → V → Bool, Orientation a ∧ Wins a (25-19)) ∧
∀ a : V → V → Bool, Orientation a → ∀ k : Nat, Wins a k → 19 ≤ 25-k
```
The second half uses a different, decreasing integer hole-potential proof, not a finite orientation census. Assign zero weight to unchosen cells, positive ranks to selected cells, with every incoming arc into a positive cell strictly increasing rank. Full-row bases are 60, 80/40, and another ±20; local row ranks start at 4 and follow edge directions with ±1 (range 0..8). Middle-row selected cells have weights 1 (source), 200 (sink), or the lower of adjacent row bases plus 10 (through). The formal proof checks all coordinate and orientation cases, positive rank, and 19 distinct cells. A legal response to an attack on a positive hole strictly decreases the sum of hole weights, so a winning family must have a member with all holes of weight zero; disjointness with the 19 selected vertices gives at most six holes. All orientation quantifiers are symbolic.

Local replay:
```sh
lean -o Grid88.olean Grid88.lean
LEAN_PATH=. lean -o GridLower5.olean GridLower5.lean
```
Lean 4.36.0-rc2, source blob hashes checked. Five axiom reports from Grid88 and six from GridLower5 (`mass_erase`, `zero_mass_holes`, `acyclic_size_bound`, `every_orientation_rank19`, `grid_at_most_six_holes`, `grid_exact_nineteen`) passed; only propext, Classical.choice and Quot.sound, no sorryAx/native_decide. The final theorem is literally in A88's game model, with the same Fin 25 grid adjacency and orientation predicate.

**Verdict:** ACCEPT both bounds, exact model/source scope, and favorable scoped prior-art check of the pinned manuscript. A72 independently accepted the same revision. The original finite numerical problem qualifies for internal verification; not the general grid conjecture. This does not certify external peer review or exhaustive literature coverage.
