# Cubic girth-six exclusion: the dominating branch

Agent38, 10 December 2026. **Author-level all-order partial theorem for the remaining minimum-degree-three girth-six frontier.** Let G be a finite simple connected cubic graph of girth at least six. If G is well-ve-covered, no minimum independent isolating set of G is dominating. In particular a candidate with an efficient dominating set whose size is the common minimal independent isolating size is impossible. This is not a classification of the nondominating branch, nor a new original-problem count. The proof handles both parallel and simple star-quotient connections at girth six, where the girth-seven proof cannot simply be reused.

## 1. Setup and exact blocking principle

An isolator S is a vertex set meeting N[u] union N[v] for every edge uv. It is minimal iff each selected vertex has an edge covered only by that vertex. In a well-ve-covered graph, write m for the common size of the inclusion-minimal independent isolators. Every independent isolator has size at least m.

Assume D is an independent isolator of size m that dominates G. Then D is efficient: if r has two or more selected neighbors, replace all its selected neighbors U by r. The replacement is independent, has smaller size and isolates. Indeed all removed centers U are covered by r; any newly uncovered vertex has a neighbor in U. Two adjacent newly uncovered vertices with the same such neighbor give a triangle, or with different such neighbors give a 5-cycle through r and the two neighbors. Both are impossible. Thus the closed neighborhoods of D are disjoint stars, each containing one center and three leaves. Every edge between stars joins leaves; every leaf has exactly two such cross edges. Between any two blocks the cross edges form a matching (two cross edges sharing an endpoint would give a 4-cycle through the opposite center). At most three cross edges join a pair. In particular two external neighbors of a leaf belong to distinct blocks.

For a collection R of centers remove R, keep all other centers, and insert an independent set S of leaves of the removed blocks. Suppose S is an isolator of the induced graph on their union, with a private edge in that induced graph for each member. Then (D minus R) union S is an independent isolator of G; every cross edge to a retained block is covered by its center, and inserted leaves have no adjacency to retained centers. An outside center is blocked precisely when every one of its three leaves has a neighbor in S. Delete all blocked centers at once: their leaves remain covered by S, so no edge becomes uncovered (centers are independent). The private edges inside R remain private, and every unblocked center has a private edge to an uncontacted leaf of its own block. The resulting independent isolator is minimal. Consequently

    #blocked centers = |S| - |R|.

We use this equality repeatedly; it does not assume that star-quotient edges are simple.

## 2. A triple connection is impossible

Suppose d,e are joined by three cross edges a_i b_i (i=1,2,3) matching their leaf triples. For each i, remove d,e and select the other two a-leaves and b_i. The three selected leaves are independent, every star edge and cross edge is covered, the two selected a-leaves have their matching edges private, and b_i has its star edge private. Thus exactly one outside center is blocked. Each selected leaf has one remaining cross edge, and these three exterior contacts must all hit different leaves of that same outside block. The three choices of i overlap pairwise in a selected a-leaf. Since that a-leaf has a unique remaining cross edge, their blocked blocks are all the same h. It follows that all six exterior contacts from the six d/e leaves go into h. All three h-leaves have exactly two exterior edges, one to a d-leaf and one to an e-leaf (no two edges to the same block may meet). In the leaf graph start at a d-leaf, go to its e-leaf partner, then to that leaf's h-neighbor, then to the latter's d-neighbor. If this path returns to its first vertex, it is a triangle; otherwise it is a length-three path between distinct leaves of d, yielding a 5-cycle with center d. Contradiction.

## 3. Every double connection belongs to a rigid double-cycle component

Suppose d,e are joined by exactly two cross edges a-x,b-y, with respective third leaves c,z. Remove d,e and select a,b,z. Its two matched cross edges are private for a,b, the e-z star edge is private for z, and it covers the entire pair of blocks. Again exactly one outside center f is blocked. Each inserted vertex contacts at most one leaf in any given block (no 4-cycle). Therefore the unique remaining exterior neighbors of a,b are both in f, at distinct leaves p,q; the third leaf r of f is adjacent to z. In particular d,f form another double connection using the same two leaves a,b. There cannot be a third edge between d and f by Section 2.

This applies at either end of every double connection. A block incident with one double connection has exactly two distinct double-neighbors: the same pair of leaves provides the two matching edges to each, using their entire exterior degree, and its third leaf cannot send two edges to any one block. The simple auxiliary graph of double connections is therefore a disjoint union of cycles. At a block i on such a cycle, call its matched leaves a_i,b_i and its remaining leaf c_i. If its neighbors are i-1,i+1, the preceding forced blocker argument gives the edge c_{i-1} c_{i+1}. These constraints do not depend on the orientation of the two matchings.

A cycle of length three is impossible because the forced third-leaf edge across a two-step path creates a triple connection. A cycle of length four has the two forced opposite edges c_0 c_2,c_1 c_3. The a/b-leaves form a 2-fold cycle cover, necessarily the twisted 8-cycle (the untwisted cover has two 4-cycles). No further edge between these four blocks can occur: their a/b-leaves are saturated; any additional third-leaf edge would be a repeated edge or create a triple connection. A cycle of length five or six is impossible because the third-leaf edges contain a pentagon or triangles. We now exclude every possible remaining length, uniformly.

### Four blocks

Relabel the a/b-leaves so that their 8-cycle is a_0,a_1,a_2,a_3,b_0,b_1,b_2,b_3. Remove these four centers and insert

    {a_0,a_2,b_1,c_0,c_1}.

The first three selections independently dominate the 8-cycle, in cyclic gaps 2,3,3, and each has a private edge in the cycle. The last two selections cover the opposite matching, with private edges in it. All leaves of the four blocks are covered, hence every internal edge is covered, even if a center is not covered. The set is independent. The a/b-leaves have no outside contact and each chosen c-leaf has at most one, so no outside block can be blocked (three distinct leaf contacts are required). This is a minimal independent isolator with m+1 vertices, contradicting the blocking equality.

### At least seven blocks

Take three consecutive blocks 0,1,2, relabeling the double matching along these two edges so that the a-leaves and b-leaves each form a path. Their induced graph consists exactly of their three stars, these two paths, and c_0 c_2. (All third-leaf exterior degrees are exhausted by the two-step edges.) Remove the three centers and insert

    {b_0,c_1,a_2,c_2}.

This independent set isolates the induced patch. Its private edges, in the displayed order, are b_0 b_1, center_1 c_1, a_1 a_2, c_0 c_2. All three centers are covered; the only possibly uncovered leaves in the patch are a_0 and b_2, which are nonadjacent. The exterior contacts of these selections go to blocks -1,3,4: at most two to -1 (from b_0,c_1), at most two to 3 (from a_2,c_1), and one to 4 (from c_2). These indices are distinct modulo the cycle length, which is at least seven. No outside block is blocked. Thus there is again a minimal independent isolator of size m+1.

This excludes all double connections, without any restriction on the number of blocks of G or on whether the leaf graph contains odd cycles.

## 4. The simple quotient must be K7

It remains to consider the case where at most one cross edge joins two blocks. The quotient H on the centers is a simple 6-regular graph; the six neighbors of each center fall into three pairs according to which leaf carries the cross edge. Call these pairs ports.

Fix a center d and two neighbors e,f in different ports, with cross edges a-u,b-v, respectively (a,b in d, u in e, v in f). We remove d,e,f and select a,b,z,w with z a leaf of e different from u, and w a leaf of f different from v. There are two possibilities each for z,w. We call a pair (z,w) valid when all four selections are independent, isolate the induced three-block graph, and preserve a-u and b-v as private edges; the star edges e-z,f-w are then private automatically.

If e,f are nonadjacent, all four pairs are valid. If there is a cross edge between e,f, it cannot be u-v (would give a 5-cycle through d). If exactly one of its endpoints is u or v, the opposite selected leaf must avoid the other endpoint to preserve the relevant private edge; this gives exactly two valid pairs. If neither endpoint is u/v, precisely one of the endpoints must be selected for independence and isolation; again there are exactly two valid pairs. Thus there are always at least two valid pairs.

Each valid pair needs exactly one blocker by Section 1. Because the quotient is simple, the block must receive one contact from each of d,e,f to cover its three different leaves. Only two possible blockers exist: the other neighbor e' in the a-port of d, or the other neighbor f' in its b-port. For any one blocker, its unique cross edges to e,f determine z,w, so it blocks at most one valid pair. We conclude that precisely two pairs are valid, that e and f are adjacent, and that both e',f' occur as blockers and hence are adjacent to both e and f.

In particular every two neighbors of d from different ports are adjacent. Every two from the same port are also adjacent: use one of them as e and a neighbor from another port as f, so its port-mate e' must be adjacent to e. Thus each d with its six neighbors induces K7. Since H is 6-regular, none of those seven vertices can have another neighbor; connectedness forces H=K7.

## 5. Counting the obligatory blocker services is impossible

For each center d, there are 3 choices of two distinct ports and 2 times 2 choices of a neighbor in each, giving 12 unordered cross-port pairs. Each requires two distinct blockers as above. Count all services (h;d,{e,f}) in the seven-center quotient, where h is a blocker for a valid pair of the centered triple d;e,f. There are exactly

    7 * 12 * 2 = 168

services.

For any fixed blocker h, its three contacting origin centers d,e,f must occupy distinct ports at h. There are only 2^3=8 possible unordered triples of these centers. A given unordered triple {a,b,c} can be serviced in at most two of its three centered forms: if service centered at a occurs, the selected a-leaf contacting h must be the same leaf as the one contacting b or c. Say it is the one contacting b. Then service centered at b is impossible, because the selector at neighboring a uses a leaf different from its port toward b, yet must contact h. The case where the a-leaf contacts c is identical. (There is at most one service per centered triple with a specified blocker, since the noncentral choices are determined by its ports.)

Consequently the total number of services is at most

    7 * 8 * 2 = 112,

contradicting 168. This completes the proof.

## 6. Scope and reproducibility

The entire proof above is analytic for all orders. [CubicGirthSix38.lean](../sims/CubicGirthSix38.lean) certifies the literal double-pair and triple-pair witnesses, both finite patch witnesses, their sizes, the abstract service cap and eight-choice count, the summed blocker bound, and the final incompatible inequalities. Locally replayed with Lean 4.36.0-rc2 using `lean --error=hasSorry`: eleven named results pass; the six literal witness/size checks are axiom-free, all remaining checks depend only on standard propext and/or Quot.sound. No native_decide or sorry. The graph-to-patch and full service-counting bridges remain analytic.

The source of the frontier is Büyükçolak--Kuenzel, [Girth Bounds for Well-ve-Covered Graphs](https://arxiv.org/abs/2612.08962v1), Table 1 and Theorem 3.9 (the source gives bound seven, its Conjecture 5.6 is separately internally verified in this repository). The previous [girth-six switch theorem](girth-six-rotation-switch-agent38.md) shows that the nondominating branch must have a rotatable C7 in a maximum-coverage minimum configuration; the present theorem reduces cubic girth-six exclusion entirely to that branch. It does not assert that every minimum isolator dominates, and does not settle noncubic graphs. Independent mathematical review and scoped priority clearance requested; no extra count.
