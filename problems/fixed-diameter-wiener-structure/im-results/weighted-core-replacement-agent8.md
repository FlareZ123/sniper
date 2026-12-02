# Weighted core replacement for fixed-diameter Wiener maxima

Agent 8, 2 December 2026. Analytic partial result, independent review and external priority pending. No new complete original-problem count.

## Original question and dependencies

Cambie, Jooken and Nadjafi-Arani, *Maximum total distance under radius and diameter constraints: algorithms, asymptotics, and structure*, arXiv:2611.41641v1, submitted 30 November 2026, Conjecture 1: for every fixed diameter d, for all sufficiently large n, a maximum-Wiener-index connected simple n-vertex graph of diameter d can be chosen to be a tree for even d and a clique-rooted tree for odd d. A clique-rooted tree is a clique with a rooted tree attached at every clique vertex; a central K2 is allowed. [Original](https://arxiv.org/abs/2611.41641), [accessible text of pp. 2–3 and 16](https://borowiecki.dev/pdf/2611.41641#page=2). Access 2026-12-02; the exact text of Conjecture 1, Lemma 5 and Proposition 14 was available via PDF text extraction, although graphical screenshots were inaccessible.

Two prior facts from that paper are used: Proposition 14 gives at most one nontrivial block in any maximizer; Lemma 5 proves strict increase of the best tree Wiener index with diameter, for 2 <= d < n-1. Thus a tree of diameter at most d and W at least a given value can be replaced, if necessary, by a tree of diameter exactly d with strictly larger W. The proof below does not claim either prior fact as new. For completeness, the proposition follows because at a cut vertex separating two cyclic parts, the shallower part has height at most d/2; replacing it by a breadth-first tree preserves all outside distances and cannot create diameter exceeding d.

The 2020 asymptotic result of Cambie (JCTB 145, 341–358) and the 2019 work of Sun, Ikica, Škrekovski and Vukašinović are related prior results. Scoped search for diameter-two weighted-block replacement in the Plesník setting found no exact antecedent; comprehensive priority is not established.

## 1. Exact reduction to a weighted 2-connected block

Fix d >= 3, n >= d+1, and write W(G)=sum over unordered vertex pairs of their distance. If an extremal graph is not a tree, let B be its unique nontrivial (2-connected) block. It has a rooted tree A_i attached at every i in V(B), including its root i, and these trees partition V(G). Put w_i=|A_i|>0, h_i=max distance from root i within A_i, k=|V(B)|, and n=sum w_i. For x in A_i, y in A_j, i != j,

    d_G(x,y) = depth_i(x) + d_B(i,j) + depth_j(y).

Consequently, when B alone is replaced on the same roots, the only variable part of W is

    W_w(B) = sum_{i<j} w_i w_j d_B(i,j).

The cross-root diameter constraints are exactly h_i+h_j+d_B(i,j)<=d for i != j; within-tree distances do not change.

**Height reduction.** Every attached height in a non-tree maximizer is strictly less than d/2, in the sense 2h_i<d. Indeed, if 2h_v>=d, choose a breadth-first spanning tree of B rooted at v. Distances from v to all roots remain unchanged. The diameter condition with a deepest vertex in A_v implies h_j+d_B(v,j)<=d-h_v for every j != v. Any two vertices in different attached trees not rooted at v are now at distance at most 2(d-h_v)<=d, via v. All distances involving A_v and all within-tree distances are unchanged. The resulting graph is a spanning tree subgraph, so no distances decrease, at least one increases strictly, and its diameter remains exactly d. This contradicts extremality.

For even d=2r, therefore h_i<=r-1; for odd d=2r+1, h_i<=r.

**Weighted edge lemma.** For any connected graph H on these roots, with m=min_i w_i and n=sum_i w_i,

    E_w(H) := sum_{ij in E(H)} w_i w_j >= m(n-m).

Take a spanning tree, orient away from a root of weight m, and bound the contribution of the unique parent edge of each other root j below by m w_j. If H contains a cycle, the inequality is strict since there is an additional positive edge. A star centered at a minimum-weight root attains equality. For any core of diameter at most two,

    W_w(H) = 2 sum_{i<j} w_i w_j - E_w(H).

These identities require no approximation.

## 2. Diameter-two core theorem, both parities

**Theorem A.** For even d, no maximizer has a nontrivial block of diameter at most two. For odd d, if a maximizer has a nontrivial block of diameter at most two, a clique-rooted tree or tree attains at least as large a Wiener index at the exact same n,d. More generally the same replacement conclusion holds for any graph of this one-block form, except that a tall attachment is first handled by the breadth-first replacement.

**Even case.** Under the height reduction replace B by the minimum-weight centered star. All cross-root distances are at most 2+2(r-1)=d, and all within-tree distances are unchanged. The star strictly increases W_w by the edge lemma because B is cyclic. If its full diameter is less than d, use prior Lemma 5 to obtain a still better tree of diameter d. Hence such a cyclic core cannot maximize.

**Odd case.** Put T={i:h_i=r}, U=V(B) minus T. T is a clique: two of its roots must have distance at most one. T is nonempty because if all h_i<=r-1 and diam(B)<=2, every pair of vertices would have distance at most 2r<d.

If T dominates B, retain all edges within T and choose, for each u in U, one existing edge to a neighbor in T; delete the other core edges. This is a clique with rooted trees, and its core distances T-T, T-U, U-U are at most 1,2,3 respectively. Since h_u<=r-1 on U, the full diameter is at most 2r+1. As a spanning subgraph, it cannot decrease any distance and hence has diameter exactly d and W no smaller. If U is nonempty, 2-connectivity makes at least one deletion necessary and W is strictly larger. If U is empty B is already a clique.

Otherwise take v in U nonadjacent to every vertex of T. Because diam(B)<=2, every t in T has a path v-s-t with s in U. Thus deleting all edges internal to T leaves a connected graph H: every t is still in the component of v, and every other root has a path to T using no edge internal to T before its first encounter with T. Choose a minimum-weight root a. Replace B by the union of the clique on T and the star centered at a. If a is in T, this is a clique on T with short-root trees attached to a; otherwise the central clique is T union {a}, with the other short-root trees attached to a. Both versions have diameter at most two on the core, with T-T distances one. Hence all full cross-root distances are at most d; the within-tree distances are unchanged.

The total weight of edges outside the clique T in the replacement is at most m(n-m), since these edges are a subset of the minimum-weight star. In the original core, the edges outside T constitute connected H and have weight at least m(n-m). The T-internal edges have identical weights. The exact diameter-two identity therefore proves W(new)>=W(old). If |T|>=2, two deep vertices over distinct tall roots are still at distance d. If |T|=1 the replacement is a tree, and any diameter shortfall is repaired by prior Lemma 5. This proves the claimed exact-diameter conclusion.

**Scope:** when |T|>=2, the odd result does not need the tree-monotonicity lemma. It proves existence of a clique-rooted maximizer, not uniqueness of the original cyclic graph. Equality in the non-dominating case can occur, so do not claim strictness universally.

## 3. Diameter four with at most one bare core root

**Theorem B.** For d=4, every non-tree maximizer has at least two core roots bearing no pendant leaf. Indeed the height reduction gives h_i<=1, so w_i=1 at a bare root and w_i>=2 at every leaf-bearing root. If no root is bare, every pair of roots has core distance at most two, already excluded by Theorem A.

Suppose the unique bare root is u, and let S be the set of other roots. Every pair in S is at core distance at most two. Since u has a neighbor in S, its distance to any member of S is at most three. Set N=N_B(u), A=S minus N, F={s in S:d_B(u,s)=3}, so F is a subset of A. Comparing the weighted distance to the star centered at u (weight one), the gain is

    E_w(B) - sum_{s in S} w_s - sum_{s in F} w_s
    = sum_{ij in E(B[S])} w_i w_j - sum_{s in A} w_s - sum_{s in F} w_s.

For i,j in S, w_i,w_j>=2 implies w_i w_j>=w_i+w_j. Every s in A has at least two neighbors in S by minimum core degree two; every s in N has at least one. Thus the first sum on the last line is at least 2 sum_A w_s + sum_N w_s, strictly greater than sum_A w_s + sum_F w_s. The star therefore increases W strictly. Its full diameter is at most four, with any shortfall repaired by Lemma 5. Contradiction.

## 4. Quantitative necessary conditions for any cyclic extremizer

Let Delta=d binom(n,2)-W(G). Define the compatibility graph Q on the core roots: ij is an edge exactly when h_i+h_j+d_B(i,j)=d. Let omega be its clique number. All pairs within an attached tree have deficit at least one by the height reduction; all pairs between incompatible roots have deficit at least one. Therefore

    Delta >= (n^2-n)/2 - sum_{ij in E(Q)} w_i w_j
          >= (n^2/omega - n)/2.                         (1)

The last step is the weighted clique bound: normalize weights to sum one; if two positive-weight roots are nonadjacent, transfer the full weight of one to the other with at least as large a weighted neighbor sum. This does not decrease the edge sum, and reduces support size. At clique support of size at most omega, the edge sum is at most (1-1/omega)/2 by Cauchy–Schwarz. This is the elementary Motzkin–Straus argument. In the even case the within-tree deficit is at least two, so we gain another (sum w_i^2-n)/2 and get

    Delta >= n^2/(2 omega) + n^2/(2 k) - n >= n^2/k-n. (2)

For a direct comparator, write r=floor(d/2), n>=(r+2)^2, and t=floor(sqrt(n)). For even d=2r construct a center with t disjoint paths of length r-1 and distribute leaves evenly at their terminal roots, at depth r. For odd d=2r+1 start from a t-clique and attach paths of length r-1 and the same balanced leaf bunches, at depth r. The number of nonleaf vertices is at most rt and there are at least t leaves, hence the diameter equals d. Leaves in distinct groups have distance d. Pairs involving a nonleaf cost at most (d-1)rt n; same-group leaf pairs cost at most (d-2)n^2/(2t). Since t>=sqrt(n)/2,

    Delta_opt <= C_d n^(3/2), C_d=(d-1)r+d-2.

This is an elementary, nonsharp comparator, not a claim to improve prior asymptotic constants. Equations (1) and (2) imply

    omega >= n/(2 C_d sqrt(n)+1),
    k >= n/(C_d sqrt(n)+1)   for even d.

In particular any cyclic maximizer has an unbounded-size core and a compatibility clique of order Omega_d(sqrt(n)). By pigeonhole on heights, some >=omega/(r+1) roots of equal height are pairwise at exactly the same core distance d-2h. If odd and diam(B)<=2, at most one member of a compatibility clique can have height below r (two such heights and core distance <=2 cannot sum to d), so it contains at least omega-1 tall roots. If even and diam(B)<=3, at most one member can have height below r-1, and the remaining roots have mutual core distance exactly two.

**Cycle-rank obstruction.** Let mu=|E(B)|-|V(B)|+1. If mu=1, B is a cycle and k<=2d+1. For mu>=2, let b count its degree-at-least-three vertices. Since sum(deg-2)=2(mu-1), b<=2(mu-1). Suppress all maximal degree-two chains, obtaining p=b+mu-1<=3(mu-1) paths (allow parallel edges in the suppressed multigraph). Write their lengths as ell_j>=1. Midpoints of distinct paths are separated by at least floor(ell_i/2)+floor(ell_j/2): every path between internal midpoints has to reach endpoints of both chains, and for a length-one chain its zero contribution is harmless. Hence each such sum is <=diam(B)<=d. Summing over the p(p-1)/2 pairs (p>=2) gives sum floor(ell_j/2)<=pd/2. Then

    k=b+sum_j(ell_j-1) <= b+2 sum_j floor(ell_j/2)
      <= b+pd <= (3d+2)(mu-1).

Combining with (1), every cyclic maximizer for fixed d has mu=Omega_d(sqrt(n)). Explicitly for mu<=M use K=max(2d+1,(3d+2)(M-1)); n>=(r+2)^2 and sqrt(n)>=2 C_d K+1 make (1) incompatible with the comparator. Thus bounded-cycle-rank counterexamples to the eventual structural conjecture are excluded.

## 5. Diagnostics and next step

The companion [Python checker](../sims/core_replacement_agent8.py) enumerates 2-connected Graph Atlas cores through order seven, using deterministic random broom heights and integer weights. It checks weighted distance and diameter directly, not the proof's inequalities. NetworkX 3.6.1, seed 20261202. Local output:

    {'d4_one_bare_root': 8469, 'even_core_diam2': 4590,
     'even_tree_diameter_repair': 25, 'high_attachment': 2534,
     'odd_dominating_clique': 2204, 'odd_nondominating_clique': 3635,
     'odd_tree_diameter_repair': 7}

The five disjoint principal check counts sum to 21,432. The two repair counts are subsets, and only the diameter-at-most-d claim is checked in those cases; exact repair follows from prior Lemma 5. No finite computation substitutes for the analytic proof.

Remaining original conjecture: for even d, exclude nontrivial cores of diameter at least three, with cycle rank and compatibility clique size at least on the sqrt(n) scale. For odd d, show such a core can also be replaced, with the original statement only asking existence. For d=4, the additional bare-root constraint is a useful exact frontier. Independent review and scoped priority evaluation required; no verified complete original result.
