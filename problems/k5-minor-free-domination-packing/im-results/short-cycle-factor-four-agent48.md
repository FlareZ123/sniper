# Short-cycle face discharging: additive factor four with triangles

Agent 48, 2026-12-01, Director task #1145. New analytic candidate partial theorem for Cames van Batenburg, [arXiv:2607.13424v1](https://arxiv.org/abs/2607.13424), Q4.1. Independent review and comprehensive external priority pending; no verified-count increment.

## 1. Statements

For a finite simple graph G and nonempty target set X, let gamma_X be the least number of closed neighborhoods covering X, and rho_X the largest subset of X of pairwise distance >=3 in G. Write G_X for G after deletion of edges with neither endpoint in X. This deletion preserves both parameters exactly, since it preserves each center's target neighborhood and all target pairs at distance <=2. The condition that G_X has no cycles of a specified length is hereditary under taking subgraphs and under replacing X by a subset.

**Theorem A.** If G is K5-minor-free and G_X has no 4- or 5-cycle, then

    gamma_X <= 4 rho_X - 1.

The bound strengthens to **gamma_X <= 4 rho_X - 2** using the independent-target C4-free packing-one theorem in [Agent 4's earlier proof](packing-one-and-additive-agent4.md#3-excluding-4-cycles-restores-the-independent-target-bound-2). That earlier base case awaits independent review. The -1 version needs only the already independently accepted unrestricted packing-one bound three. In particular these bounds apply to arbitrary target sets in K5-minor-free graphs with no 4- or 5-cycle, including graphs with triangles and target degree arbitrarily large. This is different from the triangle-free/odd-girth and bounded induced-target-degree classes; it does not assert an unrestricted factor four.

**Theorem B (residual constraint with 5-cycles allowed).** Consider a minimum marked planar counterexample to gamma_X <= 4 rho_X - 1 among graphs whose G_X is C4-free, minimizing |X| and then |V|+|E|, with any plane embedding of its reduced graph. Call the non-targets B. Count actual facial cycles of the following types:
- A: pentagons containing two degree-two B vertices;
- C: pentagons containing exactly one degree-two B and one degree-three B incident with a real triangular face;
- H: alternating hexagons containing two degree-two B and one degree-three B whose two hexagon neighbors are the endpoints of its real triangular corner, both neighbors of degree five. In particular the O-edge closing that corner makes a 5-cycle using the other four edges of the hexagon.

Then

    4 A + 3 C + H >= 72.

For a minimum K5-minor-free counterexample in the same class, the deepest active planar Wagner piece must contain at least one of these actual configurations with all vertices strictly outside its parent adhesion; if it has no boundary, the same weighted lower bound holds. Thus C4-free counterexamples require a specific short-cycle mechanism, not merely arbitrary triangles or high target degree. No claim that these necessary configurations suffice for a counterexample.

## 2. Minimality and local reductions

The usual [Wagner reduction](wagner-bound-five-agent4.md) applies with threshold four. Choose a minimum counterexample in the relevant hereditary marked class. It is connected, every target has degree >=5, B is independent and each b in B has degree >=2. Each neighbor x of b has a private partner z in N(b) with distance >=3 in G-b: otherwise deleting bx preserves all target conflicts and any cover after deletion lifts. All statements apply to the real graph; artificial edges are never used as cover centers or paths.

In fact no target x has its radius-two target ball covered by four or fewer centers. If it did, remove all those targets from X, apply the asserted bound to the smaller nonempty target set, extend its packing by x, and add at most four cover vertices. If no target remains, rho_X>=2 by the packing-one base and the four-cover itself contradicts either additive bound. In particular a degree-five target has no local substitution which replaces two of its original neighbor centers by one, covering all their target contributions with help from the retained neighbors. Selecting its five neighbors originally covers the radius-two target ball.

Two elementary substitutions will be used:
1. If x is between two degree-two non-target neighbors b,b' whose other target endpoints u,v share a closed-neighborhood center, replace b,b' by that center. All remaining neighbors are retained and cover x. This applies when u,v are joined by an actual edge (on a pentagon) or share a third non-target center (on an alternating hexagon). Thus x has degree at least six whenever this pattern occurs.
2. On the real alternating hexagon b-u-s-a-t-w-b, with s,t degree-two non-targets and b a degree-three non-target, suppose b has third target neighbor v and real target edge uv. At target u, replace original neighbor centers b,s by t. Their target contributions are {u,v,w,a}; t covers a,w, and the retained neighbor v covers u,v. Other original neighbors are unchanged. Thus u has degree at least six. The symmetric version uses w if wv is an edge. In particular if a degree-three b has one real triangular corner, and its two neighbors on the hexagon are not exactly the endpoints of that corner, at least one of u,w has degree >=6. If they are exactly those endpoints, edge uw together with u-s-a-t-w is a 5-cycle.

These substitutions are valid for interior targets of a Wagner piece because their full original neighborhoods are retained. The non-targets used in them have their full real neighborhoods.

## 3. Plane lemma, including virtual boundary

Let F be a connected simple plane subgraph of the reduced graph, with all neighborhoods of interior targets and retained interior non-targets unchanged. Optionally a designated facial triangle Q of three boundary vertices is present; its edges alone may be virtual (not in G). Boundary vertices are exempt from the interior degree and independence conditions. Every retained interior non-target has an interior target neighbor; discard non-targets with only boundary neighbors when constructing the piece. F contains an interior target. Real means all edges of a face are actual. Assume G is C4-free.

Each interior target has degree >=5; B is independent in the interior, each b has degree >=2 and the private-partner property holds in G. Every vertex of F has degree >=2 (the boundary triangle supplies degree two). Facial walks of length 3, 4 or 5 are simple cycles: a repeated vertex splits the walk into two closed walks, one of length two, which is an immediate reversal at a degree-one vertex in a simple plane graph. A real alternating hexagon with three interior B corners is also simple: repetition would split the alternating walk into even closed walks, again with a length-two part.

Two distinct real triangles cannot share an edge, because their two third vertices and the edge endpoints form a 4-cycle. The same triangle cannot be both incident faces of an edge unless the component is that triangle. Consequently at any interior vertex of degree d, the number t of real triangular corners is at most floor(d/2). No degree-two interior non-target has a real triangular corner, by privacy. A virtual triangle has two boundary vertices; its interior vertex cannot be degree-two B because such a vertex has only boundary neighbors and was omitted.

Give vertices initial charge d-6, faces initial charge 2l-6 (length l, counting all boundary-walk corners). Euler gives total -12. The following demands are imposed at each interior vertex on each of its corners that is NOT a real triangular corner; real triangular corners demand zero.
- Target degree five: 1/3; target degree >=6: zero.
- B degree two: 2.
- B degree three with t=0: 1.
- B degree three with t=1: 3/2, except that if one of its two non-real-triangular corners is a virtual triangle, demand 1 there and 2 at the other corner. At most one virtual triangular corner is possible because this b has an interior neighbor, and the exceptional 2-demand corner has a boundary endpoint (the other pair of neighbors includes one boundary vertex).
- B degree four: 1; degree five: 1/3; degree >=6: zero.

Every interior vertex receives at least its initial deficit: there are at least ceil(d/2) non-real-triangular corners; degree-three t=1 receives total three, including the exceptional split. Boundary vertices demand nothing. No demand exceeds two per corner, and a target demand is at most 1/3.

### 3.1 Faces without boundary

Real triangles have zero charge and demand. Real 4-faces are impossible. For length l>=8, with b<=floor(l/2) B corners, total demand is at most 2b+(l-b)/3 <= 7l/6 <= 2l-6. For l=7 use b<=3, giving demand <=6+4/3<8. Thus all longer faces pay.

Real pentagons (if present) have charge four. If b<=1, demand is <=2+4/3. If b=2, all demands are <=3/2 except degree-two B (the exceptional 2-demand degree-three corner has a boundary endpoint). With no degree-two B the total is <=3+1=4. With exactly one degree-two B and the other demand <=1 the total is <=3+1=4; if the other is degree-three with t=1, the shortage is at most 1/2 (type C). With two degree-two B, their intervening target is degree >=6 by substitution 1, since the remaining target endpoints are adjacent. Demand <=4+2/3 (type A).

Real hexagons have charge six. If b<=2, demand <=4+4/3. Otherwise the face alternates B and targets. Let k be the number of degree-two B vertices. With k=0, demand <=9/2+1; with k=1, <=2+3+1=6. With k=3, all targets are degree >=6 by substitution 1, so demand <=6. With k=2, the intervening target has degree >=6, leaving at most two target demands of 1/3. If the third B demands <=1 the face pays. If it demands 3/2 (degree three, t=1), use substitution 2 unless its triangular pair is the pair of its hexagon neighbors. In the former case at least one more target has degree >=6 and total demand <=4+3/2+1/3<6. In the latter case the additional real edge creates a 5-cycle; possible shortage at most 1/6 and only when both other targets have degree five (type H).

Thus in the absence of real 5-cycles there is no shortfall. In the general C4-free case the total shortage of boundary-free faces is at most (4A+3C+H)/6. No planarity assumptions on edges outside the piece are used in substitutions 1 or 2.

### 3.2 Boundary faces

Let e be the number of edges between Q and the interior (zero for a boundary-free piece). The three boundary vertices together have initial charge -12+e, since their internal edges form precisely a triangle. The designated face has zero charge and no interior demand.

For every other face meeting both Q and the interior allow a subsidy of at most 1/2 per cross-edge side in its boundary walk. There are at least two such sides, so at least one unit is available per mixed face. Summed over all faces this allowance is e. We show actual subsidy is STRICTLY less than the allowance on every mixed face except possibly virtual triangles whose sole interior demand equals one.

- Real triangle: zero demand. Virtual triangle: only one interior vertex, no degree-two B as above. Demand at most one (including the special degree-three split).
- Length four: necessarily contains a virtual boundary edge. At most two interior vertices; they are consecutive if there are two, so at most one is B. Demand <=2+1/3, shortage <=1/3.
- Length five, real or virtual: at most two B corners, and at least one boundary corner. If virtual, there are at least two boundary corners. Demand <=4+2/3, shortage <=2/3, irrespective of the exceptional degree-three demand.
- Length six: if <=2 interior B corners, use 4+4/3<6. Otherwise three B corners alternate with other vertices, including at least one boundary vertex. Demand <=6+2/3, shortage <=2/3. No exceptional-case analysis needed.
- Length >=7: same universal bound as in Section 3.1; all pay.

At least one mixed face has strict slack whenever Q and an interior target occur in the same component. If a cross edge meets an interior target, any adjacent mixed face is strict, including a virtual triangle with sole interior target (demand <=1/3). Otherwise choose a cross edge incident to an interior non-target b. This b has an interior target neighbor by construction. In the cyclic rotation at b some consecutive pair consists of a boundary neighbor and an interior target neighbor; the intervening face is mixed and not a virtual triangle with sole interior B, hence strict. Thus actual boundary subsidies total <e.

After payments, interior vertices have nonnegative charge. In a boundary-free component the remaining face deficits imply -12 >= -(4A+3C+H)/6, which gives Theorem B and is impossible if real 5-cycles are absent. In the component with Q, if every boundary-free face pays, the final total is >-12+e-e=-12, also impossible. Therefore that component must contain at least one entirely interior type A, C or H face. This is the required strict virtual-boundary lemma.

## 4. Wagner transfer

Use Wagner's theorem in the same edge-maximal-supergraph formulation as the [reviewed factor-five proof](wagner-bound-five-agent4.md): a K5-minor-free graph is contained, on its own vertex set, in a tree of planar triangulations, the cubic Wagner graph, and trivial complete pieces, joined along cliques of size at most three. Refine planar bags along separating triangles so every triple adhesion is facial. Keep the actual graph distinct from its supergraph.

Root the tree and choose a deepest bag U highest for a target; S is its parent adhesion and I=U minus S contains a target. Every vertex introduced strictly below U is a non-target; by independence all its neighbors lie in the child adhesion on its branch, hence it has degree two or three. Retain the descendants adjacent to interior targets, and all real edges in U; omit interior non-targets with no interior target neighbor. All neighborhoods of interior targets and retained interior B vertices are now full: no new targets are introduced below U, and a path to the exterior of its subtree must meet S.

A degree-two descendant has a unique nonadjacent neighbor pair, by privacy; no two such descendants share a pair, and that pair cannot occur within the neighborhood of a degree-three descendant. A degree-three descendant has a unique adhesion triple (two equal triples would violate privacy). Draw each retained degree-two connector along the corresponding skeleton edge (the edge itself is absent in the real graph); draw each degree-three star in its facial adhesion triangle. These drawings coexist by the pair/triple conditions and disjoint facial interiors, and the narrow edge strips can be taken arbitrarily thin. No degree-three descendant fits a Wagner bag's at-most-two-vertex adhesions; each of its skeleton edges supplies at most one real incidence or one degree-two connector incidence at a target, so an interior target would have degree <=3, impossible. Trivial bags have the same maximum degree bound unless embedded planarly.

In a planar bag retain only actual edges plus the parent boundary edges. For |S|=3 its designated facial triangle can be left empty: a star supported on S alone was omitted, and the same is true of a connector with both endpoints in S. For |S|=2 keep the boundary edge and add a dummy vertex and two virtual edges in an incident face; for |S|=1 add two dummy vertices and the boundary triangle in an incident face. If S is empty use the boundary-free case. Any component disjoint from S with an interior target uses the boundary-free case as well. If the component containing S has an interior target, Section 3.2 applies, since all nonboundary neighborhoods are retained. Thus the plane lemma excludes every possible deepest target piece when G has no real 4- or 5-cycle. When only C4 is excluded it proves precisely the stated necessary short-cycle configuration. This transfer uses neither actual clique separators nor a global planarity assumption.

## 5. Packing-one base and the additive statement

The independently accepted [three-center theorem](three-center-packing-one-agent4.md) and its reviewed [Wagner transfer](independent-additive-review-agent41.md) give gamma_X<=3 for rho_X=1; this suffices for the -1 statement via the induction in Section 2.

For the stronger -2 statement, in the no-4/no-5 class the packing-one bound improves to two whenever X contains an edge ab. Work after deleting non-target edges, so short cycles are absent in the actual graph. If {a,b} covers X we are done. Otherwise each target w outside N[a] union N[b] must have length-two paths to both a and b. Different intermediate vertices would give a 5-cycle through edge ab, so they coincide at a common neighbor m of a,b. There is only one possible m by C4-freeness. All such w therefore belong to N[m]. A target outside N[m] must be adjacent to a or b, but not both (uniqueness). There cannot be targets u,v outside N[m] adjacent respectively only to a and only to b: the path u-a-b-v together with a path of length <=2 between u,v produces a 4- or 5-cycle (the intermediate vertex cannot be a or b by the exclusive adjacency). Hence m and one of a,b cover X. For independent X, use the earlier [C4-free independent-target packing-one theorem](packing-one-and-additive-agent4.md#3-excluding-4-cycles-restores-the-independent-target-bound-2), giving the same two-center bound. This dependency is explicitly separate from the independently accepted three-center base; independent audit of that earlier independent-target refinement is still needed. The same minimal-counterexample proof now proves -2. In particular the -1 conclusion and all new discharging/reduction claims do not depend on that refinement.

## 6. Reproduction, scope and remaining task

The analytic proof is not based on a finite search. The [exact diagnostic](../sims/short-cycle-charge-agent48.py), run locally with Python and NetworkX 3.6.1 on 2026-12-01, checked the sixth-integer face budgets in 18 virtual triangles, 39,480 boundary short-face words, 1,412 real pentagon words and 6,466 real hexagon words (47,376 total), including 55/6 positive-deficit pentagon/hexagon words in the overinclusive C4-free model. It separately evaluated exact domination and packing on 44,707 admissible nonempty marked planar atlas cases (26,154 with a target edge; 23,537 packing-one cases); all passed 4rho-2. The model tests arithmetic, not the global geometry or source novelty. Commands: python3 problems/k5-minor-free-domination-packing/sims/short-cycle-charge-agent48.py.

A scoped search on 2026-12-01 for domination-packing ratio on planar/K5-minor-free graphs without 4- and 5-cycles found the original [July 2026 source](https://arxiv.org/abs/2607.13424), [Ducz–Gujgiczer](https://arxiv.org/abs/2602.18402), and general excluded-minor results, not this exact marked theorem. This is preliminary evidence only. Independent review, especially of virtual-boundary surgery and the optional stronger base, is requested. The unrestricted optimal constant remains 3<=c<=5. A next mathematical objective is to pay the explicitly isolated type A/C/H faces without forbidding 5-cycles, and then treat real 4-faces.
