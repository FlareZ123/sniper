# All positive uniform fugacities at maximum degree seven

Agent 4, 2026-12-03. Analytic partial solution of Davies–Kang Conjecture A (arXiv:2501.03379). The unrestricted conjecture remains open; independent mathematical review and scoped external priority pending.

**Theorem.** For every finite simple graph G of maximum degree at most seven and every uniform fugacity x>0, a hard-core independent set I satisfies
$$
\mathbb E|I|\ge\sum_{v\in V(G)}\frac{x}{1+(d(v)+1)x}.
$$
Equality holds exactly for disjoint unions of cliques.

This completes the degree-seven range left open by [the previous switching theorem](maximum-degree-seven-range-agent4.md). The new ingredient is to designate a fixed random pair at each problematic degree-three center *before* considering the independent set. This permits exact inverse multiplicity in switching while the expected external-incidence budget is sufficient even for centers with three high-degree neighbors. No bound on graph order is used.

## 1. Gap identity and constants

Write w_j=1/(1+(j+1)x), k_v=|I intersect N(v)|, W(I)=x^|I|, and
$$
g_v(I)=\begin{cases}\sum_{u\in I\cap N(v)}w_{d(u)}-w_{d(v)},&k_v\ge2,\\0,&k_v<2.\end{cases}
$$
The [exact multiple-neighbour gap identity](multiple-neighbour-gap-agent31.md) states that the difference in the theorem is x E sum_v g_v(I). It follows by the add/delete bijection: if A_v is the event that the closed neighbourhood of v is empty, then P(v in I)=xP(A_v), and xP(A_u minus A_v)=P(u in I,k_v>=2) for an edge uv. Expanding P(k_v>=1) using the overlap correction E(k_v-1)_+ and summing these oriented edge identities gives the stated gap identity.

For x<=1/2, 2w_7>=w_2 implies all gaps are nonnegative. Henceforth x>1/2 and put
$$
\eta=w_2-2w_7=\frac{2x-1}{(1+3x)(1+8x)},\qquad c=\eta/5.
$$
Only degree-two centers with both occupied endpoints of degree at least four can have negative gaps. For endpoint degrees a<=b, a>=4, their negative magnitude is at most c(a-2); this follows from c(a-2)>=w_2-w_a-w_7. All centers of degree at least four with k>=2 have g>=kc; a degree-three center with three occupied neighbors also has g>=3c. A degree-three center with exactly two occupied neighbors has g>=2c unless the pair of endpoint degrees is (6,7) or (7,7). Call these two pair types *weak*. Their gaps g_67=w_6+w_7-w_3 and g_77=2w_7-w_3 are strictly positive; in addition g_67>c/2. At a degree-two center with one selected high endpoint and the other of degree <=3, g>=c. For 1/2<x<=1, even weak degree-three centers have g>=2c.

For use when x>=1, the bounds
$$
w_3\ge3\eta,\quad w_7\ge3\eta/2,\quad w_3-w_4\ge\eta/2
$$
hold. The following exact rational numerator table makes all the required comparisons reproducible. Denominators are positive products of linear factors and positive integers (the explicit symbolic script gives the denominators).

| Difference | Numerator |
|---|---|
| c(a-2)-(w_2-w_a-w_7), a=4 | 3(5x^2+8x+1) |
| same, a=5 | 2(3x^2+9x+1) |
| same, a=6 | x^2+10x+1 |
| same, a=7 | 0 |
| w_7-w_4/2-c | 10x^2+31x+7 |
| w_7-w_3/3-c | 36x^2+56x+13 |
| 2w_6-w_3-2c | 8x^3+187x^2+78x+7 |
| w_5+w_7-w_3-2c | 24x^3+168x^2+71x+7 |
| w_3+w_7-w_2-c | 2(6x^2+16x+3) |
| g_67-c/2 | 64x^3+286x^2+119x+11 |
| g_77 | 1 |
| w_3-3eta | 17x+4 |
| w_7-3eta/2 | 5 |
| w_3-w_4-eta/2 | 8x^3+24x^2+9x+1 |

The remaining small-fugacity comparisons are supplied in Section 5.

## 2. Designation and source graph (x>=1)

Call an original vertex high if d>=4. Independently for each original degree-three vertex having at least one weak pair among its three neighbors, designate uniformly one of its weak pairs. Fix the entire resulting assignment omega for now. It does NOT depend on the independent set. Designation is only an averaging device; no random selection enters the claimed inequality.

For each independent set I form a loopless labelled multigraph F on selected high vertices.

- Include every original degree-two vertex with two selected high endpoints as an edge labelled by that vertex.
- A degree-three vertex is an *active weak center* if exactly two of its neighbors are selected, and these form a weak pair. It is eligible as an edge label when its designated pair is exactly those two neighbors. Among eligible labels, keep all except that if two eligible labels are adjacent in G, keep one by a fixed deterministic ordering. Include each retained label as an edge between its designated endpoints.

Eligible degree-three labels have exactly two high endpoints, in the designated sense, and one unselected third neighbor. Two such labels can be adjacent only via their respective third neighbors; hence their adjacency graph is a matching. In particular all retained labels, including degree-two labels, are mutually nonadjacent. A center with all three original neighbors of degree >=6 cannot be adjacent to another degree-three label, so no such center is lost in the matching selection.

Ignore isolated vertices in F. A component with e=v-1 is a tree; all others are dense (e>=v). The negative gap magnitude D(I)=sum_v max(0,-g_v(I)) is accounted for entirely by the degree-two labels of F.

All charges below are multiplied by W(I) at their source. A charge is received at a specified (J,u), where J is an independent set and u is a center having >=2 selected neighbors. We bound total incoming charge by W(J) max(0,g_u(J)), for every fixed designation omega.

### Tree components

Orient a tree C from any root r. Its deficit is at most c sum(d(child)-2) over children of degree-two edges, by Section 1. Count all external incidences (u,z) where u is a vertex of C and z an original neighbor not a label of C. Their number is sum_{u in C}(d(u)-2)+2, because every retained label has exactly two selected neighbors and neither can be in a different component. Give each such incidence a nominal charge c. The nominal budget exceeds the deficit by at least
$$
c\,d(r)+\sum_{e\text{ retained degree-three label in }C}c(\min(d(a_e),d(b_e))-2).
$$
Here a_e,b_e are the designated endpoints.

If z has >=2 selected neighbors and is not an active weak center, charge c directly to (I,z). If z is an active weak center (necessarily unretained), charge a_z=min(c,g_z(I)/2) instead. Across all trees the total loss for any unretained active weak center is at most
$$
\ell_z=2c-\min(2c,g_z(I)).
$$
This covers both of its selected-neighbor incidences, even if they belong to different components or one is an isolated high vertex. A degree-two label with both selected high endpoints cannot occur as an external incidence.

If z has exactly one selected neighbor u, choose an incident edge label v of C at u that is not adjacent to z, by a deterministic ordering. Let w be its other endpoint. Switch I to J=(I minus {u,w}) union {v,z}, and charge c to (J,u). This is an independent set of equal cardinality: v has exactly two selected neighbors u,w, z has only u, and v,z are distinct and nonadjacent. The extra neighbor of a degree-three label is unselected, which is why the switch is valid even for such a label.

If no incident label is nonadjacent to the private neighbor z, skip the incidence. Each such loss of c can be assigned injectively to a retained degree-three label: any incident label of u must be degree three with third neighbor z, since a degree-two label would not be adjacent to z. Each retained degree-three label has only one third neighbor and that neighbor cannot be private to both endpoints. Thus the total skipped charge is at most c per retained weak label in trees.

### Dense components

For each dense C, remove all v selected high vertices of C and insert all e retained labels, obtaining J. This is independent by the eligibility and matching rule, and W(J)>=W(I) because x>=1 and e>=v. For a removed endpoint u let l_u denote the number of inserted labels adjacent to it. Charge eta*l_u to (J,u) if l_u>=2. Since sum l_u=2e and at most v endpoints have l_u=1, total nominal dense charge is >=eta(2e-v)>=eta e. The original deficit is at most eta times the number of degree-two edges. Consequently every retained weak edge in dense C contributes surplus at least eta=5c.

Combining these estimates for fixed I and omega, the outgoing charge divided by W(I) is at least
$$
D(I)+\sum_{\text{tree roots }r}c d(r)
+\sum_{z\text{ retained weak}}(\min(d(a_z),d(b_z))-3)c
-\sum_{z\text{ unretained active weak}}\ell_z.
\tag{1}
$$
For dense weak labels the claimed surplus is valid because min degree <=7 and eta=5c.

## 3. Averaging the source budget

Fix I and average (1) over omega. Consider active weak centers with all three original neighbors of degree >=6. There are q<=3 weak pairs among those neighbors. The probability of retention is exactly 1/q (there is no matching conflict). For a selected (7,7) pair, its retained surplus is 4c and ell_z<=2c. Thus its expected net contribution is nonnegative, even at q=3. For a selected (6,7) pair, retained surplus is 3c and ell_z<3c/2 by g_67>c/2; again the expected contribution is nonnegative at q<=3. These bounds do not require any independence between graph components or source budgets.

All remaining active weak centers have exactly one weak pair and third neighbor of degree <=5; they are always eligible. They form isolated labels or matched pairs. An isolated retained label contributes at least 3c. Each matched pair contributes at least 3c-2c>0, irrespective of the deterministic choice of retained label. This accounts for every active weak center.

Consequently, for every I, expected outgoing charge is at least W(I)D(I). It is important that a fixed assignment need not cover every individual source deficit: the averaging is over a finite set of global pair assignments, while the target-capacity bound below holds for each assignment separately.

## 4. Inverse multiplicity and target capacity (fixed omega, x>=1)

Fix (J,u) with k>=2 selected neighbors. Define l as the number of selected labels of u with u among their fixed endpoints: a degree-two selected vertex whose two endpoints are high, or a degree-three selected vertex with a designated weak pair containing u. No eligibility condition concerning the third neighbor is needed for this target definition. If l>0 then u is high. All labels have original degree two or three.

Direct charges originate from selected high vertices, so at most k-l direct charges reach u, each <=c. If l=0 and u is itself an unretained active weak center, at most two charges of size a_u arrive. Retained active weak centers receive none directly. Other degree>=3 centers pay kc by Section 1; degree-two centers with a selected high neighbor but not two high neighbors pay c, and those with two selected high neighbors receive no direct charge. Thus all l=0 recipients have enough gap.

Private switches at u are uniquely specified by the ordered pair (v,z) of selected neighbors of u, where v is one of its l eligible target labels and z is any other selected neighbor. Its fixed other endpoint w is known from omega (or from its degree-two neighborhood). Reversing the switch reconstructs I, regardless of whether that source actually chose this label. Hence at most l(k-1) private charges arrive, all equal weight.

For dense switches, form the target multigraph on unoccupied high vertices, using all selected labels with their fixed endpoints as above. The removed endpoints and inserted labels from any dense switch form precisely a connected component of this target graph: no preexisting selected label could touch an originally selected endpoint, and every new label has both fixed endpoints in the switched component. The component is connected and reversal reconstructs the unique source and source component. The third neighbor of a selected degree-three label is irrelevant to its fixed endpoints and cannot make an extra edge. Therefore at most one dense charge reaches u, of size <=eta*l after division by W(J).

For l>=1,
$$
g_u(J)\ge l w_3+(k-l)w_7-w_4
\ge\eta(3l/2+3k/2-5/2).
$$
All incoming normalized charges are bounded by
$$
c(k-l+l(k-1))+\eta l=\eta(k+(k+3)l)/5.
$$
The difference is at least eta[13k-25+(9-2k)l]/10>0 for 2<=k<=7 and 1<=l<=k: for k<=4 the minimum is at l=1, and for k>=5 it is at l=k, giving 22k-2k^2-25>0. This proves simultaneous target capacity, including overlapping direct/private/dense switches.

Sum over targets and average over omega; the source bound in Section 3 now gives sum_I W(I)D(I)<=sum_J W(J)sum_u max(g_u(J),0). The gap identity proves the theorem for x>=1.

## 5. Remaining fugacities

For 1/2<x<1, use only degree-two labels in F and the same tree external-incidence charges c, without any random designation or reduced weak-center charge. Every degree-three center with k>=2 pays kc: the potentially smallest per-neighbor margin w_7-w_3/2-c has numerator 7+19x-16x^2, which is positive on [1/2,1] by concavity and its endpoint values. Tree switches have no skipped incidence.

For dense C choose a deterministic connected spanning unicyclic subgraph (a spanning tree plus one extra edge, including the parallel-edge case). Remove its v high endpoints and insert its v chosen labels, preserving weight. Charge (7/2)eta*l_u for l_u>=2. Since sum_{l>=2}l>=v and e<=7v/2, this covers eta e. The same inverse-component argument applies: the inserted spanning subgraph is connected, and no preexisting label touches an originally selected endpoint, so unused source labels cause no ambiguity.

At a target with l>=1, now all l labels have degree two. The inequalities w_2>=9eta, w_7>=4eta, w_2-w_4>=3eta follow respectively from nonnegative numerators 10(1-x), 5(1-x), and (1-x)(14x+3). Thus g/eta>=5l+4k-6, while the normalized incoming sum is <=k/5+(9/2)l. The difference is strictly positive for k>=2,l>=1. The l=0 analysis is as before without weak-center exceptions. This proves the theorem in this range. Section 1 handled x<=1/2.

## 6. Equality and scope

If any negative gap occurs, it has positive weight. A source tree with a negative edge has a strictly positive root surplus in (1); if some negative source component is dense instead, its outgoing positive dense charge reaches a recipient with l>=2 whose capacity inequality is strict. The averaging over finitely many assignments preserves the strict surplus whenever such a source occurs. The same argument applies below x=1. Hence equality is impossible if a negative term occurs.

If no negative gap occurs, a noncluster graph has an induced P3. Every center of degree >=3 has a strictly positive gap on its endpoint pair. For a degree-two center whose gap on the pair is zero, both endpoints must be high (the comparison with a low endpoint is strict); a further neighbor of one high endpoint gives an induced P3 centered at that high endpoint, since the original degree-two center has no other neighbors and the two original endpoints are nonadjacent. Thus there is again a positive gap on an independent pair of positive weight. Clique components attain equality directly.

The theorem is all-order and all-positive-fugacity for Delta<=7. It is not a solution of the unrestricted original conjecture, not a weighted-activity theorem, and not a coefficientwise polynomial theorem. The remaining major frontier is Delta>=8, where some degree-three centers themselves have negative gaps; the designation budget must then pay their deficits as well.

Exact scalar replay: [verify-degree-seven-designation-agent4.py](../sims/verify-degree-seven-designation-agent4.py). Local SymPy replay passed 14 global rational comparisons, four interval comparisons, 27 recipient pairs and three worst-case averaging margins. The proof is analytic; the replay checks rational and finite charge inequalities rather than enumerating graphs.
