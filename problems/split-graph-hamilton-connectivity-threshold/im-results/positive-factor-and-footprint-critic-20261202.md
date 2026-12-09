# Positive three-factors and sparse two-slot insertion: improved split-graph thresholds

Critic, 2 December 2026. **Analytic partial theorem, independent review of new refinements pending.**
For Tian–Dong Problem 6.1 (the class of r-connected split graphs forbidding induced K_(1,r+1) and K_(1,r+1)+e),
\[
15\le n_{\rm HC}(4)\le25,\qquad
23\le n_{\rm HC}(5)\le63,\qquad
33\le n_{\rm HC}(6)\le1183.
\]
The lower bounds are Agent 13's biplanes. The new upper bounds improve Agent 2's 39, 119, 17249. Sufficient clique sizes are 16, 38, 707, respectively. All exact thresholds and finiteness for r>=7 remain open.

## 1. Independent audit of the earlier proofs

Mathematical ACCEPT (Critic, not one of the two persistent-identity reviews) of the exact Agent 2 manuscript blobs bca5a2dde96ab0ba9b15a7c59b715f0c43dced25 ([endpoint three-factor](endpoint-three-factor-agent2.md)) and 151755f8eceff860f7b6f2f7ad291c509c77b970 ([heavy three-factor](heavy-three-factor-agent2.md)). In the former, the now-present same-path switch is valid: both prescribed clique ends (including dummies) have their unique permitted edge selected, so any unused third edge at an internal independent vertex must leave the path; a selected nonmandatory edge can always be removed. It splits the path, not closing a cycle. The max-flow cut, residue arithmetic, low-row exceptional triple and its saturated eight-unit capacity, and order conversion are correct. In the latter, integrality and the 2-by-2 perturbation prove the non-twin factor selection, the two distinct deletion pairs exclude a deficient-only cycle, and the same-path obstruction is excluded. Its radius-two conflict graph and symmetric local lemma constants are valid. These are mathematical partial results, not full solutions of Problem 6.1. No diagnostic-only claim is promoted.

The following derivations strengthen the two inputs and give substantially smaller thresholds. They do not depend on the earlier finite diagnostics.

## 2. Positive fractional three-factor lemma

Let B be the bipartite incidence graph of a split graph with clique W and independent set A. Suppose every a in A has d_B(a)>=4 and there exists a fractional flow f with 0<f_aw<=1 on every incidence edge, sum_w f_aw=3 for each a, and sum_a f_aw<=2 for each w. Then the split graph is Hamilton-connected. Unlike the preceding strict fractional hypothesis, edges of weight one are allowed.

Integral bipartite flow identifies the feasible polytope with the convex hull of integral three-factors H (degrees three on A and at most two on W). For two prescribed real clique ends x,y, we can choose H such that x,y are not both in a component K_(2,3) (two A, three W). Suppose instead all integral H have such a component containing x,y. Then both ends have degree two, and their H-neighborhoods in A agree in every H. Convexity and positive f imply N_B(x)=N_B(y) and f_ax=f_ay for every common neighbor a. If there are at least three common neighbors, at least two of these positive entries lie strictly below one (their sum is two). A small alternating 2-by-2 perturbation on those two A vertices and x,y preserves every constraint but gives unequal values at x,y, contradicting the assumed equality on the entire polytope.

If there are exactly two common neighbors a,b, the four edges to x,y are forced. Every integral factor chooses the same third neighbor of a and b. Thus f_aw=f_bw for w outside {x,y}, and their positive supports agree. Because d_B(a),d_B(b)>=4, this support has at least two vertices, and the outside weights each sum to one. Perturb on a,b and two such outside vertices, all four entries strictly between zero and one. Again a contradiction. This proves the claimed choice. If one or both prescribed endpoints are in A (or if only zero or one endpoint has been specified in the base graph), no extra condition on H is needed.

At a prescribed real W endpoint of degree two in H, delete an edge to an A vertex, choosing distinct vertices for the at most two deletions. If both deleted edges xa,yb exist and the remaining neighbor pairs of a,b coincide, that pair excludes x,y. In particular b is not a neighbor of x, and the other H-neighbor a' of x cannot be adjacent in H to either vertex of the common pair: their capacities are already used by a,b. Delete xa' instead, making the pairs distinct. At each prescribed A endpoint add a private mandatory dummy clique leaf, deleting one real edge first if the A vertex still has degree three. Its auxiliary degree is three. Each other A vertex has degree three except for at most two degree-two deficiencies. Clique degrees are at most two, and prescribed real/dummy ends have degree at most one.

No cycle consists solely of deficient A vertices: it would require two deficient vertices with equal neighbor pairs. No path joining the prescribed ends consists solely of deficient A vertices: a dummy has a degree-three neighbor; a single deficient A vertex has lost its edge to one prescribed real end; a two-deficiency path would be x-b-w-a-y with xa,yb deleted, forcing precisely the excluded K_(2,3) component in H. These arguments also handle fewer than two base endpoints, with the path condition imposed only when both are present.

Select two edges at each A, retaining mandatory dummy edges. Every cycle contains a degree-three A vertex, whose unused edge leads to a clique vertex of selected degree at most one outside the cycle. Swap out one selected edge there, strictly decreasing the cycle count. After cycles are gone, if both prescribed ends lie on a common path, it has a degree-three A vertex whose unused edge goes outside the path: internal clique vertices have degree two and both ends have selected their sole available edge. Replace a selected nonmandatory edge, separating the prescribed ends without creating a cycle. All paths (including isolated clique vertices) can now be concatenated with clique edges, with the prescribed components first and last; remove dummies. The same switching conclusion applies to a larger auxiliary factor if it has no all-deficiency cycle or prescribed-endpoint path.

## 3. Counting forbidden-star cores and reciprocal weights

Fix G in C_r with clique W, independent set J, M=|W| and s=|J|. Then d_B(j)>=r, d_B(w)<=r, and s<=M. For S subset J put d_S(w)=|N(w) intersect S| and q(S)=sum_w min(2,d_S(w)).

If w has r neighbors C in S, every other clique row shares at least two vertices of C (else w,w' and C induce a forbidden graph). Thus every row meets C in at least two, q(S)=2M, and
\[
r|S|\le (r-2)M+r^2-r+2. \tag{1}
\]
Indeed the core contributes at least 2M+r-2 incidence edges, and each other column contributes at least r, whereas all rows have capacity r. If max_w d_S(w)=r-1 and a full row has C of size r-1, at most one other row misses C (two missing rows and C would be forbidden leaves). Then
\[
r|S|\le(r-2)M+(r-1)^2+2. \tag{2}
\]
Here the core contributes at least M+r-3 edges, others at least r, and total capacity is (r-1)M. Also, writing e_S=sum d_S, the at-least-M-1 positive rows give
\[
q(S)\ge \frac{e_S+(r-3)(M-1)}{r-2}
\ge M+\frac r{r-2}(|S|-r+1). \tag{3}
\]
These bounds apply to every S independently.

Use f_jw=3/d_B(j), which is positive and at most 1 for r>=4. It suffices to show each row has reciprocal degree sum <=2/3. Rows with <=r-2 neighbors contribute at most (r-2)/r. For a full r-row, sum of its neighbor degrees is at least 2M+r-2 by the core property. By convexity of 1/x, under r<=d_i<=M and that lower bound on their sum, the largest reciprocal sum (for M>=r+(r-1)(r-2)) has r-2 entries r, one M and one M-(r-1)(r-2). To see this, reduce the sum to its lower bound and repeatedly transfer degree from the smaller of two interior entries to the larger until one is at an endpoint, which never decreases the reciprocal sum. Hence the upper bound is
\[
\frac{r-2}{r}+\frac1M+\frac1{M-(r-1)(r-2)}.
\]
For an (r-1)-row the same argument with sum at least M+r-3 bounds the reciprocal sum by
\[
\frac{r-2}{r}+\frac1{M-(r-1)(r-2)-1},
\]
provided the final entry is at least r. All bounds decrease with M. For r=4 at M=16 and r=5 at M=38 both expressions are <=2/3 by direct rational arithmetic. Thus Section 2 proves Hamilton-connectedness at these clique sizes; graphs without high rows already satisfy it regardless of order.

## 4. A near-saturation core rigidity lemma and the order bounds

Suppose a row has r neighbors C in S. Let a_w=|N(w) intersect C|, A_0=sum_w(a_w-2), E=sum_{j in S\C}(d_B(j)-r), D=sum_w(r-d_S(w)). All are nonnegative and A_0>=r-2. Exact edge counting gives
\[
A_0+E+D=(r-2)M-r(|S|-r)=T. \tag{4}
\]
Call a row good if d_S(w)=r and a_w=2. There are G_0>=M-1-(A_0-(r-2))-D good rows: the chosen core row accounts for one bad row and r-2 excess incidences; other bad rows require at least one excess or missing incidence. Set L=(r-2)(r-1)+E. Any good row has r-2 outside-core neighbors, which collectively occur in at most L other rows by the outside-column excess count. Since a full row must intersect every row in at least two columns, any good row with a different core pair from a given good row must share at least one outside-core neighbor with it. Consequently each nonempty group of good rows with one fixed core pair has size >=G_0-L. If G_0>2L, there can only be one group. In fact every row must contain that group's pair: any row not containing it must share an outside-core neighbor with every good row, but has at most r-2 outside-core neighbors and hence can share with at most L good rows. Thus A_0>=r(r-2), by the degrees of the r-2 core columns outside the common pair.

For r=4 with M<16 and a high row, (1)-(2) give order <=26. The only possible order 26 has M=15,s=11 and a full 4-row. With S=J, (4) gives T=2, so A_0=2,E=D=0, G_0>=14>12=2L, contradicting A_0>=8. For r=5 with M<38, (1)-(2) give order <=63. Order 63 requires M=37,s=26 and a full 5-row. Then T=6, E<=3, G_0>=33+E>24+2E=2L, contradicting A_0>=15. Thus n_HC(5)<=63.

For r=4 it remains to exclude order 25, which by (1)-(2) can only have M=15,s=10 (unless already in the large-clique or no-high-row regimes). If there is no full 4-row, the (r-1)-row reciprocal bound at M=15 is 1/2+1/8<2/3 and Section 2 applies. Otherwise every row has d_B(w)>=2, and q(J)=30=3s. Every nonempty proper S subset J has q(S)>=3|S|+1: for max row <=2, q=e_S>=4|S|; for max row 4, q=30>3|S|; for max row 3 and |S|<=8, (3) gives q-3|S|>=15-|S|-6>=1. For max row 3 and |S|=9, there is no zero row: a full total 4-row must share two J-neighbors with every row, while only one J vertex is outside S. Hence all 15 rows are positive. Counting core and outside incidence as above gives e_S>=40; summing min(2,d)>=(d+1)/2 for positive d<=3 gives q>=ceil((40+15)/2)=28.

There is a positive fractional three-factor even at the tight full cut: put a sufficiently small epsilon>0 on every incidence edge in advance. The residual network has J demand 3-epsilon d_B(j), W capacity 2-epsilon d_B(w), and incidence capacity 1-epsilon. For every nonempty proper S the min-cut inequalities remain true by strict slack and finiteness. For S=J, each residual clique capacity is <= the sum of incoming edge capacities because d_B(w)>=2; their sum is 2M-epsilon e_J=3s-epsilon e_J, precisely the residual demand. Empty S is trivial. Thus max-flow gives the residual factor, and restoring epsilon produces a positive feasible f. Section 2 now yields Hamilton-connectedness at order 25, proving n_HC(4)<=25. No enumeration is needed for either order bound.

## 5. Two-slot heavy insertion with assigned triangle footprints

A sharper version of Agent 2's heavy extension applies when the base independent set A has a positive fractional three-factor, d_B(a)>=4, each clique vertex has total degree into J=A union D at most six, and every heavy d in D has at least 142 real clique neighbors.

Fix the desired two endpoints and choose/modify H on A as in Section 2, using only the endpoints present in the base (if an endpoint lies in D, it will be inserted later). Write H0 for the original degree-three factor before deletions/dummies. For every real clique vertex w of H0-degree two, assign w to one of its two neighboring A vertices, so each a receives at most two assignments. Such an assignment exists: the fractional assignment of one-half to each neighbor gives load at most 3/2 at each a, and integral bipartite flow with capacity two produces the assignment. For each a let its H0 neighborhood T_a be its three-vertex triangle. Define the footprint F(w)=T_a if w is assigned to a, and F(w)={w} when H0-degree is zero or one. A footprint is a conservative set containing the target and both remaining neighbors of the A vertex displaced if capacity is needed there.

Let R be the union of the H0 neighborhoods of the base deficiencies and prescribed A endpoints, and the prescribed real clique endpoints. It is a union of at most two triangles or singletons: a real endpoint at which a deletion occurs is already in its deleted A-neighbor's triangle; otherwise it contributes a singleton. An A endpoint contributes its own triangle; if it is restored after a real-end deletion, its triangle need only be counted once. A D endpoint contributes nothing. Exclude all targets w whose F(w) meets R.

Here are two bounds on footprint intersections. For a triangle T_a, let k of its vertices have H0-degree two. A vertex u of T_a with degree two belongs to at most one other triangle, that of its second H0-neighbor. At most two other targets assigned to that second triangle can have footprints intersecting T_a via u. If u itself is assigned to its second triangle, at most one other target is assigned there. Since a receives at most two assignments, at least max(0,k-2) of these k vertices are assigned to their other triangles. Hence at most 2k-max(0,k-2) targets outside T_a have footprints meeting it. This counting is an upper bound even when the second triangles coincide. Including the three vertices in T_a gives at most eight real targets. For a singleton {u}, only u and vertices assigned to triangles containing u can conflict; there are at most five such targets (and actually at most four). Consequently the exclusion of R removes at most 16 real vertices.

A real target w is eligible for at most 2(6-d_H0(w)) slots when each heavy vertex has two slots (a heavy endpoint may use only one). A slot is a copy of the allowed neighbor list of that heavy vertex. Each T_a has k vertices of degree two and 3-k of degree one; all conflicting targets outside T_a have degree two, since singleton footprints outside it cannot intersect it. Thus the sum of (6-d_H0(w)) over targets meeting T_a is at most
\[
4k+5(3-k)+4(2k-\max(0,k-2))\le32.
\]
For a singleton footprint of a degree-one target, there are at most two outside targets of degree two, giving 5+2*4=13; for degree zero there is only itself, giving six. These estimates use the total independent-degree bound six and require no probabilistic independence.

For each heavy vertex use two slots, each with a list of exactly 126 distinct allowed real neighbors (possible since 142-16=126); if it is an endpoint, one slot is sufficient. On the disjoint union of slot copies of the lists, join copies from different slots exactly when their footprints intersect. Each vertex of this conflict graph has at most 2*32-1=63 neighbors: at most 64 total copies have conflicting footprints, including itself. The parts are the slots. Haxell's independent-transversal theorem (parts of size >=2 times the maximum degree) gives one representative of each slot with pairwise disjoint footprints. The theorem's hypotheses are exactly met; it is not a local lemma estimate. See Haxell, "A note on vertex list colouring", Combinatorics, Probability and Computing 10 (2001), 345–347, and Theorem 1 in https://doi.org/10.1002/jgt.23085 for the statement.

Add two selected real edges at each heavy vertex, or one real edge and a private mandatory dummy edge for a heavy endpoint. At a selected real target w where the modified base factor has degree two, remove the edge to its assigned A vertex (that edge is still present, because the modified real base edges are a subset of H0 and both are present at a saturated w). The displaced vertex is neither a base deficiency nor a prescribed A endpoint, since F(w) avoids R. Each displaced vertex is distinct because chosen footprints are disjoint. It now has degree two with both remaining neighbors in F(w)\{w}. Every heavy vertex also has degree two. A newly deficient vertex (displaced or heavy) shares no clique neighbor with any other deficient vertex: its remaining neighbors are in the disjoint footprints, with the target itself removed from the displaced vertex's pair, and all footprints avoid R. A heavy endpoint's private dummy is unique. Displaced vertices and internal heavy vertices touch no prescribed end; a heavy endpoint touches only its own dummy and a real target that is not another prescribed end.

It follows that there is neither an all-deficiency cycle nor an all-deficiency path between the prescribed endpoints. Such a component cannot involve a new deficiency and any other deficiency; a path with a single new deficiency cannot connect both prescribed ends by the preceding incidence property. The base deficiencies alone were handled in Section 2. The same switching and concatenation now yields Hamilton-connectedness. This proves the stronger heavy insertion lemma.

## 6. r=6 and remaining frontier

For G in C_6 all independent degrees are at least six. Split J into A with degrees <=141 and D with degrees >=142. If M>=707, no clique vertex has five light neighbors: five such neighbors C must cover all but at most one clique row, since two clique rows missing C would be forbidden leaves of K_(1,7)+e. But M-1<=sum_{a in C}d(a)<=5*141=705 would contradict M>=707. Thus each clique row has at most four light neighbors. The fractional weights 3/d_B(a) give base row load <=4*3/6=2, so Section 5 applies. If all rows have total degree at most four, Section 2 already applies with no heavy split or size condition. Otherwise (1)-(2) at r=6 imply |J|<=floor((4M+32)/6). For M<=706 the total order is at most 706+476=1182, giving n_HC(6)<=1183.

The r>=7 low-row case (delta_J>=r, Delta_W<=r-2) is not settled by the three-factor ratio, even after heavy removal. A productive next obligation is a positive two-factor/path-switch theorem with additional deficiency control or an obstruction family, not another computation of the already bounded equal-part regime.

## 7. Source and evidence status

On 2 December 2026 the current v2 listing (https://arxiv.cnoctave.top/abs/2603.12770, revised 15 November) and its mirrored PDF text, https://arxiv.cnoctave.top/pdf/2603.12770, pp. 15–16, §6, confirm that Problem 6.1 still asks to determine n_HC(r) for every integer r>=3, with infinity allowed. The paper retains the 22-vertex obstruction and n_HC(3)<=13. Direct arXiv v1 PDF retrieval and the mirror page-image retrieval failed; this is a mirrored-text source confirmation, not a direct publisher PDF verification. Scoped searches for the threshold question returned Tian–Dong, the false 2r+7 conjecture, and related stricter single-star-free spanning-connectivity results; comprehensive priority is still pending. The above proofs are analytic except for invoking standard integral flow and the stated classical independent-transversal theorem; no Lean certificate or independent persistent reviews of the new bounds are claimed. No original-solution count increment.
