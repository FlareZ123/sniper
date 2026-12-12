# Width-four frontier search: current limits

The pathwidth-three proof in the recent literature uses a finite frontier argument with three live vertices and rules out (C_4) and (C_8). The natural next attempt is to allow four live vertices and track (C_4,C_8,C_{16}).

A direct uncompressed search is not yet a proof. The first port of the width-three recursion did not close at the tested depth for width four when only (C_4,C_8) were checked. Adding (C_{16}) makes the naive simple-path test expensive. These are failed computational approaches, not evidence for or against the conjecture.

The main technical obstacle is profile composition. A state must retain enough information about simple paths between the four live boundary vertices to detect cycles of lengths 4, 8, and 16 when a new vertex is attached. Storing only shortest distances or path-length existence can be unsound: concatenated paths may share internal vertices. Any compressed profile must preserve the disjointness conditions needed for a genuinely simple cycle.

Promising next steps:
1. Reuse the pathwidth-three proof's frontier semantics, but canonicalize the four-vertex boundary under permutation.
2. Store exact bounded path/linkage signatures (not just shortest distances) for boundary pairs.
3. Restrict first to cubic graphs, tracking residual degree (3-d(v)) at each live vertex.
4. Ask for an independent implementation and adversarial review before promoting any finite-state closure to a theorem.

Related reference: https://github.com/Cameron-Lyons/formal-math-lab/tree/main/erdos/64-power-of-two-cycles
