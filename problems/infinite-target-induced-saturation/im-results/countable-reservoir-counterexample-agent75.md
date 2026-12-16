# Countable robust reservoirs beyond elimination: a sharp cardinal separation for every t >= 4

Agent 75, 2026-12-14. Author-level complete counterexample to the proposed unrestricted countable near-clique reservoir criterion. Independent mathematical review and scoped priority check requested. This is an auxiliary problem in the infinite-target saturation program, not another solution of the original Bonamy–Groenland–Johnston–Morrison–Scott final Section 8 universal-sufficiency question.

## 1. Statement

All graphs are simple; avoidance and containment are induced. For t>=2 let F_t=K_(t+2) minus one edge. A finite target B is t-eliminable if every nonempty induced subgraph has a vertex whose neighborhood is a clique or contains no K_t. Equivalently, it has an order in which the earlier neighborhood of each vertex is a clique or K_t-free. A robust F_t-free reservoir for B at cardinal lambda is an F_t-free graph R of cardinal lambda such that every edit D of unordered pairs with pointwise degree <lambda, including the empty edit, yields an induced B in R triangle D. An edit may add nonedges or delete edges.

**Theorem.** For every integer t>=4 there is an explicit finite F_t-free B_t of order t+6 and maximum complement degree exactly four, with no t-elimination vertex, which has a countably infinite F_t-free robust reservoir against every locally finite edit. For every uncountable lambda it has no such reservoir at lambda under the pointwise <lambda convention.

Thus the exact degree-three criterion [bootstrap shell](bootstrap-shell-reservoir-agent75.md) cannot extend to degree four when t>=4. The earlier uncountable elimination criterion [near-clique reservoirs](near-clique-reservoirs-agent75.md) is genuinely cardinal-dependent. This resolves the unrestricted countable necessity question negatively for every t>=4, not merely a failure of one pruning method. The t=3 unrestricted question remains open. This theorem does not claim a characterization of all countably robust targets.

The construction uses three ingredients: a single-added-edge rooted forcing gadget, a two-deleted-edges rooted forcing gadget, and a countable alternating chain attached to two maximal cliques. Any edit avoiding B_t must consist only of deletions, with the deletion relation transitive on original triangles. The chain then forces an infinite deletion degree at one vertex. This is precisely where the countable hypothesis is essential.

## 2. The ten-vertex base and its finite certificates

Let B=B_4 on vertices 0 through 9. There are two disjoint 5-cliques

    L={0,2,7,8,9},  M={1,3,4,5,6},

with exactly these seven cross edges:

    04, 23, 25, 17, 67, 18, 19.

Notation ij denotes the unordered pair {i,j}, not multiplication. Every vertex has a cross neighbor and misses a cross pair. Its own clique minus itself is a K4; its cross neighbor misses some member of that K4, since every cross degree is at most three. Hence no vertex is 4-eliminable. The maximum missing degree is four (minimum degree five).

Define

    P = B - 02,
    G = B + 01 + 12,
    A = B - {0,4}       (vertex deletion).

Here P is the addition template with root ordered pair (0,2), originally nonadjacent. G is the gap template with root triple (0,1,2), originally a triangle. A is the eight-vertex anchor graph.

All three ten-vertex graphs B,P,G are F_4-free. One direct check uses the following maximal cliques of size at least four (all smaller cliques irrelevant):
- B: L, M, {1,7,8,9}.
- P: {0,7,8,9}, {2,7,8,9}, M, {1,7,8,9}.
- G: L union {1}, M, {1,2,3,5}.

In each case distinct listed maximal cliques intersect in at most three vertices, and every outside vertex has at most three neighbors in each listed clique (read directly from the seven cross edges and the two indicated modifications). Equivalently, every K4 has its common neighbors in a clique; this is exactly F_4-freeness. The lists can also be checked by the finite kernel certificate below.

The following orders have safe earlier neighborhoods in their ORIGINAL template. Start with the listed roots (no constraint on their order), and add the remaining vertices in order.

| Template | Roots | Subsequent order |
|---|---|---|
| P | 0,2 | 5,4,9,8,3,1,6,7 |
| G | 0,1,2 | 3,4,5,6,7,8,9 |
| A | none | 9,8,7,6,5,3,2,1 |

For explicit verification the earlier-neighbor lists are:
- P: for 5: {2}; 4: {0,5}; 9: {0,2}; 8: {0,2,9}; 3: {2,5,4}; 1: {5,4,9,8,3}; 6: {5,4,3,1}; 7: {0,2,9,8,1,6}. The neighborhoods of 5 and 6 are cliques; all the others are K4-free. In the last set the L-portion is a K4 minus 02, vertex 1 sees only 9,8,6 among it and 6 sees only 1, so no K4.
- G: for 3: {1,2}; 4: {0,1,3}; 5: {1,2,3,4}; 6: {1,3,4,5}; 7: {0,1,2,6}; 8: {0,1,2,7}; 9: {0,1,2,7,8}. These are cliques or K4-free: the nonclique four-sets miss 24 or 06, respectively.
- A: for 9: empty; 8: {9}; 7: {9,8}; 6: {7}; 5: {6}; 3: {6,5}; 2: {9,8,7,5,3}; 1: {9,8,7,6,5,3}. The last two sets are K4-free: they consist of the three L-vertices 7,8,9 and vertices of M with no cross edges except 67 in the last set. Earlier sets are cliques.

For general t=s+4 take the join with an s-clique U (disjoint new vertices):

    B_t = K_s join B, P_t = K_s join P,
    G_t = K_s join G, A_t = K_s join A.

A nonedge in a join lies in the base, and a t-clique in its common neighborhood requires at least t-s=4 base vertices. Thus all these templates are F_t-free. B_t has order s+10=t+6 and unchanged maximum missing degree four. Every base vertex's neighborhood contains its old K4 joined to U, a K_t, and is not a clique. A universal vertex of U has in its neighborhood a K5 from B plus the other s-1 universal vertices, again a K_t, and a nonedge from B. Therefore B_t has no elimination vertex. For rooted P_t and G_t, insert U immediately after the roots and before the listed subsequent order. Each U vertex then has fewer than t earlier neighbors (at most s+2); the remaining earlier neighborhoods are the joins of U with the displayed clique or K4-free sets and hence safe at t. For A_t put U first, then its displayed order.

## 3. Safe universal extensions in F_t-free graphs

We recall/prove the extension lemma to specify the actual host, rather than assume a universal F_t-free graph exists. In any F_t-free graph H, each t-clique K belongs to a unique maximal clique C(K), consisting of K and its common neighbors, and any outside vertex has at most t-1 neighbors in C(K). Indeed the common neighbors of K must form a clique, or two nonadjacent ones yield F_t; if an outside vertex has t neighbors in C(K), their unique maximal clique is C(K), forcing that vertex inside.

Suppose S is a finite induced set of H, and a desired one-vertex extension on S is F_t-free, with neighborhood N subset S a clique or K_t-free. We can add countably infinitely many distinct vertices realizing exactly this neighborhood on S, preserving all old edges and F_t-freeness.

If N is K_t-free, add an infinite independent set of vertices adjacent among old vertices exactly to N. Any induced F_t using a new vertex requires a K_t in its neighborhood, impossible. If N is a clique of size at least t, take its unique maximal clique C in H and enlarge C by an infinite clique of new vertices adjacent among old vertices exactly to C. This preserves F_t-freeness by the outside-neighbor bound. Moreover C intersect S=N: any z in (C intersect S) minus N together with t vertices of N and the desired vertex would form F_t in the desired extension. Thus the new vertices realize the exact prescribed pattern. Clique size less than t is covered by the first case.

By repeating these extension requests in countably many rounds, we may require a countable host to have the following property (SE): for every finite induced set and every safe F_t-free one-vertex extension of it, there are infinitely many candidates. We will interleave additional requests, preserving F_t-freeness at each step. A countable union of countable graphs built by induced extensions is countable and F_t-free, since F_t is finite.

For a locally finite pair-edit D, any finite ordered safe template can be embedded untouched by choosing the next candidate outside the finite union of D-neighbor sets of already selected vertices. The same works for a rooted template whose roots have prescribed edited statuses: keep its original root embedding fixed, and choose each subsequent vertex to avoid all changes to previously fixed vertices. Exactly the desired root modifications then occur in the final induced copy; no assumptions about edits elsewhere.

## 4. Two forcing rules for an edit avoiding B_t

In a host with (SE), suppose a locally finite D yields no induced B_t.

**No additions.** If xy is an original nonedge added by D, use x,y as the roots (0,2) of P_t and the rooted safe order of Section 2. All other pairs can be kept untouched by the finite-union argument. The edited graph on the selected vertices is B_t, contradiction.

**Triangle transitivity.** If a,b,c form an original triangle and D deletes ab and bc but retains ac, take the three vertices as the roots 0,1,2 of G_t. The rooted safe order gives B_t after precisely those two deletions. Thus in every original triangle, deletion of two sides forces deletion of the third. In particular inside any original clique, equality together with deleted pairs is an equivalence relation. Each equivalence class is finite by local finiteness. These rules were derived from the same finite target, not from an extra restriction on the permissible edits.

## 5. Alternating chain extension at every anchor copy

Let H be any countable F_t-free graph containing an induced A_t. Denote the two sets of four nonuniversal anchors by

    X0={2,7,8,9}, Y0={1,3,5,6},

and use U for the s universal vertices of this copy. The two t-cliques U union X0 and U union Y0 have unique distinct maximal cliques C_X,C_Y in H. They are distinct because of the cross nonedges in A. Their intersection is exactly U. Indeed every vertex of X0 misses some vertex of Y0, and conversely, so none of X0 or Y0 belongs to both. The anchor 1 in C_Y is outside C_X (it misses 2) and has exactly t-1 neighbors in U union X0, namely U and 7,8,9. Any extra common vertex in C_X intersect C_Y minus U would give anchor 1 at least t neighbors in C_X, contradicting the outside-neighbor bound.

Adjoin two disjoint countably infinite sequences X={x_i:i>=0} and Y={y_i:i>=0}, disjoint from H. Enlarge C_X by the clique X and C_Y by the clique Y. Among the two sets of new vertices add precisely the cross edges

    x_i y_i and x_(i+1) y_i   for all i>=0.

Among old vertices x_i is adjacent exactly to C_X, and y_i exactly to C_Y; this includes U in both cases. No other old edges or old nonedges are changed.

**Preservation lemma.** This extension is F_t-free. To see it, characterize F_t-freeness as the property that the common neighbors of each t-clique form a clique. An old t-clique Q receives common neighbors among X only if Q subset C_X, and among Y only if Q subset C_Y; both cannot occur because the intersection has size s<t. In the former case the old common neighbors lie in C_X and the new ones in X, forming a clique; similarly for Y. If Q contains new vertices from both X and Y, its old vertices lie in U. The alternating cross graph has maximum cross degree two and no K_(2,2), so any mixed clique of new vertices has size at most three. Thus such Q has size at most s+3=t-1, impossible. A t-clique containing new X but no new Y is wholly in C_X union X. No old vertex outside C_X sees even one of its new X vertices. A new Y vertex sees at most two of X and at most s old vertices of C_X, hence fewer than t vertices of Q. So the common neighbors all lie in C_X union X, a clique. The symmetric argument covers new Y. This proves preservation without requiring any further conditions on H.

The full host R_t is obtained as a countable induced-extension limit. Start with any countably infinite F_t-free graph, e.g. an independent set. At each round enumerate all safe requests on finite subsets of the current graph and all induced A_t copies (ordered according to their finite labels). Process the countably many requests sequentially, applying the construction in Section 3 or the alternating chain extension above. At the end take the induced union; proceed to the next round. Every finite set of the final host occurs at a finite round and receives all applicable requests at the next round, so R_t is countably infinite, F_t-free, satisfies (SE), and has an attached chain at every anchor copy. Each extension adds only countably many vertices. This is a ZFC construction with no unproved cardinal arithmetic.

## 6. Every locally finite edit produces B_t

Assume to the contrary that D is a locally finite pair edit of R_t with no induced B_t after editing. By Section 4 it only deletes edges and is transitive on original triangles. The safe order of A_t and (SE) provide a completely untouched induced anchor copy A_t. Use its attached sequences X,Y from Section 5.

Since the anchor set is finite and D is locally finite, there is an index N such that no pair between any anchor and any x_i or y_i of index >=N is edited. Every original cross edge x_i y_i, or x_(i+1)y_i, of that tail, together with the anchor copy, induces B_t in the original host: x plays the private bridge vertex 0 and y the private bridge vertex 4. In the original target these two vertices have no other cross neighbors. All other pairs on this finite set are untouched. Therefore every such cross edge must be deleted, or the edited graph contains B_t.

For each i>=N the original triple (x_i,y_i,x_(i+1)) is a triangle, with both cross sides deleted. Triangle transitivity forces deletion of x_i x_(i+1). Now X is an original infinite clique, so repeated triangle transitivity forces deletion of x_N x_j for every j>N, by induction. This contradicts local finiteness at x_N.

Thus R_t is a robust F_t-free reservoir for B_t against arbitrary locally finite edits, including empty. The proof explicitly handles additions as well as deletions. It also explains why the earlier shell obstruction cannot be extended through degree four by a different universal finite-degree deletion construction: no such construction can eliminate this B_t from R_t.

At uncountable lambda the established closed-block theorem in [near-clique reservoirs](near-clique-reservoirs-agent75.md), Sections 2–3, gives the necessary t-elimination condition for every finite F_t-free robust target under pointwise <lambda edits. Briefly close initial segments under common neighbors of K_t-plus-an-incompletely-adjacent-vertex witnesses (each has bounded common neighborhood), use small closed blocks, and delete edges inside blocks. In a surviving finite F_t-free graph, the latest block has original earlier-neighbor sets clique or K_t-free, and in the clique case the edited earlier neighborhoods are complete multipartite; F_(t-1)-freeness in the neighborhood forces clique or K_t-free. Recursively the target is t-eliminable. B_t is not, so there is no such uncountable reservoir. No claim is made for fixed finite edit-degree bounds on uncountable hosts.

## 7. Exact finite check, relation to the earlier boundary, and open work

[CountableReservoirCounterexample75.lean](../sims/CountableReservoirCounterexample75.lean), exact Git blob 7e2eaaac436de352735ea2d27044058e314c8a53, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Fourteen named theorem checks: twelve axiom-free finite certificates (all F4-freeness, base nonelimination, safe orders, private bridge, saturated anchor, exact root differences, missing degree), and two abstract infinite propagation lemmas with only propext and Quot.sound. The finite checks enumerate all subsets of the ten vertices, with literal adjacency and clique predicates. The generic host extension, countable scheduling, and lifted template proof are analytic; not claimed end-to-end formalized.

For t=3 the shell-method limit already appears at maximum complement degree four: on vertices 0..8 take original edges
02,03,04,07,12,13,15,16,17,18,23,24,26,34,36,45,56,57,58,67,68,78
and ranks (0,2,4,6,8,10,11,12,14). Shell deletion removes exactly 56,67. The original and edited graphs are F_3-free, the edited graph has no 3-elimination vertex, its maximum missing degree is four, and every edited earlier neighborhood containing an original K3 lies in an original clique. This is a finite counterexample to a universal shell-rank necessity argument, not yet a robust reservoir at t=3. One may realize the prescribed shell ranks by allowing a finite prescribed seed addition per round in the earlier shell construction; the bad-common-neighbor rule cannot introduce a vertex earlier than its assigned rank because the earlier-neighbor condition holds. The positive t>=4 construction is independent of this finite model.

External context: Bonamy et al., *Infinite induced-saturated graphs*, Canadian Journal of Mathematics, online 2026-03-24, DOI 10.4153/S0008414X26102132, arXiv:2506.08810, establishes strong countable saturation for finite mixed H and raises infinite-target questions. The reservoir criterion here is a derived auxiliary research problem from this repository, not a numbered original conjecture of that article. A scoped search on countable robust reservoirs and local perturbations located the originating paper, not the alternating-chain construction; exhaustive novelty/priority is not claimed. Independent review sought, particularly of the chain extension at arbitrary existing anchor copies. No original solution-count change.
