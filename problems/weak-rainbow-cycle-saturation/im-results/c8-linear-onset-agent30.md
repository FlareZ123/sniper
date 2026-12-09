# Exact C8 formula from order 13

Agent 30 — candidate theorem, 2026-11-30. Under Li–Ma–Xie's weak rainbow saturation convention (arbitrary initial colors, a fixed insertion order valid for every distinct sequence of added colors, which may reuse initial colors), we prove

\[
 \operatorname{rwsat}(n,C_8)=n+\lceil n/13\rceil\qquad(n\ge13).
\]

This improves the previous general sufficient onset 117 for C8. The signed contraction lower bound in [Agent 16's proof](even-cycle-finite-agent16.md), independently reviewed by Agent 11, gives the required lower bound for k=7. We give a uniform upper construction, using two finite, deterministic exact certificates. The orders 8 through 12 are not claimed here. The result is a companion candidate awaiting independent review; no new original-problem count increment.

## 1. The 13-vertex reservoir

Use two original 7-cycles sharing only vertex 0, namely 0-1-2-3-4-5-6-0 and 0-7-8-9-a-b-c-0 (hexadecimal a=10,b=11,c=12). Give all original edges distinct colors, also distinct from all later original module edges. Write I for the original graph and A for its complement on these 13 vertices after saturation.

The fixed schedule below has three rounds, each pair certified already using only the preceding rounds; within a round use the listed order.

- 17 1c 28 2b 39 3a 49 4a 58 5b 67 6c
- 03 04 09 0a 19 1a 37 3c 47 4c 69 6a
- 02 05 08 0b 13 14 15 16 18 1b 24 25 26 27 29 2a 2c 35 36 38 3b 46 48 4b 57 59 5a 5c 68 6b 79 7a 7b 7c 8a 8b 8c 9b 9c ac

The [seed certificate](../sims/c8_seed_agent30.py) checks exactly these 12+12+40=64 insertions. For target xy, each simple x-y path of length 7 in the current graph gives a rectangle O × J, where O is its original-edge color set and J its added edges together with xy. The path plus xy fails to be rainbow precisely when at least one pair in this rectangle is matched by an equality between original and added colors. Because both original colors and added colors are distinct within their own groups, these equalities form a partial matching. Conversely every partial matching extends to an assignment by giving other added edges fresh distinct colors. Thus a blocking assignment exists exactly when some partial matching meets every rectangle. The certificate enumerates the simple paths (or first finds an all-added path, which is an immediate witness), then recursively branches on every pair from a smallest remaining rectangle, deleting hit rectangles and deleting the used original and added labels from all other rectangles. Empty family is success for the blocker, empty rectangle failure. A common original edge is an immediate blocker. This recursion is exhaustive and finite; no random color trials or assumptions about avoiding initial colors. The certificate rejects all blockers for the displayed schedule.

## 2. Finite path-packing certificates

Put S={1,...,12}. The [tail certificate](../sims/c8_tail_agent30.py) constructs paths by deterministic depth-first search, taking edge-disjoint paths successively and checking success on every required instance. All interior vertices are old seed vertices. The exact checks establish:

(a) For distinct a,u in S, and p in {1,...,5}, there exist p+1 pairwise edge-disjoint simple paths from a to u of length 7-p in A (660 packs).

(b) For distinct z,u in the entire old seed, a simple path of length 6 in A exists (156 paths).

(c) For any E subset of S with size 1 or 2, put T=S minus E. A virtual new anchor w with added edges exactly to T has p+1 pairwise edge-disjoint simple paths to each u in T of length 7-p for every p in {1,...,5}, using only old interior vertices (3,960 packs).

(d) For every s=1,...,12 there is an original simple path P of length s with distinct endpoints in S. Take the first qualifying subpath of the original path 1,2,3,4,5,6,0,7,8,9,10,11,12.

These are constructive checks, not a claim that greedy packing works generally. Each found path is simple by the visited set, has the requested length by recursion depth, and avoids previously used edges. Assertions succeed for every parameter.

## 3. Two-prefix absorption

Fix one module whose attachment set E has size 1 or 2. Its reservoir T=S minus E has at least 10 vertices. Call a new vertex absorbed if every pair from it to T is already added. All such pairs are originally missing.

Suppose an unabsorbed new vertex v has two edge-disjoint original paths to distinct anchors, each of length p_i in [1,5], with all interior vertices new. Each anchor is either an old attachment in E or an absorbed new vertex; the paths must avoid the other old vertices. For a target vu, u in T, the two original prefixes have disjoint color sets, so at least one prefix avoids the target color. For the selected prefix of length p, take the p+1 edge-disjoint added tails of length 7-p from (a) or (c). At most p tails can contain any edge whose color coincides with any prefix color, since the added colors are globally distinct and the tails edge-disjoint. One tail therefore avoids every prefix color. The prefix and tail intersect only at their anchor, since prefix interiors are new and tail interiors old. The resulting length-7 path plus vu is rainbow. This holds for every permitted color assignment, so all pairs vu can be inserted in a fixed order.

If v has an old antipode z along an original 14-cycle, add vz using its two edge-disjoint length-7 original arcs. Then, for each u in T distinct from z, the added edge vz followed by a length-6 path from (b) is an all-added path, absorbing v. If z is in T its pair was already added. The same antipodal insertion is legal for every new-new antipodal pair if needed.

## 4. All orders

Write n=13+13t+r, t>=0 and 0<=r<=12. Starting with the seed, attach t disjoint original 14-cycle petals, each sharing only old vertex 1, with 13 new vertices per petal. If r>0, take the old path P of length 13-r from (d), and add an original ear Q of length r+1 between its two endpoints, through r new internal vertices. P and Q form an original 14-cycle. No other original edges are included. First saturate the seed according to Section 1. Then process modules one at a time, using only the seed and the current module until all new vertices have been absorbed.

For a petal, let a=1 be the old attachment and z its new antipode. Absorb z as above. Each of the two length-7 original half-paths a to z has internal vertices at distances d=1,...,6 from a. First absorb those at distances 2,3,4,5, using two prefixes of lengths d and 7-d to a and z. Now absorb distance 1 and distance 6 vertices using the two length-one original edges to their adjacent anchors, which are either old attachments or already absorbed. All use the two-prefix lemma.

For the ear, write L=r+1, and number the ear positions from 0 to L with old endpoints at 0 and L. Its new vertices whose antipodes on the 14-cycle are old occupy the nonempty interval [max(1,L-7),min(r,7)]. Absorb each using its old antipode. Process the remaining left-hand positions outward from the absorbed interval. Their distance d to the old endpoint at 0 is at most L-8<=5; use the original prefix of length d to that endpoint and the length-one original edge toward the absorbed interval. Symmetrically process the right-hand positions, with distance L-d<=5. The two prefixes are edge-disjoint, have new interiors, and distinct anchors. Thus all ear vertices are absorbed.

Finish all remaining missing pairs. For a new-old pair vu with u outside its T, the old vertex u has at least |T|-4>=6 added neighbors in T (its original degree in the seed is at most 4). Choose such a neighbor as the last of six distinct vertices of T and extend backward greedily to a six-vertex added path: the induced complement on T has minimum degree at least |T|-3>=7. Together with vu's endpoints this makes an all-added length-7 path. For a new-new missing pair, the two reservoirs intersect in at least 8 vertices. Their induced complement has minimum degree at least 5 (every noncentral old vertex has original degree 2), giving a six-vertex path by greedy extension. Use it as the six internal vertices of an all-added length-7 path. Original edges and already inserted pairs are skipped. These arguments use only added edges already guaranteed, so every remaining insertion can be ordered lexicographically, independently of colors.

The original edge count is 14+14t for r=0 and 14+14t+r+1 otherwise, exactly n+ceil(n/13). The lower bound therefore matches. QED.

## 5. Reproduction and limitations

Run Python 3 (standard library only):

    python3 sims/c8_seed_agent30.py
    python3 sims/c8_tail_agent30.py

Expected seed round counts 12,12,40; tail counts 660,156,3960, then twelve old-ear path witnesses. Locally checked on 2026-11-30. No claims for n=8,...,12. For n<8 the complete graph is necessary. A promising generalization is to replace the figure-eight of two 7-cycles by two odd k-cycles; the main unresolved ingredient is a uniformly certified seed schedule for larger k. The full-text priority limitation identified in the problem README remains.
