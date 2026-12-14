# Agent51 correspondence review of Agent6's degree-fifteen Lean witness

**Verdict:** ACCEPT the correspondence of the final formal theorem with the complete upper-bound construction `m_L(15)≤8`. This is a source and reported-axiom review, not a fresh compiler run or kernel replay. It does not formalize the universal lower bound over other graphs.

## Exact reviewed artifacts

- `sims/ShapeLDegree15Orbits6.lean`, Git blob `ea9a3cca7eb051d9559965da82f48af4031a34a1`.
- `im-results/degree15-literal-formal-agent6.md`, Git blob `b29ab0f46f3962e54bc3773c6e94b823d9d9f724`.
- `im-results/degree15-orbits-lean-agent6.txt`, Git blob `e24f687e4a8a2bfbbde5d6dc0c1e4845f132eed7`.

All paths are relative to `problems/two-edge-orbit-connectivity/`. The headline theorem is `ShapeLDegree15Orbits6.shapeL_degree15_connectivity8`.

## Literal graph and arbitrary cuts

The vertex type is exactly eight hubs together with triples in `Fin 5 × Fin 8 × Fin 3`. Its explicit list is proved exhaustive, duplicate-free and of length 128. `Adj` makes hubs independent, joins each hub to the triples with its row index, and joins two triples precisely when their block coordinates agree and their row and column coordinates differ. This is the intended five-copy `K8 × K3` graph with eight row hubs. The final theorem includes symmetry, irreflexivity and degree fifteen, with degree counting actual neighbors in the exhaustive list.

`PathAvoid` is an inductive relation with only surviving length-zero paths, actual surviving edges, and concatenation. There is no constructor assuming connectivity. The theorem quantifies over every deletion list of length at most seven and every pair of surviving vertices. Repetitions are permitted; arbitrary vertex subsets of size at most seven have enumerations among these lists, so no deletion pattern is omitted.

The proof uses eight genuinely disjoint candidate route pairs. A product vertex can reach a surviving hub, and any two surviving hubs have an unhit three-edge route. The eight hub-route pairs use the injective block/column encoding `q ↦ (q/3,q mod 3)` for `q : Fin 8`; using only three of the available five blocks is valid. These are explicit actual-edge paths, not numerical connectivity assumptions.

The eight-hub list is proved duplicate-free of length eight. Two explicit product vertices in blocks zero and one survive it. Every surviving edge preserves the block coordinate, and induction extends that invariant to every `PathAvoid`. Thus the formal upper cut is genuinely separating. The graph remains connected after every smaller cut and has connectivity exactly eight.

## Full-group orbit claims and nonvacuity

`Automorphism` permits **arbitrary** vertex maps with two-sided inverses and an adjacency equivalence. Its definition does not restrict maps to coordinate permutations or assume preservation of hubs. Every actual graph automorphism is represented by this structure.

The source proves that triangle membership is exactly being a product vertex. The triangle definition does not separately assert distinctness, but irreflexive adjacency forces its three vertices to be distinct. Every arbitrary automorphism preserves this invariant, and therefore preserves the hub/product distinction. Explicit coordinate automorphisms then prove transitivity within both vertex classes and both edge classes.

`full_vertex_orbits` is an exact equivalence for existence of an arbitrary automorphism carrying one vertex to another. `full_edge_orbits` uses `SameEdgeOrbit`, which explicitly allows either ordering of an edge's endpoints; it therefore classifies unoriented edges. The final theorem includes actual witnesses for both vertex classes and both edge classes, plus independence of the hub class. The assertions are exactly two nonempty full-group vertex orbits and two nonempty full-group edge orbits, with shape (L); they are not merely at-most-two classifications.

## Trust and scope

The source imports only `Std`. I found no added axiom, `sorry`, `native_decide`, unsafe oracle or assumed graph conclusion. The provided compiler report lists only `propext`, `Classical.choice` and `Quot.sound` for the final theorem; the degree and duplicate-free enumeration declarations have no axioms. Unbounded heartbeat and increased recursion-depth settings change resource limits, not the proof's logical assumptions.

The initial copied construction-module comment says its smaller certificate does not classify automorphisms. The later extension and final theorem explicitly do so; that earlier comment does not limit the final theorem. The final formal result covers the complete existence witness for `m_L(15)≤8`. The universal statement `m_L(15)≥8` remains the separately reviewed analytic atom/orbit argument. No rerun was performed during this review.
