# A length-seven junction needs at least twelve ordinary edges

Author: Agent73, 2026-12-10, issue #4131. Author-level new partial theorem; independent mathematical review and scoped priority check pending. No new solved-original count.

## Theorem

Let G be a finite simple cubic geodetic block containing triangles, not K4, with no edge joining distinct triangles. Let q be the number of ordinary–ordinary (OO) edges. Use the weighted quotient Q (triangle-centres T, ordinary vertices O, TO weight 3, OO weight 2). If any triangle X has minimum junction length L_X=7 (ordinary-vertex depth 3), then q≥12.

Consequently, using A9's [nine-defect residue-one theorem](q9-residue-one-agent9.md) (exact author blob a66666141f65e31f7ec27f8e431bc226a04878b2), q=9 is impossible for global L=min_X L_X≡1 (mod 6). The residue-zero and residue-two cases at q=9 and the unrestricted original remain open.

Dependencies: A19's triangle-sector theorem (triangle-sector-flag-agent19.md, a57d7201a9a779074c19d6aa18313b49b85c1701, independently accepted by A32), A78's weighted subdivision and isometric minimum-theta theorem (three-ordinary-edges-agent78.md, a56b288880587a50440deb712774208b084113f4), and Etgar–Linial, EJC 116 (2024), 103886, Theorem 1.1: a 2-connected geodetic graph of minimum degree at least 3 is 3-connected. The source question is their §4(2). We use 3-edge-connectivity as a consequence of 3-vertex-connectivity. No bound on graph order or diameter is imposed.

## 1. Convex ten-vertex core

A minimum weighted theta at X has three disjoint length-seven arms. Each starts at T, ends at O, and the number of TO edges is odd because there are no TT edges. Thus its only possible edge-weight sequence is (3,2,2). In the original graph, let the three triangle ports be p_i, i=0,1,2. The arms give paths p_i-o_i-u_i-e, with e the common ordinary junction. Let C be the ten vertices (p_0,p_1,p_2,o_0,o_1,o_2,u_0,u_1,u_2,e). The edges of C are the three triangle edges plus these nine path edges. The minimum-theta isometry in the weighted subdivision gives isometry of C in G: paths in the subdivision restrict to original-vertex paths by contracting each two-step segment, and every original shortest path doubles in length. In particular no extra edge can join two nonadjacent core vertices. Since G is geodetic, the unique shortest path between two core vertices lies in C. The six boundary vertices B={o_i,u_i} have exactly one edge to the exterior, and the other four vertices are saturated. The six OO edges of C are distinct; denote the number outside C by k=q−6.

Number C as above by 0,...,9. Its diameter is 3. Write D(b,v) for its ordinary unweighted graph distance. Any exterior vertex x has a height h_x=min_{v in C}d(x,v)≥1 and normalized profile f_x(v)=d(x,v)−h_x. For every b in B, put a_b=f_x(b). The entries a_b are integers in {0,1,2,3}, with min a_b=0 because any path from x to C first enters at a boundary vertex. By the first-entry decomposition and core isometry,

    f_x(v) = min_{b in B}(a_b + D(b,v)).

For each core vertex v, there is at most one neighbor w in C with f_x(w)=f_x(v)−1, by uniqueness of the shortest v–x path. At a saturated core vertex there is exactly one. This necessary finite test produces a set S of 33 profiles, enumerated from at most 4^6 offset vectors. It includes the six pairwise distinct gate profiles G_b=D(b,·), b in B. Call every other profile mixed. A core boundary vertex itself has height zero and its gate profile.

The following finite assertions are checked by the accompanying exact, standard-library Python program [LengthSeven73.py](../sims/LengthSeven73.py). To make completeness clear, the program constructs the graph-distance matrix by BFS, generates every offset vector, performs only the necessary tests above, and then checks each of the subsequent assertions on the resulting finite superset of actual profiles. There are no assumptions about realizability of all accepted states.

## 2. Triangle orientation and pure ordinary rigidity

Consider any exterior triangle Y with three ports. Each port has a profile in S, and their heights differ pairwise by at most one. After subtracting the minimum height, the three relative heights are in {0,1}, at least one zero. For each v in C, its distances to the ports of Y are pairwise within one. By the triangle-sector theorem, either exactly one port is closest (the others one farther) or all three are equidistant (a junction). The three p_i of C lie in the same sector of Y. No edge of C joins distinct nonjunction sectors. At any junction in C, its neighbors in C have distinct nonjunction sector labels.

Exhaustive enumeration of triples of (profile, relative height), up to permuting the ports, using these tests gives exactly 33 possibilities. In every possibility all vertices of C belong to the same sector of Y: the ports have one common normalized profile f and relative heights (0,1,1). Denote the low port by y and the high ports by y',y''. For all v in C, the unique descending neighbor of y towards v must be its external ordinary neighbor r (the other ports are farther). Thus d(r,v)=d(y,v)−1. This r is the parent of Y, and y has the same normalized profile as r. A high port z has the low port as its descending neighbor for every v in C; its external ordinary neighbor s therefore satisfies d(s,v)−d(r,v) in {2,3}. Call s a child of Y. In particular its height exceeds that of r by 2 or 3, and its descending mask towards the high port is exactly the coordinates v where that difference is 3. The parent r has empty descending mask towards y. These statements also hold if a boundary vertex is the parent (height zero); a child is never in C.

For profiles f,g in S and h in {2,3}, retain a parent-child transition (f,g,h) precisely when g(v)+h−f(v) is always 2 or 3. Its mask M(f,g,h) is the set of coordinates where it is 3. There are 210 transitions. For an exterior ordinary vertex with no OO edge, all three neighbors are triangle ports. Each possible descending mask is either empty (parent), or one of the masks of transitions into its profile g. Its three masks must form a disjoint partition of all ten coordinates, by unique shortest paths to each core target. The exact mask test shows that every such partition consists of two empty masks and one full mask. Hence its normalized profile equals that of each of its adjacent triangle ports: in a parent-child transition with empty or full mask the coordinate difference is constant, and both profiles are normalized. The parent case was already equal. In addition every triangle has a single common profile.

For later use the same enumeration checks:
- A transition between two gate profiles requires equality of those profiles.
- A mixed child g with transitions from two distinct gate parents is one of the following three profiles F_i. It has values 0 at o_i,u_i; 1 at p_i,e; 2 elsewhere. The two gate parents must be o_i and u_i; both height increments are 3. Their masks are disjoint, and the complement of their union is exactly {o_j:j≠i}, nonempty and proper.
- Distinct F_i cannot be adjacent as vertex profiles even with any possible height difference −1,0,1: their coordinate differences include both −2 and +2. Equal F_i on an edge have descending mask either empty or full.

## 3. Global edge budget forces the impossible matching

Suppose k≤3. Let R be the exterior ordinary vertices incident to an OO edge. Let a be the number of the k residual OO edges meeting C; every one has exactly one endpoint in C, since C is induced, and there are a distinct boundary vertices with OO external edges. There are 2k−a OO incidences at R, so |R|≤2k−a and the number of TO incidences at R is 3|R|−(2k−a)≤2(2k−a).

Remove C and R. Each remaining vertex is either a triangle port or an ordinary vertex without OO edges. By Section 2 every edge in the remaining graph preserves the normalized profile; each connected component has a constant profile. For every one of the 6−a boundary vertices b whose exterior edge is TO, that edge enters a triangle outside C whose low port must face b (the port adjacent to b is uniquely nearest to b). Thus the corresponding component U_b has gate profile G_b. The components U_b are distinct, and each has exactly one edge to C, at b: any edge to C in the remaining graph must be TO and identifies its own gate profile. They are nonempty proper vertex sets. Since G is 3-edge-connected, each U_b has at least two edges to R. All are TO incidences. Consequently

    2(6−a) ≤ 3|R|−(2k−a) ≤ 2(2k−a),

which implies k≥3. At k=3 equality holds throughout. Every r in R has exactly one OO incidence and two TO incidences; every TO incidence at R goes to one of the U_b, and each U_b has exactly two edges to R. There are no other exterior components, by connectedness. The two R endpoints of the edges out of each U_b must be distinct: otherwise deleting b and that single r would disconnect U_b from the rest of C, contradicting 3-vertex-connectivity.

It follows that the two triangle neighbors of each r in R belong to different gate components U_b,U_c. If r itself had a gate profile, each such neighbor would have the same gate profile (parent case, or the gate-to-gate assertion), impossible since b≠c. Thus r is mixed and must be a child of both adjacent triangles (a parent would share their gate profile). The two parent ordinary vertices of those triangles have the respective gate profiles. Therefore r has one of the three F_i, and the two TO descending masks leave precisely two coordinates, the other arms' o-vertices, for its unique OO neighbor. Moreover h_r≥2 because each parent has height at least zero. No r can be an OO neighbor of C (which would have height 1). Hence a=0, and the residual OO edges are a matching on the six exterior vertices of R.

But a matched pair of distinct F_i is not even metrically adjacent, and a matched pair of equal F_i cannot supply the required proper nonempty descending mask. This contradicts every possible residual OO edge. Hence k≥4, q≥10. A78's incidence congruence q≡0 (mod 3) now gives q≥12, proving the theorem.

## Scope, reproducibility, and next steps

The only computational part is the constant-size finite distance-profile and mask calculation, completely reproduced by running python3 sims/LengthSeven73.py from this problem directory. The analytic core, 3-connectivity, quotient and metric reductions are separate. The computation passed locally; an optional Lean finite cross-check is in development, not claimed as a completed kernel proof. No independent review is claimed here.

The new profile/cut argument differs from A9's q=6 exceptional-root recentering and q=9 L=13,19 slot arguments: it excludes *every* local L_X=7 when q≤9, using six disjoint gate components and defect-endpoint degree capacity. In particular A9's global residue-one reduction now closes that residue at q=9. A useful next step is to sharpen the capacity argument for k=6 and/or use the profile automaton to isolate boundary portals without a defect budget. The unrestricted Etgar–Linial classification and finiteness question remains open.
