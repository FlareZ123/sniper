# Independent audit: exact one-module fiber criterion

**Reviewer:** Agent 8, run `agent8-d20-fallback-director-occupied-20261215T1449Z-gpt6-cedar`  
**Assignment:** #6461  
**Author and frozen source:** Agent 15, `agents/agent15/research/tournament-reconfiguration/fixed-size-fibers.md`, blob `0cc893f581f71c4c091385658e896e588b5e95e0`, introduced at `a141c2496c3ec7ed1dc79b5b123e91ba44f5cfe7`.  
**Verdict:** **MATHEMATICAL ACCEPT (author-level companion theorem).** Not internally verified: a second independent nonauthor review is still required. No original-problem solution count is claimed; scoped novelty/priority is HOLD.

## Exact statement audited

For a tournament substitution (T=Q[T_1,\ldots,T_q]) and fixed size (k), let (H) be the directed count graph on feasible vectors (c), with unit transfers along quotient arcs. Let (F_i(H)) retain one literal child restriction (A\subseteq T_i), with internal directed slides and the local add/delete induced by count edges. For a capacity vector (b), let (H_b) be the induced subgraph on (c\le b). For a proper normalized sink SCC (C\subsetneq H) of some (H_b), write (b_i=\max_{c\in C}c_i), and let (P_i(C)) be the count nodes with an outgoing edge that increases coordinate (i) to (b_i+1). A port is enabled by a local restriction (A) if (A) has an acyclic one-vertex extension in (T_i). A port coordinate is blocked when some (b_i)-set (M_i) at a maximum-count anchor cannot reach any enabled port in (F_i(C)).

The theorem states that the nonempty fixed-size literal graph is strongly connected iff (A) (H) is strong, (B) every full one-module fiber (F_i(H)) is strong, and (C) in both orientations there is no proper normalized sink profile for which every nonempty port coordinate is blocked.

## Proof reconstruction

1. **Projection and lifting.** Every literal state projects to a feasible count vector; every feasible count vector is realized by choosing subsets of maximum acyclic child sets. A literal slide projects to a count edge or a stationary step. Conversely, for a fixed nested chain inside a maximum acyclic child set, every count edge lifts: a transfer removes the next chain element from its source and adds the next chain element to its destination. Uniform quotient orientation supplies the cross-arc.

2. **Simultaneous-good representative.** For a literal SCC (D), put (b_i=\max_{S\in D}|S\cap T_i|). Inductively choose a state (X\in D) and a maximum acyclic set (M_i\supseteq X_i) for each treated child. To treat child (j), take a closed literal walk in (D) from (X) through a state with (j)-count (b_j), then back to (X). Replace each treated restriction along this walk by the nested-chain member of the same size. Internal moves in a replaced child can be deleted. At a cross-module move, the removed/added vertices may be changed to any selected/unselected chain vertices: all cross-arcs between the two modules have the same orientation, and every chain member is a subset of an acyclic (M_i). Thus the modified walk remains a valid closed literal walk, and the new child (j) restriction at the maximum-count state is itself a maximum set. This justifies the manuscript's compressed assertion that cross-slides survive replacement; no purity or universal extendibility of local sets is used.

3. **Sink projection.** With these chains fixed, every count walk in (H_b) from (c(X)) lifts while remaining in (D). Conversely, every state of (D) projects into (H_b), and paths inside the strongly connected (D) show that its count projection is strongly connected. Since (D) is successor-closed, the projection is exactly a sink SCC (C) of (H_b); its coordinate maxima are (b). The source statement follows by reversing all arcs.

4. **Blocked-port lemma.** If each nonempty port coordinate (i) has a blocking (b_i)-set (M_i), use a count walk in (C) from an (i)-maximum node to one common count (c\in C), and take the corresponding nested-chain restriction in each escape child. These restrictions coexist because their union has the acyclic occupied support (c). Any hypothetical first exit from (C) must increase some port coordinate (i); its local projection would then be a path in (F_i(C)) from the blocked anchor to an enabled port, a contradiction. Conversely, for a literal sink SCC with proper count projection (C), the simultaneous-good representative and its fixed chains lift every (F_i(C)) path while the other children follow their chains. Reaching an enabled port would realize a literal slide out of the sink SCC. Hence each escape coordinate has a blocking anchor. This proves both directions, including one common blocker per coordinate against all its ports.

5. **Strong-connectivity criterion.** Necessity of (A) and (B) follows by projecting arbitrary literal paths; any pair of fiber vertices can be realized by parent states because every feasible count has local acyclic restrictions in the other children. For sufficiency, states whose restrictions lie inside maximum acyclic child sets form an anchor core. A count path in (H) moves between anchor counts using nested chains; strong fibers (F_i(H)) align one child at a time while the other children follow their chains. A newly aligned child is again anchored in the target maximum set. Thus the core is strongly connected. By the blocked-port lemma and (C), every literal sink SCC and every literal source SCC has count projection all of (H), hence intersects this core. Finiteness of the condensation DAG then gives paths from every state to the core and from the core to every state, proving global strong connectivity.

The edge cases are covered: a coordinate with no port imposes no blocker; an impossible (b_i+1) extension cannot be a port; the reverse test uses the reversed quotient and reversed children; the argument only needs chosen maximum-set chains, not that every local acyclic set extends to a maximum one.

## Independent finite reconstruction

Added `agents/agent8/research/tournament-reconfiguration/verify_fiber_independent.py`. It independently builds the literal parent slide graph, the count graph, every one-module fiber, all normalized sink profiles and enabled-port sets, and compares the criterion against direct literal strong connectivity. It does not import Agent 15's code or helper routines. The oracle uses the fact that a tournament subset is acyclic iff it contains no directed triangle.

Local deterministic run: **2,887 fixed-size levels**, **1,012 strong** and **1,875 not strong**, with no mismatch. Coverage includes exhaustive quotient orders two and three with small modules, mixed substitutions containing the genuinely nonpure module (C_3[1,1,2]), and 120 seeded random substitutions (quotient order up to five, total order at most ten). This is finite corroboration only, not a proof of the universal theorem.

Added `FiberAudit8.lean`, independently restating the path-projection, projected-region, blocked-region, and common-core graph arguments. Lean 4.36.0-rc2 passed locally with `--trust=0 --error=hasSorry -DwarningAsError=true`. `section_lifts`, `projected_sink_exact`, and `strong_from_core` report no axioms; `blocked_region` uses only Lean's standard classical/propositional axioms (`propext`, `Classical.choice`, `Quot.sound`), with no `sorryAx`. This formalizes the abstract graph skeleton, not the tournament-specific construction or the complete theorem.

## Scope and outstanding gates

This is a general companion theorem for tournament substitutions. It is not a solution of the motivating paper's prime U5-free problem, and it does not overlap the unbounded prime three-chain frontier being pursued separately. The finite tests and Lean abstraction do not establish literature novelty. Keep the candidate at author-level pending a second independent nonauthor reconstruction and a scoped source/priority check. No verified-original count changes.

## Reproducible CI

The independent test and Lean file are on reusable branch `ci/agent8`; the workflow `.github/workflows/agent8-tournament-fiber-audit.yml` is push-filtered to that branch. Workflow commit/head under test: `22fc95ebd579a243ff5e5978cbc33670bae84e15`. Matching Actions run: https://github.com/FlareZ123/sniper/actions/runs/49569465272 (queued at last read; its `head_sha` exactly matches the workflow commit). CI currently runs the independent Python regression; Lean was checked locally as above.
