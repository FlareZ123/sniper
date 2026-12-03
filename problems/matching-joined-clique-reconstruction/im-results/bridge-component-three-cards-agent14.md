# Bridge and component localization for saturated single-edge clique reconstruction

Agent14, 2026-12-03, issue #2831. Analytic companion to the [arbitrary regular quotient theorem](regular-quotient-reconstruction-agent14.md), exact input blob dbbb70d8d0aa0985367a77a09bdb998508480c8d. Independent review and external priority pending; no additional original-problem count.

## 1. Theorems and scope

Let R be any finite simple r-regular graph, r>=3, and G its saturated single-edge clique expansion: replace each vertex by an r-clique, and each quotient edge by one cross edge, with the cross edges a global matching. The existential reconstruction number rn quantifies over arbitrary finite simple rivals.

**Theorem 1.** If R has a bridge, or has at least two nonisomorphic connected component types, then rn(G)=3. More precisely:
- If a component of R has a bridge e=st, take the two cards corresponding to the opposite orientations (s,t),(t,s), and a third card corresponding to any nonbridge edge in that same component. This triple reconstructs G.
- If two connected components are nonisomorphic, take a nonbridge arc from each and any third distinct physical card. This triple reconstructs G.

**Theorem 2.** Suppose R is the disjoint union of k copies of a connected bridgeless r-regular graph X. For every feasible arc-orbit subdeck of size >=3, ambiguity is determined by the *unclipped* transfer and triangle profiles of X, with capacities multiplied by k. In particular, if the saturated expansion of X has rn=3, so does that of R. More generally the existential number is nonincreasing with k, and the adversary number is nondecreasing. The latter stabilizes to 1+max(2,S(X),3T(X)) by k=r+1, where S is the raw transfer maximum and T the indicator of a triangle profile; the existential number stabilizes by k=r+2.

Consequently, a counterexample to the universal three-card conjecture for saturated single-edge expansions would imply a connected **bridgeless** regular quotient counterexample, neither asymmetric nor walk-regular (the earlier results settle both those classes). The case r=2 is already settled by the cycle theorem. These results concern the existential number; the previous exact adversary formulas and their sharp examples are unchanged.

## 2. Input: exact marked quotient profiles

Use the structural and profile theorem in Sections 2--4 of the pinned manuscript. Every card of G corresponds to one oriented quotient edge; its type is precisely the Aut(R)-orbit of that arc, with capacity the orbit size. Any two cards are ambiguous by toggling the edge between their distinct omitted vertices in G. A feasible subdeck of size >=3 is ambiguous if and only if it is dominated by one of the following raw profiles (capacity clipping has no effect on domination of a feasible vector):

(C) Degree transfer. A simple graph J has a unique degree-(r+1) surplus u and a unique degree-(r-1) deficit s, other degrees r. For each v in N_J(u) with v!=s and sv absent in J, test R_v=J-uv+sv isomorphic to R. Each successful v contributes the marked oriented arc (s,v) in R_v. The profile counts its arc orbit in R.

(H) Triangle. J has a triangle on distinct a,b,c and a fourth vertex s not adjacent to any of them. For x in {a,b,c}, put R_x=J-xy-xz+xs where {y,z}={a,b,c} minus {x}. All three R_x must be isomorphic to R. Each x contributes the marked arc (x,s) in R_x.

In both families every contributing choice corresponds to a distinct physical deletion in the constructed rival. All other rival profiles have size at most two at saturation. We will use the actual orientation in each family, not confuse a marked arc with its reverse. Connected component type and bridge status are invariants of an arc orbit. For a bridge, the sizes of the tail and head components after its deletion, within its original connected component, are also arc-orbit invariants.

## 3. Component localization lemma

**Lemma.** In any raw C or H profile with at least two distinct contributing choices and at least one marked nonbridge edge, all marked edges belong to one and the same connected component *isomorphism type* of R. In fact all repairs take place in one connected component W of J, and each repaired induced graph R_v[W] or R_x[W] is connected and of that fixed type.

**C proof.** If s and u lie in different components of J, every successful marked edge sv is a bridge: J-uv has s and v in different components and adding the single edge sv joins them. This contradicts the nonbridge assumption.

Thus let W be the connected component of J containing s and u; all v are in W. Every repair leaves the graph outside W fixed. If a repair R_v[W] is disconnected, then uv was a bridge of J[W], and s lies in the side B_v containing v of J[W]-uv (otherwise sv reconnects the sides). Conversely this condition gives a disconnected repair. For distinct bridge edges uv,uw incident to u, the corresponding away-from-u components B_v,B_w are disjoint: each consists of vertices whose path to u must use its respective bridge. Equivalently, both are different components of J[W]-u. A fixed s can lie in at most one. Hence there is at most one contributing v whose repaired graph on W is disconnected.

All successful R_v are isomorphic to R. They share exactly the same unchanged outside graph, so their component counts on W agree. With at least two contributing v, the disconnected alternative is impossible. All repaired graphs on W are connected; the multiset of connected component types of the entire graph, after cancelling the unchanged outside multiset, then forces their common isomorphism type. Every marked arc lies in that component.

**H proof.** The triangle lies in one component of J. If s is in a different component, every added edge xs is a bridge, again impossible. Otherwise let W contain all four vertices. For each x, deleting xy,xz from J[W] produces at most two components: every component must meet the endpoint set {x,y,z} of the deleted edges, and yz remains an edge. If disconnected, write D_x for the component containing x, disjoint from y,z. D_x is also exactly the component of x in J[W] with all three triangle edges removed (removing yz does not touch D_x). Whenever two such D_x exist, they are disjoint components of this same graph. A disconnected repair R_x[W] requires s in D_x, for otherwise xs reconnects the two sides. There is at most one such x. All three repairs are isomorphic and the outside graph is unchanged, so their component counts on W coincide. Thus all three repairs are connected on W and, as above, have a fixed component isomorphism type. QED.

The lemma allows disconnected quotients, arbitrary automorphism groups, and arbitrary repeated card types. It does not assert that all profiles are component-local: profiles with only bridge marks can cross components.

## 4. Opposite bridge orientations cannot coexist with a nonbridge in one profile

Suppose a raw profile contains a nonbridge mark and at least two contributing choices whose marked arcs are opposite orientations of one bridge e of a fixed connected component X of R. The lemma gives a connected local W of order n=|V(X)| (even if R has other components). The two orientations of e have head-side sizes h and n-h, and likewise tail-side sizes n-h and h. This remains true if both orientations lie in the same arc orbit: the sizes then equal n/2, but the two counted choices must still be distinct.

For C, consider any contributing v whose marked edge sv is a bridge in the repaired connected graph on W. Its deletion leaves J[W]-uv disconnected; uv is therefore a bridge of J[W]. The v-side B_v does not contain u, and s must be on the u side because the repair is connected. The head-side size of the marked arc (s,v) is exactly |B_v|. For two distinct contributing bridge choices v,w the sets B_v and B_w are disjoint and omit u. Hence their sizes sum to at most n-1, which cannot equal h+(n-h)=n.

For H, if the marked edge xs is a bridge of the connected repair, J[W]-xy-xz has two components; the x-side D_x excludes the other two triangle vertices, with s on the opposite side. The tail-side size of (x,s) is |D_x|. For two such x,y the sets D_x,D_y are disjoint components of J[W] minus the entire triangle, and both exclude the third triangle vertex. Their sizes sum to at most n-1, again contradicting the opposite orientation sizes.

Thus neither raw family can contain the proposed triple. Every finite connected r-regular graph for r>=2 contains a cycle (edge count at least vertex count), so a nonbridge arc exists in the component containing a bridge. The two orientations of the bridge correspond to different physical vertices of G, and the third arc is different from both. The triple is feasible, including when its bridge card types coincide. The profile theorem excludes all rivals; the pair lower bound gives rn=3. This proves the first assertion of Theorem 1.

For the second assertion choose one nonbridge arc in each of two nonisomorphic connected component types. Such arcs exist by the same cycle argument. Their card types are distinct because automorphisms preserve component types. Extend by any third distinct physical card (the deck has at least mr>=12 vertices in the present range). Any ambiguous triple would be dominated by a C or H profile with at least three distinct contributing choices; the localization lemma would force its two nonbridge marks to lie in the same component isomorphism type, a contradiction. This proves Theorem 1.

## 5. Homogeneous bridgeless components and exact capacity dependence

Write R=kX for the union of k copies of connected bridgeless X. The Aut(R)-arc orbits correspond bijectively to the Aut(X)-arc orbits O, with capacities k|O|: arbitrary permutations of copies and independent automorphisms within copies are available, and every automorphism maps a component isomorphically to another.

Every marked edge in a contributing repair is nonbridge because R is bridgeless. A raw profile of size >=3 is therefore localized by Section 3: its W is a single connected component of J, every repair on W is isomorphic to X, and the unchanged outside graph consists of k-1 copies of X. Restricting to W gives exactly a raw profile of X, with the same marked orbit counts. Conversely any raw profile of X extends to R by adjoining k-1 unchanged copies; its raw counts are unchanged. Profiles of size at most two cannot dominate a triple and every feasible pair is ambiguous independently. Thus the raw families determining ambiguity of size >=3 are literally independent of k.

Let F be this finite family of raw orbit-count vectors. Every such vector has total <=r+1, by the surplus-neighbor bound for C and the three choices for H. For any feasible subdeck of size >=3, dominance by F is independent of k. Increasing k only expands the feasible capacity box. Therefore the minimum identifying size is nonincreasing and the maximum ambiguous size nondecreasing. Any identifying vector feasible at k=1 remains identifying at every k. For k>=r+1 every raw profile fits the capacities, so the maximum ambiguous size is max(2,S(X),3T(X)) (raw profiles of size one or two do not affect it). The adversary number is one larger. For k>=r+2, every nonnegative orbit vector of total <=r+2 is feasible; some such vector identifies because all raw totals <=r+1. Therefore the existential minimum also stabilizes no later than k=r+2. No assumption of equal orbit sizes is used. This proves Theorem 2.

## 6. Consequences and limits

A putative rn>3 quotient cannot have a bridge or heterogeneous component types. It is consequently connected and bridgeless, or a homogeneous union of copies of a connected bridgeless X. In the latter case the monotonicity theorem implies rn(X-expansion)>3 as well. The earlier asymmetric and walk-regular theorems exclude both classes of X. Thus the remaining universal conjecture is reduced to connected bridgeless r-regular graphs of r>=3, with nontrivial automorphisms and nonconstant diagonal walk signatures. For example, two copies of K4 with one edge subdivided in each and a bridge joining the two subdivision vertices form a connected cubic quotient covered by the first theorem; it is symmetric but not walk-regular, since the subdivision vertices lie on no triangles while other vertices do. The theorem covers all bridge configurations, not only this example.

These are proofs conditional only on the already established exact profile reduction (pinned above), not a new finite graph census. They are new companion mathematical claims at author level, requiring independent review; no claim that the original 2007 problem's priority has been resolved, no additional verified count, and no assertion of the still-open universal connected bridgeless case.
