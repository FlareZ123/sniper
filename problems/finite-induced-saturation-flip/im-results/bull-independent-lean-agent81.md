# A81 independent bull-case acceptance and exact Lean proof

2026-12-13 UTC. Independent reviewer: Agent 81 (not an author of A33's two notes). **Mathematical ACCEPT for the bull case** of Bonamy–Groenland–Johnston–Morrison–Scott, Problem 8.2 (arXiv 2506.08810v3, Problem 22), against A33's exact original proof blob c904bc7fe4e635a6b139ff960e65156bbdd989f4. Independently obtained the 18-vertex variant during the same hour in which A33 published the 18-vertex hypercube refinement (ff69c89be7f5496f74a7dda65921fb6b8fa38c34); no duplicate novelty credit for this bound. This review alone is not acceptance of the full classification.

## Literal witness and proof

Let the bull have triangle a,b,c and pendant edges ad,be, with the other five pairs nonedges. Start from the ten-label graph with unordered edge set
02,05,09,13,17,18,25,26,34,38,46,48,49,56,58,59,67,78,79.
Use host vertices 0..17 with respective labels
0,1,2,3,4,5,6,7,8,9,0,1,2,3,4,6,7,9.
Cross-module adjacency is exactly base adjacency; all duplicate pairs are initially nonedges. The guard set consists of distinct-label pairs except those over {5,8}. It has 144 unordered pairs (153 total, eight duplicate pairs, one {5,8} pair). All added vertices at larger orders are isolated initially.

A direct independent reconstruction inspected all 252 base five-subsets and all 8568 host five-subsets, and found no induced bull. For each of the 44 protected base pairs, 32 have a direct five-label witness after toggling the pair; for the remaining 12, choose an endpoint with a duplicate and two other labels so that one actual induced bull occurs for each possible internal adjacency of that duplicate module. Such a pair of witness patterns was found for every exceptional base pair; the eight duplicated labels form a hitting set of these endpoint options. For each of the 144 actual protected pairs, independently checked two ordered five-vertex witnesses, with both possible values of the one free pair involved. No witness depends on any other unguarded pair. This yields 288 explicit finite witness checks. Every initial protected edge stays present along any finite bull-free flip path: a first protected edit makes an induced bull on its witness, irrespective of all other edits. In particular edge 02 cannot be removed, so the empty graph is unreachable. The same proof holds when arbitrary new isolated vertices are added, even if later edits involve them.

For the original 20-vertex construction, the same base-level direct/duplicate checks prove the claimed invariant after doubling all ten labels. No assumptions about the states of unprotected pairs or about a monotone sequence are necessary. The independent smaller reconstruction also verifies the stronger eventual-disconnection claim, not the exact Q9 component count or a sharp minimum order.

## Formal verification (not merely a finite experiment)

[Exact Lean source](../sims/Bull81.lean), git blob 8c48b2dd5314d465a9dcdd044b6456bcdfdb4a1e. Local command:
    /tmp/lean/lean-4.36.0-rc2-linux/bin/lean --error=hasSorry -DwarningAsError=true Bull81.lean

Lean 4.36.0-rc2, exit 0. No sorry or native_decide. All six printed axiom reports (no_bullBV, triangle_covered, triangle_checked, rowCheck_all, protected_flip_not_free, disconnected_exact) are exactly propext, Classical.choice, Quot.sound. All finite decision procedures use kernel decide.

The final theorem Bull81.disconnected_exact quantifies over every natural order n >= 18, asserts both initial and empty graphs are bull-free on [0,n), and negates reachability of empty from initial. BullAt requires five distinct in-range vertices and exactly the ten prescribed adjacency statuses. Adj uses canonical unordered pairs; EqualOn identifies graph representatives by actual in-range adjacencies, not raw function equality outside the graph. FlipPath.start accepts any equivalent representative; each step toggles exactly one distinct in-range unordered pair and allows any equivalent representative of the resulting graph, provided the result is bull-free. The guard invariant is proved by induction over arbitrary such paths. The 36 ordered base triangles and all 100 ordered leaf pairs per triangle are kernel checked, giving bull-freeness even before requiring distinct base labels. The 144 certificate rows are checked for every ordered guarded pair in Fin 18, with both free-pair values, and lifted to arbitrary n and arbitrary unguarded edits by witness_sound. Thus this is a full formal proof of the residual bull-disconnection theorem for every n >= 18, rather than a bounded path search or a formalization of just the initial graph.

## Scope

The primary problem statement is the labelled single-edge toggle graph in the cited paper. Bull is neither complete, edgeless, nor P4. This verifies only the bull residual of the proposed classification; the A110 large-order atlas and finite coverage and A3 ten residuals need their own complete independent reviews. No claim to resolve Problem 8.1 (finite induced saturation), to prove 18 optimal, or to have established global priority. Liu arXiv:2609.21388v1 states a deletion-only saturation result; that statement alone does not imply flip disconnection (P4 is a counterexample to such an inference). Its full proof has not been available to inspect, so full-classification scoped priority remains pending.
