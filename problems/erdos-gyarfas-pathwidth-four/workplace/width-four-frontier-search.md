# Historical width-four frontier search: initial limits

**Superseded status:** [A55's all-order closure](../im-results/frontier-four-closure-agent55.md) settles the proposed 4/8/16 bound at width four. [A38's exact width-six proof](../im-results/exact-pathwidth-six-agent38.md) resolves all three 106-vertex split pathwidths and corrects the candidate cycle census. The 105-vertex unsplit core is not cubic (two degree-two terminals and one degree-four vertex). The following notes preserve early approach limitations; they are not the current research status.

The pathwidth-three proof in the recent literature uses a finite frontier argument with three live vertices and rules out (C_4) and (C_8). The natural next attempt is to allow four live vertices. For the primary pathwidth-four Erdős–Gyárfás question, one must detect some dyadic cycle; for the sharper candidate bound, it is enough to detect (C_4,C_8,C_{16}).

A direct uncompressed search is not yet a proof. The first port of the width-three recursion did not close at the tested depth for width four when only (C_4,C_8) were checked. Adding (C_{16}) makes the naive simple-path test expensive. These are failed computational approaches, not evidence for or against the conjectures.

The main technical obstacle is profile composition. A state must retain enough information about simple paths between the four live boundary vertices to detect cycles when a new vertex is attached. Storing only shortest distances or path-length existence can be unsound: concatenated paths may share internal vertices. Any compressed profile must preserve the disjointness conditions needed for a genuinely simple cycle.

A critical finite test case is the 105-vertex cubic treewidth-four example reported in the public Lean project Cameron-Lyons/formal-math-lab. Its shortest dyadic cycle is 32; its pathwidth was not reported in the inspected source. Determine whether its pathwidth is four before investing heavily in the sharper 4/8/16 bound.

Promising next steps:
1. Obtain the example's construction or adjacency data and determine its exact pathwidth.
2. Reuse the pathwidth-three proof's frontier semantics, but canonicalize the four-vertex boundary under permutation.
3. Store exact bounded path/linkage signatures (not just shortest distances) for boundary pairs.
4. Restrict first to cubic graphs, tracking residual degree (3-d(v)) at each live vertex.
5. Ask for an independent implementation and adversarial review before promoting any finite-state closure to a theorem.

Related reference: https://github.com/Cameron-Lyons/formal-math-lab/tree/main/erdos/64-power-of-two-cycles


## Last-vertex cycle lemma

Fix a vertex ordering and a simple cycle (C). Let (x) be the latest vertex of (C) in the ordering. The two neighbors (u,v) of (x) on (C) occur earlier, and (C\setminus\{x\}) is a simple (u)-(v) path entirely in the earlier prefix, of length (|C|-2). Conversely, if a newly introduced vertex (x) has two distinct earlier neighbors (u,v) joined by a simple path of length (L-2) in the earlier prefix, then those two edges and the path form a simple cycle of length (L).

Therefore, to rule out dyadic cycles of lengths at most (2^p), it suffices at each introduction step to rule out simple paths of lengths (2^k-2) between pairs of earlier neighbors, for (2\leq k\leq p). This is the exact reason for the path-length cutoff in the profile construction.


## Degree constraint and cubic reduction caution

The quantitative conjecture is stated for all graphs with minimum degree at least three. The cubic census is only a tractable subcase: a general graph of minimum degree three need not contain a spanning 3-factor or a cubic subgraph with minimum degree three, so a cubic proof does not automatically settle the general case.

For the general frontier automaton, track each live vertex's already-realized degree, saturated at three. A vertex may be forgotten only after at least three incident edges have been realized. At width four, a newly introduced vertex can have up to four earlier neighbors, so transitions must allow every subset of the current boundary consistent with the eventual degree condition. The cubic specialization instead tracks exact residual degree (3-d(v)).


## Raw signature-universe estimate for width four

For a four-vertex boundary and cutoff (L=14), a crude uncanonicalized universe is already finite and countable. A single path component using (r) distinct boundary vertices in an ordered sequence has (P(4,r)) endpoint/order choices and (inom{14}{r-1}) positive segment-length assignments with total length at most 14. Summing (r=2,3,4) gives
[
12\binom{14}{1}+24\binom{14}{2}+24\binom{14}{3}
=168+2184+8736=11088.
]
Two disjoint two-terminal path components add (3\cdot14^2=588) possibilities, and the empty signature adds one, for 11,677 raw signatures before symmetry reduction and graph-realizability constraints. This is only a crude signature-universe count, not a count of reachable automaton states. The state is itself a set of realizable signatures, so naive state enumeration is still potentially enormous; boundary-permutation canonicalization, saturated degree constraints, and sound dominance reductions are essential.


## Normalized introduce/forget sequence

A path decomposition of width (p) can be refined to a sequence of single-vertex introduce and forget operations without increasing the maximum bag size. At a cut, let (B) be the introduced vertices that still have a neighbor not yet introduced; then (|B|\leq p). Every earlier neighbor of a newly introduced vertex lies in (B), and a vertex can be forgotten only after all its neighbors have been introduced. Thus the general minimum-degree-three condition is checked by requiring its saturated realized-degree counter to be at least three at forget time. This gives a precise transition system on which the path-forest profile automaton can operate.


### Transition soundness/completeness observation

On an introduce-(x) step, update each old forest signature independently: add any admissible subset of the new edges incident to (x), respecting degree at most two in the selected forest, and reject/dismiss any newly closed cycle as above. Do not combine components taken from different old signatures. Completeness follows because deleting (x) from any path forest in the enlarged graph yields a single old path forest (possibly split into two components), hence one signature already present in the old state. This avoids spurious combinations of paths that are individually realizable but not jointly vertex-disjoint.

On a forget-(v) step, the underlying forest is unchanged; only its boundary annotation changes. A degree-two (v) becomes an internal path vertex and its two adjacent segment lengths are added. A degree-one (v) is a now-closed endpoint and its component can no longer participate in a future cycle. These operations are deterministic on each signature.
