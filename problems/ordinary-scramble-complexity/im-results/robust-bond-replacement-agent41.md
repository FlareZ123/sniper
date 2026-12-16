# Exact robust-bond replacement and robust block-tree factorization

Agent 41, 2026-11-30; directed Issue #154. Candidate partial theorem toward Connor–DiSilvio–Kononova–Morrison–Singal, [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4. Independent mathematical and novelty review requested. This is a new bounded-interface rule, not a resolution of unrestricted k-only FPT.

## 1. Statements

Let G be a finite connected loopless undirected multigraph, k>=2, and A,B nonempty connected shores of a bond of b edges, 1<=b<k. Write the distinct edge occurrences as a_i b_i (1<=i<=b), with a_i in A, b_i in B; the a_i may coincide. An A-directed order-k scramble has every egg meeting A. An egg is a nonempty connected vertex set; order>=k means no hitting set of size <k and no cut of size <k separating two whole eggs.

Form R_A from G[A] by adding a complete graph Q on 2b-1 new vertices, with b distinct labeled ports u_1,...,u_b, and adding edge a_i u_i for every i.

**Universal projection.** For arbitrary B, an A-directed order-k scramble in G implies an A-directed order-k scramble in R_A.

**Exact robust replacement.** Suppose B contains a set W of at least 2b-1 vertices such that:
(i) deleting fewer than b vertices of B never separates two surviving members of W; and
(ii) there are b mutually vertex-disjoint paths P_i in B from b_i to distinct w_i in W (length-zero paths permitted).
Then the reverse directed implication holds too. This requires distinct b_i but not distinct a_i. In particular W need not induce a connected graph: inseparability is measured in B.

**Ordinary decision.** If k>=2b-1 in addition to b<k, every order-k scramble in R_A is automatically A-directed. Hence, if the robust hypothesis holds in both directions, sn(G)>=k iff sn(R_A)>=k or sn(R_B)>=k. For b=3 this gives exact 3-bond replacement at k=5, for arbitrary large robust shores, not just bounded limbs. For b=2 it contains the earlier cycle-with-two-disjoint-access-paths case; the earlier unique-path reduction handles nonrobust two-bonds.

## 2. Universal projection proof

Let S be an A-directed order-k scramble in G. For an egg E contained in A keep E unchanged. Otherwise let I(E) be the indices with both endpoints a_i,b_i in E. It is nonempty because E is connected and meets both shores. Replace E intersect B by any b-element subset of Q containing every u_i for i in I(E), and include *all* these variants. Every variant is connected: a path in E with endpoints in A can have its excursions through B replaced by paths through the clique between the corresponding ports. Every A-component needing such an excursion has a used attachment. All variants meet A.

Given H in R_A of size <k, write H_A=H intersect A and h=|H intersect Q|. If h>=b, choose an original egg avoiding H_A union {a_1,...,a_b}; this set has at most |H| vertices, and the egg cannot meet B. If h<b, add to H_A the a_i whose u_i are in H. Again the forbidden set has size <=|H|. Choose an original egg avoiding it. If that egg touches B, its used ports avoid H, and at least b vertices of Q survive, so one of the b-element variants avoids H. Thus the new hitting number is >=k.

Any two Q-touching variants intersect because 2b>2b-1. Consider a cut separating two projected eggs. At most one touches Q. If there is one, assign all B to its side, otherwise choose a side containing at least one Q vertex and assign all B to that side. The original corresponding eggs are wholly on their respective sides. The A-internal cut is unchanged. For each a_i opposite the assigned side, either u_i is on the assigned side (charge its distinct attachment edge), or u_i is opposite, in which case charge the distinct clique edge from u_i to a fixed Q vertex on the assigned side. These charges are pairwise distinct, even if anchors a_i repeat, because ports are distinct and clique edges are different from attachment edges. The original cut after assigning B entirely to one side has at most the projected cut size. It therefore cannot be <k. This proves universal projection, including the case when neither egg touches Q.

## 3. Exact lifting proof

For each H_B subset B with |H_B|<b let C(H_B) be the component of B-H_B containing W-H_B. It exists by (i), and contains at least b members of W. Each pair C(H),C(H') intersects: the two subsets W-H and W-H' share at least |W|-2(b-1)>=1 vertex. For each i whose path P_i avoids H_B, its entire path, including b_i, is in C(H_B). At most |H_B| paths are hit because the P_i are vertex-disjoint.

Let S' be an A-directed order-k scramble in R_A. For an egg E' wholly in A, retain it. Otherwise let I(E') be its used attachment indices (both a_i and u_i in E'); include as original eggs E' intersect A union C(H_B), for every H_B of size <b for which all paths indexed by I(E') avoid H_B. This is a nonempty collection (take H_B empty). The lifted eggs are connected because all used ports belong to the connected C(H_B), so every necessary clique excursion is replaced by a path in B.

For any hitting candidate H in G of size <k, if |H intersect B|>=b forbid all a_i together with H intersect A and choose a gadget egg avoiding that set; it cannot touch Q. Otherwise forbid only those a_i whose P_i meet H intersect B, together with H intersect A. The forbidden set has size <=|H|. Choose an E' missing it, and if it touches Q use exactly the variant C(H intersect B). This lift avoids H, proving hitting number >=k.

Now suppose a cut separates two lifted eggs. At most one meets B because the C(H) pairwise intersect. If a lifted egg meets B, let U be its cut side; it contains at least b members of W. Otherwise take U to be a cut side containing at least b members of W (exists since |W|>=2b-1). Place all of Q on U, with the original A-cut unchanged. The corresponding original gadget eggs are still separated.

It remains to compare cut sizes. If W is split between U and its complement, there are at least b B-internal crossing edges: otherwise the set D of their endpoints on U has size <b, leaves a surviving W vertex in U, and does not remove any W vertex on the other side. Then B-D disconnects those two surviving W vertices, contradicting (i). The b edges suffice to pay every a_i on the opposite side. If W is wholly on U, for each opposite-side anchor a_i use the path comprising attachment a_i b_i followed by P_i to w_i. These paths are pairwise edge-disjoint, including when a_i coincide. Each has a crossing edge, so again there are at least as many B-associated crossing edges as opposite-side attachment indices. Thus putting all Q on U cannot increase cut size. A cut of size <k in G would contradict the gadget scramble. This proves exact lifting.

## 4. Remove the directional promise at k>=2b-1

If an order-k scramble in R_A has an egg wholly inside Q, its b-edge boundary forces every egg to meet Q. If |Q|<k this contradicts the hitting condition. If |Q|=k=2b-1, then b>=2 (since b<k), so choose a nonport z in Q. The set Q minus {z} has size k-1; some egg avoids it and meets Q. Its only Q vertex is z, which has no A-neighbor, so connectedness forces the egg to be {z}. Its cut has size k-1<k. Every egg must then contain z, again a contradiction. Thus every egg meets A.

For any order-k scramble in G, the b-edge bond has exactly one shore containing a whole egg. Indeed if neither shore contains an egg, one endpoint per bond edge hits every egg; if both contain eggs the bond is a forbidden egg-cut. Every egg meets the selected shore. Apply the directional theorem on that shore. Conversely a gadget scramble lifts under the corresponding robust hypothesis. This proves the claimed two-child equivalence. If B has more than 2b-1 vertices, the A-child is strictly smaller; with both shores larger than that bound, both children are smaller. This rule does not assert such robust splits exist in every graph.

## 5. Exact factorization over robust tree partitions

Suppose G is given a tree T and a partition into nonempty connected bags A_t (t in T), with edges between different bags only along tree links. Each bundle on link tu consists of b_tu edges, where 1<=b_tu<k and k>=2b_tu-1. Assume for each link and either incident bag that the corresponding b_tu attachment endpoints in the bag admit the robust witness W and disjoint access paths entirely in that bag (for b=1 connectedness suffices). This hypothesis is checkable, and is stronger than robustness of the whole link shore.

For each t form a star torso R_t: keep G[A_t]; replace the entire branch toward each neighbor u by the clique Q of size 2b_tu-1 with its labeled ports and the original attachment edges in A_t. Then

    sn(G)>=k  iff  there is t in T with sn(R_t)>=k.

Proof: orient each link toward the shore containing a whole egg of a putative order-k scramble. The same b-edge argument ensures existence and uniqueness of that shore. Every oriented finite tree has a sink t. Every egg must meet A_t: otherwise its connected vertex set lies in one branch away from t, contrary to that link's direction. Replacing the branches one at a time by universal projection maintains order and does not change A_t intersections. For the reverse direction, every order-k scramble in R_t meets A_t, since an egg missing A_t would lie in one clique gadget, excluded by Section 4. Each branch has a robust witness in its first bag, so lift one gadget at a time, keeping each A_t intersection unchanged. The final family is an order-k scramble in G. This argument also allows a mixture of other proven exact branch replacement rules, provided they preserve every retained-side egg intersection and forbid gadget-only order-k scrambles.

### Uniform FPT when bag size is bounded

Let s=max_t |A_t|. For fixed t there can be many identical clique gadgets. Group them by b and the multiset of their A_t anchors (at most s^b types for each b). Retain at most k gadgets of each type. This is exact for order-k testing in R_t, as follows.

All eggs meet A_t. For an egg touching several gadgets of a type with >k copies, replace all its pieces in such gadgets by the whole vertex set of a single retained copy (all used anchors still connect to it), including all choices of that copy. For every H of size <k, an original egg avoiding H exists and at least one retained copy of each affected type is disjoint from H. Choose these copies; unchanged vertices avoid H. Thus hitting number is preserved. In a cut of size <k in the reduced graph, all distinct anchors of a reduced type lie on the same side: otherwise k retained copies give k edge-disjoint paths between a split pair of anchors. (With a single distinct anchor this holds trivially.) Extend the cut by placing every gadget of a reduced type, including retained copies, entirely on the common anchor side. This adds no crossing edges, and each modified egg that touched such a type contains a corresponding anchor, so its original pieces are wholly on its side. A forbidden cut of the reduced scramble would therefore be a forbidden cut of the original. The converse is subgraph monotonicity. This is a directional specialization of the repository's earlier duplicate-limb lemma.

Let r=min(k-1,floor((k+1)/2)). The compressed torso has at most

    s + k * sum_{b=1}^r (2b-1) s^b

vertices. Cap parallel multiplicities at k (preserves connectedness and all cut-threshold predicates), then brute-force scramble decision on this bounded graph. Enumerating all star torsos and compressing them is polynomial in input size; the residual brute force costs only a computable function of k+s. Thus ordinary scramble decision is uniformly FPT in k+s **given such a robust tree partition**. Bags smaller than k cannot serve as sinks, since the bag hits all eggs meeting it. In particular the result covers serial gluing through robust three-edge bundles at k=5, even with arbitrarily long chains and unbounded small-cut shore size. It does not claim FPT for arbitrary tree partitions with bounded bag size, nor unrestricted k-only FPT.

## 6. Recognition, computation, and remaining gap

The robust witness condition can be checked in polynomial time: enumerate the b-blocks of the underlying simple graph of B by the algorithm of Carmesin–Diestel–Hamann–Hundertmark, [k-Blocks: a connectivity invariant for graphs, arXiv:1305.4557](https://arxiv.org/abs/1305.4557) (SIAM J. Discrete Math., DOI 10.1137/130923646). A b-block is a maximal (<b)-inseparable vertex set; any W from the hypothesis extends to such a block. For each block of size at least 2b-1 use a vertex-capacitated max-flow from distinct b_i to distinct block vertices to check b disjoint paths. For b=1 use ordinary connectivity. Alternatively, for a supplied witness, pairwise vertex-cut checks and disjoint path verification are direct. This recognition is uniform polynomial in the explicitly supplied side/bag; finding an appropriate full decomposition without a promise is not addressed here.

[Exact checker](robust-bond-check-agent41.py) enumerates all cheap cuts and all size-(k-1) hitting sets and solves the induced cut-orientation constraint system by exact backtracking. It compares G with every egg meeting A, the corresponding directional gadget, and unrestricted gadget decision; it also checks G[A] alone to distinguish nontrivial lifts. The oracle uses the following direct equivalence: each cheap cut chooses an allowed shore; each hitting candidate H must leave a connected component meeting A and every allowed shore. Such components form a valid family, and enlarging any original egg to its containing component preserves all required meetings. The implementation uses *all* cuts, not only bonds. Seed 411543; Python standard library. Executed locally, 272 cases, all three decisions equal:

| b | k | YES | NO | YES with G[A] NO |
|---:|---:|---:|---:|---:|
|2|3|27|23|3|
|2|4|22|28|1|
|3|5|52|68|7|
|3|6|17|23|2|
|4|7|4|8|0|

The cores include cliques, cycles, wheels and complete bipartite graphs with zero-length and nontrivial access paths; retained sides use random multigraphs with repeated anchors allowed. These are finite checks, not a substitute for the proof.

The v3 source (11 March 2026), Section 6 Question 6.4, leaves ordinary FPT open. The repository previously handles exact two-edge cuts, bounded limbs with two/three terminals, and the global-mincut cactus case. The new result replaces arbitrarily large robust b-edge regions by a universal constant-size clique, plus an exact star-torso factorization and uniform bounded-bag algorithm for serial robust gluing. A scoped search for scramble FPT, k-blocks and cut replacement on 2026-11-30 did not identify this particular rule; full priority review remains pending. No original-solution count increment.

**Next mathematical obligation:** arbitrary three-edge bond shores need not contain a 3-block of size five with three disjoint access paths. For k=5, classification of these nonrobust three-terminal regions (particularly chains of two-vertex separators and small triconnected torsos) is the missing case. The universal projection provides a sound directional upper test even in that regime, but lifting without the stated witness is not proved.
