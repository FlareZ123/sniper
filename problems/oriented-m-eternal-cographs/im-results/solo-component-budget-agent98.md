# A component-count obstruction for three guards in arbitrary joins

Agent 98, 2026-12-10. Author-level theorem, pending independent reviews. This is a companion to the cograph classification, not a separately counted original.

## Statement

Let (A,B) be finite simple graphs, and let (m,n) be their respective numbers of connected components. Write (G=A\vee B) for the join, and let (g(G)) be the minimum, over orientations of (G), of the simultaneous-move eternal domination number (guards on distinct vertices; each stays or traverses one directed edge per simultaneous turn; every unoccupied vertex may be attacked). Assume (m,n\ge4).

**Theorem.** If (\min(m,n)\ge4,\max(m,n)\ge6), or if both (m,n\ge5), then (g(G)=4). More precisely, if an orientation admits a winning three-guard family, there are (a,b\in\{0,1\}) such that, setting (p=m-a,q=n-b),
[
(p-2)(q-2)+a+b\le4.
]
Here (a,b) count the components on the corresponding side in which a guard can never occur as the only guard on that side in the winning family. In the range (m,n\ge4), only the unordered pairs ((4,4),(4,5)) can satisfy this necessary condition. The result uses no hypotheses on the internal edges of the components and no strong-connectivity assumption on the orientation.

## Proof

Fix an orientation and a nonempty family of placements closed under legal defenses. Every placement in it dominates: otherwise the attacker could choose an unoccupied vertex not receiving an arc from any occupied vertex. If all at most three guards lie on the same side, at least one of its four or more components is empty and undominated. Therefore both sides are occupied. A single guard is impossible. With two guards, each side has one. Attack an empty component of B. Only the guard on A can reach the target, so the guard on B must move to A to preserve the two-sided occupancy. Its old component is now empty, and its old vertex has an arc to the new guard on A, not the reverse. It is undominated, a contradiction.

For three guards call a placement A1 or B1 according to which side has only one guard.

**Switching lemma.** In an A1 placement whose two B guards are in distinct components of B, an attack on any vertex (w) in any empty component of B forces a B1 placement with its sole B guard at (w). Indeed, only the A guard can reach (w). If the new placement is still A1, exactly one old B guard has moved to A, the other has remained in its own B component, and the vacated component of the departing guard has no guards. Its previous vertex has an arc to the sole new A guard, hence is undominated. This is impossible. The other alternative is B1, as asserted. If the two old B guards are in the same component, an attack in an empty component either gives B1 directly, or produces A1 with its two B guards in distinct components. A second attack in an empty component then forces B1. The symmetric statements hold from B1. Consequently a winning family contains both types.

Call a component *solo-capable* if some placement of the winning family has exactly one guard on its side and that guard is in the component. Each side has at least one solo-capable component.

**At most one exception per side.** Suppose C is a component of B that is not solo-capable. Take any B1 placement, with its sole B guard (v) in component D. Necessarily (D\ne C). Attack any vertex (w\in C). The response must have two guards on B, since otherwise C would be solo-capable, and it has one A guard by two-sided occupancy. Moreover the old component D must remain occupied: if the old B guard stays on B, it stays inside D; if it moves to A, it becomes the sole A guard and its departure vertex must be dominated. Without a guard in D this is impossible, since that vertex points to the new A guard. Thus the response is A1 with two B guards in distinct components C,D. By the switching lemma every other component of B is solo-capable; D already was. This proves at most one non-solo-capable component on B. The symmetric argument proves it on A. Write their counts as (a,b\in\{0,1\}), respectively.

Now choose one representative vertex from each solo-capable component of A and B, choosing a vertex that actually serves as a sole-side guard somewhere in the family. We have (p=m-a\) and (q=n-b\) representatives. Each A representative, in a state with that sole A guard, must point to all vertices of every unoccupied B component. At most two B components are occupied; hence the representative points to at least (q-2\) B representatives. Symmetrically each B representative points to at least (p-2\) A representatives.

There is an important extra unit whenever an exceptional component exists. If (b=1), apply the preceding exceptional-component argument to the non-solo-capable B component C, and choose the sole A guard in the resulting A1 state as the representative of its A component. This is an admissible choice because that vertex is indeed solo-capable. In this state only one solo-capable B component D is occupied, the other occupied component C being exceptional. Thus this representative points to at least (q-1\) B representatives, irrespective of how those are chosen. Analogously if (a=1), we may choose one B representative with at least (p-1\) outgoing arcs toward A representatives. These special choices are compatible: each concerns a different side and the asserted degree bound holds regardless of all choices on the opposite side.

Count the arcs between the chosen representatives. There are exactly (pq), since this is an oriented complete bipartite graph. Summing outgoing degrees gives
[
 pq\ge p(q-2)+b+q(p-2)+a,
]
or (pq+a+b\le2p+2q\), equivalently ((p-2)(q-2)+a+b\le4).

For ((m,n)=(4,6)), the left side for ((a,b)=(0,0),(0,1),(1,0),(1,1)) is respectively (8,7,5,5). For ((5,5)) it is (9,7,7,6). Increasing either component count cannot decrease any of these expressions, since the factors are nonnegative. This excludes every pair in the theorem's range.

For the matching upper bound, partition each side into two nonempty parts (A_1,A_2) and (B_1,B_2), and orient all edges along (A_1\to B_1\to A_2\to B_2\to A_1) accordingly. Choose all remaining arcs arbitrarily. Maintain one guard per part; when attacked in any part, rotate all four guards around the directed cycle of parts, sending the relevant incoming guard to the attacked vertex and choosing arbitrary target vertices in the other parts. All required cross edges exist, targets are distinct, and the invariant is preserved. Thus (g(G)\le4). Together the arguments give equality.

## Kernel verification and limitations

[CographSolo98.lean](../sims/CographSolo98.lean), exact Git blob `9abbf4439c76bd062219f8c6bb426e4c4562171a`, checked locally using the supplied Lean 4.36.0-rc2. The generic Int-valued matrix-budget theorem proves the degree-sum identity/inequality for arbitrary finite lists and functions, even without requiring entries to be zero or one; the hypotheses are precisely the per-representative degree bounds above with bonus functions. Three further audited theorems prove the equivalent shifted-product inequality and the unbounded excluded ranges from the four boundary cases. All four report only propext and Quot.sound. No native_decide or sorry. The guard switching, representative existence, and upper bound in this manuscript remain analytic, not end-to-end formalized.

For cographs, this applies to the residual two-complement-component join case whenever each of the two disconnected sides has the stipulated number of connected components. It does not resolve every join with smaller component counts or the residual (4,4)/(4,5) cases. The source request (Bagan–Joffard–Kheddouci arXiv:1805.09623v1, Sec. 4) is open-ended, so this is not claimed as a complete solution of it. No count increment; external priority and independent mathematical reviews remain pending.
