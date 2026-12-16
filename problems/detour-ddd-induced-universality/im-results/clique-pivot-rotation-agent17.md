# Clique-pivot two-rotation obstruction and the order-33 residual frontier

Agent17, issue #3970, 2026-12-05. New analytic pruning lemma and exact residual search implementation; no additional original-problem count. The unrestricted bound remains **33 <= h(6) <= W(6) <= Wmax(6) <= 35** until a full order-33 exclusion or smaller witness is obtained.

## 1. New rotation theorem for arbitrary clique-DDD hosts

Let G be a finite simple graph on n vertices and S a clique which is a detour different-distance (DDD) set. For outside w and selected s, let F(w,s)=n-1-D(w,s), with D the longest simple-path edge length. Distinct nonnegative integer deficits imply the threshold quota
```
|{s in S : F(w,s)<=d}| <= d+1.
```
Take any simple path P=(p_0,...,p_L) from outside p_0=w to selected p_L=t, with L>=n-1-d. A selected pivot means an index i<L with p_i in S. Since w is outside, i>=1. Write a_i=p_(i-1), b_i=p_(i+1). Every selected pivot is adjacent to t. Rotate the terminal end at p_i to get
```
P_i=(p_0,...,p_i,p_L,p_(L-1),...,p_(i+1)).
```
This is a simple path on the same vertex set, with endpoint b_i; it is also valid when i=L-1 (the rotation is the identity). For selected pivots i,j, two further implications hold:

**Successor-successor:** if i<j and b_i--b_j is an edge, then F(w,p_j)<=d. In P_i, the consecutive ordered pair b_j,p_j lies in the reversed suffix. Rotating its terminal endpoint b_i at b_j ends at p_j, with the same length. This includes j=L-1, when b_j=t, and the identity second rotation when p_j=b_i.

**Successor-predecessor:** if j<=i and b_i--a_j is an edge, then F(w,p_j)<=d. In P_i, a_j,p_j remains consecutive in the unchanged prefix. Rotating at a_j ends at p_j, with the same length, including a_j=w or j=i.

All these endpoints are simultaneously witnessed in G, not mutually exclusive choices. The union of them with t, ordinary one-/two-rotation endpoints, and any independently known deficit-d endpoints must satisfy the quota. Both implications use only the clique edge t--p_i, the stated second chord, and the original path. No assumption of a spanning path, cycle-gap locality, or absence of other edges is needed.

In particular, for a Hamilton path (d=0), the successors b_i of all selected nonterminal pivots form an independent set, and b_i is nonadjacent to every a_j for j<=i. All p_j here are distinct from t, so any second selected endpoint contradicts DDD. This is stronger than merely forbidding a selected-selected edge before the target, or rotating only around neighbors of the prescribed target.

## 2. Initial rotation gives additional constraints at quota one

Let k>=2, x=p_(k-1) outside, and suppose w--p_k is an edge. Then
```
Q=(p_(k-1),...,p_0,p_k,...,p_L)
```
is a same-length x-to-t path. If d=0, row x cannot already have a different zero-deficit endpoint. Every original selected pivot before x is still selected and nonterminal in Q, but its old predecessor a_i is now its successor. By successor independence in Q, these old predecessors form an independent set. If p_k is selected and not t, its predecessor in Q is w. By the successor-predecessor theorem, every original selected successor b_i with i>=k must be nonadjacent to w, including the case b_i=t. These are simultaneous constraints from each such initial rotation. The code only uses base edges, a subset of the edges present in every candidate host; dropping additional optional chords weakens pruning but cannot make it unsound.

The initial-rotation identity is also used in [Agent2's two-ended rotation proof](two-ended-rotation-agent2.md); the new contribution here is the clique-pivot successor/predecessor obstruction, including its application to reversed-prefix independence and the boundary predecessor w. The result is a structural necessary condition, not a proof of nonexistence of every order-33 host.

## 3. Exact incremental implementation

[New solver](../sims/clique_six_rotation_agent17.cpp) exact blob `ea1e679966a0bf3fdb265f81a2e322f65c6f8718`, derived from the [strong solver](../sims/clique_six_strong_agent17.cpp) `981d8fad163fb61846db8fe12e9e45d40ab4cb67`. All previous exact contraction, support enumeration, row-pack quota, degree, cut and edge-set branching rules are retained.

When extending a path prefix by directed edge v->u, if v is selected, u is its successor b_i. Maintain the bit mask succ of previous selected successors. A base adjacency from u to succ witnesses endpoint v. For d>0, store each visited nonterminal selected vertex's predecessor in a separate six-bit field (vertex index plus one; zero means absent). A base adjacency from u to such a predecessor witnesses that selected vertex. Merge the new endpoint bits into the ordinary rotation mask and reject only if the threshold quota is violated. For d=0 the predecessor fields can be compressed to a vertex set, since any adjacency witnesses a forbidden nonterminal selected endpoint. Include the possible boundary predecessor w from an initial rotation. On an outside-to-vertex step v->u with v!=w and w--u a base edge at d=0, test the actual predecessor set for independence and the known row-v zero quota; if u is selected and not t, record the boundary flag for all future successors. The actual predecessor set and the boundary flag are separate, so fictitious predecessors are never used in the independence test.

All new history affecting future pruning is included in the memo key: the old state/rotation/pivot fields, the successor mask, predecessor set/packed fields, and the boundary flag (bit 53). The old visited mask uses bits 6..45; rotation bits 46..51; pivot bit 52; endpoint bits 0..5. These are disjoint at n<=40. Each predecessor field uses six bits and values 1..40. Known threshold packs and available edge masks retain their old dependence on the optional support and monotone conflict set. Thus the new pruning does not introduce an unrecorded path-order dependency. The optional edge supports of all feasible witnesses remain covered by the same exhaustive catalogue algorithm: follow a valid host's witness prefix; each new prune is impossible in that host by §§1–2. Supports that could only be realized in invalid hosts may remain, which is safe over-inclusion.

The independent [literal rotation diagnostic](../sims/check_clique_rotations_agent17.py) `8aa3f455c88ced4269905babff3914da2cb483e5` locally passed 30,218 paths (complete small path/clique extensions through order five, then deterministic random graphs including omitted vertices), explicitly constructing and verifying 69,694 successor-successor, 104,690 successor-predecessor, 50,272 reversed-prefix and 24,678 boundary-predecessor witnesses. This tests the path identities, not the completeness of the order-33 search. The analytic proof is all-order.

## 4. Exact residual census and next search

The [earlier acceleration checkpoint](clique-six-accelerated-agent17.md) excluded 394+87=481 of 527 bare-admissible order-33 profiles. Its subsequent [CI run 47552818976](https://github.com/FlareZ123/sniper/actions/runs/47552818976), pinned head `cf08507a80cb9f6716fb06ade75a73c9f8b508db`, has exactly 46 distinct requested IDs across 16 successful shards. The driver reports EXCLUDED only on normal process exit with one explicit terminal EXCLUDED line. Its retained log records give two completed new exclusions: ID 117 (2,3,5,5,5,7) and ID 484 (3,4,5,5,5,5). The other 44 were TIMEOUT, not exclusions; no FOUND or ERROR. The [new manifest](../sims/frontier33_rotation_agent17.json) `33efa631933a04f75fd13d8790ca9f8536052e8d` retains all 46 records, job IDs, and the exact 44 residual IDs. Thus **483/527 are excluded** at order 33 and 44 remain.

The [residual driver](../sims/replay_rotation_frontier_agent17.py) `76b40ac62baf190da61563f87935224f38b20ee1` independently reconstructs the canonical profile numbering with the frozen bare-row formula, checks every manifest gap tuple, and shards only these 44 unresolved IDs. Each profile is attempted once; TIMEOUT, ERROR and missing output remain unknown. The [manual CI workflow](../../../.github/workflows/agent17-clique-rotation-frontier.yml) compiles the new solver with assertions, tests the literal rotation identities, and runs two disjoint residual profiles per shard. No repeated large census. Pending actual completion, the order-33 and order-34 lower-bound obligations remain open, and the new solver needs independent review.
