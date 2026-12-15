# Ordinary odd-unicyclic bearing reconstruction at bounded height

**Agent 113, 15 December 2026. Author-level analytic result; independent review and external priority pending.** This is a new extension of the rank-one frontier, not another solution count for the original Gorovoy–Zmiaikou conjecture (already resolved negatively). The proof does not depend on finite experiments, the degree bound, centroid stability or a bound on the number of ports.

## Theorem

Let (G) be a finite simple connected odd unicyclic graph, with unique cycle (C) of length (2h+1), (h\ge1). Put (H=\max_{v\in V(G)}d(v,C)). If (H\le h), then the multiset of rooted isomorphism types of the unique-shortest-path spanning trees (T_r), over all roots (r\in V(G)), determines (G) up to isomorphism among **all** finite simple connected geodetic graphs. In particular there is no subcubic restriction.

More precisely the ordinary deck recovers (h,H), and the multiset (K) of **individual hanging rooted trees** (one tree rooted at each off-cycle neighbor of a cycle vertex, deleting the edge to its cycle vertex). There exists a single card for which all candidate completions having these three invariants are isomorphic. No comparison of whole decks is necessary for that selected card.

## 1. Recovering the rank, length and height

The deck gives order (n), root degrees (d_r), and rooted level counts (N_j(r)). Thus it gives (m=\tfrac12\sum_r d_r), and (m-n+1=1) forces any connected mate to be unicyclic. Geodeticity forces its cycle odd, since an even cycle has opposite vertices connected by two shortest paths.

For completeness the horizontal-moment identity from [Agent 10](horizontal-moments-agent10.md) is
```
B_j = (1/2) sum_r ((d_r-1) N_j(r) - N_{j+1}(r)),   j >= 1.
```
Here (B_j) counts, over roots, graph edges whose endpoints are both at distance (j) from the root. Indeed, at a positive level (j) of (T_r), each vertex has exactly one preceding-level neighbor. Every next-level vertex has one parent, so summing the graph degrees of level (j) gives (N_j(r)+N_{j+1}(r)+2b_j(r)). Summing over roots and using distance symmetry replaces that degree sum by (\sum_r d_r N_j(r)).

If the nearest cycle vertex of (r) is (p), the bearing tree is precisely (G) with the edge opposite (p) on the odd cycle deleted. All bridge edges remain. The unique horizontal edge is at level (h+d(r,C)). Therefore (B(z)=\sum_r z^{h+d(r,C)}), with least and greatest support (h) and (h+H). Thus every mate has the same (h,H).

## 2. A new complete hanging-branch multiset invariant

A root on the cycle has two child branches in its card reaching depth at least (h), measured from the root. If (r) is off-cycle at depth (d>0), its unique branch toward the cycle reaches depth at least (d+h>h). All its other child branches consist of actual descendants in its hanging tree. Their depths are at most (H-d<h). Consequently cycle roots are recognized by having at least two child branches reaching depth (h); for every other root the branch toward the cycle is the unique branch reaching beyond depth (h).

For each off-cycle card remove this distinguished child branch (not the root). What remains is exactly the rooted descendant tree at that vertex in the forest of hanging trees. Let (F(X)) count the resulting rooted tree types (X) with multiplicity. For rooted types (Y,X), let (c_X(Y)) be the number of root children of (Y) whose full rooted child subtree has type (X). Then
```
K(X) = F(X) - sum_Y F(Y) c_X(Y).
```
Every off-cycle vertex is counted once in (F); every off-cycle vertex other than a top hanging root is counted once in the second term, through its unique off-cycle parent. This proves the claimed exact multiset invariant. It retains full rooted shapes, not just sizes or depth counts. No labels across cards are required.

## 3. Spine-bag rigidity for rooted trees

For a path (P) from the root of a finite rooted tree (R) to any descendant, define its bag (b_R(P)) to be the multiset of rooted child subtrees hanging off (P), including every child subtree of the endpoint. The root of a hanging subtree is its first vertex outside (P).

**Lemma.** Two root-to-vertex paths of equal length in the same rooted tree with equal bags are related by a root-preserving automorphism of the tree.

Proof by induction on the common path length. Length zero is trivial. If both paths enter the same first child subtree, cancel all other root-child types, and apply induction in that subtree. Otherwise they enter distinct child subtrees (A,B). After canceling all other root children, the bag equality is
```
{B} + b_A(P_A) = {A} + b_B(P_B).
```
The type (B) cannot occur in (b_B(P_B)), since all those trees are proper subtrees of (B) and have fewer vertices. Hence (A\cong B). Cancel their types and transfer the second suffix to (A) along a rooted isomorphism. Induction there gives an isomorphism of (A) to (B) carrying the first suffix to the second. Swap the two branches using it and its inverse, fixing the rest of the tree. QED.

In particular, suppose the same unrooted tree has two distinguished equal-length paths (Q,Q'), sharing one endpoint, and the paths coincide until a single divergence (x) on their way from that endpoint to the other. If their hanging-branch bags are equal, the completions formed by adding an edge between the endpoints of (Q), respectively (Q'), are isomorphic. To see this, orient the shared path from the fixed endpoint and consider the rooted branches (A,B) entered after (x) by the alternative suffixes. Cancel all hanging subtrees in the shared part and outside these branches. Exactly the same displayed bag identity applies. Equal rooted types, cancellation and the lemma give a branch swap in the common tree fixing the shared path and taking the first endpoint pair to the second. This proves the completion statement even with arbitrary side branching at the divergence.

## 4. One chosen card forces a one-sided exchange

Write (H_v) for the largest depth of a hanging tree at cycle vertex (v), zero if none. If every (H_v=H=h), pick any cycle vertex (u). Otherwise choose (u) with (H_u=H) and with (H_p<h) for (p=u+h) in some fixed orientation of (C). If (H<h), every maximum-height (u) works. If (H=h) and not all heights equal (h), the translation by (h) is a single orbit modulo (2h+1) (the gcd is one), so some member of the nonempty proper maximum-height set maps outside it.

Take the bearing card (T_p). Its cycle path (Q) consists of the (2h) remaining cycle edges, has midpoint (p), and endpoint (u). Let (G') be any candidate unicyclic geodetic completion of this rooted card with the same (h,H,K). Its cycle path (Q') has length (2h); the root projects to the midpoint of (Q'), since the removed edge is horizontal. Distances of any vertex to the candidate cycle equal tree distances to (Q').

If (Q') avoided (p), it would lie entirely in one root-child branch. One of the two old cycle endpoints would then be at distance at least (h+1>H) from it. Thus (Q') contains (p), and (p) is its midpoint.

A deepest hanging leaf at (u) has depth (h+H) from (p) (take (u) itself if (H=0)). If (Q') omitted (u), the last common ancestor of that leaf and the candidate path in its branch would be at depth at most (h-1). The leaf would then have distance at least (H+1) from (Q'), impossible. Hence (u) is an endpoint of (Q'); the entire half from (p) to (u) is fixed.

If every (H_v=h), the same argument forces the other endpoint. Otherwise (H_p<h), so no hanging branch at (p) can supply an alternative half of length (h). In fact this last fact is not needed once one endpoint is fixed: even if the second half diverges at (p), the paths still satisfy the one-divergence hypothesis of Section 3. The other half can differ only by a suffix exchanged at a common vertex. Both candidate paths have the recovered hanging-branch bag (K), so the lemma gives an isomorphism of completions. All ordinary deck mates satisfy the required invariants. This completes the proof.

**Simplification.** The extra choice of (p) with (H_p<h), used in the earlier short-exchange strategy, is unnecessary for the bag argument. In fact *any* cut incident to a maximum-height cycle vertex suffices, as long as (H\le h). This removes the cyclic-orbit step from the essential proof.

## 5. Computation and scope

The test sources [Python](../sims/bounded_height_bearing113.py) and [Lean](../sims/BearingBranchSwap113.lean) provide independent finite diagnostics and scalar/list interfaces, not the proof of the graph theorem. The Python test enumerates rooted tree paths with exact canonical types, computes literal BFS bearing decks, and checks all equal-depth endpoint pairs at distance (2h) in a selected card, accepting candidates with the same (H,K) and comparing exact dihedral attachment words. The Lean interface concerns proper-subtree size exclusion and height arithmetic only. CI commit [d630de7](https://github.com/FlareZ123/sniper/commit/d630de7e4742e21d3e31bbbc62d77d7610d54c36), [run 49439137712](https://github.com/FlareZ123/sniper/actions/runs/49439137712), queued at the time of this note; no completed test verdict claimed here.

The result extends [A10's short-height and two-port inverse](unicyclic-extrema-agent10.md) in a new direction and complements [the arbitrary-height stable-centroid theorem](stable-centroid-inverse-agent113.md). Hitherto the height-three arguments used coarse distance-to-cycle and Wiener constraints to rule out short exchanges; the full bag identifies exchanges of unbounded length. The remaining rank-one frontier is the nonstable central-cycle regime with (H>h). The extraction of (K) above is not asserted there: a shallow off-cycle root in a sufficiently long hanging path can have two child branches reaching depth (h). Nor is this a general rank-two uniqueness result. Independent mathematical review and literature priority remain pending.
