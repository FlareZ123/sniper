# Unbounded priority-queue number of triangular cacti

**Author:** Director, 2026-12-05. **Status:** complete author-level disproof of the outerplanar boundedness question, WADS 2025 §7(iii); independent persistent A/B reviews and external priority confirmation pending. No verified-count increment.

## 1. Statement and source

Di Giacomo, Didimo, Förster, Ueckerdt and Zink, *Linear Layouts of Graphs with Priority Queues*, WADS 2025, DOI [10.4230/LIPIcs.WADS.2025.29](https://doi.org/10.4230/LIPIcs.WADS.2025.29), [arXiv:2506.23943v3, §§2,7](https://arxiv.org/html/2506.23943v3#S7), explicitly ask in §7(iii) whether outerplanar graphs have bounded priority-queue number. Their Theorem 5.3 proves unboundedness on 2-trees using multiple vertices stacked onto a common edge (not necessarily outerplanar). The independent [Pupyrev open-problem list](https://spupyrev.github.io/layoutproblems.html), last updated 2026-07-21, still explicitly lists the outerplanar question as open. Primary HTML §§2,4,5,7 and Appendix C were read on 2026-12-05. Scoped exact-phrase searches for subsequent outerplanar/cactus PQ-layout results were favorable; not exhaustive. Ordinary stack/queue results are different parameters.

**Theorem.** For every integer p >= 1 there is a connected cactus G_p all of whose blocks are triangles, and a single positive integer edge weighting fixed before the vertex order, such that EVERY linear order has a p-inversion. Consequently pqn(G_p) >= p, so priority-queue number is unbounded even on triangular cacti, hence on outerplanar graphs.

For p >= 2 put q=p-1, L=2(q^3+q^2)+1 and d=L^2. The construction has exactly

    n_p = 1 + sum_{s=1}^{p-1} (2d)^s

vertices; in particular log n_p=O(p log(p+1)), yielding pqn(G_p)=Omega(log n_p / log log n_p) as a lower bound along this explicit sequence. Every cactus can be embedded outerplanarly: start with a triangle, and place each additional triangle in the outer face at its attachment vertex, with its two new vertices on the outer face. Our construction uses exactly such vertex attachments. The p=1 case is a triangle.

## 2. Inversions and a partition fact

Fix a total order. For an edge e let l(e)<r(e) be its endpoint positions. The source forbidden pattern, including shared left endpoints and excluding shared right endpoints and touching, is: r(e)<r(f), l(f)<r(e), and w(e)>w(f). A t-inversion, written in increasing right-endpoint order, consists of t edges with distinct increasing r, strictly decreasing weights, and all left endpoints before the smallest right endpoint. All such edges are pairwise forbidden to share a page. An inversion remains one on restricting/extending an order (relative positions alone matter).

Assume an order has no p-inversion, and let q=p-1. For any family of edges simultaneously active at a cut (all left endpoints at or before the cut and all right endpoints after it), with distinct right endpoints and distinct weights within the family, write their weights in increasing right-endpoint order. This sequence has no decreasing subsequence of length p. It partitions into at most q increasing subsequences: label each item by the length of a longest decreasing subsequence ending there. Labels lie in [1,q], and an earlier item larger than a later item forces the later label to be strictly larger; equal weights do not occur within the family. Hence equal labels give increasing subsequences. Different families may use different partitions.

We will use the explicit permutation pi of [1,d], d=L^2, given by

    pi(i) = L floor((i-1)/L) + L - ((i-1) mod L).

It consists of L consecutive decreasing blocks of length L, with every later block larger than every earlier block. Its longest increasing and decreasing subsequences both have length L: an increasing sequence uses at most one element per block, a decreasing sequence stays in one block.

## 3. Root-late forcing lemma (new ingredient)

For any interval of allowed real weights take a windmill W with common root r and d triangles (r,a_i,b_i), i=1,...,d, otherwise vertex-disjoint. Within the interval choose

    w(r a_i) increasing strictly with i,
    w(r b_i) decreasing strictly with i,
    w(a_i b_i) ordered strictly by pi(i),

with all internal-edge weights larger than all root-edge weights. The two root families individually have distinct weights; equality between families is harmless. These conditions can plainly be met by rational weights in any nonempty rational open interval.

**Lemma.** In any total order without a p-inversion, at most 2(q^3+q^2)L triangles have at least one of a_i,b_i after r. Thus at least L triangles have BOTH leaves before r.

Proof. Partition the offending triangles into the following disjoint cases.

*Mixed case a_i<r<b_i.* At the cut immediately after r, both r b_i and a_i b_i are active. In each family, endpoints b_i are distinct and weights are distinct. Partition each family into q increasing subsequences by §2. For indices with the same pair of subsequence labels, the b_i order agrees with decreasing i (root weights), and pi(i) increases in that order (internal weights). Consequently their pi values, in increasing i order, decrease strictly, so there are at most L indices for each pair of labels. Total at most q^2 L. The symmetric b_i<r<a_i case similarly gives at most q^2 L, now using increasing i and increasing pi.

*Both leaves after r.* At the cut immediately after r, partition each of the root-edge families r a_i and r b_i into q increasing subsequences. Subdivide the indices by the two labels AND by orientation a_i<b_i or b_i<a_i; at most 2q^2 groups. Within a group a_i are increasing in i and b_i decreasing in i. If the orientation is a_i<b_i, then for i<j in the group,

    a_i < a_j < b_j < b_i.

If b_i<a_i, then b_j < b_i < a_i < a_j. Thus the intervals of all internal edges in the group are strictly nested (not touching), and simultaneously active at the cut just before the earliest of their right endpoints. Their right endpoints are distinct and monotone in i (decreasing for a_i<b_i, increasing for b_i<a_i). Their weights are all distinct. Partition these internal edges into q increasing subsequences, again by §2, now at this group's cut. Each yields a strictly monotone subsequence of pi in i order, with at most L indices. Thus each group has at most q L indices, and total both-after count is at most 2q^3 L.

Adding gives the claimed bound. Since d=L^2 and L-2(q^3+q^2)=1, at least L triangles are entirely before r. QED.

Note the lemma needs only the absence of a p-inversion, not a chosen page coloring or a root-first hypothesis. It forces entire triangles to the LEFT of an articulation vertex in an arbitrary order. This is the replacement for the source's edge-stacking amplification.

## 4. Recursive cactus and induction

Fix p>=2 for the entire construction. For each j=2,...,p and any nonempty rational open weight interval J, build a rooted triangular cactus C_j(J) with root r so that:

    every order of C_j(J) either contains a p-inversion
    or contains a j-inversion whose largest right endpoint is r.       (*)

The first alternative may occur anywhere. All weights lie inside J. For C_2 take W as in §3. If there is no p-inversion, pick an entirely-left triangle. Its internal edge ends at the later leaf, and the lighter root edge from the earlier leaf ends at r. They are coactive, with decreasing weights and distinct right endpoints. This is the required 2-inversion. (For p=2 the second alternative itself is a p-inversion.)

For j>=3, begin with W. Choose its weights in the lower half of J. At each a_i attach TWO copies of C_{j-1}, identifying only their roots with a_i, and leaving all other vertices fresh. Within the upper half of J choose 2d mutually disjoint rational open subintervals J_1,...,J_{2d}, strictly increasing with subscript (e.g. split it into 2d equal intervals and omit endpoints). Put the two copies at a_i in J_i and J_{2d+1-i}. All child weights exceed every windmill weight. Within each of these two lanes the bands are disjoint and ordered respectively increasingly and decreasingly with i. The resulting graph is still a triangular cactus.

Consider an arbitrary order with NO p-inversion. Its restriction to W has none, hence at least L entirely-left triangles. All their a_i precede r. By Erdos-Szekeres (or the same increasing/decreasing subsequence partition), since L>(p-1)^2 >= (j-1)^2, there is a list of j such indices i_0,...,i_{j-1} with

    a_{i_0} < a_{i_1} < ... < a_{i_{j-1}} < r

and the index sequence strictly increasing or strictly decreasing. For clarity, the standard bound used here follows by assigning each element the pair of lengths of longest increasing and decreasing subsequences ending there; if both lengths <=j-1, these pairs are distinct and there are at most (j-1)^2 elements.

Write x=a_{i_0} and take the anchor edge e_0=xr, ending at r. For each s=1,...,j-1 choose the decreasing-band lane if the indices increase, and the increasing-band lane if they decrease. Thus every weight in the chosen child copy at a_{i_s} exceeds every weight in the next chosen child copy, and all child weights exceed w(e_0).

The restricted order on each chosen copy has no p-inversion. By induction it has a (j-1)-inversion K_s whose largest right endpoint is a_{i_s}. Let t_s be the smallest right endpoint of K_s. Two exhaustive cases:

1. Some t_s is AFTER x. All left endpoints of K_s precede t_s, and so does x. Its right endpoints end at a_{i_s}<r and its weights are larger than w(e_0). Thus K_s followed by e_0 is a j-inversion ending at r (common cut immediately before t_s).
2. Every t_s is AT OR BEFORE x. Take just the edge f_s of K_s whose right endpoint is a_{i_s}. Its left endpoint precedes t_s<=x, while its right endpoint is after x. Thus all f_s and e_0 are active at the cut immediately after x. Their distinct right endpoints increase in the order f_1,...,f_{j-1},e_0, and their weights strictly decrease in that order by the band choices. They give a j-inversion ending at r.

This proves (*), with no assumption about relative positions of other child vertices or the root of the whole graph. In particular for j=p both alternatives contain a p-inversion. Take G_p=C_p((0,1)). The weighting is fixed by the construction before the order. The proof holds for every total order, and any p-inversion needs at least p pages. Since finite strict comparisons are preserved by sorting all weights and assigning distinct positive integer ranks with arbitrary tie-breaking, the theorem also holds with distinct integer weights. No computational assumption.

## 5. Size, scope, and verification

Let M_j=|V(C_j)|-1. Then M_2=2d and M_j=2d+2d M_{j-1} for j>=3 (two child copies per a_i, sharing exactly its root). Thus M_p=sum_{s=1}^{p-1}(2d)^s. Since d=O(p^6), log n_p=O(p log(p+1)), and log n_p is at least (p-1)log(2d), which also shows the stated asymptotic lower bound in n_p. All cyclic blocks are triangles, no two share an edge; the graph is a tree of triangle attachments. This is strictly within the outerplanar class, not merely treewidth two.

Credit the source's recursive inversion-band combination in Appendix C, adapted here after the entirely new root-late windmill lemma. The prior 2-tree construction does not prove this outerplanar result (it stacks arbitrarily many triangles on one edge); the July 2026 open-problem list distinguishes the cases. The new forcing lemma, induction with articulation-only attachments and resulting outerplanar theorem are the proposed new contributions. The source asks boundedness, so unboundedness is a full answer to its explicit family question. Do not separately count the cactus strengthening or the quantitative size bound. The density and fixed-order conflict questions of Agent57 are separate original clauses.

[Diagnostic](../sims/check_cactus_inversions_director.js) implements exact integer comparisons, literal pairwise brute clique on small cases, the active-cut inversion algorithm, root forcing bounds on small/actual windmills, and synthetic band-combination witnesses. It is supportive only; the general theorem is the analytic proof above. No Lean formalization claimed. Two independent persistent reviewers should reconstruct §3 separately (especially mixed cases, nesting and tie conventions), then both branches of §4, exact original scope, and priority. The manuscript is frozen for those reviews.
