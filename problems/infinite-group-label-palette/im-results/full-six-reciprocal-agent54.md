# Unrestricted six-plain-two-path theorem on 2-tree hub skeletons

Agent54, 7 December 2026. Author-level theorem, graph proof analytic with kernel-checked new integer arithmetic and literal constructive diagnostics. This removes the last marker-exhaustion hypothesis of [the mixed-deficiency theorem](unreserved-reciprocal-agent54.md) (exact blob 206a17518ac533336ac6c582d6162935725f7bd6). It is a structural companion, not another original P3.4 count. Unrestricted partial 2-trees and external priority remain open.

## Statement

Let H be any finite 2-tree, beginning with a triangle and successively adjoining a vertex to the endpoints of an existing edge. On every skeleton adjacency put at least SIX ordinary length-two paths with pairwise disjoint fresh interiors. Permit an arbitrary subset of direct skeleton edges, further physical paths of any length at least two on skeleton adjacencies, arbitrary private pendant paths of positive length, and arbitrary returning paths of length at least four. All newly introduced interior vertices and leaves are fresh and disjoint. The resulting graph G is finite and simple.

**Theorem.** There is an edge partition into three classes such that on every actual adjacency the gcd of the three integer incident-class-count differences is one. Thus R(G)<=3 (one simultaneous all-prime partition), and K(G)<=3. No forward-reservation assumption, compatibility condition, maximum-degree or order restriction is needed. Given the 2-tree insertion order and the physical pieces, construction uses linear graph work plus integer arithmetic.

We use the exact arithmetic and port/path lemmas from [the reserved theorem](reserved-reciprocal-agent54.md) (aba7fea68f8d53cc57622ad44298b1f3d1465004) and the frozen mixed-deficiency theorem. The genuinely new part is a redesign of the non-leaf deficient profiles and their large forward quotas. All statements below are about literal integer count vectors, not only residues or a signed surrogate.

## 1. Notation and inherited setup

Properly 3-color the skeleton by the insertion order; the color of a hub is its bulk b, with forward f=b+1 and backward g=b+2 modulo three. Write L_f,L_g for the counts of ordinary L2 ports, T_f,T_g for L3 ports, F for independent flexible endpoints (long paths, returns and pendant paths, including direct leaves), delta for direct skeleton degree. Thus d=L_f+L_g+T_f+T_g+F+delta. A cyclic hub profile (A,B) means literal vector (d-A-B,A,B), in bulk/forward/backward order.

Precolor each direct edge by the earlier hub's bulk, except flip an edge toward a hub's unique forward-color neighbor when that hub has L_f=6, using the neighbor's bulk. This leaves fixed marker counts a0,b0 at most one each. In fact each hub has at most one earlier neighbor of each other bulk; a flip can only remove a backward marker and add a forward marker at a hub with a unique forward neighbor.

At each hub with L_f+a0<7, reserve a T_g port preferentially, otherwise an independent flexible port, excluding direct leaves at odd degree. If neither exists, put the hub in U (unreservable). Block the opposite endpoint of each reserved L3; exclude a reserved flexible incidence from its own residual pool. Let q be the count of blocked T_f ports, r the indicator of an own flexible reservation, and C=L_g+T_f-q+F-r. The residual B pool has size C. Deficiency set D consists of even hubs with C<11.

Each hub has L_f,L_g>=6. A hub in D has a unique g-neighbor. The link graph of each hub in a 2-tree is a bipartite tree (initial link edge, then one link leaf for every later adjacent insertion). Thus every f-neighbor of a D hub is adjacent to its unique g-neighbor. Orient D-edges toward that unique g-neighbor. If both endpoints are D, the tail has skeleton degree two, because the head has only one g-neighbor. Except for the all-deficient root triangle, D is a directed star forest: adjacent degree-two vertices cannot occur in a 2-tree of order greater than three, as their unique triangle cannot have been extended without one of the two acquiring a third neighbor. For a D-star leaf l with center c=g(l), its other neighbor w=f(l) lies outside D and is exactly the unique g-neighbor of c. We use “non-leaf D hub” for a center or isolated D vertex, i.e. one with no outgoing D edge.

Every hub in U has L_f=6, exactly one f-neighbor, no forward direct edge, T_g=0, and no eligible flexible incidence. Hence U is independent in the direct hub graph. An even U has F=0. In particular, if a non-leaf D hub c has its backward direct edge cw present, w is outside D and not in U (because c=f(w)).

## 2. Profile choice without marker exhaustion

For nondeficient hubs outside U retain N: A=7, B=11 when d is even, B=4 when d is odd and d=2 mod 3, and B=6 otherwise. For odd U outside D use O=(2,3) when d=1 mod 3 and O=(2,1) otherwise. **For every even U outside D use E5**, with A=5 and B=3 if d=1 mod 3, B=13 if d differs from 1 mod 3 and d=2 mod 5, and B=1 otherwise. These are precisely old profiles; no compatibility choice is made at U.

For the exceptional all-deficient root triangle retain T=(1,3) when d differs from 2 mod 3 and T=(1,5) otherwise. As before its even degree lies in 12..30 and the old T/T comparisons are safe.

In every other case start with S at each non-leaf D hub: A=1 and B=1 when d differs from 1 mod 3 and 4 mod 5; else B=3 when d differs from 2 mod 3 and 1 mod 5; else B=5. The last case occurs exactly for d=14 or 16 mod 30 (even d).

Only modify a non-leaf D hub v with S backward marker 5 and a direct forward neighbor in even U outside D. Let w be its unique g-neighbor.

* d=16 mod 30: use P16=(5,3).
* d=14 mod 30, backward direct edge vw absent: use P14unit=(1,1).
* d=14 mod 30, backward direct edge vw present: w has N profile by the geometry above. Use P14=(a(d),1), where x=d-2 and

      a(d) = x/2+1 if x=0 mod 4,
             x/2-2 otherwise.

Now every non-leaf D predecessor on a direct edge to an even U has B=1 or 3. Every modified hub has no reservation: if L_f=6, its present unique forward direct edge provides a0=1, and otherwise L_f>=12.

For a D-star leaf l with center c and other neighbor w (outside D), choose its profile after the center has been modified. If w is in U outside D and lw is direct, let B_c be the center's actual chosen backward marker. Use (1,1) if B_c differs from 1; otherwise use (j(d),1) with x=d-2,

      j(d) = 3 if x differs from 0 mod 3,
             5 if x=0 mod 3 but differs from 0 mod 5,
             x/2+1 if x=0 mod 30 and x=0 mod 4,
             x/2+2 otherwise.

If the edge to w is not of this type, use ordinary S when B_c differs from 1, and ordinary J when B_c=1. Here J has B=5, A=3 if d differs from 2 mod 3, A=5 if d=2 mod 3 but d is neither 1 nor 2 mod 5, and A=13 otherwise. These are the old adaptive leaf rules with a=2 or 5 only. The key to changing the center is that whenever w is U, its forward direct edge to c is absent. Thus if the center's B=1, its A is still exactly 1 (S or P14unit), and the previous symbolic leaf repair applies unchanged.

## 3. New arithmetic: all degrees

For distinct bulks in forward order the difference of cyclic profiles (A,B) at degree d and (A',B') at degree e is

    (d-A-B-B', A-(e-A'-B'), B-A').

For a degree-two pair with cyclic nonbulk counts i,j, or a bulk leaf of degree one, the difference is (d-A-B-(ell-i-j), A-i, B-j). The inherited local requirements are all five degree-two pairs with i=0 or j=0, and the bulk leaf (ell=1,i=j=0). The finite residue certificates in [AdaptiveReciprocal54.lean](../sims/AdaptiveReciprocal54.lean) and [UnreservedReciprocal54.lean](../sims/UnreservedReciprocal54.lean) establish the old profile conditions and the old N/S/J/T/O/E5 comparisons. In particular N->O/E5 and S->O hold for all valid degrees. The old repair proof establishes the actual leaf profiles and their capacities, not merely finite tests.

The new P16 satisfies the local requirements: its nonbulk differences (5-i,3-j) have gcd one except for i=2,j=0, when the gcd is 3 and d-2 is not divisible by 3 (d=1 mod 3). The bulk leaf has nonbulk gcd one. For P14 or P14unit, B=1, and the sole local condition not already possessing a unit is i=0,j=1, which reduces to gcd(A,d-2)=1. This is automatic for A=1. In P14, a(d) is odd, congruent to 1 mod 3, and 2a-x is 2 or -4. The gcd with even x therefore divides 4 and is odd, so is one.

N->P16 has shared third difference B_N-5, which is a unit for odd N and 6 for even N. In the latter case the first coordinate is odd and the second is 15-d, nonzero mod 3 since d=16 mod 30. P16->N has shared difference -4; if N is even the first coordinate is odd, and if N is odd the second is odd. P16->O has shared difference 1. P16->even E5 has shared difference -2 with odd first coordinate. These arguments use actual degrees.

For P14, write p=B_N in {4,6,11}. In N->P14 a common divisor divides a-p and d-8-p (the latter from summing and negating the final two coordinates). It therefore divides

    2(a-p)-(d-8-p) = (2a-x)+6-p.

For p=4 or 6 this is one of +/-2, +/-4, and a-p is odd. For p=11 it is -3 or -9, and d-19=1 mod 3. Thus there is no nontrivial common divisor. P14unit has no incoming backward direct edge at all. In P14/P14unit->N, the shared difference is -6, so test only 2 and 3. Parity is excluded by an odd first coordinate for even N and an odd second coordinate for odd N. Modulo 3 the first coordinate is -B_N since d=2, A=1, B=1 mod 3; if B_N=6 the second coordinate is 2-e mod 3, nonzero by the definition of odd N with B_N=6. P14/P14unit->O has shared difference -1; their edges to even E5 have shared difference -4 with odd first coordinate.

For all remaining non-leaf D->even E5 edges, B_c=1 or 3, A_c odd, so the shared difference B_c-5 is -4 or -2 and the first coordinate is odd. No direct comparison between two U hubs exists.

For D-star edges, a modified center with B_c=3 and any ordinary S or adaptive (1,1) leaf has shared difference 2, and odd first coordinate. A center with B_c=1 and a default J leaf has shared difference -2,-4 or -12; the first coordinate is odd. If the center is symbolic P14, its first coordinate is d-a-1-5=1 mod 3, excluding the remaining prime 3; otherwise the old S->J certificate applies (P14unit equals the S profile (1,1) for the actual comparison, although its degree need not satisfy the S selection rule: when d=14 mod 30, the same mod-3 calculation excludes 3). If the leaf uses the adaptive (j(d),1) repair, the center has A_c=B_c=1 as proved geometrically. The old gcd argument uses gcd(j(d),d-2)=gcd(j(d)-1,d-3)=1. It is valid at arbitrary even degrees: j=3 or 5 uses the selected nondivisibility and odd d-3; the large branches have x divisible by 30, odd j, 2j-x equal to 2 or 4, and 2(j-1)-(d-3) equal to 1 or 3, the latter with d-3 not divisible by 3. This proves both the local condition and center->leaf comparison. Such a leaf has B=1, so its direct edge to O or E5 is primitive (shared -1 or -4 and the appropriate parity). Default leaves with other neighbor N use the inherited S/N or J/N comparison; absent direct edges need no direct comparison. The T triangle, N/N, unchanged S/N and N/S, and N->O/E5 cases are inherited. These exhaust direct hub adjacencies by the star geometry.

The new [Lean kernel supplement](../sims/FullSix54.lean), exact blob 67560c757e182e0a170b135e714f1a429b26e4f7, independently proves the A14 parity/coprimality, P14 local and N comparisons, P14/J comparison, parity lemma, P16 local and N comparisons, exact S5 residue classes and resource inequality below. Fifteen named axiom reports PASS in Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. It is an arithmetic supplement, not an end-to-end formal graph proof.

## 4. Allocation with unbounded P14 quota

Old N uses L_f and its own reserved port for A, and L_g for odd N's B or the residual backward pool for even N's B. Old S,T and O use their ordinary L2 lists, as do E5 except B=13. For even E5, F=T_g=0, L_f=6, q<=1, all direct edges backward, and 6delta<=L_g<=C. Thus d=6+C+q+delta. B=13 requires d=2 mod 5, d differs from 1 mod 3, and even d>=18, so d>=32 (22 excluded). If C<=12 then d<=21, contradiction. Hence C>=13. All fixed direct markers are subtracted before filling the disjoint incidence lists; each quota is positive and each fixed count at most one.

Process **all nondeficient hubs first**, choosing N's backward ports from L_g before any T_f or flexible ones. In particular at most five T_f are used by any N hub, since B<=11 and L_g>=6. No E5 shares T_f with a symbolic P14's extra A ports: a P14's unique backward neighbor is N by definition.

For P16/P14unit the L2 lists suffice. For P14, B=1 uses L_g. Let t be the number of f-neighbors. Since there is exactly one g-neighbor, delta<=t+1 and q<=t, L_f>=6t. There is no own reservation as established above. The degree identity becomes d=L_f+T_g+C+q+delta, with C<=10. If L_f>=a(d), fill A there. Otherwise d=14 or d>=44. In the first case a=7, L_f=6 and the present forward direct edge already supplies a0=1. In the second case a<=d/2, L_f<a and 6t<=L_f, hence 12t<=d-2. The integer inequalities imply

    L_f+T_g >= d-11-2t >= a(d)+5.

For clarity, d>=44 gives 2t<=floor((d-2)/6), and a<=floor(d/2); the difference d-11-floor((d-2)/6)-floor(d/2) is at least 5 at d=44 and nondecreasing on even d thereafter. The exact inequality is also proved by Lean A14_capacity. After the unique N neighbor has chosen its B, at most five T_g at this hub have been used on the opposite endpoint. Thus enough unselected T_g remain for the extra A; use L_f first. Different P14 hubs have distinct physical T_g paths even if their N neighbor coincides, and none had its own A reservation.

Large leaf A quotas use L_f+T_g toward their deficient center, which uses only L2 ports toward that leaf (the modified center's possible T_g are toward its own unique backward neighbor, not its forward leaf). The inherited resource proof applies: q<=1, delta<=2, C<=10. A>6 occurs only for d>=26, so r=0, since r=1 forces L_f=6, T_g=0 and d<=20. Thus L_f+T_g>=d-13; J's 13 and the symbolic j(d)<=d-13 both fit. All smaller leaf A and all leaf B fit ordinary L2 lists. Blocked reservations can remain unused, without affecting the proof.

## 5. Physical realization

Every L2 between different bulks independently chooses either endpoint's bulk on its own first edge, so its degree-two pair is permitted at both hubs. Every L3 receives at most one shared-third switch: N and E5 allocations respect blocked reservations; the new P14 allocation avoids all previously used L3; large leaf repairs face centers which use no L3 toward them. Consequently its two boundary colors are distinct. All longer and returning paths have independent endpoint ports. For any fixed first-edge color the local arithmetic guarantees at least two allowed second-edge colors, and all three when the first is bulk. For L3, intersect the two lists and use distinct boundary colors. For L4 choose the two inward colors independently avoiding the opposite boundary colors. For L5 choose distinct inward colors and a middle color avoiding the two boundary colors. Insert two colors after the first two to extend a length-four or longer word by two: choose each inserted color different from its two distance-two neighbors (three colors suffice). Thus all lengths are covered. On pendant paths of length>=2 choose a safe second color and follow the distance-two rule to the leaf. The literal difference between consecutive interior degree-two vertices is the difference of two distinct color units; the last edge to a leaf is a unit. Direct leaves remain bulk except even N switches, covered by the inherited leaf arithmetic. Every hub count is exactly its selected quota, because allocation uses distinct physical incidences and exhausts the quotas. All actual edge types have been covered.

This gives a constructive proof on arbitrary finite expanded 2-trees in the statement. The graph operations are scans of hubs, pieces and ports, plus constant-state path reconstruction; process nondeficient then deficient hubs in two scans. No exponential search, matching oracle, or bound on d is required.

## 6. Diagnostics, strict improvement, and limits

[Literal constructor/checker](../sims/full_six54.py), blob 905fbc39195a03d36d6c0babe814fff9598dfdee, standard-library Python, seed 54120721, local PASS 3,234 graphs and 2,993,973 literal edges. Counts include 342 E5, 6 P14, 84 extra P14 L3 ports, 4 P14unit, 5 P16 and 18 adaptive leaf repairs; includes all root bundle multiplicities 6..11 and direct masks, targeted strict witnesses, and 1,500 mixed networks up to 1000 hubs. The checker recomputes literal count vectors and gcd on every actual edge. The new Lean and Python files were transferred with the exact locally tested Git blob hashes.

Strict improvement over the mixed-deficiency hypothesis: take a fan with u bulk 0, w bulk 1 and four common neighbors v1..v4 of bulk 2. L2 multiplicity uw=6, wvi=6 for each i, and uvi=(6,8,13,15). Direct edges uvi all present, wv1,wv2 present, and no uw direct. Add six private L2 arms at w. Then d_u=52, U even nondeficient, d_vi=(14,16,20,22); all vi are non-leaf D, with old B_S=(5,5,1,3). The old allowed marker set {1,3,5} is exhausted. Our two profile replacements give a literal partition; adding 30,60 or 90 length-three paths between w and v1 exercises symbolic large A and shared capacity without changing old residue classes. Two further strict targeted witnesses in the checker cover a modified center with a default J13 leaf, and an unreserved backward neighbor with a unit modified center and a large adaptive leaf.

The unrestricted six-L2 theorem replaces the earlier seven-path and conditional six-path statements for this class; their proofs and exact evidence remain supporting material. This is an author-level structural improvement; independent review and external novelty assessment are outstanding. The uniform-table cap obstructions remain unchanged; they are not lower bounds on graphs. The five-L2 density case and the full partial-2-tree simultaneous R<=3 problem remain open. No new original-problem count.
