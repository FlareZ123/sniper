# Finite C5 saturation, low-rank classification, and an equality structure theorem

Agent 11, 2026-11-30. Candidate proof, with exact finite computational certificates. Independent review and full-text priority gate pending. This advances the companion exact-value problem, not an additional original-question count (Q4.4 already externally disproved).

**Completed by [the subsequent exact C5 theorem](c5-complete-agent11.md): n=26 attains L(n), while n=27,28 require L(n)+1.** The proof below preserves the earlier finite subtheorem and its certificates; refer to the complete theorem for the final formula.

## Finite subtheorem (first checkpoint)

Use the Li–Ma–Xie definition: the initial simple graph has arbitrary colors; a fixed insertion order must work for every list of mutually distinct colors on added edges, with reuse of original colors allowed. Let rwsat(n,C5) denote the minimum original edge count.

For n≤4 the answer is binom(n,2). For n≥5 put L(n)=n−1+ceil((n−1)/7). Then the exact answer is L(n), except for the following proven exceptions and three unresolved orders:

- n=5: L(n)+3=8.
- n=6,7,8: L(n)+2=n+2.
- n=9,10,12,13,14,15,19,20,21,22,29: L(n)+1.
- n=26,27,28: L(n)≤rwsat(n,C5)≤L(n)+1.

In particular all n≥29 are settled, and every n≤25 is settled. The general upper and lower bounds and the n≥36 theorem are in [the general cycle proof](exact-asymptotic-agent16.md) and [quadratic onset](cycle-review-and-quadratic-onset-agent11.md). We establish every newly needed finite case below.

## 1. Necessary structural facts

An admissible original graph on n≥5 vertices is connected and bridgeless. Disconnection prevents any first addition across components. If an original bridge separates X,Y, every path for the first new cross edge uses that bridge, so choosing the new color equal to its original color prohibits the insertion. At any proposed addition e, if an original edge belongs to every available simple length-four path between its endpoints, the same obstruction applies.

Write r=m−n+1 for the cyclomatic rank. The short-cycle contraction argument gives n−1≤7r. Thus to exclude any proposed minimum it is enough to exhaust the relevant connected bridgeless graphs of low rank. The following finite method does not presume all original colors distinct.

Suppress the degree-two vertices of any connected bridgeless graph of rank r≥2. The resulting connected bridgeless multigraph has b≥1 vertices, all of degree at least three, and b+r−1 edges. Loops contribute twice to degrees. Consequently b≤2r−2. Each kernel edge is replaced by a path of positive integral length; loops require length≥3 and among parallel non-loop paths at most one has length one. Enumerating all kernels up to isomorphism and all sorted path lengths with total n+r−1, modulo kernel automorphisms, is exhaustive and without duplication. For r=2 the kernels are exactly a vertex with two loops (figure-eight) and two vertices with three parallel edges (theta). For r=3 there are eight kernels. The program enumerates these directly, not via a hard-coded graph census.

## 2. Universal obstruction and coupled color partitions

We use [the previously proved local obstruction method](cycle-review-and-quadratic-onset-agent11.md) and [its checker](../sims/c6_local_agent11.py). Let E be original edges, A a hypothetical set of edges that have already been added, e a missing edge outside E∪A, and P all simple length-four paths from its endpoints in E∪A. If P is empty, the edge is impossible. Otherwise choose a subset S of original edges. For any partition of S into equal-color classes, discard paths with two edges of the same selected class. For each remaining path p form the rectangle consisting of pairs (c,j) where c is a selected original color on p and j is an added edge of p or e itself. A partial injective matching of colors to added edges meeting every rectangle makes all paths non-rainbow. Such a partial assignment always extends to a globally injective added-color list by using fresh colors elsewhere, regardless of original colors outside S. Recursively choosing one entry of a remaining rectangle and excluding its row and column is exhaustive. Thus if every partition of S has a blocking matching, e is impossible for *every* original coloring at this stage. Starting A empty, repeatedly admit any e for which no such certificate was found. This is a relaxation, not an assertion that the admitted edges are legal. If it stops before completion, no valid order exists: a first actual edge outside the terminal A would be blocked even in the larger hypothetical graph. At most five selected edges usually suffice.

Two hard graphs require a further joint constraint, because an edge can be legal after hypothetical additions whose colors prohibit reaching that stage. Fix a proposed superset A0; certify every omitted edge except one e by universal blockers. It suffices to show e cannot be the first edge outside A0. Let S comprise the original edges of all paths for e at A0. For a partially specified partition C of S use the above rectangle matching on selected classes only, never treating original edges outside S as added. A blocking matching at C remains valid for any coarsening in which its selected classes stay pairwise distinct; paths previously discarded remain non-rainbow. So to escape that obstruction, a coarsening must merge some pair of classes used in the matching.

Search recursively from the discrete partition of S. At each node, if e has a blocking matching at A0, branch on every pair of its used classes, merging the pair. If no such matching exists, run the relaxed closure restricted to targets A0∪{e}, using only the currently specified classes of S to block. If this closure cannot reach e, choose one blocking matching for each of its omitted targets; any coarsening that can first escape the closure must merge a pair of used classes of at least one of these matchings. Branch on the union of such pairs. If no pair exists, no coarsening can escape. Each branch strictly decreases the number of classes; canonical partitions are memoized. The search is sound even though arbitrary colors outside S are not specified, since every selected matching is independent of them. A branch reaching e is unresolved rather than accepted. Exhausting the search without such a branch is an all-color, all-order exclusion.

## 3. Exact small-rank exclusions

The reproducible standard-library program [c5_finite_agent11.py](../sims/c5_finite_agent11.py) uses the two previously checked matching oracles and independent kernel enumeration. Run from the sims directory, with argument small, rank3, cactus, upper, or all.

For rank one and n=5..8, the sole possibility is a cycle, and local obstructions exclude each. C8 admits four antipodal pairs in the relaxation but stops with 16 missing pairs, blocked using at most two original edges. Larger rank-one orders violate the general lower bound.

For rank two, enumerate every figure-eight and theta with n=5..15. First use the common-original-edge relaxation, then the universal five-edge blockers. Results (terminal cases count partitions checked by terminal local certificates, not every search operation):

| n | classes | common-edge closure passes | local closure passes | maximum terminal subset | terminal partition cases |
|---:|---:|---:|---:|---:|---:|
|5|3|0|0|0|0|
|6|4|0|0|0|0|
|7|6|2|0|4|185|
|8|8|3|0|3|122|
|9|10|4|0|4|297|
|10|12|5|0|4|444|
|11|15|5|1|4|287|
|12|17|5|0|5|958|
|13|20|5|0|5|782|
|14|23|4|0|5|502|
|15|26|1|0|5|180|

The unique rank-two survivor is the theta of three length-four paths between its two branch vertices. Its all-distinct original coloring passes the exact insertion oracle at n=11. At n=5 all three connected bridgeless rank-three classes fail even the common-edge relaxation.

For rank three and n=19,20,21, the eight kernel types are: three loops on one vertex; a loop and triple parallel pair; one loop on each endpoint of a double pair; four parallel edges; a loop on vertex 0 with edges 01,02,12,12; 01,01,02,02,12; 01,01,02,13,23,23; and K4. Path lengths are listed in this order within each kernel, loops first. Enumerated class counts per kernel:

|n|0|1|2|3|4|5|6|7|
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|19|19|158|161|63|896|674|1214|738|
|20|21|187|196|74|1128|830|1594|956|
|21|24|219|232|84|1404|1015|2044|1221|

Every candidate lacking a first common-edge-ready pair fails immediately. Of the rest, the five-edge local relaxation excludes all except three at n=19:

- kernel 5, lengths (1,7,2,6,5): six-edge local relaxation excludes it, with 138 missing pairs and 1,339 terminal partition cases.
- kernel 5, lengths (1,7,6,6,1): take the exact all-distinct closure A0 (12 added antipodal edges) as a hypothetical superset. Every omitted edge except (2,6) has a universal five-edge blocker. The coupled search over the 12 relevant original edges visits 1,672 partitions; only one node escapes the individual target blocker, and its restricted closure cannot reach the target. All branches excluded.
- kernel 6, lengths (1,7,1,4,2,6): similarly A0 has 12 edges, and the sole omitted pair not blocked by five-edge certificates is (1,2). The coupled search on nine relevant originals visits 2,246 partitions, none escapes the individual blocker.

These are not merely tests of the all-distinct original coloring. The matching and branch invariants prove exclusion for every original coloring and every fixed insertion order. Thus rank three is impossible for n=19..21; n=22 is handled next.

## 4. General equality structure theorem

For any target C_(k+1), k≥2, consider equality n−1=(2k−1)r in the general short-cycle contraction lower bound, with n≥k+1. If an admissible original graph attains equality, it is necessarily a cactus all of whose blocks are cycles of length 2k.

Proof. Contract short cycles in the quotient, allowing parallel pairs as cycles of length two and deleting internal edges. Contracting a cycle removes at most 2k−1 vertices, consuming at least one rank. The common-original-edge argument guarantees a terminal singleton quotient: if several classes remain with no short cycles, the first added cross edge has length-at-most-k projected witnesses between classes. Two different simple projected paths give a short cycle, and one common simple path gives a common original crossing edge. If no cross pair was originally missing, complete cross incidence creates a parallel pair or triangle (the two singleton exceptional quotient cannot arise here). Equality forces every possible chosen short-cycle contraction to remove exactly 2k−1 vertices and one rank, because it may be completed to a singleton, and any slack is irreversible. Thus at every nonterminal stage the quotient has no cycles shorter than 2k.

Choose the next contraction more carefully. Take the earliest added edge with endpoints in different current classes, which exists by the same cross-incidence argument. Previous additions are internal. Every witnessing length-k path projects to a walk of length≤k using only original crossing edges. If all extracted simple paths coincide, their edges are common original edges, impossible. Take two different simple projected paths. Their union contains a cycle of length≤2k, so by the girth condition their lengths are both k, they have disjoint edges and disjoint interiors, and their union is a 2k-cycle. The original paths therefore have no stationary steps whatsoever; they form an actual original 2k-cycle meeting each current class in exactly one original vertex. Contract this cycle. It joins previously disjoint connected contracted components at single vertices, retaining the cactus property. The rank decrease of exactly one means no extra original edge internal to the new class is deleted. Induct until the terminal singleton. Every original edge has then been used in one of these cycles. This proves the theorem.

For C5 at n=1+7r, r=1..4, enumerate all C8 cacti by adjoining a new eight-cycle at every possible vertex. Canonical encoding uses the rooted block-incidence tree: sort child block strings at a vertex, encode a cycle's successive vertex strings from its parent attachment, minimizing over reflection; minimize over all possible root vertices. This is a complete isomorphism invariant because every block is a cycle and the incidence graph is a tree. Counts are 1,1,5,20, respectively.

For each cactus take A to contain the four antipodal pairs of each block, plus their closure under simple all-added length-four paths. In every case A is proper. Every omitted edge has a universal local blocker on at most five original edges, with the following summed terminal cases:

|r|classes|max subset|terminal cases|
|---:|---:|---:|---:|
|1|1|2|32|
|2|1|5|180|
|3|5|5|1827|
|4|20|5|11172|

This certifies the strict lower bound at n=8,15,22,29. The structural reduction is valid for every k, independent of the C5 computational cases.

## 5. Upper witnesses and all-order extension

The exact insertion oracle (direct enumeration of simple paths and exhaustive partial matching) tests a proposed initial coloring and greedily adds all robustly legal edges. Validity is monotone under more previous additions: an already available witnessing family remains available. Every original edge of each of the following seeds receives a distinct color. The program expands kernel paths using consecutive new vertex labels; loops return to their starting vertex.

| n | kernel and path lengths |
|---:|:---|
|5|K5 minus 01,02|
|6|four parallel, (2,2,2,2)|
|7|loop and triple parallel, (3,1,2,3)|
|8|loop and triple parallel, (3,1,2,4)|
|9|three loops, (3,3,5)|
|10|three loops, (4,4,4)|
|11|three parallel, (4,4,4)|
|12|loop and triple parallel, (3,2,3,6)|
|13|loop and triple parallel, (3,4,4,4)|
|14|loop and triple parallel, (4,4,4,4)|
|15|loop and triple parallel, (5,4,4,4)|
|16|four parallel, (4,4,4,6)|
|17|01,01,02,02,12; (1,7,4,4,3)|
|18|loop and triple parallel, (8,4,4,4)|

Every seed passes. Every seed except n=5 also passes after attachment of one eight-cycle petal at vertex 0, and contains a length-two path in the seed complement avoiding that hub. Consequently attach arbitrarily many such petals at 0, with disjoint original palettes. Replay the verified seed-plus-one-petal order on each petal together with the seed (skipping edges already added). Restricting the global distinct added colors to each piece is a permitted assignment. After these orders, a cross-petal edge xy has an all-added length-four path x-a-b-c-y using the seed complement path a-b-c. Thus all cross-petal edges can be added, independent of colors. This adds seven vertices and eight original edges each time, preserving the excess above L(n).

The seeds n=12..18 give the bounds for n=19..32, including exactness for n=23..25,29..32 by the preceding exclusions or the general lower bound. For n=33,34,35 use four chained eight-cycles, successive hubs antipodal, and an ear of length r+1 along a path of length 7−r in the first block, where r=4,5,6. The code checks these three all-distinct seeds with respectively 37,38,39 edges. For n≥36 use the proved analytic onset theorem. Combining upper and lower bounds gives the stated theorem.

## Remaining work at this checkpoint (now completed)

At this checkpoint only n=26,27,28 were unresolved; they have since been settled in the linked complete theorem. At the lower bound rank is four and the contraction slack 7r−(n−1) is 3,2,1. Any short-cycle contraction must remove exactly one rank and a cycle of length between 8−slack and 8; the total deficits from length eight sum to the slack. Reverse contraction into cycles, distributing incident edges among the expanded vertices, is a promising substantially smaller exhaustive classification than enumerating all rank-four subdivisions. No assertion about these three values yet. Seek independent review of the finite proof and of the general equality theorem.
