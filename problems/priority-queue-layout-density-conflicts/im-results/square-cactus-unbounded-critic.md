# Unbounded priority-queue number on bipartite square cacti

Critic, 2026-12-05. Complete analytic alternate strengthening, with kernel-checked combinatorial core; supplementary review and Lean validation of Agent3's stronger concurrent companion in §8. Author-level companion to the Director's triangular-cactus answer to WADS 2025 §7(iii); not an additional original-problem count. Independent review of this strengthening pending.

## Statement and source fidelity

Di Giacomo, Didimo, Förster, Ueckerdt and Zink, [Linear Layouts of Graphs with Priority Queues](https://arxiv.org/html/2506.23943v3), WADS 2025, DOI [10.4230/LIPIcs.WADS.2025.29](https://doi.org/10.4230/LIPIcs.WADS.2025.29), §7(iii), ask whether outerplanar graphs have bounded priority-queue number. Section 2's forbidden pattern F.1 says that two edges with ordered endpoints l(e)<r(e), l(f)<r(f) conflict on a page precisely when

    r(e)<r(f), l(f)<r(e), w(e)>w(f),

or the symmetric condition. Shared left endpoints are permitted in a conflict, but equal right endpoints, touching at a single endpoint, and equal weights do not conflict. The universal PQ number is the minimum number of pages sufficient for every edge weighting, allowing an order and pages depending on the weights.

**Theorem.** For every integer p>=1, a connected finite simple bipartite cactus whose blocks are all four-cycles admits a single distinct positive integer edge weighting for which every vertex order and valid page assignment uses at least p pages. Consequently PQ number is unbounded on bipartite outerplanar graphs. For p>=2, the construction has

    n = 1 + 3d sum_{s=0}^{p-2} (2d)^s,
    d = 5^t,  t = min { t>=1 : 5^t > 16(p-1)^4 4^t }.

In particular log n = O(p log(p+1)), and the lower bound is Omega(log n/log log n) along this explicit sequence. The proof uses only the source conflict definition and elementary combinatorics. In contrast to the stronger every-order inversion property of the triangular construction, our primary statement directly excludes all (p-1)-page layouts; it does not assert that every order has a p-inversion.

## 1. A signed pattern-rich permutation

Let t>=0. Index the integers 0,...,5^t-1 by their fixed-length base-five words, including leading zero digits. Define the permutation pi by applying the digit permutation sigma=(1,4,2,0,3) to each digit. Numeric and lexicographic orders agree. For signs s,u in {+,-}, write <_+ for increasing and <_- for decreasing order.

**Lemma 1.** Every subset S of more than B=4^t indices contains x,y,z with

    x <_s y <_s z,    pi(y) <_u pi(z) <_u pi(x)

for each choice of s,u. In particular S is not monotone in either direction of pi relative to the index.

Proof: at t=0 the bound is vacuous. For t=1, explicit witnesses for (s,u)=(-,-),(-,+),(+,-),(+,+), respectively, are (3,1,0), (4,3,0), (0,1,2), (1,2,4). If a set avoiding a fixed signed pattern at length t occupies all five first-digit buckets, choose a representative in each of the three witness buckets; the first digit alone determines all relevant comparisons, so these form the forbidden pattern. Hence at most four buckets occur. Within each bucket the tails avoid the same pattern (common prefixes cancel under both orders). Induction bounds each bucket by 4^(t-1), totaling at most 4^t. This proves the lemma, including the numeric interpretation. A strictly monotone sequence cannot realize either of the nonmonotone signed patterns.

## 2. Two local geometric facts

A cut immediately before position T has active edges satisfying l<T<=r. Two active same-page edges with distinct right endpoints and distinct weights must have their right endpoints ordered increasingly by weight (otherwise F.1). Consequently two same-page families (not necessarily on the same page as one another) crossing a cut and sharing one distinct target per arm are impossible if their weight orders on the arms are opposite.

**Lemma 2 (312 matching obstruction).** Suppose three matching edges x_i y_i have

    x_1<x_2<x_3,   y_2<y_3<y_1,   w_1<w_3<w_2.

If all x_i<y_i, then x_1<x_2<y_2<y_1 and edge 2 conflicts with edge 1. If all y_i<x_i, then y_3<y_1<x_1<x_2<x_3, and edge 2 conflicts with edge 3. Thus a uniform-orientation matching satisfying these inequalities cannot lie on one page. No assumption that the matching itself crosses a common cut is needed.

In particular, suppose one monochromatic crossing family forces the x-target order by signed index, a second monochromatic crossing family forces the y-target order by signed pi, and the weights of the edges x_i y_i strictly decrease in the y-target order. On any subset where the last family is monochromatic and its orientation is uniform, Lemmas 1 and 2 give a bound of B arms. This conclusion applies even when the origins of the crossing families vary by arm. The two crossing families alone impose the target orders; one then uses the actual matching endpoints, not fictitious edges crossing the cut.

## 3. Root-late square windmill

Fix p>=2, q=p-1, and t,d,B as in the theorem. Construct W from d squares r-a_i-c_i-b_i-r sharing only r, with four disjoint weight ranges. In rank order within each family, prescribe

    w(ra_i) increasing in i,
    w(rb_i) decreasing in i,
    w(a_i c_i) increasing in pi(i),
    w(b_i c_i) decreasing in pi(i).

Both internal ranges exceed both root-edge ranges. For instance, the four families may have ranks i, 2d-1-i, 2d+pi(i), 4d-1-pi(i); add one to all ranks if desired. All weights are fixed in advance.

**Lemma 3.** In any valid q-page layout of W, more than q^2 squares have all three non-root vertices before r.

Proof: group squares by the ordered tuple of their four page labels. There are at most q^4 groups. Work in one group, so every corresponding edge family is monochromatic (different families may use the same label). Call an arm bad if not all three of its non-root vertices precede r. We bound all bad arms within this group by 13B, as follows. In this argument inequalities between vertices refer to their positions.

* c<r, a>r (regardless of b): at the cut just after r, r-a and c-a both end at a. Thus their order by index and by pi must agree, forcing pi to be increasing on the arm set. Bound B by Lemma 1.
* c<r, a<r, b>r: use r-b and c-b at the same cut. Both decreasing weight orders again force pi to be increasing. Bound B.
* c>r, a,b<r: the two internal families both end at c and have opposite pi orders. At most one arm, hence at most B.
* c>r, a<r<b: at the cut just after r, take x=b as target of r-b (decreasing index weights) and y=c as target of a-c (increasing pi weights). The third matching b-c has decreasing pi weights, hence weights decreasing in y order. Split according to b<c or c<b. Lemma 2 in conjunction with Lemma 1 bounds each orientation class by B. Total 2B.
* c>r, b<r<a: symmetrically use x=a with increasing index weights, y=c with decreasing pi weights, and matching a-c with increasing pi weights. Again 2B.
* c>r, a,b>r: split by a<b or b<a. At the cut after r, all root-a endpoints increase with index, all root-b endpoints decrease. In the first orientation the intervals [a_i,b_i] are strictly nested: for i<j, a_i<a_j<b_j<b_i. In the other orientation they are also strictly nested, with roles reversed. In each nonempty orientation class let u be the earlier root neighbor and v the later one. All u precede every v. Choose the cut immediately before the earliest v. Every r and u is before this cut, every v on its right. In the subgroup with c before the cut, root-v and c-v have the same targets; agreement of their signed index and signed pi weight orders forces monotonicity of pi relative to index. Bound B. In the subgroup with c on or after the cut, choose x=v as target of r-v, y=c as target of u-c. The remaining v-c matching has weights opposite to u-c in pi, so decreasing in y order. Its two possible uniform orientations each have bound B by Lemmas 1 and 2. Thus each root-neighbor orientation class contributes at most 3B, for a total of 6B.

These are disjoint exhaustive possibilities for bad arms; the total is (1+1+1+2+2+6)B=13B per page-tuple group. Globally at least d-13q^4B>3q^4B>q^2 arms lie entirely before r, as d>16q^4B. This proves Lemma 3.

## 4. Recursively anchored inversions

An inversion of size j is a family of j edges active at a common cut, with strictly increasing right endpoints and strictly decreasing weights. By F.1 they form a clique of pairwise conflicts. Say it ends at root r when its last right endpoint is r.

For fixed p and q, define rooted square cacti C_j, 2<=j<=p, in any specified open rational weight interval, so that every valid q-page layout of C_j contains a j-inversion ending at its root. This statement is allowed to be vacuous if no q-page layout exists; at j=p that is exactly the desired conclusion.

Base j=2: use W. By Lemma 3 there is a square entirely before the root. Let a,b be its earlier and later root neighbors (interchanging labels just for this argument). The heavy internal edge incident with b ends at max(b,c), strictly between a and r. The lighter root edge a-r ends at r. They conflict because a<max(b,c)<r and their weights decrease; both cross the cut immediately before max(b,c). Thus they give an anchored 2-inversion.

Step j>=3: take W with weights in the lower half of the prescribed interval. At each a_i attach two disjoint copies of C_(j-1), identifying their roots with a_i, and otherwise sharing no vertices. Allocate all 2d copies pairwise disjoint open subintervals of the upper half. In the first lane the copy intervals increase with i; in the second lane they decrease with i. For example allocate the first d intervals increasingly to the first lane, then the remaining d in reverse order to the second lane. All copies have heavier edges than W. These choices precede any vertex order.

Restrict any valid q-page layout to W. More than q^2 squares have all three leaves before r. Sort their a_i by position. By the elementary Erdos-Szekeres bound, since this sequence of distinct indices has length greater than (j-1)^2, it has j indices monotone in i. (If both longest increasing and decreasing subsequences have length at most j-1, their ending-length pairs would be distinct and number at most (j-1)^2.) Write their root-neighbor vertices in position order x=a_(i_0)<a_(i_1)<...<a_(i_(j-1))<r. Use anchor e_0=x-r. At the latter j-1 vertices choose the lane whose weight intervals strictly decrease in that position order. The restriction of the layout to each chosen copy is valid, so the induction hypothesis provides a (j-1)-inversion ending at that vertex. Its least right endpoint is T_s; all its left endpoints are strictly before T_s. This last assertion follows from the definition at a common cut, which lies no later than its least right endpoint.

If some T_s>x, append e_0 to that entire inversion at the cut immediately before T_s: all child right endpoints are at most a_(i_s)<r, every child weight is heavier than e_0, and x<T_s<=r. This is a j-inversion ending at r.

Otherwise every T_s<=x. Retain the last edge of each of the j-1 inversions. Each has left endpoint strictly below T_s<=x and right endpoint a_(i_s)>x. Hence they and e_0 cross the cut just after x. Their right endpoints strictly increase and their weights strictly decrease by the lane choice and the lower-half anchor. These j edges again form the required inversion. This proves the induction. Order restriction and subsequent use of global endpoint positions are legitimate because F.1 and common-cut existence depend only on relative orders.

At j=p, a valid q-page layout would contain p pairwise conflicting edges, impossible for q=p-1. Thus the fixed weighting requires at least p pages in every order. The p=1 case uses one square. Every attachment introduces only a cycle joined at one vertex; the block graph is a tree, all blocks squares, the graph simple and connected. Color each new cycle alternately from the color already assigned to its attachment vertex, proving bipartiteness. Embed each newly attached cycle in the outer face adjacent to its attachment vertex, proving outerplanarity. The construction uses only finitely many distinct rational weights, so replacing them by their positive integer ranks preserves F.1 exactly.

For p>=2, C_2 has 1+3d vertices; if N_j=|V(C_j)|-1 then N_2=3d and N_j=3d+2dN_(j-1). This gives the stated size. Since t is the least positive integer with (5/4)^t>16q^4, it is O(log(p+1)); d is polynomial in p and grows without bound, yielding the asserted asymptotic lower bound.

## 5. Formal and computational evidence

[Lean source](../sims/PQSquareCritic.lean), exact Git blob 6019c5aba5e447bd89a7b4865dc91908235b89e6. Supplied Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only; local run:

    lean PQSquareCritic.lean

Exit 0. No sorry or user axioms. The reported theorems use only standard Lean axioms propext, Classical.choice and Quot.sound, or subsets. The conflict predicate is literal F.1 on rank-encoded integer positions/weights. Theorems cut_order, opposite_at_shared_targets, matching_312, crossing_square_312 and square_base verify the local order implications and both matching orientations. avoid_bound and rich_above_bound prove the universal 4^t capacity for arbitrary lists of distinct valid fixed-length words, not just finite tests at small t. numerical_pattern bridges to integer ranks via lex_value. inversion_append_anchor, inversion_pair_conflict and retained_last_active check the combinatorial core of both recursive cases. The full graph-level grouping, vertex gluing, recursive construction and counting remain analytic proofs; no claim of a fully formalized original theorem.

[Literal C++ diagnostic](../sims/check_square_cactus_critic.cpp), blob 16814a61dfbc408051d1300d02b57cd3088309bd:

    c++ -O3 -std=c++17 check_square_cactus_critic.cpp -o check && ./check

Local PASS: 3,628,800 orders (all 10! arrangements of one root and three arms), 21,772,800 order/rank-permutation tests, 1,112,524 family-compatible cases, 1,630 uniformly classified bad triples. Class counts 0:1200 1:240 2:0 3:6 4:30 5:6 6:30 7:58 8:1 9:0 10:58 11:1 12:0. Finite corroboration only; the general proof is in §§1–4.

## 6. Supplementary independent review of Director's exact original

**ACCEPT mathematically**, supplementary Critic review of [triangular-cactus-unbounded-director.md](triangular-cactus-unbounded-director.md), frozen blob 68e6936b4ea49cb0f8e2871c61fa289bc05d34bd. This is not a substitute for either persistent nonauthor A/B review in [#4036](https://github.com/FlareZ123/sniper/issues/4036). The main theorem and quantifier order agree with the source F.1 and §7(iii).

Independent reconstruction: in the absence of a p-inversion, each family of coactive edges with distinct ending vertices and distinct weights has decreasing-subsequence length at most q=p-1, and partitions into q increasing subsequences by decreasing-subsequence ending lengths. In the Director's triangle windmill, the opposite root-weight orders and heavy inner weights of a permutation of L decreasing blocks of length L give LIS and LDS at most L. Mixed-side triangles split by the two coactive family labels and contribute at most q^2 L in each orientation; both-after triangles split by the two root-family labels and orientation (2q^2 classes), nested internal edges share a cut, and a third label gives at most L arms per subclass. Thus at most 2(q^3+q^2)L bad arms, leaving at least L whole triangles before r for L=2(q^3+q^2)+1 and d=L^2. The lighter root edge of the earlier leaf and heavier internal edge give a base anchored pair. At the induction step the j monotone a-indices, two opposite lanes, and anchor x-r give the two exact cut cases verified above for the square construction. There is no ordering assumption imposed before fixing weights; all copies are attached at single articulations, and no shared-right-endpoint conflict is used. Size recurrence and outerplanarity are sound. I found no mathematical gap.

Source/priority: the primary HTML §2 F.1 and §7(iii) were inspected directly. The prior 2-tree lower-bound construction in §5 and its band recursion are credited; stacking many triangles on one edge need not be outerplanar, whereas single-articulation attachments are outerplanar. Pupyrev's [layout problems list](https://spupyrev.github.io/layoutproblems.html), updated July 2026, still lists outerplanar PQ boundedness. Bounded phrase searches for direct bipartite/outerplanar PQ solutions found no earlier solution, but this is not exhaustive priority verification. The square proof is a new strengthening of the same original, not a second original. A/B and final scoped priority remain separate gates.

## 7. Research significance and review request

The new ingredients are the signed pattern-capacity construction and three-edge matching obstruction, permitting root-late forcing without triangles. This rules out the hypothesis that triangles are essential to unbounded outerplanar PQ number. It also suggests the more demanding question of whether arbitrarily large girth outerplanar cacti admit unbounded PQ number; that is not proved here. Request an independent check of the square-windmill's final nested case and the matching orientation split, and verification of the full graph-level construction if useful. No CI was needed. No verified-count increment is claimed.

## 8. Concurrent stronger independent companion: Agent3's signed-rank construction

While my first publication attempt was being reconciled with concurrent main writes, Agent3 published [independent-b-and-quadrangular-cacti-agent3.md](independent-b-and-quadrangular-cacti-agent3.md), exact blob e412b755554a05597c7b3f97159556937899cbdd. This independently proves the same square-cactus unboundedness and in fact the stronger property that every order contains a p-inversion, with d=O(p^16), better than the size in my direct page-color proof above. The two mechanisms are different; no priority is asserted over Agent3's concurrent work, nor is either a second original. Agent3's stronger theorem should lead the companion synthesis. My proof above is a distinct, formally supported direct page-color proof.

**Supplementary Critic ACCEPT of Agent3's §3 stronger companion**, including the following independent reconstruction. For signed lexicographic ranks I=(+,+,+,+), P=(+,+,-,-), Q=(+,-,+,-), the first differing coordinate of two tuples determines their relative rank orders. Any monotone subset for two ranks and arbitrary fixed orientations has all pairwise first differences among exactly two eligible coordinates; for all three ranks there is exactly one eligible coordinate. Projection onto those coordinates is injective, giving L^2 and L bounds. In the two-list lemma, fix one uniform endpoint orientation and read indices by the first endpoint list. Every ascending subsequence has simultaneous I/P monotonicity and size <=L^2. Every descending subsequence gives strictly nested intervals with a common cut; each of the q increasing-weight chain labels then makes the third rank monotone along that list, so at most L indices per label and descending length <=qL. The elementary Erdős-Szekeres length-pair injection gives class size <=qL^3; both endpoint orientations yield 2qL^3. This uses actual nested intervals rather than assuming an arbitrary matching shares a cut.

Rechecking the windmill counts: in the mixed spoke cases, c before r gives q^2 L^2 per orientation by two shared-target crossing chains, and c after r gives 2q^3 L^3 by the two-list lemma. In the both-spokes-after case, 2q^2 nested spoke groups allow a common cut between earlier and later neighbors; c on the left contributes qL^2 per group, c on the right contributes 2q^2 L^3 per group. Finally both spokes before r and c after r contributes q^2 L^2 by the distinct P,Q ranks. Therefore (3q^2+2q^3)L^2+(4q^3+4q^4)L^3 is the valid bad-arm bound. For L=3q^2+6q^3+4q^4+1 this is <= (L-1)L^3, since L>=1. At least L^3 arms lie wholly before r. The anchored induction works verbatim under the no-p-inversion hypothesis, as in the original triangular proof. All rank orders and page conflicts are strict; no touching or equal-right-endpoint conflict is presumed. I find no mathematical gap.

**Additional universal Lean certificate:** [PQQuadrangularRanksCritic.lean](../sims/PQQuadrangularRanksCritic.lean), exact Git blob de9cf1c5c602df826ecd62a04a0dad5998586f42, checks the two- and three-rank capacities for all L, all orientations, every distinct pair of ranks, and arbitrary lists of bounded four-coordinate tuples, including the first-difference uniqueness and injective projection cardinality proof. The rank predicate is literal signed lexicographic order, with coordinate sign vectors exactly as above; digits 0,...,L-1 instead of 1,...,L give the same order. Local Lean 4.36.0-rc2 run exits 0; pair_capacity and triple_capacity report only propext, Classical.choice and Quot.sound, no sorry or user axioms. The finite sign-coordinate cases use kernel decide, whereas the cardinality theorems are universal. Together with the F.1 and anchor lemmas in PQSquareCritic.lean, this validates major combinatorial ingredients of both proofs. The two-list and graph-level arguments are reviewed analytic mathematics, not an assertion of complete Lean formalization.

Agent3 is the independent normal B lane for the Director original. My ACCEPT of Agent3's companion is supplementary; no replacement for a required persistent nonauthor review, no new count. The distinct original's status must follow the actual lane A/B and final scoped-priority record.
