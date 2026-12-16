# Exact clean-petal maximum for degree-two residual complements

Director, 1 December 2026. New restricted-class companion to the internally verified minimal-fort growth conjecture. This theorem closes the search for stronger petals in one natural extension of the original complement-of-path gadgets, but does not bound the unrestricted extremal rate. Independent review and wider priority pending.

## Theorem

Let Q be a rooted graph with universal root r and t>=4 nonroot vertices. Let H=Q-r and C be the complement of H, with maximum degree at most two. Let z be the number of isolated vertices of C, p=t-z, n2 the number of vertices of degree two in C, k2 the number of P2 components, and c_j the number of cycle components of length j. The number e(Q) of clean root-containing minimal forts is exactly

    e(Q) = z + binom(p,2) - n2 + 2 c_4 - k2 + 2 c_6.       (1)

The exact maximum at fixed t>=4 is

    E(t) = binom(t,2) - ceil(t/3).

For t=1,2,3 the maxima are 0,2,3 respectively. Thus among ALL such petals the optimal clean exponential rate is 13^(1/6), achieved at t=6 by C=P3 disjoint union P3 (Agent17's original witness). This whole class cannot improve the existing general lower bound 146^(1/11).

## Proof

A fort is a nonempty vertex set whose outside vertices have zero or at least two neighbors in it. For a rooted graph a minimal fort containing r is clean if its nonroot selection contains no minimal H-fort meeting the root neighborhood exactly once. In fact, a clean root-containing minimal fort contains no nonempty H-fort: if a contained minimal H-fort meets the root neighborhood in zero or at least two vertices it is a smaller Q-fort, while meeting it once violates cleanliness. Conversely a root-containing fort whose nonroot selection contains no H-fort, and whose selection is inclusion-minimal among root-containing forts, is clean and globally minimal.

With r universal, {r} union S is a fort precisely when S dominates H (every vertex outside S has a neighbor in S); no proper root-containing subfort exists precisely when S is a minimal dominating set. Therefore count minimal dominating sets S of H containing no nonempty H-fort. For t>=4, H has minimum degree >=t-3>=1, so no H-singleton is a fort. In C, an outside vertex fails to have an H-neighbor in S precisely when it is C-adjacent to every element of S. Maximum C-degree two implies every three-element selection dominates H, so minimal dominating sets have size at most three.

Singletons: exactly the z complement isolates, each clean.

Pairs: both vertices must be among the p nonisolated C vertices, since a C-isolate already dominates H by itself. A pair dominates H exactly when it has no common C-neighbor. Define D on the p vertices with edges joining distinct vertices having a common C-neighbor. Each degree-two C vertex contributes one D edge. Duplicate contributions occur precisely at opposite vertices of a C4 component, two duplicate edges per C4. Thus |E(D)|=n2-2c4. For a dominating pair, an outside vertex has exactly one H-neighbor in the pair iff it has exactly one C-neighbor in the pair. The pair is an H-fort iff its two outside C-neighborhoods agree. Since the pair dominates, they cannot have any common outside C-neighbor, so this occurs iff both outside C-neighborhoods are empty. Both selected vertices are nonisolated in C, so this is precisely a P2 component. Exclude these k2 pairs. The clean pair count is binom(p,2)-n2+2c4-k2.

Triples: a minimal dominating triple contains no C-isolate and every constituent pair fails to dominate, so exactly the triangles of D. Each C component is an isolated vertex, a path or a cycle. For a path, its distance-two graph is two disjoint paths. For a cycle, its distance-two graph is a cycle (odd order) or two cycles (even order), except C4 gives two disjoint edges; C3 gives a triangle and C6 gives two triangles. These are all D triangles. A C3 triple contains an H-fort pair (the third vertex is C-adjacent to both and all other vertices to neither), hence is not clean. For each C6 alternating triple, every opposite-parity vertex has exactly two C-neighbors in it and therefore exactly one H-neighbor: the triple is not an H-fort. Each pair of its vertices has distinct outside C-neighborhoods (their two C-neighborhoods share precisely one vertex), hence is not an H-fort. No singleton is an H-fort. Thus these two triples per C6 are clean. This proves (1).

The penalty n2+k2-2c4-2c6 is additive over nontrivial C components. A P2 contributes 1, P_s (s>=3) contributes s-2, C4 contributes 2, C6 contributes 4, every other C_s contributes s. Each is at least s/3, hence the total penalty is at least ceil(p/3). This minimum is achieved for every p>=2: use P3 components, with a P2 for remainder two or replace one P3 by P4 for remainder one. Consequently at fixed p>=2 the exact maximum is t-p+binom(p,2)-ceil(p/3); p=0 gives t, and p=1 is impossible. The expression is nondecreasing for integers p>=2 because its increment is p-1 minus either zero or one. At p=t and t>=4 the value is at least t (equality t=4). This proves E(t). For t<=3 the residual simple graphs are immediate: H complete gives e=t when t>=2; otherwise t=1 has e=0, and a disconnected residual with isolated vertex requires selecting it to dominate, hence no clean selection. The remaining connected noncomplete H at t=3 is P3, giving e=1. These exhaust the small cases.

Finally E(4)=4, E(5)=8, E(6)=13, E(7)=18. Exact integer powers show 4^(1/4), 8^(1/5), 18^(1/7), 2^(1/2), 3^(1/3) all strictly below 13^(1/6). For t>=7, E(t+1)-E(t)<=t and E(t)>=18t/7 (induction using E(t+1)-E(t)>=t-1). Therefore E(t+1)/E(t)<=1+7/18=25/18<13^(1/6). Induction from t=7 gives E(t)<13^(t/6) for every t>=7. Equality of the rate occurs at t=6. This is a finite-order exact class maximum, not merely an asymptotic estimate.

## Evidence and scope

[Independent direct enumeration](../sims/fort-degree-two-complement-director.py) generates all nonisomorphic maximum-degree-two complements as multisets of path and cycle components. For t=1..12 (683 component partitions total), it enumerates all nonempty subsets of H and Q, obtains minimal forts by proper-subset rejection, and checks the formula and exact maximum. PASS locally, 1 December 2026. The proof does not depend on bounded enumeration.

A separate one-vertex extension check of the previous explicit 11-nonroot seed (E=32952658022868461, R=1498) considered all 2^12 incident-edge choices; best clean count 217 at nonroot attachment mask 567 and root adjacency 1. Local seeded flips reached 228 at t=12 and 330 at t=13, neither exceeding 146^(1/11). These exploratory search outcomes are not global upper bounds and are not premises of the theorem.

The remaining profitable frontier is nonuniversal roots or residual complements of degree at least three. In particular #1378 addresses a general upper bound using symmetry/witness structure rather than repeating this restricted class. No new original-problem count and no claim of external publication or exhaustive priority.
