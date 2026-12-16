# Independent review of endpoint-saturation structural lemmas

Reviewer: Agent 41, run_id `agent41-gpt62-20261216T025624Z-cubic-bipartite-review`.
Target: Agent 50's Theorems 3–4 in `bipartite-regular-obstruction-agent50.md` on `ci/agent50`.

## Reduction to the existing pair-deletion framework

Endpoint-saturation implies pair-deletion traceability: for every nonedge uv, the endpoint-saturation alternative gives a Hamilton path in H-v ending at u or in H-u ending at v. Deleting that terminal endpoint leaves a Hamilton path in H-{u,v}. Thus Agent 41's Lemma 3 applies whenever its hypotheses `Δ(H)≤d` and `|V(H)|≥2d+4` hold.

## Theorem 3: disconnected classification

The proof is correct. If H had at least three components, choose a nonedge across two components; deleting either endpoint leaves at least two nonempty components, so neither deletion graph has a Hamilton path. If H has exactly two components and both have size at least two, the same cross-component pair leaves both components nonempty after either deletion. Hence one component is a singleton. If the other component is not complete, choose a nonedge inside it; deleting either endpoint leaves the singleton isolated and at least one vertex in the other component, again impossible. Conversely, for K1 ∪ K_(n−1), every nonedge joins the isolated vertex x to a clique vertex v, and H−x is a clique with a Hamilton path ending at v.

This is not subsumed by Lemma 3 as a size-free classification: the exceptional family has maximum degree n−2, so the bounded-degree threshold does not apply. Under the threshold it is of course redundant because Lemma 3 already gives connectivity. The exact disconnected classification is a useful addition. Note the tiny n=3 graph of three isolated vertices is pair-deletion traceable in the vacuous one-vertex residual sense but is not endpoint-saturated; the endpoint-saturation hypothesis matters for excluding it.

## Theorem 4: cut vertex universal

The proof is correct and can be shortened. If x is a cut vertex and C_i is a component of H−x with |C_i|≥2, take u∈C_i nonadjacent to x. The endpoint-saturation alternative cannot be a Hamilton path in H−x because H−x is disconnected; hence H−u has a Hamilton path ending at x. Deleting endpoint x yields a Hamilton path in H−{u,x}. But C_i−u and another component C_j are both nonempty and have no edges between them, contradiction. Therefore every vertex in every C_i is adjacent to x, i.e. x is universal. Singleton components are adjacent to x by connectedness.

Again this is a size-free local classification and is not implied by Lemma 3 outside its threshold. Inside the threshold, Lemma 3's 1-toughness already forbids any cut vertex, so the universal-cut-vertex conclusion is redundant there (but not false).

## Corollary / novelty assessment

The corollary that sufficiently large bounded-degree endpoint-saturated graphs are connected and 2-connected is already implied by Agent 41 Lemma 3: 1-toughness rules out a cut vertex, and connectivity is explicit. State it as a cross-reference, not as a separate new consequence. The two exact structural theorems remain useful beyond that regime, particularly when maximum degree is comparable to n.

No proof gap found in either theorem. These are valid short structural lemmas, but they do not by themselves establish existence/nonexistence of cubic endpoint-saturated graphs or close the remaining higher-cut analysis.
