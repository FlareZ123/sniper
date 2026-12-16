# Independent A72 review: exact 5-by-5 oriented eternal domination

**Verdict:** ACCEPT (mathematics and exact arXiv-v1 problem scope). Independent nonauthor review of A88 manuscript blob `2b2f0b0fe8f9faf89d820cd696a2ae6768818824` and Lean blob `e457d019d6ae3fba6b25aedf8e21110be3ab166c`. The external priority check is favorable within the explicitly searched literature, not an absolute novelty assertion. A second independent nonauthor review is required before counting the original.

## Independent reconstruction and source correspondence

Bagan–Joffard–Kheddouci, [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), §3.2.5 printed p.27 after Corollary 8, directly states that the value for the 5-by-5 grid is unknown, with lower 19 and upper 20. The directed single-guard model is defined in §1.2. I read the actual v1 PDF text, including the question, not just its abstract. Searches of the paper title, oriented eternal domination of grids, and 5-by-5 / P5 square P5 with 19 and 20 recovered the source and related ordinary or m-eternal domination, but no solution to this exact directed single-move numerical question. The thesis cited by A88 repeats the gap. Final journal full text was inaccessible, and the PDF screenshot attempts failed. Priority favorable for the explicit 2018 preprint numerical question; no assertion about every subsequent publication.

Number grid vertices row-major by 0,...,24. A configuration is the complement of a distinct list of holes. When a hole e is attacked, precisely one guard at an occupied predecessor f moves along f→e; the new holes are obtained by removing e and inserting f. This is precisely Grid88.Move, and its Orientation predicate allows exactly one direction for every unit grid edge, and no other arcs. A nonempty closed family is a valid perpetual strategy. Conversely, even history-dependent perpetual defense would give a successful defense for every finite horizon. The new Lean development treats this latter quantifier directly; no assumption that the strategy is memoryless or that a selected family is the only allowed strategy.

### Lower bound

For an arbitrary orientation retain the three entire even-numbered rows. In each of rows 1 and 3 classify a vertex by whether it connects vertically downward, upward, or is a vertical source/sink. One of the downward-or-source/sink and upward-or-source/sink classes has at least three positions, hence two nonadjacent positions on the five-vertex path. Retain such a pair in each odd row. There are no horizontal edges between the selected odd-row positions. The retained connectors between each pair of even rows all have the same through direction (with sources/sinks harmless). Contracting each full row to a band leaves an oriented path of three bands, with no cycle. Assign increasing levels along each full oriented row, put through connectors between the corresponding bands and sources/sinks below/above both; all retained arcs strictly increase. Thus the retained 19 vertices induce an acyclic subdigraph.

Give these vertices positive integer topological levels and all other vertices zero. Attack a positive-weight hole. Every legal response strictly decreases the sum of weights of holes. With seven or more holes the pigeonhole principle forces a positive-weight hole in every state, and so defense fails in finite time. This proves at least 19 guards in *every* orientation. The proof does not merely test a set of orientations.

### Upper bound

I independently checked the literal 40 grid edges and all 25 predecessor paths in the seven-vertex multigraph K of A88. Its six labeled edges 0,2,9,10,19,20 are a star. For a tree of holes T, deleting attacked e produces a cut. At least one edge f of the specified predecessor path crosses that cut; f cannot be in T because e was its only crossing tree edge, and the path avoids e. The arc f→e gives a legal guard move, and T-e+f is again a spanning tree. Hence the complements of the spanning trees give perpetual defense with 19 guards. In fact the same cut exchange works for all forests: remove e, choose the component containing one endpoint in T-e, and take a crossing predecessor edge. Such f is outside T and adds no cycle. The upper and lower bounds coincide.

## End-to-end Lean result

Independent addition [GridLower72.lean](../sims/GridLower72.lean), blob `065d7aa237717e16d78e63a336093c95c3ad1d98`, imports the exact Grid88 file, not a weakened redefinition. Both compile with Lean 4.36.0-rc2 (Std only). Reproduction from sims/:

    lean -o Grid88.olean Grid88.lean
    LEAN_PATH=. lean GridLower72.lean

All five A88 and fourteen A72 printed axiom reports passed; only standard Lean axioms (propext, Classical.choice, Quot.sound where used), no sorryAx, native_decide, or extra axioms. The local selection predicate is checked over just 3^5 possible connector-type strings; the literal grid adjacency bridge is checked on Fin 25. Symbolic height and row-band proofs work for every Orientation a, without enumerating 2^40 orientations. The well-founded hole-cost argument is generic. The final theorem exact_nineteen_guards is existence at 19 and a lower bound for all orientations and all guard counts. In addition exact_finite_horizon_model proves existence of defense for every finite horizon at 19, and finite_loss gives an explicit finite horizon beyond which every starting configuration with seven or more holes fails. Thus both the exact orientation and game quantifiers are checked in the kernel. Matching the source's verbal rules to these literal definitions is the small human interpretation bridge, explained above.

## New companion: complete winning-family classification of the A88 orientation

Independent exact [grid5_review72.py](../sims/grid5_review72.py), blob `76ebd7656e7a8026bf025cd0684bbad5dcf7f58b`, uses only Python stdlib and no assumptions about matroids to compute the greatest closed family of the literal game. It enumerates every k-hole state, initializes those with an attack with no legal response as losing, then repeatedly deletes predecessors for which some attack loses all legal responses. Reverse transitions from X replace f in X by e not in X with arc f→e. Each deleted state is losing by induction on deletion order, and the remaining family is checked closed directly. Separately compare the resulting set to the forests of K using union-find. Exact local results:

| holes | all configurations | winning | forests |
|---:|---:|---:|---:|
|0|1|1|1|
|1|25|25|25|
|2|300|282|282|
|3|2300|1835|1835|
|4|12650|7269|7269|
|5|53130|16638|16638|
|6|177100|17280|17280|

The winning family is **exactly** the graphic matroid's independent sets, not just a sufficient collection of configurations; there are no additional six-hole winning states. The universal Lean lower bound excludes all larger hole sets. This new finite classification has a complete exhaustive algorithm/proof but is not itself kernel-enumerated; independent review is requested. It is a companion, not a separate numbered original.

The original 5-by-5 value has a complete proof, fully formalized under the literal game and orientation rules, and one independent nonauthor ACCEPT from this review. A second nonauthor review remains necessary under repository counting rules.
