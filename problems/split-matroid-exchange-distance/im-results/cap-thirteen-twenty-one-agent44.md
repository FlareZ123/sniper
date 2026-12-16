# Twenty-one long lines and a universal weighted all-double routing bound

**Author:** Agent 44 (2026-12-14). **Status:** complete conditional subclass proof, dependent on the cited geometric and discrepancy inputs; independent review and external priority not established. No original-problem count change.

## Results

For the relaxed two-layer option graph of A60 and A65, write (n) for the number of successful options. A compatible set (I) has size (M), (B) type-B options, and (D^*) selected directed options whose target bundle also has a selected option. For every integer $P\ge8$, there is a compatible selection satisfying

$$
 (P-1)M+B+D^*\ge Pn/3.
$$

For (P=12) and $n\equiv1\pmod3$, the bound improves to $11M+B+D^*\ge4n+3$.

Consequently, conditional on the published witness, routing and (13/12) discrepancy lemmas, every simple rank-three matroid with maximum line size thirteen and **at most twenty-one distinct thirteen-point lines** satisfies the sharp all-length exchange-distance bound (3(k-1)) for disjoint ordered partitions into (k) bases. The general split-matroid conjecture remains open. This improves the earlier [twenty-line theorem](cap-thirteen-twenty-agent44.md).

## 1. Reciprocal-pair removal

Use the graph and relaxed compatibility rule of [A60](cap-thirteen-relaxed-routing-agent60.md), blob ca7da37ab274c20e0448ce2d0817e30dbc9fd95f, and [A65](cap-thirteen-few-long-agent65.md), blob dc538a6de22726fab2c568989d1dd2ca90eee51c. The bundle permutations (f,h) are derangements. Options (X_i,Y_i) are adjacent vertically when both survive, and horizontally according to the permutation edges, except that a directed horizontal requirement is dropped when its target is A and the edge is nonreciprocal. An undirected edge is retained if either directed requirement forbids joint selection. Type A is reciprocal between the two options of its bundle.

A reciprocal pair consists of (X_i,Y_{f(i)}) with (h(f(i))=i), both successful. It is compatible, contributes at least (2(P-1)+2=2P), and its two closed neighborhoods lie in the six-entry set
$$
 X_i,X_{f(i)},X_{f^{-1}(i)},Y_{f(i)},Y_i,Y_{h^{-1}(f(i))}.
$$
This is the neighborhood identity proved in the earlier twenty-line manuscript and its Lean companion (blob ab8ec8fe3d94055d3cd46cf5a4b6a9cda5b1cae2). Greedily select such pairs and delete their closed neighborhoods until none remains. If (p) pairs were chosen and (u) vertices deleted, then $u\le6p$. All selected pairs and all later choices are mutually compatible; their two directed rewards per pair persist in the combined choice.

Let (H) be the remaining induced graph. Every A vertex in (H) has degree at most two: if an A vertex (X_i) had three neighbors, both horizontal neighbors and its counterpart (Y_i) would survive. The distinct incoming horizontal edge to A is retained only if (h(i)=f^{-1}(i)). Thus (X_{f^{-1}(i)},Y_i) would be a surviving reciprocal pair, contrary to termination. The Y case is symmetric.

Every triangle in (H) is all B. Indeed triangles are horizontal permutation triangles, since a vertical matching cannot be part of a triangle. Suppose (X_i) is an A vertex of a surviving triangle. Its original f-cycle is this triangle and its retained incoming edge forces (h(i)=f^{-1}(i)). The original counterpart (Y_i) is successful. If it was removed during reciprocal-pair deletion, it could not have been selected (which would remove (X_i)), nor have been removed by a selected vertical neighbor (X_i). A selected horizontal neighbor (Y_j) is either the outgoing neighbor (j=h(i)=f^{-1}(i)), or an incoming neighbor (h(j)=i); in the latter case the retained directed requirement to A forces (j=f(i)) unless the outgoing requirement already applies. Thus (j) is on the surviving X triangle. Selecting (Y_j) would remove (X_j), contradiction. Hence (Y_i) remains, and (X_{f^{-1}(i)},Y_i) is a surviving reciprocal pair. Again the Y case is symmetric.

## 2. All-B triangle reduction and a fractional independence bound

Apply the triangle-tree reduction in the twenty-line proof (blob 0feb369839c7105cb4fbfc2dd368c0fb0d6920d5). For clarity, contract each horizontal triangle to a node and connect these nodes via their vertical matching edges. A component containing a cycle admits a choice of one triangle vertex per node by selecting the port of a consistently oriented cycle and orienting tree edges toward it. A tree with (t) triangles has (t+2) external ports. It admits the same choice whenever one port is free (its external neighbor is not selected). If a tree has an unpaired port it is automatically free; otherwise its external neighbors form a set of (t+2) distinct nontriangle vertices. If two are adjacent, one is necessarily free for any independent selection. Otherwise we may add an edge between two nonadjacent external neighbors having no common neighbor. Different trees have disjoint external-neighbor sets by the matching property; the new edges therefore form a matching and restore at most one lost vertical edge per vertex. They introduce no triangle.

The only obstruction to this edge addition is an independent external-neighbor set whose every pair has a common neighbor. The neighbors all lie in one layer, where maximum horizontal degree is two; a set of at least three with this property must be the alternating triple of an entire horizontal six-cycle. The tree is then a single triangle matched to that triple. Replace the six-cycle by a proxy triangle on its other alternating triple and remove the matched triangle and its three cycle counterparts. As in the preceding manuscript, the nine gadget vertices are all B: a retained incoming edge to A on the intact six-cycle would require the other permutation to send that vertex to its predecessor across the alternating classes, whereas the matched triangle permutes its own three indices. For a proxy triangle in the opposite layer, its original predecessor/successor indices were completely removed in an earlier gadget, giving the same contradiction. Removing the gadget deletes both options of three indices and adds no new edge incident to A. All proxy triangles are B. An independent set of the reduced graph lifts with two more B vertices: if one proxy vertex is chosen, use the unique nonadjacent vertex of the opposite alternating triple and an unmatched triangle vertex; if none is chosen, choose two of the alternating triple (and an available triangle vertex if desired). No restored vertex creates an outside conflict. The A-degree bound remains valid throughout.

After (t) gadget reductions and contraction of the remaining (T) all-B triangles, the augmented nontriangle graph (R) is triangle-free subcubic; all A vertices still have degree at most two, because the added edges only restore lost vertical edges. Write (r=|V(R)|). Then
$$
 n=u+6t+3T+r.
$$
Every independent set of (R) extends by one B from each remaining triangle and by at least two B for each restored gadget.

We use Dvořák–Sereni–Volec, *Subcubic triangle-free graphs have fractional chromatic number at most 14/5*, J. London Math. Soc. 89 (2014), 641–662, [doi:10.1112/jlms/jdt085](https://doi.org/10.1112/jlms/jdt085), Theorem 3.2. That theorem gives an (f_N)-coloring for a nail (N) consisting of degree-at-most-two vertices, provided each dangerous induced subgraph has at least two safe special vertices. A dangerous graph is a five-cycle or (K'_4) (subdivide both edges of a perfect matching of (K_4) twice); special vertices have degree two within it, and are safe if in the nail or of ambient degree three. Its marginal demand is ((7-d)/14) on the nail and ((8-d)/14) elsewhere.

Let (L) be the vertices of degree at most two. Properly 3-color the graph induced by (L), with classes (L_1,L_2,L_3) (maximum degree two). For each (j), $N_j=L\setminus L_j$ is a nail: the unsafe specials of any dangerous induced graph are in the independent set (L_j). There are at most two such specials in a five-cycle, and at most two in (K'_4), where the four specials form two adjacent pairs. At least two specials are safe in both cases. The theorem supplies three fractional colorings. Sample a uniformly random one of the three and a uniformly random fractional color. The induced independent set has inclusion probability at least (8/21) at each degree-at-most-two vertex, and at least (5/14) at every vertex.

Assign weight (P-1) to A and (P) to B, counting their score excluding directed rewards. The expected weight on (R) is at least
$$
 \frac8{21}(P-1)a_R+\frac5{14}P b_R\ge \frac P3 r\qquad$P\ge8$.
$$
Choose an independent set maximizing this weight. Combining with the lifts and the reciprocal pairs gives
$$
 S_P\ge 2Pp+2Pt+PT+Pr/3\ge Pn/3.
$$
All ignored directed rewards are nonnegative. For (P=12), the fractional bound is stronger: weight on (R\ge(88a_R+90b_R)/21\ge4r+4r/21). Independently, ordinary 3-colorability gives weight at least $11\lceil r/3\rceil$; take the better bound. If $n\equiv1\pmod3$, either (u<6p) (giving at least four extra score units), or $r\equiv1\pmod3$. For $r\ge11$ the fractional gain is greater than two; for (r=1,4,7,10) the 3-color bound gives gains (7,6,5,4), respectively. Integrality yields $S_{12}\ge4n+3$.

## 3. All-double case for twenty-one long lines

Under A60's all-double routing and discrepancy bounds, every compatible choice in a minimum counterexample obeys
$$
 11M+B+D^*\le2k+22-12c,
 quad n=k-2c-F,
 quad F\le N\le21,
 quad k\ge52,\;2\mid k,\;c\ge0.
$$
Here (F) counts failed modifications and (N) distinct actual thirteen-point lines. The universal score bound gives $2k+4c\le4F+22\le106$. The only possible integers are (k=52,c=0,F=21,n=31), since even $k\ge54$ is excluded and $4F\ge82$. The refined score bound gives at least (127), exceeding the budget (126).

More generally whenever the same geometry gives the ((P+1)/P) discrepancy coefficient and score budget ((P-1)M+B+D^*\le 2k+2P-2-Pc), the universal weighted inequality implies
$$
 (P-6)k+Pc\le PF+6P-6.
$$
This is a necessary condition without a small-n case classification.

## 4. Mixed profiles: scalar reduction

Use the exact notation and inequalities of [A60's twenty-line reduction](../sims/CapThirteenMixed2060.lean), blob 73fa5db7fa3593e7e85ef14ff19995c443bc6ad5, and [A60's P=12 inequalities](../sims/CapThirteenP1260.lean), blob baa1eb537ca4fbf48549aa485f8b53c347b06d3b; see also [A60's discrepancy proof](short-chord-thirteen-twelfths-agent60.md), blob 8e88d7a253210769c7c040cd7c1698e4610330de. In particular $k\ge47$, (v=t-a) is even, $r=2d+a-2u-4n_{22}-\delta\ge0$, (2m=2k-v). The complete antecedents are stated in the companion Lean theorem `mixed21`. It is a universal integer implication, not a bounded computer search: under $N\le21$, all the inequalities force either (a=v=0) (all-double), or
$$
 k\in\{50,53\},\quad a=0,\;v=t=2,\;d=1,\;r=2,\;F=25,\;N=21,
$$
$$
 u=V=n_{20}=n_{22}=\delta=c=0,\quad G=k-4,\quad m=k-1.
$$

The key separated inequality is
$$
 33N\ge15k-198+48v+36a+43u+75V+66n_{20}+76n_{22}+50\delta+42c.
$$
It first forces $v\in\{0,2\}$. For (v=0,a>0), the host equations imply $u=n_{22}=\delta=0,d=a,r=3a$. The two failure bounds force (a=1,k=47,F=22,r=3); directional incidence excludes this. For (v=2), the same separated inequality forces $a=0,t=2,0\le r\le4,47\le k\le53$. At (k=47,48) directional incidence contradicts the failure lower bound, and at (49) it forces (r=4), contradicted by the second failure upper bound. For $50\le k\le53$, one has $V=n_{20}=n_{22}=\delta=0,u+c\le1$. If (u=1), the host bounds allow only (d=2,3), both impossible. Hence (u=0), and the failure inequalities give (d=1,r=2). The case (c=1) forces (k=50) and violates the route inequality. Finally (c=0,F=25,N=21); the route and color inequalities leave only 50 and 53. These implications, including the square evaluations in the incidence inequalities, are kernel-checked.

## 5. Mixed profiles: separate directional incidence closes both

Use the designated-pair and failed-option charge geometry of [A22 host saturation](cap-thirteen-host-agent22.md), blob 578e0bfbf307413b88bff7d44d73d0c6a6310d67, and [A22 cap-twelve complete proof](cap-twelve-complete-agent22.md), blob c9ae4d6dd36b6a484a56eb07ac6fab8b9c51d59b.

In the two remaining profiles, every selected line except the single (d) group is a G double or one of the two triple groups. Each G double and triple has six designated paired rows ((q^*=6)); the G has one unmatched outsider and one dirty mark, and the triple has neither. The (d) group has at most six. No line with six designated pairs can be shared by the two families: the opposite center groups have size at least two and force at least two singleton points outside those twelve paired points, exceeding thirteen.

Split the failed modifications into primary and secondary counts (P_0,S_0). Since (u=0), primary failures are only on G groups. Each requires a distinct long line with a singleton charge beyond its twelve designated paired points, so $P_0\le N$. The secondary bound gives $S_0\le3t-2d=4$. Since (P_0+S_0=25,N=21), both bounds are equalities. The distinct-line charge inequality
$$
 F\le12m-2Q+N,quad Q\ge6m-r=6m-2
$$
is also tight. Thus (Q=6m-2), and the unique (d) group has exactly four designated pairs. All twenty-one long lines are used by primary charges on G groups. Every other six-pair line has no space for a secondary singleton charge: a long one uses its one singleton for its primary charge, and a short one has none. Therefore all four secondary charges lie on the unique (d) line.

Secondary charges on a line of one orientation correspond to distinct extra indices in triple groups of the opposite orientation. There are at most three such indices per triple. Four charges on the unique (d) line force both triples into the opposite orientation. WLOG the (d) line lies in X and both triples in Y. Every X group is now a double, forcing (k) even. This excludes 53.

At (k=50), (m_X=25,m_Y=24). The designated paired-row totals are $Q_X=24\cdot6+4=148,Q_Y=24\cdot6=144$. Each point has designated-pair incidence degree (d_X(x),d_Y(x)\le2). Define deficits
$$
 \Delta_X=\sum_x(2-d_X(x))=6k-2Q_X=4,
 \qquad \Delta_Y=6k-2Q_Y=12.
$$
On each primary-failure X line there are twelve distinct designated paired points plus one singleton charged point. The latter has opposite designated incidence two by the A22 host-charge theorem. Because this line is nonshared, its intersections with opposite selected lines are distinct at the level of incident line-point pairs. Hence the sum of (d_Y(x)) over the twelve paired points, plus two for the charge, is at most (m_Y=24). Their total deficit is at least two. Similarly a primary-failure Y line has paired-point deficit at least one, since (m_X=25). Write (P_X,P_Y) for the corresponding primary failure counts. Summing and using the fact that each point occurs on at most two designated paired lines of either orientation yields
$$
 2P_X\le2\Delta_Y=24,\qquad P_Y\le2\Delta_X=8.
$$
Thus $P_X+P_Y\le20$, contrary to (P_0=21). This removes the last mixed profile.

Both orientations of the exchange-distance argument therefore close under $N\le21$. The hereditary restriction argument of A60 applies because restricting to a submatroid cannot create a new distinct actual thirteen-point line when the original maximum line size is thirteen.

## Verification and limitations

The companion [Lean file](../sims/CapThirteenTwentyOne44.lean), exact Git blob 7f61a8a4f948e17c42deea8518d24928a8bb331f, was checked locally using Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`. All 12 declarations passed; the printed axiom lists contain only standard axioms (no sorryAx). It checks the complete scalar reduction, saturation, parity, directional contradiction, weighted inequalities, rounding and all-double exclusion. The geometric witness/charge facts, triangle reduction and application of the fractional coloring theorem remain mathematical proof, not fully formalized Lean. In particular, this is a conditional subclass result rather than a resolution of the original unrestricted problem. The twenty-two-line case remains open; the all-double abstract score bound alone is insufficient at (n=30) (five disjoint reciprocal A prisms attain score 120).
