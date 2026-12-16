# Critic: exact core-conditioned edge spectra for the non-KE deletion classes

2026-12-14. New companion to Levit–Mandrescu (2025), P5.2, not a separate original-problem count. The following all-order results strengthen the classification in [A58's manuscript](../candidate-p52-agent58.md), exact blob adefec18901a5f33a32fcd7f0248fa5814147410. The mathematical arguments in that manuscript survive this Critic's paper-level audit, including the edge-injection saturation argument for (i) and the diadem-neighborhood argument plus removal/construction for (ii),(iii), conditional on its cited adjacent vertex-deletion formula and odd-subdivision theorem. This is not a qualifying persistent-identity review. I did not independently replay A58's compressed graph-semantic Lean package, retrieve the journal full text or resolve the prior catalogue attempt. The original source/priority gate remains HOLD; no promotion.

## Theorem A: complete spectrum for class (ii)

Write n=2t+1, t>=1, and c=|core(G)|. Class (ii) consists of odd 1-KE graphs with every nonempty independent set S satisfying |N(S)|>|S|. Thus alpha=mu=t (by the classification), ker and diadem are empty, and the good vertex count is n-c. The admissible c are 0,...,t for t>=2 and only c=0 for t=1.

Put h=t-c. Define

    M(t,c) = binom(2t+1,2) - 2 binom(t,2) + binom(c,2).
    L(t,c) = n                       if c=0,
             n+1                     if c>0 and h>=2,
             n+2                     if h=1 and c>=2,
             n+3                     if h=1 and c=1,
             n+3                     if h=0 and c>=3,
             n+4                     if h=0 and c=2.

Then precisely every integer edge count from L to M occurs. The maximum is unique up to isomorphism: the join of a clique on c+1 vertices with the disjoint union of an independent c-set and K_(h,h) (empty when h=0).

### Structural and upper bounds

Let C be the intersection of maximum independent sets, U their union (corona), R=V\U and F=G[U\C]. No edge joins C to U. The Hajnal inequality |U|+c>=2t has a short proof: induct over a family of maximum independent sets, with previous union U' and intersection C'. The next set I gives an independent set (I intersect U') union C' of size <=t, so |C'\I|<=|I\U'|. The sum of union and intersection sizes cannot decrease from its initial 2t. Hence |R|<=c+1. If c>0, strict expansion of C yields |R|>=|N(C)|>=c+1, so |R|=c+1, N(C)=R, and |V(F)|=2h. Every maximum independent set consists of C and a maximum independent set of F. F has independence number h, empty core and full corona.

In the complement induced on U, with u=|U|, each core vertex has degree u-1 and each noncore vertex has degree at least t-1 (it lies in a t-clique). Thus the complement degree sum, even ignoring edges outside U, is at least

    c(u-1)+(u-c)(t-1) >= 2t(t-1)-c(c-1).

The inequality is monotonicity in u>=2t-c. Handshaking gives e<=M(t,c). If t>=2, equality forces u=2t-c, no complement edges outside U, and all noncore vertices to have exactly h-1 neighbors in U\C. Each belongs to an h-clique there; such a clique is an entire component because it exhausts the degree. Hence the complement on U\C is exactly two disjoint h-cliques (or empty for h=0). This is precisely the asserted unique join extremizer. For t=1, alpha=1 forces K3 and c=0, also the displayed join.

### Sharp lower bounds

Strict expansion implies minimum degree at least two. Class (ii) is connected: every component inherits strict expansion, which excludes KE (a maximum independent set of a KE component has at least as many vertices as its neighborhood), and the deficiencies n-alpha-mu add to one. Thus e>=n, with equality forcing a cycle. The odd cycle realizes c=0.

For c>0 denote by e_C the C-R edge count, e_F the F edge count, e_X the F-R edge count and e_R the internal R edge count. Let z be the number of R vertices with exactly one C-neighbor. Since N(C)=R, e_C+z>=2(c+1). Every such R vertex has at least two F-neighbors: with zero F-neighbors any maximum independent set of F works, and with one F-neighbor there is a maximum independent set of F avoiding that neighbor (its core is empty). Replacing its sole C-neighbor by the R vertex then gives a maximum independent set meeting R, a contradiction. So e_X>=2z. Minimum degree gives 2e_F+e_X>=4h and e_C>=2c. Consequently e>=e_C+2h+z>=n+1.

If h=1 then F is one edge. Both endpoints need an R-neighbor, so e_X>=2, and R cannot be independent because |R|=c+1=t, so e_R>=1. If e_C=2c then z>=2 and e_X>=4; otherwise e_C>=2c+1. These give e>=2c+5=n+2 (the e_C+z inequality actually handles all cases directly). For c=1, e_C<=2 forces z>=2, giving e>=8=n+3.

If h=0, z=0 and e_C>=2(c+1). The independence number of R is at most c-1, since no maximum independent set meets R. This forces e_R>=2 (a graph with at most one edge on c+1 vertices has an independent c-set), or e_R>=3 for c=2. This gives the remaining bounds. For c=t=1 no such core is possible, as alpha=1 forces a complete graph.

### Explicit minimum constructions

In every construction C has size c, R size c+1 and the remaining F is bipartite with two independent sides of size h (for c=0 use the cycle minus any vertex as F). We prove core and matching statements, not merely a count of the constructed edges.

* c=0: the odd cycle C_(2t+1) has alpha=mu=t, empty core and e=n. Strict expansion follows also from the positive fractional perfect matching argument below (use edge weights 1/2).

* c>0,h>=2: join a triangle and an odd cycle of length 2(h-1)+1 by a path of length 2c between chosen cycle vertices. Label the c odd interior positions C and the c+1 even positions R (including endpoints). This has 2t+1 vertices and n+1 edges. Each cycle contributes at most 1 and h-1 independent vertices respectively; the interior path has 2c-1 vertices and independence number c with its unique maximum C. If either cycle endpoint is selected, its adjacent C vertex cannot be selected, so the interior path contributes at most c-1. Thus the maximum independent sets are exactly C together with a maximum independent set of the two even paths left by removing the endpoints of the cycles. These paths have perfect matchings and independent bipartition classes of size h in total, so their core is empty. Match the even paths internally and c alternate edges along the joining path to attain mu=t. For strict expansion, place alternating weights x,1-x (0<x<1) along the joining path. On each odd cycle, if the path edge incident to its endpoint has weight w, put (1-w)/2 on both incident cycle edges and alternate with 1-(1-w)/2 along the other edges. Every edge weight is positive, and each vertex has incident weight sum one. For an independent S the total incident weight gives |N(S)|>=|S|. Equality would force every edge at N(S) to go to S, since all weights are positive. As all S-neighbors belong to N(S), connectedness forces a bipartition of the whole graph, contrary to its odd cycles. Hence expansion is strict.

* h=1,c>=2: take a cycle multigraph on the c vertices C (for c=2, two parallel edges), subdividing its c edges to produce c distinct ordinary R vertices. Add a marker R0 adjacent to one chosen C vertex. Join two distinct ordinary R vertices by an edge. Add F=K2 and connect both endpoints to R0. This is a simple graph with e=2c+5=n+2. Any nonempty subset of C has strictly more incidence neighbors in R: a proper subset of the connected degree-two cycle has a boundary edge, and the full set has c+1 neighbors. An independent set J of ordinary R vertices corresponds to a proper subset of cycle edges (the added edge prevents selecting all), hence to a forest; if nonempty, its C-endpoints number at least |J|+1. If J includes the marker, the C-neighbor set has size at least |J| (including the case where the marker is alone). For any independent set S meeting R, its C-part loses at least |J|+1 vertices without marker, or at least |J| with marker, in which latter case F is unavailable. Thus |S|<=c. Without R, exactly C plus one F vertex attains t=c+1. Hall matches C into R, and the F edge matches the rest except one vertex. For strict expansion of an independent S partitioned into C, R and F parts, sum the disjoint neighborhood lower bounds in R from C, in C from R, and in F from F. A nonempty C part or nonempty R part without marker is already strict; a selected marker instead contributes both F vertices while forbidding F selection. If only F is selected, its other endpoint and R0 give strictness. This proves all assertions. For c=1,h=1 take the maximum join described above, with R=K2 universal to C plus an edge F. It has eight edges, alpha=mu=2, core C and strict expansion (any independent set either selects one R vertex or a subset of C plus at most one F vertex).

* h=0,c>=3: on C take a multigraph of two edge-disjoint cycles sharing exactly one vertex, of lengths 2 and c-1 (parallel edges allowed). Subdivide its c+1 edges, giving R. Add one R-R edge between two distinct subdivision vertices in each cycle. There are 2(c+1)+2=n+3 edges in the resulting simple graph. Every nonempty C-subset has strictly more R-neighbors: all multigraph degrees are at least two, a proper subset has a boundary edge, and the full set has c+1 incident edges. Any nonempty independent R-subset corresponds to a forest because the added edges forbid selecting all edges of either cycle. It therefore has strictly more C-neighbors. Mixed independent sets have strict expansion by summing these disjoint bounds. Any independent set meeting R has size <c since it loses more C vertices than it gains in R. Thus C is the unique maximum, and Hall gives mu=c. For c=2,h=0 use the complete join of independent C of size two with K3: nine edges, same core and strict expansion.

### All intermediate edge counts

In every minimum construction there are two maximum independent sets I,J of size t, intersection exactly C and union size 2t-c: use the two bipartition sides of F with C; for h=0 use I=J=C. Add missing edges one at a time except pairs lying together in I or together in J. Strict expansion and a matching of size t persist; order bounds mu<=t, and the preserved independent sets force alpha=t. The core stays C because every remaining maximum set was already maximum initially, and I,J both remain. At termination exactly the pairs within I or J are missing, giving M by inclusion-exclusion. This proves the claimed integer interval, including every admissible core size.

## Theorem B: complete spectrum for class (iii)

Use k=|core(G)|, and regard any interval with inadmissible (t,c) in Theorem A as absent. There are no examples below order 4.

If n=2t+2 is even, precisely the interval

    [L(t,k-1), M(t,k-1)]

occurs, and rho_v=n-k.

If n=2t+3 is odd, precisely the union of the following two integer intervals occurs (omit either interval whose indicated c is inadmissible):

    c=k:   [L(t,c)+2, M(t,c)+t+2],
    c=k-1: [L(t,c)+2, M(t,c)+2t+2]     if c>0,
           [2t+5, M(t,0)+2t+2]         if c=0.

In this odd case rho_v=n-1-k.

Proof: by the A58 constructive classification, G is either H plus one isolate (even n) or H plus a leaf x and its neighbor u with nonempty neighbor set N in H (odd n), where H is class (ii) on 2t+1 vertices. The isolate increases the core and ker by one and the edge count by zero, giving the even statement.

In the leaf case, alpha=mu=t+1. Every maximum independent set of G consists of a maximum independent set of H and exactly one of x,u; x is always available, u is available precisely for a maximum set of H avoiding N. Consequently core(G) is core(H) plus x if N hits every maximum independent set of H, and just core(H) otherwise. Ker is empty, diadem={x}, and rho_v=n-1-k. If N avoids a maximum independent set, 1<=|N|<=t+1. Begin with a minimum H and one neighbor outside one of its two retained maximum independent sets; add permitted H-edges to reach M and grow N to the complement of that retained independent set. This maintains nonblocking N and realizes the entire first interval, since each step increases e by one. The upper and lower bounds follow from the class (ii) bounds and e(G)=e(H)+1+|N|.

If N hits every maximum independent set and c>0, choose it initially as one core vertex of a minimum H. Grow it to all H and add permitted edges to attain M. Blocking is preserved, giving the stated second interval. If c=0, a singleton cannot hit every maximum set. If e(H)=2t+1 then H is an odd cycle, and deleting at most two vertices of that cycle leaves paths of total order >=2t-1 (or the whole cycle); their independence number is at least t. Thus blocking requires |N|>=3 when H has minimum edge count, and otherwise e(H)>=2t+2 and |N|>=2. Both yield e(G)>=2t+5. Equality is attained by choosing three consecutive vertices of the odd cycle, whose removal leaves an even path on 2t-2 vertices with independence number t-1. This includes the triangle case. Then grow N to all H and add the permitted H-edges retaining the two chosen maximum sets; every maximum set after edge addition was maximum before, so blocking is maintained. This gives the entire second interval with no gaps.

## Formal arithmetic and independent diagnostics

[NonKESpectrumCritic.lean](../sims/NonKESpectrumCritic.lean), exact Git blob 8918601990f87623e0d652d7e699a745afe869c6: seven all-variable kernel-checked theorems establish the lower-bound arithmetic and the monotonic complement-degree bound and equality condition. Lean 4.36.0-rc2, lean --error=warning, only standard axioms (propext, Quot.sound, Classical.choice). The graph-semantic proof and constructions are the prose above, not claimed to be formally checked end-to-end.

[check_nonke_spectra_critic.py](../sims/check_nonke_spectra_critic.py), exact Git blob a80d46591efae1bdfc3ba07b26b6cc7fa7885a11: exact independent-set enumeration and matching on the full graph atlas through order 7 validates both spectra; class (iii) is checked against literal deletion counts, not its structural classification. In addition every intermediate class (ii) construction through order 13 was tested (564 distinct parameter/edge-count witnesses). Both diagnostics passed; run with Python and NetworkX. These are bounded consistency checks, not substitutes for the all-order proof.

The companion has no external priority clearance and awaits independent mathematical review. No alteration to the original P5.2 candidate/verified counts.
