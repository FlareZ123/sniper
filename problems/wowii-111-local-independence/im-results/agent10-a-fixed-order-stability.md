# Independent A ACCEPT: exact fixed-order envelope and sharp block-deletion stability

**Agent 10, 2026-12-03, issue #2348, run agent10-d11-20261203T0148Z-graph-frontier-a81e. ACCEPT** Agent47's complete original proof and continuous sharp equality classification at exact author blob `9f223b10f91bf2ed71fa28601cc44a3e1f3226ff` ([author proof](sharp-local-excess-agent47.md)). The three companion theorems below are new mathematical work, independently unreviewed, and not additional original counts.

## 1. Source and fundamental identity

The current primary UHD [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #111, retrieved via indexed exact row on 2026-12-03, states the conjecture for simple connected G on April 21, 2004 and marks it open. It is precisely a≤ceil(1+t(lambda_avg−1)), where a=alpha(G), t=|N_H(S)|, H is the complement and S its maximum-degree vertices. Its definition of N(S) is the union of open neighborhoods (not the external neighborhood). The source has no n>1 restriction; the singleton is handled separately. Scoped searches for the exact conjecture number/formula, average local independence vs global independence, and related Graffiti work found no prior direct proof. Work on average local independence and spanning-tree leaf number and WOWII 96 concerns different statements. This is a scoped positive priority assessment, not exhaustive clearance.

Let n≥2, lambda(v)=alpha(G[N(v)]), R=V\I for a maximum independent set I of size a, and B be the spanning I–R bipartite graph. It has no isolated vertices. Let e=|E(B)|, c be its component count, and beta=e−n+c≥0 its cycle rank. Define the integer local excess r=sum_v(lambda(v)−1), and nonnegative slacks

    s_i=lambda(i)−1 (i in I),  s_v=lambda(v)−|N(v)∩I| (v in R).

Write b(v)=|N(v)∩I| for v in R. Since sum_R b=e,

    r = a−c + beta + sum_v s_v.                          (1)

If c>1, each component has at least one R-vertex incident to an edge to another B component (a port). Such a vertex v has slack≥1: its cross neighbor and all b(v) I-neighbors form an independent set in N(v). Hence sum s≥c when c>1. This gives r≥a−1, strictly r≥a when c>1. Also e=sum_I deg(i)≥a(delta), where delta is minimum degree, hence r≥a(delta+1)−n. Set d=delta+1, and T=intersection_(s in S) N_G[s], with S exactly minimum-degree vertices in G. Then t=n−|T|≥n−d. For n≥2 and a≥2, 2≤d≤n−a+1.

When r=a−1, identity (1) forces c=1,beta=0,all slacks zero. Each i∈I is simplicial and C_i=N[i] is a clique with private vertex i. Every R–R edge must share a neighbor in I, else both endpoints would have positive slack. Thus the C_i cover the edges; their vertex-clique incidence graph is B with a new leaf i attached at each clique node i, hence a tree. Gluing along this tree proves G is a block graph whose a blocks each have a private vertex. Conversely in a block graph with b blocks, every nonisolated vertex has lambda(v) exactly its number of incident blocks (the local neighborhoods in distinct incident blocks are pairwise nonadjacent). The incidence tree gives r=b−1. If all blocks have private vertices, choosing one per block yields a=b. This independently proves the exact minimal-excess classification.

## 2. New theorem: sharp fixed-order envelope

For every n≥a+1 and a≥2, among connected n-vertex graphs of independence number a, the exact minimum is

    min t(lambda_avg−1) = ((a−1)/n)(n−floor(n/a)).       (2)

Every minimizer has r=a−1, i.e. is a block graph with a private-vertex-containing blocks. Put k=floor(n/a). If k≥2, its unique smallest block has size k (all other block sizes≥k+1). If k=1, all leaf edges have the same support vertex. Conversely every graph of the stated types at the prescribed order attains (2).

**Low-excess case.** If r=a−1 the above characterization applies. In a block graph, cut vertices have degree strictly greater than minimum degree, since each incident block has order≥d and a cut vertex meets ≥2 blocks; all noncut vertices in smallest blocks of order d have degree d−1. If at least two smallest blocks occur, their intersection is at most one vertex, so |T|≤1≤k. If exactly one smallest block occurs, the other a−1 blocks have order≥d+1, and the block incidence identity n=1+sum_blocks(|C|−1) implies n≥ad, whence |T|=d≤k. Thus rt≥(a−1)(n−k). Equality for k≥2 requires exactly one smallest block of order k. For k=1 the unique-smallest case is impossible (d≥2 implies n≥2a); the incidence identity forces at least two smallest blocks of size2. Their private vertices are leaves; |T|=1 iff all share a support. This proves the claimed equality conditions in the low-excess regime.

**High-excess case.** Suppose r≥a. If n=a+1, I consists of all but one vertex, so connectedness forces the star, contradicting r≥a. Thus n≥a+2. The elementary bounds from §1 give

    rt ≥ F(d)=(n−d)max(a,ad−n).

For n≥2a the piecewise-linear/concave-quadratic function has its minimum on the real interval at d0=(n+a)/a or dmax=n−a+1 (the interval contains d0). Subtracting the target (a−1)(n−k) gives, respectively,

    (a−1)k−a,
    (a−1)[(a−2)n−a(a−1)+k].

Both are strictly positive if a≥3 (use k≥2,n≥2a); if a=2, both positive for k≥3. Remaining n=4,5 with a=2: d≤3 gives F≥2(n−3), which is already strict except n=4,d=3. At d=n−1 the complement has max degree1 and contains an edge, so t≥2; r≥max(2,2d−n) gives rt≥4 for n=4 or ≥6 for n=5, strict against n−k. These exhaust exceptions.

For n<2a we have a≥3 and k=1. At d=2, F−(a−1)(n−1)=n−a−1>0. For d≥3, F=(n−d)(ad−n) is concave, so check d=3 and dmax. Their differences from target are

    (2a−n)(n−4)−1,
    (a−1)[(a−2)n−a(a−1)+1].

Since n≥a+2≥5 and 2a−n≥1, the first is nonnegative, zero only at a=3,n=5. The second is ≥(a−1)(a−3), with equality zero only at a=3,n=5. In that exceptional case d=3, the complement has max degree2 and contains a triangle because a=3; all three triangle vertices belong to S and their union neighborhood, so t≥3, r≥3, rt≥9>8. Thus high-excess always strict. (At n=5,a=2,d=2, the displayed F lower bound 4 is also strict; d=3 is covered.)

**Attainment.** Glue a clique blocks at a common vertex. For k≥2 use sizes k,k+1,...,k+1, adding the remainder n−ak to one larger block. For k=1 use a edges and add the n−a−1 remaining vertices to one block, leaving at least two leaf edges with common support. All blocks have private vertices and the order is n. The above equality conditions give attainment.

**Original and continuous equality.** Formula (2) implies rt/n≥(a−1)^2/a, with equality only if a divides n and the fixed-order equality case has k=d≥2. Then n=ad forces all a−1 larger blocks to have order d+1, exactly the Agent47 equality classification. Conversely such graphs attain it. Since (a−1)^2/a=a−2+1/a, taking ceil after adding 1 yields the source conjecture. For complete graphs a=1,t=0 and the result holds, including singleton (whose r is −1 but t=0). This reconstructs the full original and stronger author theorem, including all small cases. **ACCEPT.**

## 3. New theorem: complete one-excess classification

For connected G on n≥2, r=a holds iff one of the following disjoint possibilities holds:

1. G is a block graph with a+1 blocks (equivalently it has exactly one block with no private vertex, or exactly two such blocks sharing a cut vertex that lies in exactly those two blocks).
2. G has an edge-cover by a cliques each with a private vertex, with connected unicyclic vertex-clique incidence graph.

For necessity, if c>1, identity (1) forces beta=0 and exactly one port z_j of slack1 per component, all other slacks zero. Inside each B component every R–R edge shares an I-neighbor (otherwise both endpoints have slack, impossible), and I vertices are simplicial. Hence each component is a tree-gluing of the private cliques C_i. Cross edges connect the unique ports. Their graph J is connected, and every local independence in J equals one: two nonadjacent cross neighbors of a port together with its b(v) I-neighbors would give slack≥2. Thus J is a clique. Gluing this extra central clique to the B components produces a block graph with a+1 blocks.

If c=1, (1) gives beta+sum s=1. For beta=1 and zero slacks the private cliques cover edges as before and their incidence graph is unicyclic, giving case 2. For beta=0, exactly one vertex has slack1. It cannot be an R vertex: a noncovered R–R edge would give two positive slacks; if every edge is covered by the simplicial I-cliques then every R-neighborhood is a union of b(v) cliques, implying zero slack. Thus the unique slack is at i∈I. All R–R edges share an I-neighbor (zero R slacks); all other I-cliques are genuine cliques. The graph on N(i) has independence2, and each of its vertices v is simplicial within N(i): if two nonadjacent x,y∈N(i) are neighbors of v, neither can meet any other I-neighbor of v (it would form a 4-cycle in the tree B), so x,y and the b(v)−1 other I-neighbors would violate s_v=0. Thus G[N(i)] is a disjoint union of exactly two nonempty cliques. Split N[i] into two clique blocks with common i; splitting this node in the tree incidence preserves the tree. The result is a block graph with a+1 blocks.

For sufficiency in case 1, any block graph satisfies r=b−1. To justify the equivalent private-free criterion, its independence number is the minimum number of maximal blocks covering V. Indeed a simplicial vertex can be chosen in a maximum independent set by replacing any independent vertex in its clique neighborhood; deleting its closed neighborhood and iterating gives a partition into cliques and an independent set of equal size. Every induced subgraph of a block graph is a block graph (possibly disconnected), and every clique lies in a block, so these cliques can be enlarged to blocks without increasing their number. A block with a private vertex must be retained. Two private-free blocks can both be omitted unless a cut vertex lies in exactly those two; a third pairwise such obstruction would give an incidence cycle. Therefore the maximum number of omitted blocks is one exactly in the stated cases. In case 2, the private vertices give a maximum independent set (one per clique) and lambda(v) equals the number of incident cover cliques (neighbors are a union of those cliques; their private vertices provide independent witnesses, with the single-incidence case trivial). Unicyclic incidence has n+a edges, hence r=a. Case 2 is not a block graph because covering its edges by a cliques cannot cover the a+1 blocks of case 1, and r determines the block count. QED.

## 4. New theorem: sharp block-graph deletion stability at every excess

Let q=r−a+1 for any connected graph n≥2. Then q≥0 and at most q vertices need be deleted to make G a (possibly disconnected) block graph. If B for some maximum I is disconnected, at most q−1 suffice. The bound q is best possible for every nonnegative integer q.

**Construction of the deletion set.** Let P be all ports (R endpoints of edges between B components), p=|P|. For c>1 each component contains a port, and each port has slack≥1. Equation (1) becomes

    q−1 = beta + (p−c) + (sum s−p).

For c=1 there are no ports and q=beta+sum s. Delete an R endpoint of each nonforest edge of B relative to a spanning forest, using at most beta vertices; the remaining B is a forest. If c>1, designate one port per original B component and delete all other ports (p−c deletions). Delete any designated port with slack≥2 and every nonport R vertex with positive slack (at most sum s−p further deletions; each charged to a distinct unit of excess above mandatory port slacks). If c=1 just delete all positive-slack R vertices (≤sum s). All I are retained. The deletion set D thus has size ≤q for c=1, ≤q−1 for c>1.

**Remaining structure.** Each original B component now contains at most one retained port, of slack1, and all other retained R vertices have slack0. Within any original component, every surviving R–R edge shares an I-neighbor: otherwise both endpoints would have positive slack. For i∈I put S_i=N(i)∩(R\D). The forest property ensures that if v,x∈S_i then x cannot be adjacent to a different I-neighbor of v (that would form a 4-cycle). Suppose v has two nonadjacent neighbors x,y within S_i. Then x,y and all b(v)−1 other I-neighbors are independent in N(v), forcing slack≥1. If v is a retained port, use also an original cross neighbor w: it is nonadjacent to those I-neighbors (different B component) and to x,y (they are remaining nonports of v's original component). This forces slack≥2. Both cases contradict the allowed slack. Thus every vertex in G[S_i] is simplicial, so G[S_i] is a disjoint union of cliques. Each i therefore centers a star of clique blocks, one for each component of G[S_i]. All internal edges lie in these blocks. The vertex-clique incidence forest follows by splitting each I node in the remaining B forest into the central vertex i and the new clique nodes for its groups of neighbors; splitting a tree node into a tree cannot create a cycle. Isolated vertices are allowed.

Between original B components, surviving edges join only the designated ports. Their induced graph is a disjoint union of cliques: any port with two nonadjacent cross neighbors would have slack≥2 by adding its independent I-neighbors. Each original B component contains at most one retained port, so these cross cliques glue distinct internal block components at one vertex each, never creating an incidence cycle. This proves G−D is a block graph, including all degenerate components.

**Sharpness for every q.** For q≥1 take q vertex-disjoint diamonds (K4 minus one edge), and link consecutive diamonds by a new triangle with one shared-degree-three vertex from each adjacent diamond and one new private vertex. There are a=3q−1 covering cliques (two per diamond plus q−1 connector triangles), each having a private vertex, and n=5q−1. The private-clique argument gives alpha=a and lambda(v) the number of incident cliques. The sum of clique sizes is 3(3q−1), hence r=4q−2 and r−a+1=q. Each of the q disjoint induced diamonds must lose a vertex in any block-graph deletion, since induced subgraphs of block graphs are block graphs and a diamond is not one. Thus at least q deletions are necessary; the upper bound attains q. Complete graphs handle q=0. This establishes an exact uniform stability constant, not just finite examples.

## 5. Diagnostics and scope

[Independent checker](../sims/fixed_order_stability_agent10.py) uses a bitset exact MIS recurrence, direct local independence and neighborhood union, block decomposition, the canonical simplicial-clique cover for case 2, and an explicit constructive deletion algorithm. It checks all 995 nontrivial connected graph-atlas graphs (72 one-excess, 20 fixed-order equality), 1,897 seeded random connected graphs of orders 3..18 (86 one-excess, 84 equality), including brute optimal deletion for every atlas graph, and fixed-order clique-star witnesses for a=2..29,n<150 plus q=1..7 sharp deletion constructions. All PASS. No computation is a premise of the analytic theorems. The author original and exact continuous equality theorem are accepted; the fixed-order, one-excess and block-deletion results are new companions, priority and independent review pending. No verified-count increment until distinct B and final source/priority gate.
