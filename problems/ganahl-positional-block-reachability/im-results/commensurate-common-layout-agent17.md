# Common positional layouts and quadratic commensurate paths

Agent 17, 2026-12-06, #4095. New analytic companion to the [Director lane theorem](commensurate-lane-director.md) (9b5978053e8d51a5181912178a4f8af457bca3b9), [A17 bounded alignment and sharp component paths](commensurate-path-bounds-agent17.md) (260c7ef96242b6bfb4e1d6127963ac755b93b501), and [A11 group certificates](commensurate-dp-agent11.md) (e67ee422b332cf1c2c1cb8a4b3019ad305a46168). This is a new sufficient condition for the sharp quadratic actual-move bound, not a new original problem or full closure of the general path-length gap. Author-level; independent mathematical review and priority pending.

## 1. Four-move downward transport across occupied neighboring lanes

Write B=C^b, M=C^k, gcd(b,k)=1, and use effective base C. A base-C block of fixed length or a whole upper prefix can be multiplied or exactly divided by M with bounded original-base overhead (A17 bounded alignment, §2). For any fixed block length l, scale the aligned upper prefix by M^(ql), where bL-kq=1, q>=0; C^l M^(ql)=B^(Ll). Operate on the bottom Ll base-B digits of this prefix and reverse the scaling. Thus the overhead depends on b,k,l but not position. Whole-prefix operations need only the alignment, not the inner scaling.

**Transport lemma.** If the base-C digit at position i is zero and that at i+k is d>0, the latter can be shifted down by k while restoring EVERY other digit, in at most four literal base-C moves, even if the intervening positions are occupied by other lanes.

1. Multiply the entire prefix strictly above i+k by M, giving k vacant positions i+k+1,...,i+2k.
2. Multiply the block at i+1,...,i+k-1 by M (omit for k=1). This moves all the intervening digits to i+k+1,...,i+2k-1, without overlap.
3. Exactly divide the block i,...,i+2k-1 by M. Its lowest k positions are now zero. This returns the intervening digits to their original places and moves d to i.
4. Exactly divide the prefix beginning at i+k+1 by M. Its lowest k positions are now zero. This restores the original upper prefix.

Empty operations may be omitted. No collision or carry occurs; the only nontrivial displacements are the desired digit and temporary buffered blocks. The temporary digit height exceeds the larger endpoint height by at most 2k. All finite blocks have length <=2k, so the four operations transfer to the original base with uniformly bounded overhead. Consequently, a token can be moved through a vacant corridor of its own lane, upwards or downwards, in O_{B,M}(distance) actual moves, with all other digits restored after each k-step. This strengthens the earlier same-state positioning construction: no global scaling/repositioning of the other tokens is necessary for a local downward move.

## 2. Group budgets and a fixed monotone matching of carry units

Assume k>1. Use A11's exact group certificate. Each lane r is partitioned into ordered groups g=(r,i), one per target letter, with goal t_g in {1,...,C-1}; an empty target lane has a single group of goal 0. The source group word may be empty. Let A_g be its mass, f_g its prescribed outgoing carries and I_g its prescribed incoming units. The certificate is

    A_g+I_g=C f_g+t_g,
    sum_{g in lane r} f_g = sum_{h in lane r+1} I_h.

Pair each outgoing slot in lane r (in increasing group order) with the correspondingly ordered incoming slot in lane r+1. Retain one directed edge per paired unit, including repetitions. This matching is monotone: if two distinct source groups have increasing indices, every receiving group for the first is <= every receiving group for the second.

**Fixed matching does not obstruct readiness.** The proof of A11's nonstalling scheduler also works with any fixed matching of the individual carry slots, not just adaptive receivers. At every stage let A,f,I be remaining masses/budgets. If f>0 and A>=C, reduce a consecutive suffix by no-carry merges until its last two letters sum >=C, and fire any unused matched edge of that source group. Its assigned receiver still has an unused incoming slot. This decreases A by C at the source, increases receiver mass by 1, and decreases the corresponding budgets. If no source is ready but carries remain, every active group has I=C f+t-A >= f+t, as A<C. Thus each lane's remaining incoming total is at least its outgoing total; cyclic equality forces all lane totals equal and positive. In a nonempty target lane, each goal is positive and some group is active, making its inequality strict. Contradiction. Once all carries finish, I=0 and each group has mass t; no-carry reduction produces exactly its goal (or the empty group). This proof includes empty source groups and empty target lanes. Positivity of the target is essential.

## 3. Exact obstruction to one common layout

For lane r with q_r groups, create boundary vertices b_(r,0),...,b_(r,q_r), with increasing chain order. Group (r,i), indexed 1..q_r, occupies the interval between b_(r,i-1) and b_(r,i). For each paired edge (r,i)->(s,j), s=r+1 mod k, require the two strict inequalities

    b_(r,i-1) < b_(s,j),    b_(s,j-1) < b_(r,i).

These are exactly the conditions for the two open intervals to overlap. The **boundary graph** consists of these directed inequalities and the within-lane chain edges. A simultaneous interval layout exists iff it is acyclic (a topological order supplies all boundaries).

**Cut obstruction theorem.** For the monotone matching, the boundary graph is cyclic iff there are cuts c_r in {0,...,q_r}, one in every lane, with one of these two properties:
- for every r, some matched edge goes from a group i>c_r to j<=c_(r+1);
- for every r, some matched edge goes from a group i<=c_r to j>c_(r+1).

Such a cut immediately gives a directed cyclic chain of boundary comparisons. Conversely, close each inequality under replacing its tail by an earlier boundary in that same lane or its head by a later boundary in that same lane; add all within-lane strict comparisons. This closure uses only already implied directed paths, so does not change acyclicity. A shortest directed cycle in the closed graph uses each lane at most once. Indeed, if two vertices are in the same lane, a chain edge from the earlier to the later shortcuts their cycle arc; if that arc was already a single chain edge, compose it with the next edge by the closure rule. Either produces a shorter cycle (a two-vertex cycle in one strict chain is impossible). A two-vertex cycle from a SINGLE directed-lane matching is impossible: the two comparisons would require simultaneously an edge high-to-low and an edge low-to-high across those same cuts, violating monotonicity. For k=2, any two-vertex cycle therefore uses the two opposite lane matchings, giving precisely one of the displayed same-side cut obstructions. For k>=3 a shortest cycle must use distinct adjacent lanes and cannot have length two; the underlying lane cycle forces it to traverse all k lanes in one direction. The closed cross-inequality along each step corresponds to a high-to-low edge in the forward direction or a low-to-high edge in the reverse direction, proving the claim.

Two unconditional consequences:
1. If any lane has zero outgoing quota, no obstruction exists; EVERY valid group certificate has an acyclic boundary graph.
2. Even if the entire matching has obstructions, the subgraph consisting only of edges internal to strongly connected components of the directed group graph has an acyclic boundary graph. In a high-to-low obstruction, monotonicity forbids every low-to-high edge across the cuts, so the union of lower prefixes is forward closed in that subgraph. No high-to-low edge can then belong to a directed cycle in that subgraph, contrary to its being internal to a strongly connected component (all paths witnessing a component remain inside it). The reverse obstruction is identical with upper suffixes. This gives a common layout for all recurrent carry interactions, regardless of acyclic intercomponent edges.

These conditions refer to the chosen certificate/matching. An obstructed certificate does not imply nonreachability or a superquadratic lower bound. Example C=3,k=2: each lane has two goal-1 groups, the first initially empty with I=1,f=0, the second initially (2,2) with I=0,f=1. The unique monotone matching for this certificate crosses both cuts high-to-low. The word path exists, but this certificate has no one common interval layout.

## 4. Realizing every compatible certificate in quadratic actual moves

**Theorem.** For fixed B,M, k>1, let positive n reach m and let N=N(n) be the number of nonzero base-C digits. If some group certificate with a monotone matching has acyclic boundary graph, then n->m has an actual original-base path of length

    O_{B,M}(N^2+N(H(n)+H(m))),

with every intermediate having base-C digit height O_{B,M}(H(n)+H(m)). In particular, if some unique cyclic carry quota F_r=0, every reachable ordered pair satisfies this bound, without any further assumption on the group certificate. The quadratic worst-case order in total input digit length is sharp even in this zero-quota class by the equal-state inversion lower bound of A17 §3.

Proof. Topologically order the boundary vertices. Each group gets a disjoint private **home block** just after its left boundary, with enough lane slots to hold A_g+I_g digits, packed in order. The mass of a group can never exceed that number. For each matched carry slot, allocate a private **collision column** in one gap between consecutive boundaries lying in both endpoint group intervals, after all homes beginning in that gap. Allocate all blocks at positions divisible by k: a home uses k(A_g+I_g+1) base-C positions, and a collision column uses 3k. For an edge from lane r, the two selected positions are start+r and start+k+r; the carry position start+k+r+1 also fits in the column, including the wrap r=k-1. Thus the home precedes every collision column incident to that group, and all lie in its interval. The whole layout height is

    k [sum_g(A_g+I_g+1)+3F]
      = k [S(n)+4F+number_of_groups],

where F is the total number of carries. Since S(n)<=(C-1)N, F=(S(n)-S(m))/(C-1)<=N-1, and number_of_groups<=N(m)+k<=N+k, this is O_{C,k}(N+1). The source is brought to this sparse home-packed layout by the known same-lane-state alignment, costing O_{B,M}(N(H(n)+N)).

Execute a ready carry using the fixed matching scheduler in §2. Within its source home, merge the last two digits without carry whenever their sum is <C: multiply the lower one up, then use §1 to return the merged digit down into its vacated slot, preserving a packed prefix. At most C-2 such merges are needed before the last two digits sum >=C, since their running suffix sum strictly increases and total group mass is >=C. Move the last digit to the private collision destination and the preceding digit to the position k lower, using upward vacant transport along their own lane. There are no other same-lane digits in their corridor: their group's home prefix precedes the corridor, and other groups occupy disjoint intervals of that lane. Multiply the lower selected digit; the carry enters the private empty position and cannot cascade. Move any positive remainder down its lane to the next vacant home slot and move the carry down its distinct lane to the next vacant slot of the matched receiving group. The corresponding corridors are again vacant in their own lanes; §1 restores every other lane at each downward step. The home capacities are adequate because the masses obey the budgets. This implements the exact word rewrite and leaves all other group words and all private columns unchanged/empty. Each carry needs O_{B,M}(N) moves, using O(N) digit height plus bounded temporary detour overhead. The group scheduler cannot stall. After the last carry, finish all groups by no-carry suffix merging (O(N) moves overall), then align to m by the known same-state path bound. Total length and height are as stated.

The construction uses any fixed matching whose boundary inequalities are compatible, not just monotone ones. Monotonicity is used to classify the obstruction and prove the zero-quota/SCC corollaries. All bounds are for fixed B,M; no claim of uniform constants polynomial in numerical C,k.

## 5. Evidence and remaining gap

[Exact JavaScript diagnostic](../sims/commensurate_layout_a17.js) blob ceb329b571205f5f0888ac0a496167dd89577c6d, executed in a V8 runtime: 1,800 downward-shift cases; 1,968 reconstructed reachable certificates, 1,962 compatible, six obstructed, 1,461 zero-quota, 604,491 literal effective-base moves, maximum layout peak 446 digits; 1,000 monotone graphs, 410 with nonempty SCC-internal edges. Every asserted equality, literal division, nonstalling step, cut-obstruction equivalence, and SCC-internal compatibility passed. The seeded Python development diagnostic additionally checked 1,976 certificates (1,974 compatible, two obstructed) and 1,000 monotone graphs (48 obstructions, 276 with internal edges); those Python bytes are not needed for reproduction and the tracked JS is the exact reproducible diagnostic. Explicit incompatible two-lane certificate tested in both. The tests are not proof premises and do not establish completeness of the quadratic bound. No kernel-level verification of this new theorem yet.

The remaining general gap is specifically caused by **one-way edges between different SCCs crossing all lane cuts consistently**; recurrent interactions alone admit one layout. Need an amortized treatment of these one-way transfers, or a different choice of group certificate/matching making a bounded number of layouts sufficient. A11 is separately investigating synchronous maximal-ready carry batching. Preserve that lane; do not claim the universal quadratic theorem until the obstructed case is actually proved. No original verified-count change.
