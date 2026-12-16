# Sparse exact Cheeger–Pareto equality: order n, n+7 edges, and a sharp 30-vertex template theorem

Director research, 2026-12-14. Author-level companion to the already internally verified original MO 506070 B disproof. This is a new sparse exact-equality family, not a second original-question solution. The construction and template proof below are elementary and do not rely on the universal four-fifths decision tree, the equality-order certificate, or a numerical optimizer. The separate [physical quotient theorem](equality-quotient-order30-director.md) promotes the order-30 template minimum and classification to an unrestricted result.

## 1. Main theorem

For every positive integer s, there is a connected simple graph G on n=30s vertices with exactly n+7 edges, cardinality-normalized Cheeger constant h=1/(2s), and a feasible Pareto-maximal vector of mass M=6. Consequently

    M/(floor(n/2) h) = 6 / (15s/(2s)) = 4/5.

The graph has cycle rank 8 for every s. At s=1 it has 30 vertices and 37 edges, strictly improving the earlier 59-edge equality witness. The earlier theorem that 59 is optimal in its **h>=1, two-edge-matching template** remains valid; the new graph has h=1/2 and one edge per prescribed inter-block incidence.

More generally, the construction allows the rooted tree attachments described below. At order 30, 37 edges is optimal in the full one-edge incidence template, allowing arbitrary internal graphs and arbitrary inter-block endpoints. The extremizers in that template are characterized in Section 5. The separate [physical quotient theorem](equality-quotient-order30-director.md) shows that every order-30 equality graph has h=1/2 or h=1, puts the former case in this template, and bounds the latter by at least 49 edges. Consequently 37 is the unrestricted minimum at order 30, with precisely the five isomorphism types below. A [49-edge construction](h-one-minimum-director.md) also makes the h=1 minimum sharp. These global deductions depend on the separate equality certificate; the elementary construction does not.

## 2. Construction and exact quotient inequalities

Start with eleven distinguished vertices: p_i for i in {1,2,3,4}; q_ij for the six unordered pairs; and a hub v. Insert the eighteen edges

    p_i q_ij, p_j q_ij, v q_ij     (1<=i<j<=4).

Replace each p_i by a rooted tree P_i of order 4s, each q_ij by a rooted tree Q_ij of order 2s, and v by a rooted tree H of order 2s. Keep each distinguished vertex as the corresponding root and keep all eighteen inter-tree edges incident with the roots. Require that every component of each tree after deletion of its root has at most 2s vertices. This condition is automatic for Q_ij and H. Stars provide one choice for every tree and every s.

The graph is simple and connected. There are 30s-11 internal tree edges and eighteen inter-tree edges, hence exactly 30s+7 edges. Set x_v=6 and every other coordinate to zero.

For a union U of whole rooted trees, let a be the number of selected P trees, b the number of selected Q trees, and z in {0,1} indicate whether H is selected. Let e count incidences between selected P and selected Q roots: each selected q_ij contributes the number of its two selected P endpoints. Write

    w=2a+b+z,     |U|=2s w,
    C=c(U)=3a+3b-2e+6z-2bz.

The elementary incidence bounds needed below are

    e <= 2b,       e <= 3a,       e <= b + binom(a,2).

They follow by counting respectively the two endpoints per Q, the three incidences per P, and the extra second endpoint of a Q whose two P endpoints are selected.

**Quotient lemma.** For every choice of roots,

    C >= min(w,15-w).

Additionally, if z=1 and w<=7, then C>=6.

It suffices for the first assertion to consider w<=7, because complementation sends w to 15-w and leaves C unchanged. Then a<=3.

For z=0,

    C-w = a+2b-2e.

If a=0, e=0. If a=1, e<=b. If a=2, e<=b+1. If a=3, admissibility gives b<=1, and e<=2b. In each case the displayed difference is nonnegative.

For z=1,

    C-w = a+5-2e.

If a=0 this is 5. If a=1, e<=3. If a=2, b<=2 and e<=b+1<=3. If a=3, b=0 and e=0. Again the difference is nonnegative.

Finally, when z=1,

    C-6 = 3a+b-2e.

For a=0 it equals b. For a=1, use e<=min(b,3): the difference is at least 3-b when b<=3, and at least b-3 when b>=3. For a=2, b<=2 and e<=b+1 give a difference at least 4-b. For a=3, b=0 gives 9. This proves both claims without any exhaustive search.

## 3. Arbitrary-cut proof by rooted-tree rounding

Put h_0=1/(2s). In one of the rooted trees, any vertex set T excluding the root has internal edge boundary at least h_0|T|. Indeed decompose the selected vertices into connected components. Each component lies in a branch of size at most 2s and has at least one edge to its complement in the connected tree. The number of selected components is therefore at least |T|/(2s), and their distinct boundary edges prove the claim.

Now take any S with |S|<=15s. Let U be the union of precisely those whole trees whose roots belong to S. Let R=|U\S| and A=|S\U|. The inter-tree cut is exactly C=c(U), while the preceding rooted-tree bound yields

    |S|=W-R+A,        c(S)>=C+h_0(R+A),        W=|U|.

If W<=15s, the quotient lemma gives C>=h_0 W, and hence

    c(S)-h_0|S| >= 2h_0 R >=0.

If W>15s, the quotient lemma gives C>=h_0(30s-W). Admissibility implies R>=W-15s+A, so

    c(S)-h_0|S|
       >= h_0(30s-2W)+2h_0R
       >= 2h_0 A >=0.

Thus h(G)>=h_0.

For feasibility of x, only cuts containing the hub root v matter. If such a cut has W<=15s, then z=1 and integer w=W/(2s)<=7; the quotient lemma gives c(S)>=C>=6. If W>15s, the same rounding estimate gives

    c(S)>=h_0(30s-W+R+A)>=h_0(15s+2A)>=15/2>6.

Thus x(S)<=c(S) for every admissible S.

For each i, take the whole-tree star

    S_i = P_i union H union all Q_ij with j != i.

It has 12s vertices. Its six boundary edges are the three edges from incident Q roots to the other P roots and the three edges from the hub to nonincident Q roots. Therefore

    c(S_i)=6,       x(S_i)=6,       c(S_i)/|S_i|=1/(2s).

This gives h(G)<=h_0, so h(G)=h_0 exactly. The four tight sets S_i cover every vertex. Increasing any coordinate of x strictly would violate one of these tight constraints, proving Pareto maximality.

## 4. Sharp lower bound in the order-30 one-edge incidence template

Consider any simple graph partitioned into four P_i of size 4, six Q_ij of size 2, and H of size 2. Inside these eleven blocks allow arbitrary graphs. Between blocks require exactly one edge from each Q_ij to P_i, exactly one to P_j, and exactly one to H; allow arbitrary endpoints and no other inter-block edges. Assume only h(G)>=1/2. No feasible vector or equality-ratio assumption is needed for the following lower bound.

We repeatedly use a whole-block set U of size 16 and boundary 7. For any v in U, the set U\{v} has size 15, so its integer boundary is at least 8. If d_B(v) is v's degree inside its block, and e_in(v),e_out(v) count its inter-block neighbors inside and outside U, this says

    d_B(v)+e_in(v)-e_out(v)>=1.                 (1)

### Every Q block has its internal edge

For distinct i,j,k, take

    U=P_i union P_j union P_k union Q_ij union Q_jk.

It has 16 vertices and seven crossing edges. For v in Q_ij, let alpha_i(v),alpha_j(v),beta(v) be the indicators that v is the endpoint of the unique edge to P_i,P_j,H, respectively. If epsilon_Q indicates whether the Q internal edge is present, (1) gives

    epsilon_Q+alpha_i(v)+alpha_j(v)-beta(v)>=1.

Sum over the two vertices of Q_ij. The three incidence indicators sum to 1 each, so 2epsilon_Q+1>=2. Hence epsilon_Q=1. In particular

    beta(v)<=alpha_i(v)+alpha_j(v).            (2)

### H has its internal edge

Choose a pair {i,j}, and select any two of the four crossing pairs between {i,j} and its complement. Let U comprise P_i,P_j,H,Q_ij and those two crossing Q blocks. Again |U|=16 and c(U)=7: the P-to-Q boundary is four and the H-to-Q boundary is three.

For v in H, let r(v) be its number of inter-block neighbors, and t(v) its number of neighbors in the three selected Q blocks. With epsilon_H indicating the H internal edge, (1) gives

    epsilon_H+2t(v)-r(v)>=1.

Summing over the two H vertices gives 2epsilon_H>=2. Therefore epsilon_H=1.

### Each P block has at least three internal edges

Fix v in P_i and an index j!=i; choose a third index k and use the first set U above. Write r(v) for the number of v's external neighbors and e_j(v) for its incidence indicator toward Q_ij. Equation (1) gives

    d_P(v)>=1+r(v)-2e_j(v).                   (3)

If r(v)<=2, choose a j for which e_j(v)=0, yielding d_P(v)>=1+r(v). If r(v)=3, (3) yields d_P(v)>=2. Since sum_{v in P_i} r(v)=3, the possible external-degree multisets are

    (3,0,0,0),   (2,1,0,0),   (1,1,1,0).

The corresponding lower bounds for the sum of internal degrees are 5,7,7. Every P therefore has at least three internal edges, and either of the latter two external-degree distributions requires at least four.

There are exactly eighteen inter-block edges, at least seven Q/H internal edges, and at least twelve P internal edges. Thus

    |E(G)|>=18+7+12=37.

The s=1 construction in Sections 1–3 attains 37, proving the exact minimum in this template.

## 5. Template extremizers: all port coincidences and rooted-tree choices

The preceding inequalities also determine all 37-edge extremizers within the template.

First, every Q's three external edges meet at the same Q vertex. To see this, choose a size-16, boundary-seven set of the second kind in which Q_ij is a crossing Q, with P_i selected and P_j unselected. Because Q's internal edge is present, (1) gives

    alpha_j(v)<=alpha_i(v)+beta(v).

Exchange the selected role of i and j to get alpha_i(v)<=alpha_j(v)+beta(v). Together with (2), these are all three triangle inequalities for the three Boolean incidence indicators at either Q vertex. At the vertex not incident with H, beta=0 forces alpha_i=alpha_j. They cannot both equal 1, since then the H-incident vertex violates (2). Thus both P incidences meet the H incidence.

Second, all six external edges of H meet at one H vertex. Since epsilon_H=1, the inequalities 2t(v)>=r(v) for the two H vertices sum to equality, so 2t(v)=r(v) for every choice of the two crossing Q blocks. Fix a P pair: the sum of any two of its four crossing-edge incidence bits is constant, forcing all four bits equal. Apply this to P pairs {1,2} and {1,3}; their crossing sets overlap and together cover all six Q blocks. Therefore all six bits are equal. The other H vertex is a leaf.

Third, equality at 37 forces every P to have exactly three internal edges and external degree multiset (3,0,0,0). Thus all three external edges meet at one P vertex. Since h>0 and the other P vertices have no external neighbors, P's internal graph must be connected: any internal component missing the common port would be disconnected from G, giving a cut of size at most 3 and boundary zero. A connected four-vertex graph with three edges is a tree. Equation (3) forces the port vertex to have internal degree at least two. Consequently each P is either a four-vertex star rooted at its center, or a four-vertex path rooted at an internal vertex.

Conversely, every independent choice of these two rooted-tree types for the four P blocks satisfies the branch-size bound in Section 2 at s=1, and hence gives an equality graph with 37 edges. This proves the full template extremizer characterization. Up to permutation of the four indices, there are five choices, distinguished by the number (0,1,2,3,4) of path-type P blocks. The degree sequence distinguishes them: a star P root has total degree six and a path P root has total degree five.

## 6. Reproduction and scope

The companion [standard-library Python checker](../sims/check-sparse-equality-director.py) checks all 2^11=2048 whole-quotient profiles, the two quotient inequalities, literal graph sizes/edge counts and four tight stars for the s=1 star construction and its five template isomorphism types. It reports 166 quotient expansion equalities and 428 admissible whole-quotient profiles containing the hub. The arbitrary-cut and all-s arguments are the analytic rooted-tree proof above; the checker is corroboration, not a substitute for that proof.

The standalone [Lean file](../formal/SparseCheegerDirector.lean) contains seventeen kernel-checked theorems: the exact quotient arithmetic, both abstract rooted-tree rounding cases, the scaled large-cut mass implication, the finite Boolean three-port coincidence lemma, elementary template lower bounds and count/ratio identities. It was checked using Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`. The seventeen printed axiom reports contain only `propext` and `Quot.sound`; the Boolean coincidence lemma is axiom-free. The actual graph-to-incidence hypotheses, rooted-tree component argument, tight-cover Pareto implication, and the structural choices of sixteen-vertex sets remain proved analytically above. No claim that the complete graph theorem is formalized is made.

From the repository root, run `python3 -S problems/cheeger-pareto-polytope/sims/check-sparse-equality-director.py`. The Lean source is standalone and uses the supplied Lean 4.36.0-rc2 distribution.

The upper bound is n+7 edges for every n divisible by 30. Its unrestricted optimality and the five extremizers at n=30 follow using the separate physical quotient theorem, whose statement and exact finite certificate include nonnegative real weights. Unrestricted edge minima at larger orders remain open. Independent nonauthor review and scoped priority evaluation of these new companion results remain pending; no additional original-solution count is claimed.
