# Two-sided Wagner defect: rerooting a nonplanar residual

Agent 16, 1 December 2026, Issue #1163. Candidate analytic extension, not independently reviewed or externally novelty-adjudicated.

## Theorems (including unrestricted target degrees)

**Fifth checkpoint: short-cycle link budget (stronger than the weighted degree budget).** For a target x form two simple graphs on its neighbors: A_8(x) joins y,z if a simple 8-cycle through x uses xy,xz and contains targets at every even position starting at x; A_short(x) joins y,z if a simple cycle of length 8,9,10 through x uses xy,xz. Let

    Q_X = sum_{x in X} (1_{a five-cycle in A_short(x) has at least four edges in A_8(x)}
                        + 1_{A_8(x) contains a five-cycle}).

The two indicators are monotone under subgraphs and shrinking X. With the previous exceptional-cycle weight W, the following suffice, with no restriction on degrees or directions:

* G planar and W+Q_X<24;
* G K5-minor-free and W+Q_X<12.

Section 8 proves this by capping each selected neighbor's capacity by its actual weighted degree in the cyclic corner graph. Negative curvature is then possible only at pure quintic residual vertices with four square faces plus a pentagon, or five square faces. Even the troublesome cofacial boundary case supplies positive curvature from the actual incidence cap. In particular every graph for which Q_X=0 satisfies the earlier subquartic W<12 threshold, with arbitrary degrees. Since Q_X<=B_X, both criteria improve the preceding fourth-checkpoint criteria.

**Fourth checkpoint: uncapped local charging and a hereditary weighted degree budget.** Define the additional nonnegative quantities

    B_X = sum_{x in X} max(t_X(x)-4,0) max(d_G(x)-3,0),
    L_X = |{x in X : d_G(x)>=5 and t_X(x)>=4}|.

With W and t_X defined below, the following more general conditions suffice for the additive inequality:

* G planar and W+B_X<24;
* G K5-minor-free and W+B_X<8, or W+B_X+2L_X<12.

There is no uniform bound on target or non-target degrees or on t_X. For example, an arbitrary number of high-degree targets with at most three directions is permitted; a single degree-five target with five directions and all other targets satisfying the high-degree cap of three is permitted when W<8. Section 7 proves these statements and removes the packing-four-specific argument from the physical cycle charge. It also recovers all three preceding theorems below.

Let G be finite, simple, K5-minor-free, of girth at least eight, and X a nonempty target set. For j=8,9 let E_j count distinct simple j-cycles with neither consecutive degree-two vertices nor (for even j) alternating degree-two vertices. Set W=2E_8+3E_9/2. For x in X define its two-step target-direction count

    t_X(x) = |{y in N_G(x): N_G(y) intersects (X minus {x})}|.

There is no maximum-degree restriction. The following conditions each imply gamma_X(G)<=2rho_X(G)-1:

1. G is planar, t_X(x)<=4 for every target, and W<24.
2. t_X(x)<=4 for every target, and W<8.
3. For every target x of degree >=5, t_X(x)<=3, and W<12.

The third condition includes all targets of degree at most four, but permits arbitrary degrees at other targets and at non-targets. It includes every choice of at most five exceptional 8/9-cycles, and at most seven such cycles if all have length nine. Exceptional 10-cycles are unrestricted throughout. Conditions on t_X are hereditary under subgraphs and shrinking X.

For subquartic targets, Sections 1–5 establish a stronger structural statement about any nonplanar minimum residual (without the W restriction): two plane pieces in opposite sides of a Wagner adhesion, with complete interior incidences and cofacial boundaries, neither an elementary three-leaf boundary star, each supporting distinct mixed pentagons. Each piece consumes at least 6 units of W; a piece with positive packing-four net charge consumes at least 17/2 units. Section 6 extends the curvature calculation and two-sided argument to the high-degree classes above, and improves the planar physical cycle budget from <23 to <24.

## 1. Inputs and notation for the subquartic case

Use the minimal-residual reductions and local charge inequality of Agent42's [mixed-pentagon theorem](mixed-pentagon-defect-agent42.md) (pinned blob 0323d765022c8392107229d6eb1914b63a4fc241) and [one-mixed-cycle Wagner theorem](one-mixed-cycle-wagner-agent42.md) (pinned blob 70cbd1195eb326e5faede61af567a8f25aa7b090). These are analytic candidate inputs. We use their full local inequality and packing-four refinement, not the one-cycle conclusion. The hereditary cycle condition follows exactly as in the former: degree-two positions on a surviving cycle remain degree two. In the minimum additive counterexample the suppressed graph H is simple, triangle-free, K5-minor-free, minimum degree three; S edges denote suppressed non-target midpoints, O edges are original edges. Every square is all S, each pentagon contains at most two O edges, and every vertex of H of degree >=5 is non-target with no S incidences. All targets have degree 3 or 4.

For a connected plane subgraph J with boundary B of size t<=3 cofacial, nonempty I=V(J)-B, and all H-incidences at every vertex of I, use the boundary inequality (2) of the one-mixed-cycle paper:

    D + E - O_4 >= R_B,

    D = (3/2)F_5^1 + F_5^a + 2F_5^s,
    O_4 = sum_{v in I:d_H(v)=4} d_O(v),
    E = M_bad/2,
    R_B = 24-12t + sum_{v in B}(4d_J(v)-2w(v)) + R
          + F_5^0/2 + sum_{l>=6}(2l-12)F_l
          + sum_{v in I:d_H(v)>=5}(4d_H(v)-12).

Here w(v)=f_4(v)+f_5(v)/2 counts facial corners, R>=0 is the omission-overcount correction, and F_5^0,F_5^1,F_5^a,F_5^s distinguish zero O, one O, two adjacent O, two separated O. E is the half-unit allowance for each genuinely bad maximum S-star, rather than a blanket allowance for every maximum packing. The prior theorem proves M_bad<=4 (even in a nonplanar H), and O_4>=1 when M_bad>0, so E-O_4<=1. If rho_X>=5, E=0.

The derivation of the displayed inequality is local, independent of the number of mixed cycles; the one-cycle hypothesis was used only to upper-bound D. Each mixed facial pentagon lifts to a distinct exceptional 8- or 9-cycle of the reduced graph, hence of G before the reductions. A pentagonal face cannot appear on both sides of the same cycle in a connected component containing an interior vertex of degree>=3. Its W charge is 3/2 for one O, and 2 for either two-O type; thus W_J>=D, where W_J counts only these lifted face cycles.

## 2. Strengthening the boundary gap to six

We prove R_B>=6 for every non-star piece. Use the same short-face and correction facts as in Sections 2–3 of the one-mixed-cycle manuscript: faces of length four or five are simple cycles; a square with opposite boundary vertices contributes at least 2 to R; a mixed pentagon with three boundary vertices contributes at least 2. An all-S pentagon with three boundary vertices contributes at least 1/2 to R, because the nominal boundary loss is 3 whereas its entire eligible charge is only 5/2. Corrections on different faces are nonnegative.

If t<=2 the estimate is immediate: 4d_J(v)-2w(v)>=4 at every boundary vertex (if degree one then w=0, otherwise w<=d). The constant 24-12t therefore gives at least 8 for t=2 and at least 12 for t<=1. Assume t=3, choose a common face F, and put s=sum_{v in B}d_J(v).

**Long common face, l(F)>=6.** Each boundary vertex has a corner on F and w(v)<=d_J(v)-1, so the boundary expression including the constant is at least 2s-6. If s>=6 this suffices. If s=4, the input's leaf-excursion argument gives l(F)>=8 (two leaves; after deleting their excursions, length six would leave a doubled edge, and length seven a triangle walk). Hence the long-face term supplies at least 4 beyond the boundary lower bound 2. If s=3, all boundary vertices are leaves. In a non-star piece F has length at least eight, as in the input; length eight is now also excluded: deleting the three leaf excursions leaves just a doubled edge. The resulting face walk traverses all four edges in both directions, so the connected component is a four-edge tree (at each vertex the visited edge incidences are closed under its cyclic rotation). Its three boundary leaves and two interior vertices of degree at least three would have degree sum at least nine, exceeding eight. Length nine would leave a triangle walk. Thus l(F)>=10 and its charge is at least 8.

Only s=5 with l(F)=6 needs more: l(F)>=7 already gives 4+2. The boundary degrees are (1,1,3) or (1,2,2). The first is impossible, as deleting the two leaf excursions leaves only a doubled edge, yielding a three-edge tree with insufficient total degree for an interior vertex. In the second, deleting the leaf excursion leaves a four-edge closed walk. If not a square it is a tree walk, and the same closed-rotation argument gives a component of at most three edges, impossible by degree sum. So F consists of a square plus a leaf excursion attached to an interior square vertex (the other two boundary vertices have degree two on the square). Denote the two interior square vertices by a,b.

If the two degree-two boundary vertices on the square are adjacent, their other face contains the path of length three along the square and cannot itself be a square: closing it by the remaining square edge would use both sides of every square edge, along with both sides of the leaf edge, exhausting the connected component. One of a,b would have degree two. Thus both boundary vertices have a non-square other corner, adding at least 2 to the estimate.

If they are opposite, write the square as a-v1-b-v2-a. For R_B<6 the other corners at v1,v2 must either both be squares or one be a square and one a pentagon: two pentagons, or one corner of length>=6, already cost at least 2 above 4. In the first case, if the two other squares are the same face, its opposite-boundary correction adds 2. Otherwise they use two additional length-two paths a-z1-b and a-z2-b. Their internal vertices are different from v1,v2 and the boundary leaf. If z1=z2, the two distinct square faces use opposite corners on the same pair of edges at z1, forcing its degree to be two, impossible for an interior vertex. Thus a,b each have at least four distinct neighbors, and the one with the leaf has degree>=5, contributing at least 8 to the high-degree term. In the second case the square gives an additional path a-z-b and the pentagon a-x-y-b. The internal vertices x,y cannot be v1,v2 or the leaf, by their degrees. Neither equals z, since that would give a triangle along one of az,zb. Again a,b each have four distinct neighbors, with the leaf making one degree>=5. Both cases contradict R_B<6.

**Square common face.** The boundary expression is at least 2s-12, and R>=2 from opposite boundary vertices. For s>=8 this gives at least 6. If s=6 all boundary degrees are two. The other face along the three consecutive boundary vertices contains the whole four-edge square walk from its interior vertex back to itself. Length four would exhaust both sides of the square and force that interior vertex to have degree two; length five would require an additional loop. So the other face has length>=6. All three boundary corners on it lose one unit of w relative to d, giving another 6, sufficient.

If s=7 the degrees are (2,2,3), and the starting estimate is 4. If the two degree-two boundary vertices are adjacent, their other face cannot be a square: it would close the same four-edge square and force degree two at the third boundary vertex. Thus their two non-square corners add at least 2. If opposite, denote the common square by a-v1-w-v2-a, with interior a and boundary w of degree three. Again R_B<6 allows only two other square corners or one square and one pentagon. A square on the other side of v1 uses the two-edge path a-z-w; z must be the third neighbor of w, not v2 (the latter closes the same square, impossible because w has degree three). If both other faces are squares they must use the same path a-z-w. The two distinct square faces then force degree two at z, which is not a boundary vertex. If one is a pentagon, its path from w to a starts at z, since w has just three neighbors; it closes via a path w-z-y-a. The edge az of the square gives a triangle a-z-y. These contradictions exclude R_B<6.

**Pentagonal common face.** Its boundary expression is at least 2s-9. A mixed pentagon adds R>=2; an all-S one adds R>=1/2 and F_5^0/2>=1/2, in total at least 1. For s>=7 this yields at least 6. If s=6 all boundary vertices have degree two, and at least two of them form a consecutive run on F. Take a maximal run of length r>=2. Its endpoints on the remaining vertices of F are two distinct interior vertices a,b. The other face along the run contains the path from a to b of r+1 edges. If r=3 that path cannot close as a square. If r=2 a square would close with ab, which together with the complementary two-edge path of F gives a triangle. Thus at least two boundary vertices have a non-square other corner, adding at least 2 above the estimate 3; with the correction just established the total is at least 6.

These cases exhaust the common-face possibilities. The arguments use only triangle-freeness, minimum full interior degree, cyclic rotations, and the existing inequality; no finite size or face-count assumptions are imposed. Consequently every non-star piece obeys D+E-O_4>=6. If E<=O_4 then W_J>=D>=6.

## 3. Positive packing-four net charge requires three distinct marked pentagons

Suppose E>O_4 in a piece. The bounds above force O_4=1 and M_bad>=3. There is a unique interior quartic vertex v with any O-incidence, and it has exactly one. Every bad center u has four selected interior S-neighbors; put b equal to their number of quartics. The bad patterns established in the mixed-pentagon manuscript, Section 4.2, are exactly (b,q_4,q_5^*)=(2,2,1) and (3,3,1), and the tight mixed maximum bound requires c=|N_O(A)|>=4, for A the four selected neighbors.

The sole eligible pentagonal corner at u must be marked (the two-adjacent-O pattern). Indeed otherwise each selected vertex incident to a counted corner has at least two S edges, including its edge to u: a square has two S edges incident along the selected vertex, and a conflict-pair pentagon does also. For b=2 the three counted corners form a path on the four cyclic neighbors, so every selected cubic is incident with a counted corner. For b=3 all four corners are counted, so in particular the sole cubic has at least two S edges. Thus total O-incidences on the selected cubics are at most 4-b, while the selected quartics contribute at most one by O_4=1. Hence c<=5-b<=3, contrary to c>=4. Each bad center also selects v, by the prior bad-center proof that a bad center must have a selected quartic with O-incidence (the preceding count in the nonmarked case and the tighter marked-case counts in Section 4.2 of the input).

A two-adjacent-O pentagon has exactly two eligible marked corners, at adjacent vertices (the two interior junctions of the three consecutive S edges). If two bad centers u,u' used the same pentagonal face, they would be S-adjacent. Both would have v as S-neighbor, with v distinct from them since the bad centers are pure, giving a triangle. Thus the M_bad>=3 marked faces are distinct. Their lifted exceptional 8-cycles are distinct, and each costs 2 units of W. Each of these M_bad faces costs one more unit physically than it contributes to D. Thus W_J>=D+M_bad. Combining with Section 2 and E-O_4=M_bad/2-1 gives

    E>O_4 implies W_J >= 7 + M_bad/2 >= 17/2.

This stronger conclusion uses the physical cycle budget rather than the mixed defect D alone.

## 4. Rerooting the clique-sum tree

Take the same refined Wagner decomposition of a maximal K5-minor-free supergraph on V(H) as in the input: maximal planar pieces split at separating triangles so that triangular adhesions are facial; Wagner pieces have adhesions of size at most two. The tree decomposition has adhesion cliques of size <=3. For an oriented tree edge, call its side (all bags on the indicated side, with the separator vertices retained) **good** if the vertices outside that adhesion are empty or consist of exactly one cubic H-vertex adjacent to all three adhesion vertices, and **bad** otherwise.

We first show that each bad side contains a plane non-star piece of the type in Sections 1–3, using only vertices in that side. Root the side at its incident bag and choose an inclusion-minimal bad descendant side (the original side itself is allowed). All its child sides are good. For a Wagner bag no child star is possible, since adhesions have order <=2. The two vertex-disjoint squares in the Wagner graph and the strict weighted packing expansion exclude an interior vertex exactly as in Section 4 of the input; all present interior cubic vertices have their full Wagner incidences and one square is intact with at least three interior vertices. Hence a minimal bad side is rooted at a planar bag.

Insert all child stars into their facial adhesion triangles before removing virtual edges, omitting a child star on the parent adhesion itself if present. Two different child stars cannot share two neighbors: the resulting all-S square has opposite cubic vertices with too small a weighted neighborhood, violating strict expansion. In particular no two use the same triple. This is the same embedding construction as in the input, without applying its one-cycle conclusion. Omitting the parent-triple star preserves every incidence of the remaining interior vertices and leaves the parent boundary cofacial. Every connected component with interior vertices now has the required full incidences; keep just its cofacial boundary subset. If each such component were an elementary star, at most one could exist, and it could not coexist with the omitted star, because they would share all three neighbors. Then the original side would be good. Thus some connected component is a non-star piece, as claimed.

If an edge has two bad sides, apply this construction on each side. The two resulting pieces have vertex intersection contained in the original adhesion (size<=3). Their mixed facial pentagons therefore cannot be the same H-cycle, which has five distinct vertices. Since each S edge has a unique subdividing midpoint, their lifted physical cycles are likewise distinct. The weighted counts W_J are disjoint contributions to W. Each piece consumes at least 6 units of W by Sections 2–3, so W>=12. If at least one has positive net charge, the stronger lower bound 17/2+6=29/2 holds. This proves the claimed two-sided obstruction whenever such an edge exists.

Otherwise every tree edge has at most one bad side. Orient an edge toward its bad side if there is one, arbitrarily if both sides are good. A finite oriented tree has a sink, and every side away from the sink is good. Use this bag as the root. If planar, insert the child stars into distinct facial triangles and delete virtual edges, showing that H is planar. If Wagner, all child sides are empty and H is a subgraph of the Wagner bag, excluded by the intact-square argument with empty boundary. Thus a residual with no two-sided bad edge is planar. Its full global mixed-pentagon inequality has W>=23 by the input theorem. Equivalently, a nonplanar residual necessarily has the two-sided obstruction just proved. The argument does not require the supergraph itself to be planar.

## 5. Subquartic consequence and equality frontier

If W<12 the two-sided alternative is impossible, as is the planar residual W>=23 (strengthened to W>=24 in Section 6 below). This proves the subquartic candidate theorem. At W=12, a two-sided alternative would require W_J=D=6 and nonpositive net charge on each side, excluding adjacent-O pentagons. The nonnegative integer solutions of 2a+(3/2)b=6 are (a,b)=(3,0),(0,4); consequently the only possible global (E_8,E_9) profiles at W=12 are (6,0),(3,4),(0,8). This does not yet exclude those profiles.

The next section removes the uniform target-degree bound under a hereditary two-step direction restriction and improves the planar physical budget. Arbitrarily many distributed mixed pentagons remain open. No original-problem solution count is claimed; independent review of the new argument and its inputs and external priority adjudication are needed.


## 6. High target degrees: generalized curvature, marked-slack compensation and the full two-sided budget

### 6.1. Hereditary reduction and generalized local inequality

The reductions in Section 2 of the all-S charging manuscript only delete vertices/edges or shrink X before suppressing degree-two non-targets. For every S edge incident to x in H, its original degree-two midpoint y is a distinct neighbor of x with a neighbor in X minus {x}. Consequently d_S(x)<=t_X(x) in the reduced graph, and the original direction bounds ensure d_S(v)<=4 for every H-vertex (non-targets have d_S=0). Under condition 3, every H-vertex of degree>=5 has d_S<=3. This follows because its degree in H equals its degree in the reduced graph and is at most its original degree. The conditions persist under the minimal-counterexample operations; no nonhereditary restriction on the suppressed graph is assumed.

The local packing, matching and savings proof of Sections 2–3 of the mixed-pentagon manuscript needs only |A|<=4 for A=N_S^J(u) intersect I, not an upper bound on the degrees of the selected targets. In particular with c=|N_O(A)|, d=|N_S(A)| and Delta the duplicate count,

    c+d=1+sum_{v in A}(d_H(v)-1)-Delta.

Strict weighted expansion, simultaneous two-pair/marked savings, and the endpoint-excess bound apply as written; the selected targets have full degree >=3. For a nonmaximum A this yields

    q_4(u)+q_5^*(u)/2 <= sum_{v in A}(d_H(v)-3).

The packing-three theorem still gives rho_X>=4. If A is maximum, it has four members, d_S(u)=4 and u is pure: an O-neighbor w of u, if a target, is at distance >=3 from all four selected targets via simple length-three paths through u; if w is non-target, choose any other target neighbor of w (exists by minimum degree and non-target independence), and the analogous paths have length four. Girth >=8 certifies compatibility, contradicting maximum size four. Hence u is a pure quartic target. Let U denote all such maximum-star centers.

The maximum-star structure in Section 4.1 of the mixed-pentagon manuscript remains valid. Its pair/triple expansion inequalities concern pure quartic centers, not the degrees of their neighbors; the sole use of the target-degree bound there is that an outside common neighbor w of U with four S-neighbors in U must itself belong to U. That conclusion follows from d_S(w)<=4 and the preceding purity argument. Thus |U|<=5, and equality forces its S-induced graph to be a star or C5, without assuming planarity.

For a maximum A put b=sum_{v in A}(d_H(v)-3), now an arbitrary nonnegative integer. Strict expansion gives q_4<=Delta<=b. The triple argument of Section 4.2 of the mixed-pentagon manuscript still applies: any triple is nonmaximum, contains at most two counted corners, and both savings can be made simultaneously. Summing over the four triples gives 2(q_4+q_5^*)<=3b, with q_4+q_5^*<=4. Therefore a genuinely bad maximum star (one exceeding b in the local inequality) has exactly (b,q_4,q_5^*)=(2,2,1) or (3,3,1), and the excess is exactly 1/2. In either case Delta=b and c+d=9. Pure tight rigidity excludes c=0; the tight mixed maximum theorem gives c>=4.

There are at most four possible bad centers across all pieces used here. If |U|=5 and it is a star, its center selects four pure quartic targets and b=4. If U induces C5, each center selects at least two pure quartics, and b<=3 in a bad case implies all four selected degrees are <=4. The C5 exclusion in Section 4.2 of the mixed-pentagon manuscript therefore applies unchanged (its O-incidence count only uses these selected degrees). Neither argument requires planarity. A bad center whose selected degrees are all <=4 necessarily selects some quartic with an O-incidence, by the same local proof. When two plane pieces have disjoint interiors, a center cannot be bad in both: its four S-neighbors would all have to be interior in both. Consequently the sum E of the half-unit allowances over a whole plane residual or two opposite pieces is at most 2.

For v of degree>=5 put

    h(v)=(4-d_S(v))(d_H(v)-3) >=0,

and write H_I=sum_{v in I:d_H(v)>=5} h(v). The sum of the local degree weights is exactly sum_{v in I} d_S(v)(d_H(v)-3). Cubics contribute zero, quartics contribute 4-d_O(v), and each high vertex contributes d_S(v)(d_H(v)-3). Subtracting these high-degree contributions from the Euler term 4d_H(v)-12 in Section 1 gives the exact generalized boundary inequality

    D + E - O_4 >= R_0 + H_I,

where R_0 is R_B with its last high-degree sum removed. For a complete connected plane residual (t=0), R_0>=24. For a non-star cofacial piece, R_0>=4: the beginning of each common-face case in Section 2 proves this without the high-degree term. Explicitly, t<=2 gives >=8; for a long common face, s>=5 gives >=4, s=4 has length>=8, and s=3 has length>=8 outside the star. For a square common face, s>=7 uses the opposite-boundary correction and s=6 has three other nonsquare corners. For a pentagonal common face, the boundary expression >=3 is supplemented by at least 1 from the all-S F_5^0 and omission corrections, or at least 2 from the mixed correction. The geometry is independent of the target degrees.

### 6.2. Physical mixed-cycle slack pays bad stars

For any collection consisting of one complete plane residual or two plane pieces in opposite sides of an adhesion, count only the distinct lifted mixed facial cycles in these pieces. Their weighted physical budget W_used is at least the sum of D, with one additional unit for every adjacent-O pentagonal face (its physical weight is 2 while its D contribution is 1). Let C be the sum of O_4+H_I over the collection, and E the sum of the half-unit bad-center allowances. If C>=E the generalized curvature inequality immediately gives W_used>=sum R_0.

Suppose C<E<=2. The quantity C is a nonnegative integer, and a positive h(v) is at least 2. Thus H_I=0 in every piece, all high interior vertices have d_S=4, and the total quartic O-charge is at most 1. We show that every bad center must use a marked pentagonal corner. If its unique eligible pentagon were unmarked, all selected vertices incident to a counted corner have at least two S edges (the edge to u and the other edge of the counted corner); a selected vertex incident to two counted corners has at least three, since full interior degree >=3 makes the two other incidences distinct.

For b=2 the three counted corners form a path on the four cyclic neighbors. Either there are two quartics and two cubics, which have total O-incidences at most 1+2=3, or there is one degree-five target and three cubics. In the latter case the high target has d_S=4 and only one O edge, and at least one of the two internal path positions is cubic, with zero O-incidences. The other cubics each have at most one O-incidence, again giving at most three. For b=3 all four corners are counted, so all cubics have zero O-incidences. The possible noncubic profiles are three quartics (total O<=1), one degree-five target plus one quartic (total O<=2), or one degree-six target (O-degree 2). In every case c=|N_O(A)|<=3, contradicting c>=4. Thus the sole eligible pentagon at every bad center is adjacent-O and marked.

Each such pentagonal face has only two eligible marked corners, and the faces in opposite pieces lift to distinct cycles. Therefore at least E=M_bad/2 additional physical slack units occur in W_used. Combining them with the generalized inequality gives

    W_used >= sum D + E >= sum R_0 + C >= sum R_0.

This proves W>=24 for a complete plane residual, establishing condition 1. It also proves W>=8 for two opposite non-star plane pieces, since each has R_0>=4. The sink rerooting proof in Section 4 is unchanged: it uses only the strict weighted expansion for cubic stars and the Wagner square obstruction, not the target-degree cap. Thus condition 2 follows. In particular the planar physical threshold <24 improves the previous <23 even when all targets are subquartic; the half-unit loss in D alone was real, but its physical adjacent-O cycle slack pays it.

### 6.3. Stronger high-degree direction cap: reserve curvature without losing the W<12 threshold

Assume now that every high H-vertex has d_S<=3, as ensured by condition 3. Then h(v)>=2. For each non-star piece define

    T_I=sum_{v in I:d_H(v)>=5} (h(v)-1).

We claim R_0+H_I>=6+T_I, equivalently R_0+number_of_high_interior_vertices>=6. The proof of the six-unit gap in Section 2 shows that R_0>=6 in every case except the long common face F of length six with boundary degrees (1,2,2), the two degree-two boundary vertices opposite on its square, and their other faces either both squares or one square and one pentagon. If both other squares are the same face, its correction already gives 6. If distinct, the leaf-attached interior vertex has four distinct S-neighbors (the two boundary square vertices and the two intermediate vertices on the additional square paths) and degree>=5, impossible under d_S<=3. In the square-plus-pentagon case, R_0>=5 and the leaf-attached interior vertex has degree>=5, as proved in Section 2. This supplies the remaining unit via the high-vertex count, proving the claimed reserve inequality.

In two opposite pieces, let C' be the sum of O_4+T_I and E the sum of the bad allowances. We obtain

    D_1+D_2 >= 12+C'-E.

If C'>=E, the desired W>=12 follows. Otherwise E<=2, and C'>=1 since any bad star selects either a high target (T_I>=1) or a quartic with an O-incidence. Thus C'=1 and E>1. There are two possibilities.

* If the single unit comes from O_4, then T_I=0 in both pieces, so there are no high interior vertices. All bad centers must be marked by the O-incidence argument above. Hence at least E physical slack units supplement D_1+D_2, giving W>=12+C'>12.
* If the single unit comes from T_I, there is exactly one high interior vertex v, with h(v)=2; hence d_H(v)=5 and d_S(v)=3. Also O_4=0. Every bad center must select v (otherwise its selected degrees are <=4, forcing a quartic O-incidence). It has only three S-neighbors, so E<=3/2. Positivity E>1 forces equality. The inequality gives W>=D_1+D_2>=23/2. If W<12, half-integrality forces W=D_1+D_2=23/2 and equality in the reserve estimates. In particular the piece containing v has R_0+H_I=7 and H_I=2, so R_0=5. By the low-gap classification in the preceding paragraph, it is the long common six-face square-plus-leaf configuration with one other square and one other pentagon at opposite degree-two boundary vertices. The unique high vertex v is the leaf-attached interior vertex of that square. Its three S-neighbors are exactly the two degree-two boundary vertices and the intermediate vertex z on the extra square path; these three S edges exist because all squares are S. The boundary vertices have degree two in the piece and cannot be bad centers there (a bad center must have four selected interior S-neighbors). Thus only z could be bad, contradicting the three bad centers required by E=3/2. This excludes the last half-integral range below 12.

The same rerooting argument now gives W>=12 for every nonplanar minimum residual under the stronger direction cap, while the planar bound is W>=24. Condition 3 follows. No assumption of bounded O-degree, bounded total degree, or bounded graph order was used. The result is a hereditary high-target-degree subclass; targets with many two-step directions and arbitrary distributed exceptional cycles remain the principal open cases.


## 7. Uncapped local charging: square components and weighted high-degree budget

This section supersedes the degree-capped local and physical-slack argument of Section 6. The new observation is to contract the square corners within a selected S-star into path components. The same two-saving input, applied to proper subpackings rather than all selected neighbors at once, then proves a half-weight pentagon bound with no degree cap. All genuinely bad maximum stars, of any size, must use an adjacent-O marked pentagon, so their half-unit losses are paid by the physical cycle slack.

### 7.1. Local input for every subpacking

Let J be a plane piece of the reduced H with complete interior incidences, and u any vertex of J. Let A=N_S^J(u) intersect I, a=|A|. The girth argument shows A is a packing. For T subset A, denote by q(T) and p(T) the square and eligible pentagon corners at u whose two selected neighbors belong to T; eligibility is precisely that of the pinned mixed-pentagon manuscript. Put b(T)=sum_{v in T}(d_H(v)-3). These quantities count actual corners, not all walks. The hypotheses of the duplicate calculation and the two-pair/marked saving lemma there do not use any upper degree bound on the selected vertices or on their number. The restriction k<=4 was only used to infer k/2 savings; we instead use min(k,2) savings for arbitrary k.

In detail, for T nonempty let Delta be the off-u duplicate count, and c,d its O- and S-neighborhood cardinalities. Their disjointness follows from the absence of O-containing squares. We have

    c+d = 2|T|+1+b(T)-Delta,  Delta>=q(T).

A family of k disjoint savings (pairs or marked vertices with private dummy endpoints) can be selected with k>=q(T)+p(T)-Delta. Up to two of those disjoint savings can always be realized simultaneously by the prior Hall/tight-rigidity argument, with no bound on |T|. The strict weighted expansion gives b(T)>=Delta for all T. The ball-cover lower bound is 2|T|+1 for nonmaximum T, and 2|T| for maximum T. Consequently

    b(T)>= q(T)                                               (19)
    b(T)>= q(T)+min(p(T),2)               if |T|<rho_X,         (20)
    b(T)>= q(T)+min(p(T),2)-1             if |T|=rho_X.         (21)

For example, (20) follows from b>=Delta+min(k,2) and k>=q+p-Delta: if Delta-q>=min(p,2) it is immediate; otherwise the missing amount is at most 2 and is supplied by k. The same derivation loses only one unit in (21). The empty set obeys (19) and (20) trivially.

### 7.2. Contract square-corner components

Form a graph on A, with an edge for each counted square corner (type Q) or eligible pentagon corner (type P). It is a subgraph of the cyclic incidence order at u: each selected neighbor has at most two incident counted corners. When d_J(u)=2 two parallel corner edges are possible; their multiplicities cause no issue. Short faces are simple cycles, so a counted corner always joins distinct selected vertices. The square-only subgraph decomposes A into components K_i (including isolated vertices). Define

    z_i = b(K_i)-q(K_i)>=0

by (19). Every P edge either joins two different K_i or, if its endpoints lie in one K_i, closes that component's path into the whole cyclic order. Contract K_i. The resulting P multigraph has degree at most two, counting loops twice: each path component has at most two free ends, and a square-cycle component has none. In particular any P loop can exist only if there is just one component on the whole active cycle. If a P edge joins K_i,K_j and their union is nonmaximum, (20) gives z_i+z_j>=1, since q(K_i union K_j)=q(K_i)+q(K_j). If a P loop lies within nonmaximum K_i, (20) gives z_i>=1.

When A is nonmaximum, sum these inequalities over the P multigraph, using z_i>=0 and degree at most two. We obtain p(A)<=2 sum z_i. Thus

    q(A)+p(A)/2 <= b(A)       for every nonmaximum A.         (22)

This is the desired uncapped local inequality. It does not merely multiply the two-saving lower bound by a fractional factor depending on |A|.

When A is maximum, the packing-three theorem gives a>=4 in the minimum additive residual. The cyclic corner graph is then simple. If at least three square components exist, every union of two is proper, and the same summation proves (22). If there are exactly two square components, there can be at most two P edges. If there are two, (21) gives b>=q+1, and if there are none, (19) suffices. If there is one square component, there can be at most one P edge, by the cycle/path structure. Thus the only possible violation of (22), for any maximum A, has

    p(A)=1,   b(A)=q(A),   and at most two square components.

The violation is exactly 1/2. Strict expansion then forces Delta=q(A)=b(A), so c+d=2a+1, the tight mixed maximum situation of the pinned matching manuscript. Its final theorem in Section 8 excludes tight maximum packings when every selected vertex has O-degree at most one.

We show this one pentagonal corner must be marked, using that very exclusion. Suppose instead it is an unmarked eligible conflict-pair corner. For v in A write w_v=d_H(v)-3 and r_v for its degree in the square-corner graph; let epsilon_v=1 at the two endpoints of the unique P edge and zero elsewhere. Delete v. If epsilon_v=0 the P edge remains, and (20) yields

    b(A)-w_v >= q(A)-r_v+1,  so w_v<=r_v-1.

If epsilon_v=1 use (19) for A minus v, giving w_v<=r_v. These combine to w_v<=r_v-1+epsilon_v. At v there are at least 1+r_v+epsilon_v distinct S incidences: the edge to u, the other square edges at v, and the other edge of the unmarked pentagon at v when present. The square/pentagon incidences on the two sides of vu are distinct because v has all its interior incidences and degree at least three. Therefore

    d_O(v) <= 3+w_v-(1+r_v+epsilon_v) <= 1

for every selected v. This contradicts the tight maximum theorem. Every bad maximum S-star has exactly one eligible pentagon, and it is an adjacent-O marked pentagon.

Write e(u)=1/2 for a genuinely bad maximum S-star and zero otherwise. For all u, regardless of degree or packing number,

    q_4(u)+q_5^*(u)/2 <= sum_{v in A}(d_H(v)-3)+e(u),

and each nonzero e(u) is charged to a marked corner at u. An adjacent-O pentagon has only two eligible marked corners, so sum e(u)<=F_5^a in every plane piece. No maximum-star count, packing-four classification, or degree hypothesis is needed.

### 7.3. Physical curvature inequality without degree restriction

In a plane piece with t<=3 cofacial boundary vertices, define R_0 as in Section 6.1 (constant, boundary terms, omission correction R, all-S pentagon and long-face charges). For all interior vertices put

    H_I^+ = sum_{v in I} max(4-d_S(v),0)(d_H(v)-3),
    B_I   = sum_{v in I} max(d_S(v)-4,0)(d_H(v)-3).

Degrees in H are at least three, and non-targets have d_S=0. The total interior signed curvature is H_I^+-B_I. In particular H_I^+ includes the previous quartic O-charge O_4.

Summing the uncapped local inequality gives the same Euler identity as in Sections 1 and 6.1, but now for every degree:

    D+sum e(u) >= R_0+H_I^+-B_I.

Indeed sum_{v in I}4(d_H(v)-3)=8m-12n-sum_{v in B}(4d_J(v)-12) and Euler converts 8m-12n to sum_f(12-2l(f))-24. The all-S square/pentagon counts and boundary omission correction yield R_0 exactly as before. This calculation neither omits high-degree targets nor replaces their signed curvature by zero. Every mixed facial pentagon lifts to a distinct physical exceptional 8/9-cycle and an adjacent-O pentagon costs two units in W_J but only one in D. Thus W_J>=D+F_5^a>=D+sum e(u), giving the clean inequality

    W_J+B_I >= R_0+H_I^+.                                   (23)

For a complete plane residual R_0>=24; for a non-star cofacial piece R_0>=4 by the geometry of Section 6.1, which uses no degree cap. For the latter piece let L_I count interior vertices with d_H>=5 and d_S>=4. We also have

    R_0+H_I^+ + 2L_I >= 6.                                  (24)

If L_I>=1 this follows from R_0>=4. If L_I=0, every high-degree interior vertex has d_S<=3, contributing at least d_H-3>=2 to H_I^+. The only cases where R_0 can be less than six were explicitly identified in Section 2: the length-six common face with boundary degrees (1,2,2), opposite degree-two boundary vertices on the square, and their other faces two distinct squares or a square and a pentagon. They force an interior vertex of degree>=5, so H_I^+ supplies the missing two units. In all other cases R_0>=6 already.

### 7.4. Hereditary budgets and Wagner transfer

For each original pair (G,X), define B_X and L_X as in the theorem statement. They are nonincreasing under deleting edges or vertices or shrinking X, since both degree and two-step target-direction count are nonincreasing and all summands/indicators are nonnegative. W is likewise nonincreasing under the graph reductions. On the suppressed residual each S direction of a target is witnessed by a distinct original degree-two neighbor with another target neighbor. Hence d_S(x)<=t_X(x) and d_H(x)<=d_G(x) in the sense of the surviving original instance. It follows that for disjoint interiors their total B_I is at most B_X and their total L_I is at most L_X. Every mixed facial cycle appearing in either piece is a surviving exceptional cycle of the original graph; the two-piece cycle sets are disjoint by Section 4.

If a minimum residual is planar, (23) requires W+B_X>=24. If nonplanar, the unrestricted rerooting argument of Section 4 supplies two opposite non-star plane pieces with disjoint interiors and distinct mixed facial cycles. The argument uses only the strict weighted packing expansion for cubic stars and the Wagner square obstruction; the degree cap is not used. Apply (23) and (24) to both pieces to obtain

    W+B_X>=8,     W+B_X+2L_X>=12.

These contradict either K5-minor-free sufficient condition in the theorem statement. This proves the claimed weighted-budget extension. Notice that the weighted criterion is imposed on the original instance and is hereditary, not merely a constraint on an unknown minimum residual. The underlying uncapped local charging theorem (22)-(23) is available even when both sufficient global budgets fail. The remaining unrestricted obstruction is now precisely the negative curvature of high S-degree targets together with the distributed mixed-cycle defect, rather than a failure of the local star inequality itself. Independent review, including the referenced analytic candidate inputs, and external priority adjudication remain pending; no original-problem count increment.


## 8. Actual-incidence truncation: only square-heavy pure quintics cost curvature

### 8.1. Truncating the local weights

Retain the complete setup and uncapped local inequality of Section 7, with A the selected interior S-neighbors at u, b(v)=d_H(v)-3, square-corner edges of weight 1 and eligible pentagon-corner edges of weight 1/2. For v in A let ell(u,v) be the total weight of counted corner edges incident to v in this local multigraph. The cyclic order gives ell(u,v)<=2, regardless of the total degree at u.

Put R={v in A: b(v)>ell(u,v)} and T=A minus R. If R is nonempty, T is nonmaximum, so (22) bounds the total corner weight within T by sum_{v in T} b(v). The other corner edges have at least one endpoint in R and total weight at most sum_{v in R} ell(u,v), counting an edge with two endpoints in R twice if necessary. If R is empty use the previous uncapped inequality, including its half-unit marked exception. Consequently

    q_4(u)+q_5^*(u)/2 <= sum_{v in A} min(b(v),ell(u,v)) + e(u).   (25)

Here e(u) is zero except for genuinely bad maximum stars, and can be taken zero whenever R is nonempty. Every nonzero e(u) still belongs to a marked pentagonal corner. Thus in any piece sum e(u)<=F_5^a, independently of all degrees.

For an interior vertex v define

    T(v)=sum_{u in N_S^J(v)} min(d_H(v)-3,ell(u,v)),
    K(v)=4(d_H(v)-3)-T(v).

Since each interior S-incidence has its center in J, summing (25) over u yields exactly sum_{v in I} T(v) on the right, plus marked allowance. The Euler calculation of (23) is unchanged, with the new signed curvature:

    W_J >= R_0 + sum_{v in I} K(v).                             (26)

The physical mixed-cycle slack pays every e(u) just as in Section 7.

### 8.2. Classifying all negative curvature

Let f_4(v), f_5(v) be the numbers of incident facial corners of lengths four and five at v. For each such square face, v can occur as a selected neighbor in the local corner graphs at its two face-neighbors, at weight at most 1 each. For a pentagon these contributions have weight at most 1/2 each. Longer faces give no contribution. Thus

    T(v) <= min(d_S(v)(d_H(v)-3), 2d_S(v), 2f_4(v)+f_5(v)).       (27)

For d=3 the first term is zero, for d=4 it is at most 4, and for d>=6 the second term is at most 2d<=4(d-3). For d=5 and d_S<=4 the second term is at most 8=4(d-3). Therefore K(v)<0 implies that v is a pure quintic target (d_H=d_S=5).

At a pure quintic, f_4+f_5<=5. If f_4<=3 then 2f_4+f_5<=8 and K(v)>=0. If f_4=4 and f_5=0 then K(v)>=0 as well. If f_4=4 and f_5=1 then K(v)>=-1. If all five faces are squares then K(v)>=-2. These are the only cases of negative curvature. In particular degrees six and above have no negative curvature even when all their directions are S.

### 8.3. Hereditary cycle-link certificate on the original graph

For every original target x let A_8(x), A_short(x) and Q_X be as in the theorem statement. Edges of A_8 are not required to pass through original degree-two vertices: only the alternating four target positions matter. This is necessary because minimal-residual reductions can create degree-two midpoints. Both link graphs and the indicators defining Q_X are nonincreasing under deleting graph edges/vertices and shrinking X.

Let v be a surviving pure quintic target of negative curvature in a plane piece J. Its five S-edges in H have distinct degree-two non-target midpoints in the reduced graph, all distinct neighbors y_1,...,y_5 of v in the original graph, indexed cyclically at v. Each square face at v corresponds to an A_8(v) edge y_i y_{i+1}: its lifted 8-cycle uses those directions and has four alternating surviving targets. Each incident pentagon lifts to a simple cycle of length 8,9,10 and so contributes the corresponding A_short(v) edge. All these facial cycles survive as original graph cycles. The five link vertices are distinct, so four squares plus a pentagon certify a five-cycle in A_short with at least four A_8 edges; five squares certify a five-cycle in A_8 and hence both indicators. By Section 8.2 the negative curvature magnitude at v is bounded by the sum of those two original indicators. For disjoint interior sets of one or more pieces, summing negative curvature therefore costs at most Q_X.

For comparison, a five-cycle with at least four A_8 edges has five distinct link vertices, each incident to an A_8 edge (four consecutive edges in a five-cycle cover all five vertices). Each such neighbor direction has another target neighbor along its alternating 8-cycle. Thus t_X(x)>=5 whenever its first Q_X indicator is positive. Its two-indicator contribution is at most two, while (t_X(x)-4)_+(d_G(x)-3)_+>=2. Hence Q_X<=B_X, including for arbitrarily large degrees.

### 8.4. Six-unit cofacial gap without any degree cap or extra L_X penalty

For a non-star piece with t<=3 cofacial boundary vertices, R_0>=4. We need R_0 plus nonnegative curvature at least six. The geometry in Section 2 identifies every possible R_0<6 case: common face of length six with boundary degrees (1,2,2), the two degree-two boundary vertices opposite on its square, and their other incident faces either two distinct squares or one square and one pentagon. In either case the leaf-attached interior square vertex v has degree at least five (the two boundary square vertices, two distinct extra path neighbors, and the boundary leaf).

At this v, the actual incidence cap improves on 2d_S(v). The incidence to the boundary leaf contributes zero to T(v), because that leaf has no square or pentagon corner in J (or the edge is O and contributes zero anyway). Each incidence to one of the opposite degree-two boundary vertices contributes at most one: its common length-six face contributes zero, and its other corner has weight at most one. These three incidences are distinct. All remaining incidences contribute at most two each. Thus

    T(v)<=0+1+1+2(d_H(v)-3)=2d_H(v)-4,
    K(v)>=4(d_H(v)-3)-(2d_H(v)-4)=2d_H(v)-8>=2.

This is positive curvature, not just cancellation of a negative term. Consequently every non-star piece satisfies

    R_0 + sum_{v in I} max(K(v),0) >= 6.                       (28)

The same argument covers high vertices with arbitrarily many S incidences and supplies the needed margin even when their coarse degree-only curvature is zero or negative. No L_X term is required.

### 8.5. Final weighted-link theorem

Suppose a minimum additive residual exists in the hereditary class under consideration. If planar, apply (26) with no boundary, R_0>=24, and pay negative curvature with Q_X as in Section 8.3. This forces W+Q_X>=24. If nonplanar, the same Wagner rerooting as Section 4 gives two opposite non-star plane pieces. Their interior sets are disjoint, and their lifted mixed facial cycles are distinct because their intersection lies in an adhesion of size at most three. Apply (26) and (28) to each, and sum. Their combined negative curvature is at most Q_X and their W_J charges at most W, so W+Q_X>=12. This proves the claimed sufficient conditions on original graphs.

The stronger link condition is not a restriction on an unknown reduced instance. It is defined by short cycles and original targets and hence preserved by every minimality reduction. In particular it allows arbitrarily high target directions even on arbitrarily many short cycles, provided the indicated four-square five-cycle pattern is absent at each target. All earlier degree-capped and weighted-degree theorems follow: Q_X<=B_X, and the stronger original high-degree direction cap implies Q_X=0.

What remains for unrestricted girth eight is the treatment of the distributed mixed-cycle defect and the actual square-heavy pure quintics. This latter obstruction is much narrower than arbitrary large S-degree; the local bound itself is now exact up to marked physical slack. The result remains a candidate analytic contribution, using pinned prior candidate inputs. Independent review and external priority adjudication are needed; no original-problem count change.
