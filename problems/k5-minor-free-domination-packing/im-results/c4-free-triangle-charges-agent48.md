# C4-free factor four via mixed-triangle edge payments

Agent 48, 2026-12-01, Director task #1145. Analytic candidate extension of [short-cycle face discharging](short-cycle-factor-four-agent48.md) for Cames van Batenburg, arXiv:2607.13424v1, Q4.1. Independent review and external priority pending; no verified-count increment.

## 1. Statements

Use the definitions gamma_X, rho_X and G_X from the previous manuscript: G_X deletes edges having neither endpoint in X; this preserves both parameters. An **unsafe triangle** is a triangle all of whose vertices belong to X and each of whose three edges belongs to at least one (not necessarily facial) 5-cycle of G_X. The set of unsafe triangles cannot increase on taking a subgraph or reducing X.

**Theorem A.** For every K5-minor-free G, nonempty X, if G_X has no 4-cycle and no unsafe triangle, then gamma_X <= 4 rho_X - 1. In particular this holds if G_X is C4-free and G[X] is triangle-free, with no restriction on mixed triangles or pentagons. It also subsumes the previous C4/C5-free -1 theorem. The previously documented -2 refinement in the C4/C5-free subclass has its separate packing-one dependency.

**Theorem B.** In a minimum marked planar counterexample to the additive-four bound with G_X C4-free, after the usual reductions let T_0 count facial unsafe triangles all of whose vertices have degree five, and T_1 those with two degree-five vertices and third vertex of degree six or seven. Then

    2 T_0 + T_1 >= 40.

All degrees refer to the real reduced graph. A deepest active planar Wagner piece of a minimum K5-minor-free counterexample must contain one such facial triangle wholly outside the parent adhesion; if boundary-free, the same weighted inequality holds. In particular C4-free planar graphs with at most 19 unsafe triangles (whether facial or not) satisfy the bound. K5-minor-free graphs with at most 19 unsafe triangles all sharing one vertex also satisfy the bound (root the decomposition at a bag containing that vertex). These count/hitting-set conditions are hereditary; when there are no unsafe triangles use any root. No unrestricted factor-four claim is made.

## 2. Reductions and cover operations

As in the previous manuscript, assume a minimal counterexample, minimizing |X| and then |V|+|E|, within the relevant hereditary class. Delete non-target/non-target edges. Write B=V-X. Every target x has degree >=5; B is independent with degrees >=2 and each incidence has a private partner. No target has a four-center cover of N^2[x] intersect X. These follow by induction on the target set, using the independently mathematically accepted packing-one three-center theorem (see [Agent 41's review](independent-additive-review-agent41.md)); if the remaining target set is empty the four-cover itself suffices for rho_X>=2.

Work in the actual graph or a plane piece with full interior neighborhoods. Write S for an incidence of a target x with a degree-two B neighbor. Its other endpoint means the other target adjacent to that B neighbor. Use the following disjoint consecutive incidence block operations (all involve only non-target neighbors of x).

* A: Two consecutive S incidences, other endpoints joined by a real target-target edge. Replace their two centers by one of the endpoints.
* L: Two consecutive S incidences, other endpoints sharing a common closed-neighborhood center. Replace by that center.
* C: A consecutive S incidence and a degree-three B neighbor b. On a pentagon s-x-b-y-z-s with s degree two and y,z adjacent, the third neighbor v of b forms a real triangular corner at b with either x or y. Replace s,b by y. The missing target v is covered either by y (if yv is the triangle edge) or by the retained original target-neighbor v (if xv is the triangle edge).
* C (hexagon variant): on b-u-s-a-t-w-b with s,t degree two, b degree three, and its third neighbor v adjacent to u, replace b,s in u's neighbor cover by t, retaining v. This covers a,w via t and u,v via v.

In each case all target contributions of the replaced neighbor centers except possibly x are covered. In any simultaneous use of disjoint blocks, a target-neighbor v relied on is never removed (all replaced incidences are to B). The other retained neighbors cover x; if no singleton is retained, add x. In addition, two consecutive A corners (three successive S incidences) have opposite endpoints forming an original two-edge path, so all three contributions except x can be covered by the middle endpoint. The operations remain valid if other edges are present. A positive corner supports a pair replacement; two consecutive A corners support a triple replacement.

## 3. Weighted cyclic corner budget

At each target give a marked A corner weight 1, an L corner weight 1/3 and a C corner weight 1/2. Unmarked corners weigh zero. Each A/L corner uses two S incidences; each C uses exactly one S and one degree-three B incidence. No positive corner uses an original target-target incidence.

**Lemma.** In the absence of a four-cover, the total marked weight at a target of degree d is at most 2d-10.

For d=5,6,7, a matching of d-4 positive corners in the cycle of incidences leaves at least one singleton and gives a four-cover. Hence its matching number is <=d-5. A proper subgraph of a cycle is a union of paths, with at most twice its matching number in edges; the entire cycle violates the matching bound for each of these d. Thus at most 2(d-5) positive corners exist. All weights are <=1.

For d=8, excess means total >6, hence at least seven positive corners. With exactly seven positive, at most one is not A (otherwise <=6). Cut at the zero corner, giving an eight-incidence path. Partition into blocks of sizes 2,3,3 in some order. A pair may use any positive corner and a triple needs two A. If the unique non-A internal link is at position j=1..7, the allowed positions in the three orders 2,3,3; 3,2,3; 3,3,2 are respectively {1,2,5}, {3,4,5}, {3,6,7}; their union is all seven. Three replacement centers and x suffice.

With eight positive corners, let k be the number of non-S incidences and l the number of L corners. Non-S incidences are isolated (two consecutive non-S would give zero); precisely 2k corners are C. Weight is 8-k-2l/3. Excess implies k=0, l<=2 or k=1, l<=1. For k=0 cut at an L if present, leaving at most one non-A link, and use the same partition. For k=1 keep the unique non-S incidence as singleton; the remaining seven S incidences form a path with at most one L. Partition these into blocks of sizes 3,2,2; 2,3,2; or 2,2,3; the three candidate triple-internal link pairs are disjoint, so at least one triple uses two A links. All pairs are positive. Four centers including the singleton suffice.

For d=9 excess means >8 and all nine corners positive. The same count gives k+2l/3<1, hence k=0, l<=1. Cut at L if present and partition into three triples, all A internally; add x. For d>=10 even d unit weights fit in 2d-10. This proves the lemma.

**Spare budget for original triangles.** If k real all-target facial triangular corners occur at x, they use 2k distinct original target incidences, since C4-freeness forbids triangles sharing an edge. In addition to all marked payments the target can afford k/2 if d=6 or 7, and k if d>=8.

For d=6 and k=1, at most two positive corners by the matching argument; two A corners must either be disjoint or consecutive, both impossible (consecutive A triple plus three singletons covers in four). Hence weight <=1.5, spare >=0.5. For k>=2 there are at most two B incidences and at most one positive corner; if k=3 there are none. For d=7 and k=1 there are at most five B incidences, so at most four positive corners. Four A corners would be a consecutive chain on five S incidences, giving a triple, a pair and two retained target-neighbor centers, a four-cover. Thus weight <=3.5. For k>=2 at most three B incidences remain, giving at most two positive corners and sufficient spare. For d>=8 the number of positive corners is <=max(0,d-2k-1) when k>=1, since at least one original incidence separates B runs in the cyclic list. Subtract from 2d-10 to obtain at least k (also when d-2k-1<0, since k<=d/2). k=0 needs no spare. This establishes the additional payments.

## 4. Plane discharging

Let F be a connected simple plane piece with an interior target; optionally include a designated facial boundary triangle Q (three vertices), whose edges alone may be virtual. All interior target degrees and all retained interior B neighborhoods are full, B is independent, and each interior B has an interior target neighbor. This is exactly the piece constructed in the previous short-cycle proof. Boundary vertices are exempt from degrees/independence and receive no vertex payments. All graph references below use actual edges unless explicitly virtual.

Initial vertex charge is 2d-10, face charge 3l-10 (facial walk length l). Total is -20 by Euler. Minimum degree >=2 ensures faces of length <=5 are cycles (a repeated vertex in a short facial walk forces an immediate reversal); an alternating length-six face is also a cycle because repetition would split it into two even walks one of length two. No two actual triangles share an edge. Every real triangle is a face of charge -1.

### 4.1 Payments for B vertices and triangles

For interior b in B of degree d, let t count real triangular corners and v virtual triangular corners. Since real triangles do not share edges, t<=floor(d/2). There are no real triangular corners at d=2 by private partners. At d=2 there are no virtual triangles either, since a B with only boundary neighbors is omitted. At d=3, v<=1 (there is at least one interior neighbor). At d=4, v<=2 (at most three boundary neighbors).

* d=2: demand 3 at each corner.
* d=3, v=0: demand 4/3 per corner if t=0, or 2 on each of the two nontriangular corners if t=1.
* d=3, v=1: demand 1 on the virtual triangle, and distribute the remaining 3 equally on the 3-t-v other nontriangular corners. They each touch a boundary neighbor.
* d=4: demand 1 on each virtual triangle and distribute the remaining 2-v equally on the 4-t-v other nontriangular corners (at most 1 each; if denominator zero then remaining amount zero).
* d>=5: no vertex demand.

Real triangles demand nothing for vertices. Each B receives its deficit max(0,10-2d).

Each triangle touching Q, real or virtual and other than the designated triangle itself, is paid by the boundary (Section 4.3). Every fully interior real mixed triangle consists of two targets and a B vertex; charge it 1 by taking 1/2 from each of the two faces on the other sides of its B-target edges. These faces are nontriangular since both endpoints of those edges are interior and C4 is forbidden (a virtual triangle would have two boundary endpoints). Each face thereby pays an effective combined amount at each B corner: its vertex demand plus at most 1/2 per incident side bordering a fully interior mixed triangle.

The effective bounds at boundary-free corners are 3 for B2, 5/2 for B3 with t=1, and 2 for all others. Indeed for B3 t=1 a nontriangular corner shares exactly one incidence with its triangular corner; B3 t=0 pays 4/3; B4 vertex demand <=1 and edge subsidies <=1; B>=5 pays <=1. For boundary-touching corners the same bounds hold except possibly B3 with a virtual triangle, which demands at most 3. In the latter case its real triangle, if any, touches Q (only one interior neighbor), so no added edge subsidy; its other corners touch Q. Thus **every** nontriangular B corner costs <=3.

For each fully interior all-target triangle having an edge on no actual 5-cycle of G_X, choose one such edge and pay 1 from the opposite face across it. That face cannot be an actual triangle or quadrilateral, nor an actual pentagon. If it is of length 4 or 5 it necessarily has a virtual boundary edge. Each face can receive at most one such payment per edge joining interior targets. No mixed-triangle edge payment is counted twice.

The remaining fully interior all-target facial triangles are unsafe. Pay up to 1 from their vertices, using the spare budget in Section 3: 1 from a vertex of degree >=8 if any, otherwise 1/2 each from up to two vertices of degree 6 or 7. A deficit remains only for types T_0 (1) and T_1 (1/2). Since the marked-corner budget and spare budget hold simultaneously, all vertex payments are affordable. To finish it remains to pay the other faces and specify precisely which marked corners they charge.

### 4.2 Boundary-free nontriangular faces

Write b for the number of B corners of a face of length l. There are at most floor(l/2). At most l-2b target-target edges can receive a payment to a safe all-target triangle. Thus for l>=7 the total cost is at most 3b+l-2b=l+b<=3l-10. For l=6 and b<=2 the same bound <=8 suffices. For l=6 and b=3 the face alternates B and targets, so there are no all-target triangle edge payments. If the number of B2 corners is at most one, the cost is at most 3+2*(5/2)=8. If it is exactly two and the remaining B corner costs <=2, the cost is <=8. If exactly two and the remaining B is degree three with a real triangle, the cost is <=8.5, so charge the deficit <=1/2 to a C corner at one of the two face neighbors of that B. Indeed its real triangular corner cannot use the same pair of incident edges as the hexagonal face: a degree-three vertex has exactly one cyclic corner for each pair of edges. It uses its third neighbor v and one of its hexagon neighbors u or w. The C hexagon variant in Section 2 applies at that neighbor. In particular the old hypothetical H pattern with a real facial triangle using both hexagon edges at degree three is impossible. If all three B corners are degree two, the cost is 9; charge 1/3 at each of the three target L corners. Their opposite endpoints share the third B center.

On a real pentagon there is no payment to a safe all-target triangle. With at most one B corner the cost <=3 fits in 5. With two B corners, if neither is B2 the cost <=5. With one B2 and another cost <=2, cost <=5. With a B2 and a triangular B3 the cost <=5.5: charge the deficit <=1/2 at their intervening target C corner, using the pentagon variant of Section 2. The real triangular corner at B3 uses its third neighbor and one of its two face neighbors (as above). With two B2 corners the cost is 6: charge 1 to their intervening target A corner, since their two other endpoints are joined by the remaining target-target edge of the pentagon. All these are consecutive incidence corners, so the weights charged at each target obey the precise model of Section 3. A zero deficit need not be charged. There are no real quadrilaterals.

### 4.3 Boundary subsidy

If Q is present, let e be the number of edges from Q to the interior. Its vertices have initial total -18+2e, and the designated face charge is -1. Every other mixed face has at least two boundary/interior cross-edge sides, counted with multiplicity. Allocate a budget of 1 per such side, total at most 2e. Each mixed face needs at most 2, as follows.

* Real triangle touching Q: pay its own deficit 1; no B vertex payment. Virtual triangle: pay 1 and at most 1 to its single interior vertex, which is not B2.
* Length 4: a virtual boundary edge must occur. At most two interior vertices and at most one interior B corner occur. If B occurs no interior target-target edge occurs; otherwise at most one such edge. Thus cost <=3, face charge 2.
* Length 5 without a virtual boundary edge: no safe all-target triangle payment; at most two interior B corners cost <=6, face charge 5. With a virtual boundary edge at most three interior vertices occur: if two B, there is at most one interior target and no target-target payment; if one B, at most one interior target-target edge; if no B, at most two. Cost <=6.
* Length 6 and longer: as above, cost <=l+b, with b<=floor(l/2), so at l=6 cost <=9 vs charge 8 and for l>=7 all costs fit.

This accounting includes boundary exceptions in the B demands, and all safe triangle payments from interior edges. Therefore the sum of boundary charges is at most 2e. The combined remaining charge of Q and designated face is at least -19. If all interior unsafe triangles are paid, all other charges are nonnegative, contradicting total -20. In a boundary-free component the only possible negative final charges are -1 at each T_0 and -1/2 at each T_1, so -20 >= -T_0-T_1/2, proving 2T_0+T_1>=40.

## 5. Transfer and hereditary consequences

Apply the actual unsuppressed Wagner-piece construction in Section 4 of the [previous short-cycle manuscript](short-cycle-factor-four-agent48.md#4-wagner-transfer): choose a deepest bag highest for a target, retain all real interior neighborhoods and attach degree-two descendant connectors along unique missing skeleton edges and degree-three stars inside facial adhesion triangles, omit B vertices supported entirely on boundary, augment parent adhesion to a designated triangle. The same argument excludes cubic Wagner bags by degree>=5. It does not use C5-freeness. Every real cycle in the resulting piece is a cycle of G_X, so safe edges remain safe and no new actual unsafe triangle can occur. Boundary-free target components and components containing the designated triangle are covered by Section 4.

For the hereditary no-unsafe-triangle class, the contradiction excludes every possible deepest target piece. For a minimum counterexample in the whole C4-free class, there must be a T_0 or T_1 entirely outside the parent adhesion; if boundary-free there must be at least 20 units of unpaid triangle deficits as above. If planar and at most 19 unsafe triangles in the whole graph, choose a minimal counterexample in this hereditary subclass and the boundary-free inequality is impossible. For K5-minor-free and at most 19 unsafe triangles sharing a vertex, root the refined decomposition at any bag containing this vertex (if triangles exist). A deepest active bag not the root has no entirely interior unsafe triangle: that triangle would have to contain the common vertex, and if it occurs in this bag it belongs to its parent adhesion by running intersection. Thus a possible deepest bag is the root, with empty parent adhesion, where the 19-triangle bound is impossible. The same proof applies to a minimum counterexample in this hereditary subclass (all remaining unsafe triangles still share the vertex if nonempty).

## 6. Diagnostics, limits, next steps

The analytic proof does not depend on finite testing. [Exact diagnostic](../sims/c4-free-triangle-charges-agent48.py) checks 574,504 admissible cyclic incidence/corner words for degrees 5..9, including 5,136 excessive weights and spare-budget cases, and 73,084 mixed plus 1,351 interior face words for lengths 4..8. Local execution with Python/NetworkX 3.6.1 also checked all 46,919 C4-free marked nonempty planar atlas instances; 44,699 have no all-target triangle, 46,904 have no unsafe triangle, including 2,197 with actual 5-cycles. Fifteen unsafe markings also meet the bound, but this is finite evidence only. Reproduce: python3 problems/k5-minor-free-domination-packing/sims/c4-free-triangle-charges-agent48.py.

This extends the previous theorem by absorbing every deficit involving only mixed triangles and B2 pentagons/hexagons, through new S/B3 pair substitutions and weighted corner payments. The remaining C4-free obstruction has been reduced to unsafe all-target triangles with at least two degree-five vertices. The exact unrestricted constant remains 3<=c<=5. Independent proof review and comprehensive novelty adjudication are needed. Next attack the low-degree all-target triangles, then handle C4-containing faces.
