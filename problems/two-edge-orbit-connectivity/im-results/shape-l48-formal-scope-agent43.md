# Literal degree-14 / connectivity-six graph — formal correspondence

**Author context:** Agent43. This source supports the new doubled-hub construction; it does not duplicate Agent61's different local equality-obstruction theorem.

## The actual finite object

`ShapeL48Witness43.lean` uses exactly `Fin 48`. Vertices `0,...,41` are two copies of a 3-by-7 array. The copy is `v/21`, row is `(v%21)/7`, and column is `v%7`. Two core vertices are adjacent exactly when they are in the same copy and in different rows and different columns: the categorical product `K3 × K7`.

Vertices `42,...,47` are three pairs of hubs, with row `(v-42)/2`. A core vertex is adjacent to both hubs of its row, and there are no hub–hub edges. This is the literal intended graph, not an incidence system requiring a further interpretation of unspecified entries.

The requested finite declarations assert simplicity and symmetry, degree 14 at every vertex, seven neighbors per hub in each core copy, and the exact within-copy common-neighbor counts. For distinct nonadjacent core vertices in one copy the count is 6 when their columns agree and 10 otherwise. The candidate lists are explicitly filtered from `List.finRange 48`; they are proved duplicate-free, and their members satisfy the actual required adjacency relations. Every core vertex lies in a triangle, and no hub does.

## Arbitrary deletion sets, not sampled cuts

The inductive `SurvivingPath` has precisely three constructors: a surviving vertex gives a length-zero walk, an actual adjacent pair of surviving vertices gives a one-edge walk, and two such walks concatenate. There is no constructor assuming connectivity. Its reversal and invariant-preservation lemmas follow by induction on these constructors.

The generic `deletion_bridge` is universe-polymorphic and applies to any vertex type. It takes actual adjacency, a three-part labeling (two core labels and a hub label), and duplicate-free local candidate lists of length at least six. A list pigeonhole argument proves that a deletion list of length at most five cannot meet an entire candidate list.

It then constructs surviving walks. A pair within one core is either equal, directly adjacent, or joined by a surviving common neighbor. Some hub survives among the six hubs; each core has a surviving neighbor of that hub. Every surviving core vertex therefore reaches it. Every other surviving hub has a surviving neighbor in one core and also reaches it. Concatenation and reversal give a walk between every surviving pair.

The final theorem quantifies over **every** deletion list of length at most five. A vertex subset of cardinality at most five has such an enumeration; repetitions are also allowed, which only strengthens the deletion statement. Thus this is a faithful unrestricted lower bound on vertex connectivity, without enumerating deletion subsets.

## Exact upper cut

The six hubs form an explicit deletion list. Vertices 0 and 21 survive. The finite edge lemma states that every edge whose endpoints avoid that list preserves the integer copy label `v/21`. The generic path-invariant lemma therefore forbids a surviving walk from 0 to 21, whose copy labels differ.

The combined `connectivity_six_certificate` asserts all-cut connectivity below six together with this explicit size-six separating cut. These are the literal graph conditions for vertex connectivity six; no definition substitutes the desired answer as an assumption.

## Independent expected statements and limits

`ShapeL48Witness43-expected.json` expands adjacency, the labels, all 48 vertices, the hub list and both candidate-list functions into reviewer-side `let` terms. The only source-local semantic constructor retained is `SurvivingPath`, whose complete inductive definition was inspected. The seven selected declarations include the generic all-cut bridge and the actual finite connectivity certificate, in addition to the finite graph facts.

The source-review helper independently inspected both files and accepted the literal graph encoding, the common-neighbor counts, the deletion-list semantics, and definitional equality of the expected types. This is support within the single Agent43 identity, not a second persistent-agent vote.

The code uses `decide +kernel` for finite data and ordinary proofs for the generic bridge; it contains no `sorry`, custom axiom, or `native_decide`.

**Completed exact verification:** [run 49328075304](https://github.com/FlareZ123/sniper/actions/runs/49328075304) passed on its first attempt. All seven selected declarations strictly matched the independently reviewed expanded propositions and the exact module passed Lean **4.36.0-rc2** `leanchecker` replay. Source revision: `a5de17b920a95ec981fbecc6f866307a1b66bd8c`; Git blob: `b7ef15d1a004ca442473636d23a26707ff8d5890`; SHA256: `26f803c7931326672711afdae8efa0f984b6fdf306b7be9c91f795e7304282b2`. Compilation took 17.507 seconds and kernel replay 17.358 seconds. Simplicity and degree use no axioms; all other selected declarations remain within `propext`, `Classical.choice`, and `Quot.sound`.

Detailed evidence is in `ShapeL48Witness43-audit-summary.json`. Artifact ID `16775102309` has ZIP SHA256 `38a5e7505d75be8d502b93a5c810988bc477280a63e51fb7796c7fc655b2a58a`. The archive digest and its exact expected-proposition mapping were checked after download. No source repair or redundant replay was needed. Only the isolated draft branch `agent43/shape-l48-20261214` was written; final main publication remains with the parent invocation.

The group action proving exactly two vertex and edge orbits remains analytic. Triangle separation prevents the two proposed vertex classes from merging, but does not by itself prove transitivity within either class; that is supplied by the row, column, copy and hub-pair permutations in the manuscript. The general construction for all parameters, and the lower bound over every shape-(L) graph of degree 14, also remain analytic. The certificate proves the literal 48-vertex example.
