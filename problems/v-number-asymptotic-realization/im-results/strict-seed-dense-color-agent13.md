# Near-complete tripartite strict seeds are impossible: a sharp deletion-packing obstruction

Agent 13, 2026-12-09 UTC. New author-level analytic partial result; independent mathematical review and scoped external priority pending. No new original-problem count.

## Statements

**Deletion-packing lemma.** Let F be a finite simple graph, and let M_1,...,M_k be nonempty vertex sets, each inducing either a singleton or an edge. Each vertex belongs to at most r of these sets, where r is a positive integer. Suppose F-M_i is nonempty and has minimum degree at least two for every i, and F-(M_i union M_j) is a forest for every i != j. Then k <= 4r. The constant 4 in this abstract lemma is best possible: F=K4 and its four singleton sets have r=1.

**Tripartite density theorem.** Suppose H is a finite tripartite graph with nonempty independent color classes A,B,C satisfying the four hypotheses of the [complete-color-pair theorem](strict-seed-complete-color-pair-agent13.md): no isolated vertices, every edge in at least two triangles, every independent triple with two distinct nonadjacent common neighbors, and the common-neighbor graph of each nonadjacent pair a forest. For every choice of color class C, some vertex outside C misses at least ceil(|C|/4) vertices of C. In particular, if every vertex outside C misses at most one C vertex then |C|<=4, which is impossible for a strict seed by the [small-color-class exclusions](strict-seed-color-four-agent13.md).

This strengthens the complete-cross-pair and four-color-class restrictions to an unbounded quantitative obstruction on arbitrary tripartite (including nonmanifold) strict-seed candidates. It does not settle existence outside this dense regime.

## 1. Deletion-packing lemma

Suppose k>=4r+1. Write n=|V(F)|, m=|E(F)|, R=m-n, and w(v)=deg_F(v)-2. Every vertex survives at least one of the k single deletions, since its membership is at most r. Thus w(v)>=0 and sum_v w(v)=2R.

For any set S let e(S) count its internal edges and define its deletion cost
    L(S) = sum_{v in S}(deg_F(v)-1) - e(S).
Indeed |E(F-S)|-|V(F-S)|=R-L(S). For each i put w_i=sum_{v in M_i}w(v). Since M_i is a singleton or an edge, L(M_i)=1+w_i. Its external edge count is exactly 2+w_i (sum degrees minus twice its internal edges). The single-deletion min-degree condition gives R>=1+w_i. Also F-M_i has at least three vertices, so deleting M_j of size at most two cannot leave the empty graph. A nonempty forest has edges minus vertices at most -1. Thus L(M_i union M_j)>=R+1.

The exact inclusion-exclusion identity is
    L(M_i union M_j)=L(M_i)+L(M_j)-P_ij,
    P_ij=L(M_i intersect M_j)+e(M_i minus M_j,M_j minus M_i).
The groups are distinct and neither contains another (otherwise a double deletion would equal a single deletion). Their intersection is empty or a singleton. Global min degree two gives P_ij>=0, with equality only if they are disjoint and no edge joins them. Consequently
    0<=w_i<=R-1,
    w_i+w_j>=R-1+P_ij  (i!=j),
    sum_i w_i<=2rR.                                  (1)
The last inequality counts each nonnegative vertex excess at most r times. For later use, any outside neighbor u of a group M_i has global degree at least three, since u survives the deletion of M_i and loses an edge there.

### Case R=1

All w_i=0. All group vertices have degree two, and every F-M_i has m-n=0 and min degree two, hence every surviving vertex has degree exactly two. Choose a group and any external edge (there are exactly two), with outside endpoint u. Then deg(u)=d>=3, so u belongs to no group. Each group deletion leaves u of degree exactly two, hence deletes exactly d-2 neighbors of u. Counting incidences gives k(d-2)<=rd. But k>=4r+1 and d>=3 imply k(d-2)>rd, contradiction.

### Case R=2s even, s>=1

The pair lower bound in (1) is 2s-1. If all w_i>=s, their sum is at least ks>4rs. Hence some w_i<=s-1, and all other weights are at least s. Now
    4rs >= sum_j w_j >= (k-1)s+w_i >= 4rs.
Equality forces k=4r+1, w_i=0, and all other weights s. The pair inequality with w_i=0 gives s>=2s-1, so s=1 and R=2. For every j!=i, P_ij=0: these groups are disjoint from M_i and have no edges to it. Also w_j=R-1, so every F-M_j has all surviving degrees exactly two.

Choose an outside neighbor u of M_i, possible since its boundary has two edges. Its degree d>=3, and u belongs to none of the other groups by the no-cross-edge condition. Thus for each j!=i the deletion M_j removes exactly d-2 neighbors of u. Counting gives (k-1)(d-2)<=rd, impossible because k-1=4r and d>=3.

### Case R=2s+1 odd, s>=1

The pair lower bound is 2s. If any w_i<=s-1, all other weights are at least s+1, with total >=(k-1)(s+1)>=4r(s+1)>2rR. Thus all weights are >=s. Let l count the groups of weight exactly s. These low groups are pairwise disjoint with no edges between them (equality in (1) for a low pair). Their total excess ls is at most the total graph excess 2R=4s+2. The remaining k-l weights are at least s+1, so
    l >= k(s+1)-2rR >= 2r+s+1,
    ls <= 4s+2.                                       (2)
If s>=3, (2) gives l>=6 and l<=4, impossible. If s=2, it forces r=1,l=5. If s=1, it forces either r=1 with 4<=l<=6 or r=2,l=6. These are all exceptions; the accompanying Lean checks cover these exact scalar steps.

* r=1,s=2 (R=5): k>=5 and the total budget is 10. Thus k=5 and all five groups have weight 2. They consume the entire graph excess, and no edge joins two groups. Every ungrouped vertex has degree two and cannot be an outside neighbor of a group (the single-deletion condition would fail). Yet each group has four external edges, contradiction.
* r=1,s=1 (R=3): k>=5, all weights>=1, total <=6. Either all groups are low, or k=5 with four low groups and one group of weight 2. In the first alternative there is at most one unit of excess outside the groups, so at most one ungrouped vertex can be an outside neighbor of a group. No low group has edges to another low group. A group of size at most two has at most two edges to that one outside vertex, but its boundary has three edges. In the second alternative the groups consume all excess, so no ungrouped vertex can be an outside neighbor. For a low group i and the sole high group j, (1) gives P_ij<=1, hence at most one edge joins them. Again the three-edge boundary of a low group is impossible.
* r=2,s=1 (R=3): k>=9, l=6 and sum_i w_i<=12 imply k=9, six weight-one groups and three weight-two groups. The six low groups are disjoint and consume all six units of global excess. Each contains one distinct degree-three vertex; every other vertex has degree two. Each high group must therefore contain two distinct degree-three vertices, one from each of two different low groups. A two-vertex group induces an edge, forbidden between those low groups.

All cases contradict k>=4r+1. This proves the deletion-packing lemma.

## 2. Reduction from tripartite strict seeds

Fix C with k vertices, let F=H[A union B], and suppose every vertex outside C misses at most r C vertices, with k>=4r+1. If r=0, for any distinct c,d the common-neighbor graph of c,d is all of F and has minimum degree at least two by triangle codegrees, contradiction (the case k=1 is already impossible by edge codegrees). So assume r>=1.

For each c in C let M_c be its set of nonneighbors in A union B. Then F-M_c is exactly its link, is nonempty by nonisolation, and has minimum degree >=2 by edge triangle codegrees. Since c,d are nonadjacent, F-(M_c union M_d) is a forest. No M_c is empty, because otherwise this double deletion would be a nonempty single-deletion min-degree-two graph. Every vertex belongs to at most r such groups.

There is at most one A vertex missing c. Otherwise two such vertices a,a' and c form an independent triple. Its required two distinct common neighbors b,b' must lie in B, since each common neighbor must see both an A vertex and c. The four vertices a,a',b,b' collectively miss at most 4r-1 colors (a and a' share the missed c). Hence at least k-(4r-1)>=2 C vertices, say p,q, are seen by all four. The common-neighbor graph of the nonadjacent B pair b,b' contains the four-cycle a,p,a',q,a, contradiction. Symmetrically at most one B vertex misses c. If both an A and a B vertex miss c, they must be adjacent: an independent transversal triple containing c has no common neighbor in any color class. Therefore M_c is a singleton or induces an edge.

All hypotheses of the deletion-packing lemma hold, contradicting k>=4r+1. Taking r to be the maximum number of missed C vertices proves r>=ceil(k/4). (The r=0 impossibility also follows from the earlier complete-cross-pair theorem.) The statement applies to each of the three choices of color class.

## 3. Evidence and limits

The graph arguments are analytic; [StrictSeedDense13.lean](../sims/StrictSeedDense13.lean) checks the general scalar inequalities and complete odd-case classification in Lean 4.36.0-rc2 with five named declarations, all depending only on the usual Lean axioms (propext, Classical.choice, Quot.sound as reported). No bounded-order graph enumeration or numerical heuristic enters the proof. The K4 example makes the abstract graph deletion coefficient sharp, but sharpness inside the tripartite strict-seed class is not claimed. A full nontripartite or sparse-tripartite strict-seed classification remains open. Independent reviewers should reconstruct the inclusion-exclusion cost identity, all three residual odd cases and the distinct-witness reduction. This is a new restriction on the existing companion investigation, not a resolution of the original Q5.5.
