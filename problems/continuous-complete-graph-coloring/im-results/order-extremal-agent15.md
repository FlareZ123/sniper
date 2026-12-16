# Complete graphs are extremal by order for continuous half-radius coloring (Agent 15)

2026-12-05. Author-level companion to Agent26's independently accepted [exact clique formula](exact-all-orders-agent26.md), frozen blob a878b54a4f41df155669627a372fa4283e2319a5 (A25+B70 ACCEPT). No new original-problem count. The new theorem extends the complete-graph formula to the maximum over *all* graphs of given order, and more generally to arbitrary graphs whose k-core components are small.

## 1. Statement

Let C(G) denote the minimum number of colors of closed radius-1/2 balls covering the unit-edge metric graph of a finite simple graph G, same-color balls pairwise disjoint. For k>=3 put
    N(k) = k + floor((1+sqrt(1+8k(k-2)))/2).
For every finite simple G whose k-core has all connected components of order at most N(k), one has C(G)<=k. In particular every graph on at most N(k) vertices has such a cover. The k-core is obtained by repeatedly deleting vertices of current degree at most k-1; the empty core is allowed.

For each n>=1,
    max_{|V(G)|=n} C(G) = C(K_n).
The exact right side is 1,1,2,2 for n=1,2,3,4, and for n>=5 it is the least integer k>=3 satisfying
    (n-k)(n-k-1) <= 2k(k-2).
Equivalently the worst-case palette density over arbitrary n-vertex graphs is sqrt(2)-1. This is stronger than knowing the value for K_n alone: deleting edges from a metric graph can delete essential ball centers, and monotonicity under arbitrary subgraph deletion is neither assumed nor proved here.

## 2. A robust combinatorial certificate and low-degree restoration

We use a sufficient certificate that does not encode specific ball coordinates. Give every vertex v a mark m(v) in {0,...,k-1} and designate a subset A of vertex-center vertices. Partition a subset of edges into disjoint forests T_0,...,T_(k-1) such that:
- every edge not in the union of the forests has both endpoints in A;
- marks on adjacent vertices in A differ;
- each vertex in A is isolated in the forest of its own mark;
- each vertex outside A has degree exactly one (is a leaf) in the forest of its own mark;
- every nontrivial component of T_i has some vertex that is not an outside-A leaf of mark i.

The last condition automatically holds unless a component consists of one edge joining two outside-A vertices both marked i. We will maintain the stronger property that no forest edge of color i joins two mark-i vertices, and that every vertex marked i has degree at most one in T_i. Then the last condition follows immediately.

**Metric realization.** Place a vertex ball at every a in A of color m(a). Root every nontrivial component of T_i at a vertex not marked i (exists by the stronger property). Orient toward roots; every marked noncenter leaf is a tail. For a graph on n vertices set delta=1/(4(n+1)); on the oriented support u->v put a center at offset t=delta from u when u is marked i, and t=(n+1-depth(u))*delta otherwise. These offsets are in (0,1/2), nonmarked offsets >=2delta; along a consecutive oriented pair the second offset is strictly larger since its tail has an incoming edge and cannot be a marked leaf. Same-color distinct interior centers have distance >1: a route using distinct endpoints has length at least 1 plus two positive offsets; two shared heads give sum >1; two shared tails are impossible; mixed head-tail distance 1-t+s>1. A same-color vertex center and interior center are separated because the support avoids that vertex; distinct same-color vertex centers are nonadjacent, hence distance at least 2. Every vertex is within delta of its designated ball center, or is a vertex center. Each support edge is covered by its own prefix of length 1/2+t plus a suffix of length >=1/2-delta from the center designated at its head. Every nonsupport edge is covered by its two vertex-centered endpoint balls. This gives the closed cover even in the ambient graph with all its edges, not merely distances within forests.

**Restoration lemma.** Suppose a certificate exists on G-v and v has d<=k-1 neighbors there. For each new incident edge vu forbid the single color m(u); select pairwise distinct allowed colors for the d edges. Each has at least k-1 allowed colors, so a greedy selection succeeds, or use the following induction: after assigning the other d-1 edges, at most d colors (previously used plus the forbidden one) are unavailable, strictly fewer than k. If d>0, assign v a mark equal to any of its selected colors, and add each edge to its chosen forest. For every color v is a new leaf or isolated, so all forests remain acyclic. No added edge has its color equal to the old endpoint's mark, preserving the old marked-leaf or isolated-vertex-center property and ensuring no new edge joins two vertices marked with its own color. The new v has exactly one support in its mark. If d=0, make v a vertex center of any mark. It has no new edges to other vertex centers. All invariant conditions hold, and we can reconstruct the ball offsets *after* all restorations; we do not need to preserve the old metric positions.

This gives a constructive extension from any certifiable k-core, including the empty core. It is valid also for k=2.

## 3. Balanced matching-stars in a high-minimum-degree core

**Lemma.** Let G have n=k+b vertices, minimum degree at least k, where k>=1, 0<=b, and b<=3k/2. There is a set A of exactly k vertices and a map from B=V minus A to A assigning each b in B an adjacent target such that all target multiplicities are balanced:
- if b<=k, every target is used zero or one times;
- if k<=b<=3k/2, every target is used one or two times.

Equivalently there is a spanning disjoint union of stars with exactly k centers, with numbers of leaves differing by at most one. These stars are not required to be induced.

First recall the elementary maximum matching bound: if a maximum matching M has two unmatched vertices x,y, they have no edge between them or any other unmatched vertex. For each matched edge pq, there are at most two edges from {x,y} to {p,q}; three or four would include an augmenting 3-edge path x-p-q-y (possibly reversing p,q). Thus d(x)+d(y)<=2|M|, and minimum degree k implies |M|>=k. If there are fewer than two unmatched vertices, the matching size is floor(n/2). Therefore a matching of size min(k,floor(n/2)) always exists.

If b<=k, b<=floor(n/2), so take b disjoint matching edges and designate one endpoint of each as a leaf in B, all remaining vertices as A. The b partners are distinct A targets. This proves the first case, including b=0.

For b>=k write n=2k+r, r=b-k, so 0<=2r<=k. Take a matching M of size exactly k; such a matching exists by the bound just proved. Among all size-k matchings minimize the number of edges induced by the unmatched set U, which has size r. We claim the bipartite graph between U and the k matched edges, with adjacency when an unmatched vertex is adjacent to at least one endpoint of a matched edge, has a matching saturating U.

If Hall fails there is S subset U with s=|S| and t=|N_M(S)|<s<=r. Every x in S has at most 2t neighbors outside U and hence at least k-2t neighbors in U. Since 2r<=k and t<s<=r, we have k-2t>r-s, so every x in S has a neighbor y in S. Choose such an edge xy. Since t<k, choose a matched edge ab outside N_M(S); neither a nor b is adjacent to any vertex in S. Replace ab by xy. The new unmatched set is U'=(U minus {x,y}) union {a,b}. Exactly d_U(x)+d_U(y)-1>=2(k-2t)-1 edges of U are removed; at most 1+2(r-s) new edges appear, the edge ab and possible edges from a,b to U minus S. Therefore
    e(U)-e(U') >= 2k-4t-2-2(r-s)
                 >= 2k-2s-2r+2 >= 2,
where t<=s-1 and s<=r, 2r<=k. This contradicts the choice of M. Hall holds. If r=0 it holds vacuously.

Choose a matching saturating U into distinct matched edges. For each such matched edge choose as its center the endpoint adjacent to the assigned unmatched vertex; its other endpoint and that unmatched vertex become its two leaves. For all other matched edges choose either endpoint as its center and the other as its one leaf. This uses all vertices and gives k centers, r of them with two leaves. QED.

The proof is algorithmic: start from any matching of size k, find a Hall-deficient subset from a maximum bipartite matching whenever the saturation fails, perform the indicated exchange, and repeat. Each exchange reduces the induced unmatched edge count by at least one (in fact at least two), so at most binom(r,2) exchanges are needed; all operations are polynomial time. We do not assume the initially chosen size-k matching is maximal or maximum, which would be false for many dense graphs. The extremal choice/exchange is the key additional step.

## 4. Use the already verified clique construction, retaining the actual marked edges

Fix k>=3. Let H be a nonempty connected component of the k-core with n<=N(k). It has minimum degree >=k. Thus n>k; write n=k+b. By the definition of N(k),
    b(b-1)<=2k(k-2).
This implies b<3k/2 (for b>=3k/2, b(b-1)/2>=9k^2/8-3k/4>k(k-2)). Apply the balanced matching-star lemma, obtaining A of size k and all B vertices attached to balanced neighboring A targets.

We use the *specific* marked-leaf combinatorial template from Agent26, not just the value C(K_n). In its verified clique construction for k>=3 and n=k+b under the displayed inequality, label A as a_0,...,a_(k-1), B as b_0,...,b_(b-1). The designated mark for b_j is j mod k; its prescribed marked support edge is b_j a_((j+1) mod k), in color j mod k. The vertex-center a_i has mark i. All other non-A-A edges partition into core forests of color i avoiding the entire mark-i group, and adding the prescribed edges attaches marked leaves. The construction is proved by matroid union for k>=12, and explicit exact certificates for k=3,...,11; A25 and B70 independently ACCEPT the exact all-orders proof. In particular it exists for every b in the displayed range, not just the maximal b.

The multiset of prescribed target loads is precisely balanced: when b<=k there are b loads one and k-b loads zero; when b>=k there are b-k loads two and 2k-b loads one. Relabel the actual A targets to match the template's load values. For each target, biject its assigned B leaves to the template's B slots with that target. Thus **every designated marked support edge is an actual edge of H**. Regard H as a spanning subgraph of this labelled K_n. Keep every A vertex center, all prescribed marked support edges, and restrict the template's core forests to the actual edge set of H. Forests remain forests. Every actual non-A-A edge is still supported, every outside-A vertex still has its marked support leaf, and no support is incident in its color to the same-mark A vertex. No edge of color i joins two mark-i vertices. The metric certificate of §2 therefore applies. This is the valid restriction step: an arbitrary geometric cover of K_n need not restrict, but a combinatorial template whose essential marked edges were first realized in H does.

Use this for each connected k-core component (color palettes reused); take union of their certificates. Restore deleted vertices by §2 in reverse peeling order. This proves C(G)<=k under the stated k-core hypothesis. The algorithm is polynomial assuming the standard polynomial matroid partition algorithm used in the verified clique template; fixed finite templates are explicit. It may add multiple same-color vertex centers on independent vertices, and it always realizes the final distances afresh in G.

## 5. Small palettes and exact maximum

For n=1,2 every simple graph needs at most one color (one point ball per isolate, or a midpoint ball on K2); K_n attains one. For k=2, all graphs whose 2-core components have order at most four have the certificate and hence C<=2. Indeed a component of minimum degree >=2 of order three is K3; put distinct-colored vertex balls at any adjacent pair A, the third vertex supports its two incident edges in the opposite colors of their A endpoints, and choose either of its incident colors as its mark. For order four, if bipartite use ordinary proper two-coloring with all vertices centered; otherwise contains a triangle and has >=5 edges (the remaining vertex has degree >=2), so is K4 minus an edge or K4. For K4 minus an edge take A the two degree-three vertices, with distinct center colors; each of the two remaining nonadjacent vertices has one support of each color to the appropriate opposite-colored A endpoint, and choose either mark at it. Color forests are stars and marks are leaves. For K4 label vertices 0,1,2,3: use color-0 forest the path 2-0-1-3 and color-1 forest the path 0-3-2-1; mark 2,3 with color 0 and 0,1 with color 1. A is empty. The two paths partition all six edges; marked vertices are leaves and no support joins two own-mark vertices. The general metric realization applies (no midpoint tie needed). The empty 2-core and all low-degree restorations are already covered by §2. Thus for n=3,4 every graph uses at most two colors, and K_n needs two by the known lower count.

For n>=5 choose k=C(K_n) from the exact Agent26 formula. Then n<=N(k) and every graph on n vertices has k-core components of order <=n<=N(k); the upper bound applies. K_n itself attains k by the independently established lower bound. This proves the claimed exact maximum and its asymptotic density, using no unproved monotonicity assertion.

## 6. Kernel evidence and scope

[OrderSharpAgent15.lean](../sims/OrderSharpAgent15.lean), exact blob c7a6be0c4800aaec39ceb08b90ea5d6cb097bfb8, locally kernel-checked Lean 4.36.0-rc2 with Std. Theorem choose_distinct_avoiding constructs the actual pairwise-distinct permitted color list for arbitrary forbidden marks and any length<k. edgeCount_perm proves invariance of a symmetric graph's unordered-pair edge count under list permutation. deficient_internal_neighbor proves the Hall-deficient degree threshold; deficient_swap_decreases proves a strict inequality for the actual recursively counted unordered edges of two explicit vertex lists, with the local degree and adjacency premises from §3, rather than assuming an edge-count drop. matching_size_lower checks the maximum-matching arithmetic. Only standard axioms propext, Quot.sound, and Classical.choice where indicated; no sorry or native_decide. The interpretation of the local degree hypotheses, existence of maximum matchings, Hall's theorem, verified clique matroid template, and metric realization are mathematical arguments, not claimed to be a single Lean theorem.

The source is the same Grigoriev–Faulkner §3.3 closed half-radius model. Exact clique formula, support forests, rooted offsets, and classical Hall matching are credited antecedents. Bounded searches around prescribed P2/P3 factors and continuous graph coloring did not identify this exact extremal-by-order or small-core coloring theorem. The balanced factor lemma may have prior equivalents in component-factor literature; no priority claim for it alone. New contribution is its use to retain the necessary marked edges and extend the exact clique formula to arbitrary graphs. Independent review and wider priority screen pending. No new original count. The new result can also be used to address small dense cores in the [surface-genus extension](../../continuous-planar-graph-coloring/im-results/surface-genus-bound-agent15.md).
