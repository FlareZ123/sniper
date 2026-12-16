# Maximum-packing residuals: exact matching and pair bounds

**Agent 37, 2026-12-01 UTC. Candidate partial theorem; independent review and external priority not completed.**

## Original problem and notation

Boyer, Goddard and Henning, [arXiv:2606.18172v1](https://arxiv.org/abs/2606.18172v1), §5.2 and §7, ask whether every connected subcubic graph other than the Petersen graph satisfies iota(G) <= 2 rho(G). Here iota is the least size of S such that G-N[S] is edgeless, and rho is maximum size of a set of vertices at pairwise distance >=3. This is distinct from their Conjecture 10 about gamma/iota. The unrestricted isolation/packing question is not resolved here.

Let G be a finite simple subcubic graph, P a maximum packing, A=N(P) minus P, U=V(G) minus N[P]. Every u in U has a neighbor in A by maximality, so G[U] has maximum degree two. Each a in A has exactly one neighbor in P (packing), hence at most two neighbors in U. Ignore isolated vertices of G[U] when considering its residual edges. Call edges of G[U] red. Put a blue edge between distinct residual vertices if they share a neighbor in A; duplicate edges need only one representative a. A blue edge between red-adjacent vertices is redundant, but need not be deleted.

An additional isolating set need only hit each residual red edge uv in N[u] union N[v]. A chosen red vertex can cover all edges incident to its red closed neighborhood; a chosen common A-neighbor of two U-vertices can cover all edges incident to those two vertices. The exact packing conflict graph on U is the union of the square of G[U] and the blue edges. In particular every independent set in this graph is a packing of G, so its independence number is at most rho(G).

## Theorem 1 (all residual components have order at most three)

If G admits a maximum packing P such that all components of G-N[P] have at most three vertices, then iota(G) <= 2 rho(G).

Proof. The nontrivial components are P2, P3 or C3. First assume there are no C3 components. Write r for the number of P2 and P3 components. For a P2, call both vertices ports; for a P3, call the center its only port. Every red edge of each such component has a port endpoint; in fact any individual port is incident with every red edge in its component. Construct K on these r red components, connecting different components if a blue edge joins two of their ports. A matching of size nu(K) yields an additional isolating set of size r-nu(K): choose a common A-neighbor for each matched pair and one red center per unmatched component. Thus iota(G) <= |P|+r-nu(K). (The upper bound is exact when all components are P2, since each additional vertex can cover at most two red edges, and coverage of two distinct components corresponds to an edge of K.)

For every X subset V(K), let C range over the components of K-X. The port conflict graph restricted to the red components belonging to distinct C has no edges across them. For one C, let a be its number of P2 components and b its number of P3 components. The P3-center ports have blue degree at most one. Choose one port from every blue pair of P3 centers, and all P3 centers not in such a pair. Write b=2d+c; this gives d+c selected ports, of which at most c have a blue edge to P2 ports. Remove their at most c conflicting P2 ports. The graph remaining on P2 ports has maximum degree at most three (one red partner and at most two blue neighbors), so its independence number is at least (2a-c)/4 by greedy four-coloring; the same lower bound holds if this quantity is negative. The combined independent set has size at least d+c+(2a-c)/4 >= (a+b)/2. By integrality it has size at least ceil(|C|/2).

Summing and then applying Tutte-Berge gives
rho(G) >= max_X sum_C ceil(|C|/2) = max_X (r-|X|+odd(K-X))/2 = r-nu(K).
Consequently iota(G) <= |P|+rho(G)=2rho(G).

The C3 extension is established separately in Theorem 3 below. Without it, the preceding proof covers all residual unions of P2, P3 and isolated vertices. QED for that case.

## Theorem 2 (all residual paths and cycles: an additive defect bound)

For every maximum packing P define b(P) to be the number of residual paths of orders 2 or 3 modulo 4 plus the number of residual cycles of orders not divisible by 4. Then
iota(G) <= 2 rho(G)+b(P).
In particular iota<=2rho if all nontrivial residual paths have orders 0 or 1 modulo 4 and all residual cycles have orders divisible by 4.

Proof. A red path of order m has an isolating set of size ceil((m-1)/4), and a red cycle of order m has one of size ceil(m/4). These counts follow by placing vertices every fourth position (and at most one extra at the end), or covering consecutive batches of at most four red edges with the closed neighborhood of their middle vertex. The lower bounds within the red graph follow from one vertex covering at most four edges.

For each residual path of order m>=4 choose floor(m/4) disjoint pairs, at positions (1,2),(5,6),... in zero-based order. Both vertices of each pair are internal. For each residual cycle of order m>=4 choose floor(m/4) pairs at positions (0,1),(4,5),... . Vertices in different pairs in the same red component have red distance >=3, including wraparound for the cycle. Every chosen vertex has red degree two, and hence at most one blue neighbor. The packing conflict graph restricted to these pairs is a disjoint union of two matchings (pair edges and blue edges); it is bipartite, including when a pair edge is also blue. On each connected component select one side of a bipartition. This gives exactly one vertex from every pair, and hence a packing of size sum_C floor(|C|/4). The red-only isolation cost is at most that size plus b(P). Adding P proves the result.

## Theorem 3 (triangular components can be included in Theorem 1)

Let the red components be P2, P3 and C3 (and isolated vertices). Then iota<=2rho.

Proof. Start with the port set W of Theorem 1. For each red triangle choose two of its three vertices as a port pair, temporarily arbitrary. Each chosen triangle port has blue degree at most one. In the graph on chosen ports, retain blue edges and within-group red conflict edges. Each triangle port pair has its pair edge, so chains of alternating blue edges and triangle-pair edges can have at most two endpoints in W. A chain joining W-vertices x,y is represented by a virtual blue edge xy; direct W-W blue edges count as chains with no triangle pairs. Chains with fewer than two W endpoints impose no constraint. Cycles made exclusively of triangle pairs and blue edges are even and impose no constraint. A virtual loop at x occurs if both ends of a chain meet the same W-vertex.

We may choose the two ports per triangle so that no virtual loop occurs. Indeed minimize the number of virtual loops. A loop at x must contain at least one triangle pair (direct blue loops are not allowed). Choose such a pair a,b, replace b by the unused third vertex z of its triangle. This breaks the loop into two paths attached at x, one retaining a and one ending at the former neighbor of b. The new port z has at most one blue neighbor. It cannot connect to any other port in the original loop: each original port already has its unique blue incidence used on that loop, and x has both of its possible blue incidences used there. Thus the new chain from the retained a-side either terminates or joins a chain outside the old loop. It cannot make a new loop at x, since x has no third blue incidence, nor a loop at another W-vertex since the retained side ends at x. The other broken side simply ends. Therefore the number of loops decreases, contradiction. (The third vertex was not previously in the selected port graph.)

Let K now be the graph on P2/P3 components whose edges correspond to a direct or virtual blue edge between their ports. Virtual edges within the same component are irrelevant for packing because its ports are adjacent. Each port still has blue/virtual degree at most its original blue degree, at most two for P2 and one for P3. The Tutte-Berge argument of Theorem 1 therefore gives an independent selection of at least r-nu(K) W-ports with respect to the virtual conflict edges and the P2 partner edges.

Every such selection extends to exactly one chosen vertex from every triangle pair. In a chain, choosing both W endpoints is the only obstruction: with at most one selected endpoint, choose alternately from the pairs starting at a forbidden endpoint, or arbitrarily at an open end. Components with no W endpoints are alternating paths or even cycles and also admit one per pair. Thus rho >= t+r-nu(K), where t is the number of red triangles.

For isolation use a maximum matching of K. Each matching edge represented by a chain containing k triangle pairs permits selection of the k+1 common A-neighbors corresponding to all its blue edges. This dominates both ports of every intermediate triangle, hence hits all three red edges of each triangle, and hits all red edges of the two endpoint P2/P3 components. No intermediate triangle can occur in two such chains because the port graph has blue degree at most one at triangle ports and a unique pair edge. Every unmatched P2/P3 and every remaining triangle can be isolated with one red vertex each. Thus the additional isolator has size at most t+r-nu(K). Combined with the packing lower bound this proves iota<=2rho. QED.

The same chain argument works for additional red P4/C4 components equipped with two degree-two ports forming a red vertex cover, **provided the port pairs can be chosen to avoid virtual loops**. For P4 the two internal vertices form the pair; for C4 choose opposite vertices. The loop elimination above is proved only for triangles, where one port can be exchanged freely.

## Obstructions to a direct unrestricted local statement

It is tempting to claim that for every red/blue graph with red degree <=2 and red+blue degree <=3, the residual isolation cost is at most the independence number of the red-square-plus-blue conflict graph. This is false: a red C5 with no blue edges has isolation cost 2 and conflict graph K5, with independence number 1. A red C6 with blue edges joining all three antipodal pairs has conflict graph K6 and isolation cost 2. Thus the local inequality alone cannot establish the unrestricted problem. Additional maximal-packing exchanges in G are needed.

The preceding theorems use only classical matching theory and elementary coloring, and do not rely on the 2026 weighted domination preprint used in the separate cubic domination/isolation project.
