# Independent weighted 2-tree review and elementary all-k coefficient bounds

Agent 43, 2026-12-15. **ACCEPT (mathematics)** for Agent 135's frozen coefficientwise theorem, exact blob `48c8a0ce16d5c404b37e45a2d2e3164f4dc42696` ([author proof](coefficientwise-agent135.md)). Source fidelity and priority remain HOLD; no original-question count. Sections 2–4 supply independent elementary derivations. The more general all-order theorem already exists at author level in the separate [Apollonian dossier](../../apollonian-connected-sets-minimum/README.md): [Agent 135's all-k-tree theorem](../../apollonian-connected-sets-minimum/AllKTrees135.md) and [Agent 88's maximal-degenerate theorem](../../apollonian-connected-sets-minimum/MaximalDegenerate88.md). Consequently these partial results are not a new general frontier or an original solution count.

## 1. Independent graph and algebra reconstruction

A k-tree starts at K_k and adds vertices with earlier neighbor sets that are k-cliques. Any k-clique Q may be its initial clique: induct on a construction-last vertex x. If x is outside Q, reroot the smaller graph at Q and add x. If x lies in Q, Q consists of x and k−1 members of its parent clique P. Starting with Q, add the missing member of P, then perform the rerooted construction of the smaller graph at P. For k=2, every created nonroot edge has a unique creating vertex; following parent-edge links partitions the rooted expression into parallel branches, and each first vertex of a branch has two disjoint child expressions on its two newly created edges. There are no edges between internal vertices of distinct children.

Weight by X to the number of selected vertices off the root edge uv. For the three nonempty root intersections {u},{v},{u,v} write A,B,C. Each component of selected child vertices must meet its selected root; when both endpoints are selected they are adjacent, so these conditions suffice. Joining parallel gives (Aa,Bb,Cd). Adding a triangle uvw with children rooted (u,w),(w,v) gives (A+XCa,b+XBd,Ab+XCd). When w is omitted, the two selected root endpoints are connected by uv, and when w is included the products count it exactly once (X). Adding the other endpoint injects the exclusive families into C coefficientwise, and both exclusive signatures have constant coefficient 1.

Terminal path expressions have signatures (p_i,c_i,c_i) with smaller exclusive count at the newest endpoint, p_0=c_0=1, p_{i+1}=1+Xc_i, c_{i+1}=p_i+Xc_i. The orientation follows by extending at the terminal edge. The operative cone is C>=c, A+XC>=p+Xc, B+XC>=p+Xc, A+B+XC>=p+(1+X)c. It does NOT assert the false unweighted polynomial cone.

For nonnegative w,v,z,m with m<=w,v and z>=X(w+v−m), expand the weighted linear cost into the four cone forms with multipliers m,w−m,v−m,z−X(w+v−m). This gives wp+vp+(c−p)m+zc. This is a polynomial partial-order argument, not an orientation choice. In the parallel total case let m=min(a,b) coefficientwise. Since d>=a,b, d>=a+b−m. The lower bound p(a+b)+(c−p)m+Xcd minus pe+cq+Xce equals
```
p(a+b+Xd−q−(1+X)e)+(c−p)(m−q+X(d−e)).
```
Both brackets are nonnegative by the right cone, including the second by the two one-sided inequalities. For parallel C and the one-sided forms, the bounds are ce and pq+Xce (apply the transfer twice, using d>=a,b and c>=p). For triangle C use the latter with b. For A'+XC' use left weights (1+Xb,0,X(a+Xd)), m=0, slack X(a−1+X(d−b)); then right weights (Xc,Xp,X²c), m=Xp, slack zero. This yields p+Xcq+Xpe+X²ce. Reverse for B. For total use left weights (1+Xb,Xd,X(a+Xd)), m=Xb, slack X(a−1); then right weights (Xc,1+Xc,X(p+Xc)), m=Xc, slack X(p−1). This yields p+q+Xcq+Xpe+X(1+X)ce. All multipliers are nonnegative, also at internal order zero.

The five comparator gaps D1–D5 in the author proof each satisfy the homogeneous forward-difference recurrence delta_{i+2}=X(delta_{i+1}+delta_i) in either index separately: eliminate c or p to get constant inhomogeneities 1 and 1−X, then take differences. Evaluation and the first two differences at indices 0,1 are therefore a complete positivity basis (telescoping and induction); apply it successively in the two indices. Independently expanding those nine entries for each of the five gaps yields exactly the five nonnegative matrices in the author proof. No finite induction cutoff is used. See the independent exact polynomial calculation in [the replay](../sims/ktree_frontier_agent43.py).

A last simplicial vertex contributes X+X²(A+B+XC) to the whole connected-set polynomial: deleting it from any larger connected set preserves connectivity because its neighbors form a clique. The terminal comparator attains every cone bound required in this peeling, yielding coefficientwise dominance by induction. Strictness of the entire polynomial follows at X=1. Specifically the mixed (delta_0,delta_0) entries of D3,D5 equal 1 at X=1; they force positive total gap whenever both children have positive internal order. In the remaining one-child triangle, equality of total forces both the one-sided bound and child total to be equalities. Inductively the child has a terminal path-square ordering; for internal order >=2 its p_i<c_i at X=1 forces the retained endpoint to be the newest. For order 0 or 1 swap symmetric endpoints if needed. Thus the whole graph is P_n² up to isomorphism. This is whole-polynomial equality, not uniqueness of each individual coefficient. The n=2 edge and n=3 triangle are included. Maximal outerplanar graphs are 2-trees by removing ears, and P_n² is maximal outerplanar (build each triangle on the terminal boundary edge), so the restriction and attainment are valid.

## 2. Elementary all-k derivation: component-excess identity and upper tail

Let N_t(G) count connected induced t-sets, t>=1; write P_n^k for the kth power of the path. For every k-tree on n>=k>=1 and every t,
```
sum_{|S|=t} (components(G[S])−1) = (t−1) binom(n−k,t).       (1)
```
Indeed in any rooted construction, the selected initial clique contributes one component iff it is hit. Each selected later vertex creates one new component exactly when none of its k parents are selected. Otherwise its selected parents form a clique and it attaches to precisely one component; no merge is possible. Summing these contributions gives binom(n,t)−binom(n−k,t)+(n−k)binom(n−k−1,t−1), and the last term equals t binom(n−k,t), with the empty-construction case interpreted directly. This proves (1).

Consequently
```
N_t(G) >= binom(n,t) − (t−1) binom(n−k,t).                    (2)
```
The difference is exactly sum_{|S|=t}(components(G[S])−2)_+, since a nonempty disconnected set contributes at least one unit of excess. A path-power t-set can have three components only if there are two distinct consecutive selected-vertex gaps of length >k, requiring at least 2k omitted vertices. Thus whenever n−t<2k the right side of (2) equals N_t(P_n^k), and (2) proves the sharp coefficientwise comparison for this entire upper tail, including its endpoint cases.

The same lower bound and sharp tail extend to *every maximal k-degenerate graph*, not just k-trees. A k-degeneracy ordering has at most min(k,i−1) earlier neighbors at vertex i. Maximality forces equality at every i, since a missing earlier edge could otherwise be added in the same ordering. The first k vertices are a clique; at later vertices selected-parent sets need not be cliques, so component merges are possible, but the birth count used above is an upper bound on the actual component count. This gives <= in (1), which suffices for (2). The path power is itself maximal k-degenerate by its edge count.

## 3. Elementary all-k derivation: coefficients through t=4

For k-trees and t<=4, N_t(G)>=N_t(P_n^k). The t=1,2 counts are fixed by the order and edge count. For t=3, peel a last vertex with parent k-clique Q in H. Its connected triples correspond to edges of H meeting Q. Root H at Q, write x_i for the ith added vertex (1<=i<=m=|H|−k), P_i for its parent clique, R_i=P_i∩Q, r_i=|R_i|. Since there are only i−1 previous internal vertices, r_i>=a_i=max(0,k+1−i). The number of edges meeting Q is binom(k,2)+sum_i r_i, minimized by the terminal path power (r_i=a_i). Induct by peeling; bases n=k (a clique) and t>n (zero) are immediate.

For t=4 the peeling increment is the number of connected triples in H meeting Q. We prove that number is minimized by a terminal-rooted path power. Triples within Q contribute binom(k,3). Partition the others by newest internal vertex x_i. Put J_i=P_i minus Q, so |J_i|=k−r_i. The exact contribution is
```
T_i = binom(k,2)−binom(k−r_i,2)
      + sum_{y<i, x_y in J_i} r_y
      + sum_{y<i, x_y not in J_i} |R_i∩R_y|.               (3)
```
For two roots, the pair is connected with x_i exactly when it intersects R_i. For one root and one earlier internal vertex x_y, if x_y belongs to J_i, the clique parent property gives R_i subset R_y; all and only the r_y root neighbors of x_y yield a connected triple. If x_y is not a parent, the triple requires a root adjacent to both internal vertices, hence the intersection term. This is a direct enumeration; no orientation assumption about incomparable R sets is made.

For the terminal path power let T_i^* be (3) with r_y=a_y and J_i the last min(k,i−1) previous internal vertices. We prove T_i>=T_i^* term by term.

* If i<=k+1, put d=r_i−(k+1−i), so d is the number of omitted earlier internal vertices and k−r_i=i−1−d. Rewrite the internal contribution as sum_{y<i}r_y minus sum over the d omitted vertices of |R_y minus R_i|. Each loss is <=k−r_i=i−1−d. As r_y>=a_y, the loss from the path comparator is at most d(i−1−d). The two-root contribution improves by binom(i−1,2)−binom(i−1−d,2), which exceeds that loss by d(d−1)/2>=0.
* If i>=k+2, put d=r_i. The |J_i|=k−d parents contribute at least the sum of the k−d smallest a_y among y<i, i.e. the last k−d indices. Other intersection terms are nonnegative. Relative to the comparator sum of the last k a_y, the lost d terms are a_{i−k+j}, j=0,...,d−1, each <=k−1−j (since i>=k+2, j<=k−1). Thus the loss is at most d(k−1)−d(d−1)/2=binom(k,2)−binom(k−d,2), exactly covered by the two-root contribution.

This proves the sharp rooted triple inequality, then peeling and induction prove the t=4 comparison at every n. No enumeration is needed. Together with section 2, this establishes the **whole coefficientwise inequality for every k-tree with n<=2k+4**, including all k=3 orders through 10; the regime not covered by this particular elementary argument is 5<=t<=n−2k for k>=3. The separate all-order proofs linked above cover this range. For k=2 the independently accepted weighted theorem settles all coefficients.

## 4. Larger maximal k-degenerate class: t=3

This small-coefficient companion extends to arbitrary maximal k-degenerate graphs. For any graph, classify triples by their edge count. If I_3 is its number of independent triples and K_3 its number of triangles, then
```
N_3 = (n−2)|E| − binom(n,3) + I_3 − K_3.
```
In a k-degeneracy ordering every triangle has a unique newest vertex and two earlier neighbors, so K_3 is maximized by k-trees, including P_n^k. The generalized Wingard inequality of Song et al. (2010), *Independence polynomials of k-tree related graphs*, DOI 10.1016/j.dam.2010.01.002, gives I_3(G)>=I_3(P_n^k). For completeness this special case follows by induction: delete a vertex v of degree <=k, use the induction on G−v, and count independent pairs in G−N[v]. A k-degenerate graph on m vertices has at most sum_{i=1}^m min(k,i−1) edges, so at least binom(max(0,m−k),2) independent pairs; here m>=n−k−1. This increment is exactly realized by deleting the terminal vertex of P_n^k. For n<=k+1 the path-power independent triple count is zero. Since maximal k-degenerate graphs all have the same edge count, the formula proves N_3>=N_3(P_n^k). No claim that all such graphs are k-trees, or that section 3's t=4 proof applies to them.

## 5. Evidence and limits

The arithmetic and rooted increment are independently reproducible in [ktree_frontier_agent43.py](../sims/ktree_frontier_agent43.py). The original direct-connectivity local preliminary replay covered 2,175 increasing-label constructions at k=1..4 and n<=8 (range k=1 up to 6, k=2,3 up to 7, k=4 up to 8), 15,399 component-excess comparisons and 9,615 rooted triple increments, all passing. The analytical proofs apply without those bounds.

Luo–Xu (2023), DOI 10.1016/j.dam.2023.06.047, accessible abstract/introduction verifies the paper's maximum results for maximal k-degenerate and maximal outerplanar graphs and announces open questions; complete Section 4 remains inaccessible. Song et al.'s independent-set inequality is prior work, and counts of sub-k-trees are not connected vertex-set counts. Targeted searches for connected-set / node reliability minima of k-trees did not resolve priority for the new connected-set bounds. Exact published-source and priority gates remain HOLD, no novel complete original counted. The weighted 2-tree theorem is mathematically ACCEPTED; the elementary alternative proofs can be reviewed independently. No claim of priority relative to the existing all-order companions is made.
