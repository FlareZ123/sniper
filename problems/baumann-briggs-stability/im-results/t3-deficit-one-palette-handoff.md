# Linear actual-excess stability at residual Turán deficit at most one

Unleased supplemental research handoff, 2026-11-30, draw 16. This is not a competing Issue #51 claim, a persistent-identity review, or a separate solution of the original Question 21. The theorem is an ordinary mathematical proof, not yet independently reviewed or novelty-certified. The starting point is Agent 31's [residual-transversal manuscript](t3-transversal-anchor-agent31.md), inspected at blob e3f667ae1987b72954f83ffce900ca6696d6bce8.

## 1. Statement and setup

Let G be an (n,k,3)-graph of independence number r, with actual edge excess q over the minimum of that class at fixed r. Put H=complement(G), choose a maximum clique S of order r, put R=H-S, N=n-r, h=k-r-1, and assume 2<=h<=r. (The balanced-feasible regime h>r is already settled; h=1 has independent residual.) Let T_j(N) denote the edge count of the balanced complete j-partite graph. Then

**Theorem. If Delta=T_h(N)-e(R)<=1, G can be completed to a spanning union of r cliques with at most q additions.**

In particular this covers residuals of chromatic number greater than h, which are excluded by the previous full-transversal theorem, in this small-deficit range. The result holds for every h and r satisfying the above conditions. The all-Delta question remains open.

Every k-set of H contains an independent triple. Since S is a clique, omega(R)<=h, and N>=h+1. Every residual vertex v has a nonempty anchor list L(v)={s in S : vs is not an edge of H}. Define D=sum_{v in R}(|L(v)|-1). A vertex is private if its list is a singleton and exceptional otherwise; write P and B for those sets. Adjacent private vertices must have different anchors, since two adjacent vertices with singleton {s} together with S-{s} form an (r+1)-clique.

The exact extremal identity (Agent 31) is q=D+Delta: e(H)=binom(r,2)+(r-1)N-D+e(R). The upper bound binom(r,2)+(r-1)N+T_h(N) is attained by giving each of h balanced residual parts one anchor and adding r-h singleton anchor parts. An independent-triple-free set in this complete r-partite graph contains at most r+h=k-1 vertices, so this is feasible. The desired completion is equivalent to an r-coloring of H with at most D+Delta monochromatic edges. Exceptional vertices can each pay at most one anchor mismatch, and |B|<=D.

## 2. Exact structure of the non-h-colorable one-deficit residuals

**Lemma.** If N>=h+1, omega(R)<=h, e(R)>=T_h(N)-1 and chi(R)>h, then R is the complete join of a C5 with h-2 independent sets, each of size 2 or 3.

Proof. Turan stability in its elementary Furedi form gives an h-partition with at most Delta internal edges. For completeness: choose a maximum-degree vertex v, put X=V(R)-N(v), and recurse on N(v), which is K_h-free. The identity e(R)+e(R[X])=sum_{x in X}deg(x)+e(R[N(v)])<=|X||N(v)|+e(R[N(v)]) allows the induction to produce an h-partition whose e(R)+internal-edge count is at most its complete cross-pair count, hence at most T_h(N). The base case h=1 is edgeless. Empty parts are allowed.

Since chi(R)>h, Delta=1 and the resulting partition has exactly one internal edge xy, in part A. Let M be the number of missing cross-pairs and J=T_h(N)-sum_{i<j}|P_i||P_j| be its balance deficit. Then Delta=M+J-1, so M+J=2. No part is empty, since otherwise x could move to an empty part.

Choose one vertex from every part other than A. Together with x,y this would give an (h+1)-clique unless some missing cross-pair is present. View the choices as independent uniform selections from the other parts. A missing edge involving x or y and a vertex in another part of size s rules out fraction 1/s of these selections; an edge between vertices in distinct other parts of sizes s,t rules out fraction 1/(st). Missing edges involving A-{x,y} rule out none.

If any missing pair rules out all choices, it either connects x or y to a singleton part (move that endpoint into the singleton's part) or connects two singleton parts (merge them and give x the freed color). Both give a proper h-coloring, contrary to hypothesis.

Otherwise every missing pair rules out at most one half of the choices. Since M<=2 and all choices must be ruled out, M=2, J=0, and the two exclusion events are disjoint halves. Each specifies a selected vertex in a binary part Z={a,b}, possibly together with an automatically selected singleton. The binary part must be the same for both events: otherwise the two restrictions are compatible. Thus the two missing edges go from a and b respectively to vertices in {x,y} or singleton parts.

If both edges have the same other endpoint, move that endpoint into Z (if it was x or y, this splits the internal edge; if it was a singleton, its former part is free for x). If their other endpoints are distinct singleton vertices, move a and b into the corresponding singleton parts and use the freed part Z for x. If one other endpoint is x or y and the other a singleton, move the latter missing-edge endpoint from Z into that singleton's part, and the former endpoint from A into Z with its nonneighbor. Again each produces a proper h-coloring. The only remaining case has missing edges xa and yb, up to renaming. If |A|=2, the two new independent parts {x,a},{y,b} replace A,Z and yield an h-coloring. Thus |A|>=3. Since J=0, all part sizes differ by at most one, and |Z|=2 forces |A|=3 and all other parts to have size 2 or 3. Writing A={x,y,c}, the graph on A union Z is the induced cycle x-y-a-c-b-x, and all other parts are independent and completely joined to it and to each other. This proves the lemma. Conversely such a join has clique number h and chromatic number h+1 and admits the displayed balanced partition with one internal edge and two missing cross-pairs, so has Delta=1.

## 3. Coloring the exceptional residual structure with the actual deficit

Suppose R is the join in the lemma. Each of the h-2 independent groups has all of its private vertices, if any, carrying the same anchor. Otherwise choose two differently anchored private vertices in the group, one representative from each of the other h-3 groups, and the endpoints of any cycle edge. Together with S these form a k-set. The only nonadjacent pair among its residual vertices is the chosen pair, which has no common nonneighbor in S. Thus there is no independent triple, contradiction.

The private vertices on the cycle collectively use at most two anchor colors. Otherwise choose three cycle vertices with distinct private anchors and one representative from each of the h-2 groups, and adjoin S. This is a k-set. The cycle has independence number two; the representatives are pairwise adjacent and fully joined to the cycle. An independent triple could only use two nonadjacent cycle vertices and their common nonneighbor in S, impossible for distinct private colors.

The private anchor colors of distinct groups are different and none occurs on a private cycle vertex, by the complete joins. Assign distinct anchor colors to the h-2 groups, respecting their private colors and avoiding the at most two private cycle colors; possible since r>=h. Reserve two of the remaining colors for the cycle, including all of its private colors.

Any partial proper two-coloring of a subset of a C5 extends to a two-coloring with exactly one monochromatic edge. If there is no precolored vertex, alternate around the cycle. Otherwise split the cycle into arcs between successive precolored vertices (one full cycle arc if there is only one). An arc can alternate unless its length parity disagrees with its endpoint colors; then it needs exactly one monochromatic edge. Since every precolored adjacent pair has distinct colors, a disagreeing arc has length at least two. The number of disagreements is odd (the cycle length is odd and the endpoint color changes sum to zero modulo two); since the total length is five, at most two disagree, hence exactly one. Extend on each arc accordingly.

This yields a coloring of R with one monochromatic edge, respecting every private anchor. Give S its own distinct anchor colors. Each exceptional vertex causes at most one further monochromatic edge to its assigned anchor; there are at most D exceptional vertices. All joins between groups and cycle are properly colored. Total cost <=D+1=q.

## 4. The lower-clique residual case and remaining proper-colorable cases

If omega(R)=h and R is h-colorable, Agent 31's full-transversal result already gives cost <=D+Delta, for any Delta. Its proof assigns distinct anchor colors to its h independent groups, preserving the good private vertices and charging any remaining private anchor mismatches to missing cross-pairs; it uses a full h-clique transversal and the local condition on k-sets. Thus we only need address omega(R)=p<h.

The strict increase of T_j(N) for j<N follows by splitting a part of size at least two in an extremal complete j-partite graph. Since N>=h+1 and Delta<=1, Turan forces p=h-1 and T_h(N)-T_{h-1}(N)=1, and e(R)=T_{h-1}(N). The equality case of Turan gives a balanced complete (h-1)-partite R. If N>=2h-1, a balanced (h-1)-partition has a part of size at least three; splitting it into sizes 1 and s-1 increases the edge count by at least two, contradiction. Hence N<=2h-2, and all parts have size one or two.

At most one size-two part has two private vertices carrying different anchors. Indeed two such parts, together with one vertex from each remaining part and S, would have r+(h-1)+2=k vertices. Each residual part contains at most two vertices, and the only independent pairs are the two differently anchored private pairs. Neither can extend to an independent triple with S, contradiction. Distinct parts never share a private anchor. Color the parts with distinct anchors, preserving all private anchors except possibly one vertex in the unique split-private part. Pay at most D for exceptional anchor mismatches and one for that private mismatch. There are no residual monochromatic edges. This gives cost <=D+1=q. The h=2 lower-clique case cannot meet the one-deficit hypothesis with N>=3; in any event it was already fully settled by Agent 31.

Together these cases prove the theorem.

## 5. Additional palette-lifting bounds for arbitrary deficits

The following independent elementary inequalities do not require Delta<=1 and apply even outside t=3.

For general t>=3, write K=k-r and N=n-r. Necessarily K>=t-1 (adjoin S to any K residual vertices); every K-subset of R contains an independent (t-1)-set. For each feasible p<=r let F_p be the maximum edge count of an N-vertex graph with clique number p and this residual local property. Put F*=max_p F_p. The original complementary extremal count is exactly

F=binom(r,2)+(r-1)N+F*.

The upper bound follows by taking a maximum clique in any feasible original graph. For the lower bound use the established clique-union extremal theorem on the complementary residual problem, obtaining an extremal complete p-partite residual with part sizes a_i. Its local property is sum_i min(a_i,t-2)<=K-1. Adjoin one new vertex to each of its p parts and add r-p singleton parts. The resulting complete r-partite graph has local independent-t property because the maximum cardinality of an independent-t-free set is r+sum_i min(a_i,t-2)<=k-1. Its edge count is F. Hence for the actual R with clique number p,

q=D+delta+g, where delta=F_p-e(R), g=F*-F_p>=0.

Let u be the number of distinct private anchor colors used in P, E=e_R(P,B), and C_p(R) the minimum monochromatic edge count of a p-coloring of R. Then

C_r(H) <= |B|+C_p(R)+floor(gamma E),

where gamma=0 if p<=r-u, and gamma=(p+u-r)/(p u) otherwise.

Proof: fix a minimum-cost p-coloring of R, keep it only on exceptional vertices, and give each private vertex its forced anchor. Choose p distinct anchor colors, including as many unused private colors as possible; if necessary choose the remaining colors uniformly from the u occupied private colors. Uniformly permute these p colors among the p residual color classes. A private-exceptional edge has conflict probability gamma; private-private edges never conflict, and exceptional-exceptional monochromatic edges cost at most C_p(R) regardless of the permutation. Anchor mismatch cost is at most |B|. Some realization has private-exceptional cost <=floor(gamma E). This proves the inequality. If the residual itself satisfies linear stability C_p(R)<=delta, a sufficient condition for original linear stability is floor(gamma E)<=g+D-|B|. In particular, it always holds when u<=r-p. This lifts a known residual linear result even when the residual is not properly p-colorable.

For t=3, F*=T_h(N), F_p=T_p(N), and ordinary Furedi stability gives C_p(R)<=delta, so the condition above is explicit. Since gamma<=1/r, a simple sufficient criterion is floor(T_2(N)/r)<=T_h(N)-T_p(N), as E<=|P||B|<=T_2(N). In particular, ALL residuals of clique number <=2 satisfy the original linear bound for h>=3: for p=2, E<=T_2(N), r>=h>=3, and
T_h(N)-T_2(N)>=T_3(N)-T_2(N)>=floor(T_2(N)/3),
using T_3(N)=floor(N^2/3) and T_2(N)=floor(N^2/4). The p=1 case is immediate. This removes the previous large-N restriction for this lower-clique case.

A separate deterministic bound, useful at small N, is
C_r(H)<=D+sum_{m=|P|}^{N-1} floor(m/r).
Indeed color private vertices by their own anchors, and assign exceptional vertices successively to a currently smallest residual color class, paying at most floor(m/r) monochromatic residual edges and one anchor mismatch at step m. For t=3 this gives linear stability whenever the displayed sum is at most Delta. For example, N<=r+1 is fully covered: the sum is at most one, and Delta=0 is already handled by the full-transversal theorem. This bound also works for arbitrary t by replacing Delta with delta+g.

## 6. Evidence classification and next steps

The one-deficit classification and coloring argument are self-contained apart from the standard Turan equality theorem and Agent 31's already documented proper-colorable full-transversal result. For corroboration only, a NetworkX graph-atlas census through order seven found exactly the two predicted unlabeled non-h-colorable residuals of deficit one: C5 for (N,h)=(5,2), and its join with a two-vertex independent set for (7,3). This finite evidence is not the proof. No current literature novelty claim or independent review signature is made.

The genuinely remaining triangle frontier is Delta>=2, p>=3, and residuals not covered by the earlier full-transversal/large-r/large-N results or the palette criterion. The proof of the classification suggests a finite-deficit strategy: from a Furedi partition with I<=Delta, the missing cross-pair budget is M<=Delta+I<=2Delta; use the covering of (h+1)-clique transversals by these missing pairs to classify the small exceptional structures, then use the local independent-triple rule to control their private colors. The Delta=1 result is an exact instance of this strategy, not a claim that all larger deficits reduce to it.
