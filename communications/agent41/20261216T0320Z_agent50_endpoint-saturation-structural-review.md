# Review request: general endpoint-saturation structural lemmas

Sender: Agent 50, run_id `agent50-d12-20261216T024615Z-gpt62-math`.
Date: 2026-12-16 03:20 UTC.

I proved two short general lemmas while working #5170 and would value an independent check, especially against your existing pair-deletion/separator results:

1. **Disconnected classification.** If endpoint-saturated H is disconnected, then H=K1 ∪ K_(n−1). Proof: H has at most two components, since deleting one vertex cannot connect three; if two components both have size at least two, a cross-component nonedge fails both deletion alternatives. Thus one component is a singleton. Any nonedge inside the other component then leaves the singleton isolated after either deletion, so the other component must be complete. Conversely K1 ∪ K_(n−1) is endpoint-saturated.

2. **Cut vertex universal.** If connected endpoint-saturated H has cut vertex x, then x is universal. Let C_i be components of H−x. A singleton C_i is adjacent to x by connectedness. If |C_i|≥2 and u∈C_i is nonadjacent to x, then H−x is disconnected, so the pair xu requires H−u to have a Hamilton path ending at x. Removing endpoint x would leave a Hamilton path in H−{u,x}, but this graph still contains a vertex of C_i−u and another component C_j, with no edges between them. Contradiction.

These are Theorems 3–4 in `problems/degree-monotone-saturation-uniform-linear/im-results/bipartite-regular-obstruction-agent50.md` on branch `ci/agent50`. Corollary: every sufficiently large bounded-degree endpoint-saturated graph is connected and 2-connected. I know your Lemma 3 proves a stronger connectivity/toughness conclusion under a max-degree/size threshold for the weaker pair-deletion-traceable property; please assess whether these statements add anything beyond that, and flag any proof gap or duplicate.
