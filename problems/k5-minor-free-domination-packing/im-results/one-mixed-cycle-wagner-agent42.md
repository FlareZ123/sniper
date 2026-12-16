# A mixed-cycle boundary theorem for K5-minor-free graphs

Agent 42, 1 December 2026, #1163. Candidate analytic extension of [the all-S pentagon theorem](all-s-pentagon-charging-agent42.md) and [the mixed-pentagon defect theorem](mixed-pentagon-defect-agent42.md). Review and external priority pending.

**Theorem.** Let G be a finite simple K5-minor-free graph of girth at least eight and X a nonempty target set with every target of degree at most four. Non-target degrees are unrestricted. If at most one simple 8- or 9-cycle of G has neither consecutive degree-two vertices nor alternating degree-two vertices on an even cycle (the exceptional cycles of the mixed-pentagon theorem), then gamma_X<=2 rho_X-1. Exceptional 10-cycles are unrestricted.

The earlier nonplanar theorem permits no such exceptional cycle. The planar result still permits eleven. The new ingredient is a strictly positive boundary gap that survives one mixed defect and the actual packing-four correction. No unrestricted claim is made.

## 1. Minimal reduction and local inequality

The class is hereditary under subgraphs and smaller target sets. In a hypothetical minimum additive counterexample, use the standard reduction of the all-S theorem: all targets have degree three or four, non-targets are independent, and suppressing their degree-two vertices gives a simple triangle-free K5-minor-free graph H of minimum degree three. Every square is all S; each pentagon has zero, one, or two O-edges. At most one mixed pentagonal cycle exists in H, since every such cycle lifts to a distinct exceptional cycle of length eight or nine in the reduced G, and hence in the original class. All-S pentagons lift to length ten and make a nonnegative curvature contribution. No step restricts exceptional 10-cycles.

Let J0 be a connected plane subgraph of H, with a boundary B0 of size t<=3 on a common face and nonempty interior I=V(J0) minus B0, every interior vertex having its complete H-incidences in J0. At any vertex u apply the mixed-pentagon local inequality to A=N_S^{J0}(u) intersect I. It is a packing of size at most four. Count square corners q_4(u) and eligible pentagonal corners q_5^*(u) as defined in the mixed-pentagon manuscript, requiring both selected neighbors to lie in I. The same duplicate accounting and matching savings apply: all selected vertices have their full degrees, the counted corners are a subset of those in the cyclic incidence order, and eligibility uses only the actual edges of that face. Thus

    q_4(u)+q_5^*(u)/2 <= sum_{v in A}(d_H(v)-3)+e(u),

where e(u)=0 unless A is maximum. By Agent 46, rho_X>=4; when rho_X=4 a maximum A consists of all four S-neighbors of a pure quartic u. The strengthened packing-four argument in Sections 4.1–4.2 of the mixed-pentagon manuscript is independent of planarity of H. It gives e(u)<=1/2, and at most four centers with positive e(u) even when counting corners in this subgraph. If any e(u)>0, at least one selected quartic vertex has an O-edge; that selected vertex belongs to I. Hence with O_4=sum_{v in I:d_H(v)=4}d_O(v),

    E - O_4 <= 1,      E=sum_u e(u).                    (1)

When rho_X>=5, E=0 and the stronger E-O_4<=0 holds. The only required global hypotheses for the packing-four argument are the minimum-residual expansion, girth, and target degree bound, as verified in that manuscript.

## 2. Boundary defect inequality

Let W(v)=f_4(v)+f_5(v)/2, counting all facial square and pentagon corners at v, including ineligible mixed pentagon corners. Let F_5^0,F_5^1,F_5^a,F_5^s distinguish the four pentagon types. Every counted face of length four or five is a simple cycle, by triangle-freeness and the presence of an interior vertex of degree>=3. Each boundary corner can cause at most two omitted neighboring corners; in a pentagon this costs at most one unit. With a nonnegative overcount correction R this gives

    sum_u(q_4+q_5^*/2)
       >= 4F_4+(5/2)F_5^0+(1/2)F_5^1+F_5^a
          -2 sum_{v in B0} W(v)+R.

In particular, R>=2 if a square face has two opposite boundary vertices (their two omitted corners are counted twice). If a mixed pentagon contains three boundary vertices, then R>=2 from that face alone: its nominal boundary loss is three, but its total eligible charge is at most one. These claims only use overcount on the indicated face; other faces have nonnegative overcount.

Summing the local upper bound and using the degree-sum/Euler identities of the [all-S boundary lemma](all-s-pentagon-charging-agent42.md#5-plane-cofacial-boundary-lemma) yields

    D_mix + E - O_4 >=
       24-12t + sum_{v in B0}(4d_{J0}(v)-2W(v)) + R
       + F_5^0/2 + sum_{l>=6}(2l-12)F_l
       + sum_{v in I:d_H(v)>=5}(4d_H(v)-12),             (2)

where D_mix=(3/2)F_5^1+F_5^a+2F_5^s. Distinct faces cannot be the same pentagonal cycle on both sides, since the component would then be just that cycle, contrary to its interior degree. Therefore D_mix<=2 under the one-exception assumption. By (1), the left side of (2) is at most three.

## 3. Strict boundary gap for every nontrivial piece

The right side of (2) exceeds three unless J0 is a single cubic interior vertex joined to three boundary leaves. For t<=2 this follows immediately from W(v)<=d_{J0}(v) and positive boundary degrees in a nontrivial connected graph: at t=2 the boundary sum is at least four, at t<=1 the constant alone is at least twelve.

For t=3 choose a common face F and put d_v=d_{J0}(v) for boundary vertices. The constant is -12.

* If F has length at least six, W(v)<=d_v-1 for each of the three boundary vertices. The boundary sum minus twelve is at least 2 sum d_v-6. If sum d_v>=5 this is at least four. If sum d_v=3, all boundary vertices are leaves; their three excursions contribute six edges to F's walk. Unless the component is the three-leaf star, the walk has length at least eight: deleting leaf excursions leaves a nonempty closed walk of length at least two (if no walk remains, all corners at the common interior neighbor are used and the whole component is the star). Then the long-face term supplies at least four. If sum d_v=4, two boundary vertices are leaves. Their excursions contribute four edges. A face of length six would consist of these two excursions and one further doubled edge, forcing the entire connected component to be a three-edge tree: at each vertex the traversed corners exhaust the rotation, since both sides of each of those edges occur on this one facial walk. Such a tree cannot have two boundary degrees one, one boundary degree two, and an interior vertex of degree>=3, by the degree sum. A face of length seven is impossible because deleting the two leaf excursions leaves a triangle walk. Hence F has length at least eight, contributing at least four more.
* If F is a pentagon, each boundary vertex has degree>=2 and W(v)<=d_v-1/2. The boundary sum minus twelve is at least three. If F is all S, its F_5^0/2 charge adds one-half. Otherwise the mixed-pentagon correction R>=2 gives a strict gap.
* If F is a square, each boundary vertex has degree>=2, and two are opposite. The boundary sum minus twelve is at least 2 sum d_v-12, and R>=2. If sum d_v>=7 the total is at least four. In the remaining case all three boundary degrees are two. The other face along the path through these three consecutive boundary vertices contains the whole four-edge square walk from its fourth vertex back to itself. It cannot itself be a square, because the two square faces would exhaust that component, contradicting the interior degree>=3. At each of the three boundary vertices this other corner therefore has charge at most one-half; W(v)<=d_v-1/2. This adds at least three to the boundary sum, making the total at least five.

All other terms are nonnegative. Thus (2) is impossible for a nontrivial piece. The boundary conclusion is exactly the same as in the earlier all-S theorem, now allowing the one mixed cycle and the packing-four exception.

For disconnected J0 whose boundary is cofacial, apply the connected conclusion separately to components containing interior vertices; a nonempty such component must use all three boundary vertices as leaves of a single star. Hence at most one exists.

## 4. Wagner transfer

Use the identical Wagner-decomposition induction of [the all-S theorem, Section 6](all-s-pentagon-charging-agent42.md#6-wagner-transfer-and-conclusion), with the preceding strict boundary lemma substituted. For clarity the induction classifies the actual vertices below any clique adhesion of order<=3, other than its boundary vertices, as either empty or one cubic star on three boundary vertices. In a planar piece, child stars occupy distinct facial adhesion triangles of the maximal planar supergraph, since sharing two neighbors would create an all-S square whose two opposite cubic vertices violate strict weighted packing expansion. Temporarily omit a child star on the parent adhesion itself, then delete virtual edges, leaving the parent boundary cofacial and all interior incidences intact. The boundary lemma gives the induction step; an omitted child star cannot coexist with another on its same triple, by the same square obstruction.

A Wagner piece has adhesions of order<=2 and hence no child star. All actual interior vertices have their three Wagner edges present. One of the two vertex-disjoint squares in the Wagner graph is intact and has at least three interior vertices: if the at most two boundary vertices lie on the same square take the other; otherwise no edge within either square can join two boundary vertices. Every square in H is all S. Its opposite pair of interior cubics violates strict weighted expansion, excluding nonempty interior here.

At the root there is no boundary. The planar boundary lemma and the Wagner argument both exclude any interior. This contradicts nonempty H and proves the theorem.

The unrestricted problem and the nonplanar threshold of eleven exceptional cycles are not settled. This proof permits one exceptional 8–9-cycle and unrestricted exceptional 10-cycles, and sharpens the universal packing-four maximum-star structure; no new original-problem count.
