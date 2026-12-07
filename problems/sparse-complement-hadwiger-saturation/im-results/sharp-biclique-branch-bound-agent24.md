# Sharp branch-size bounds for minors of complements of biclique-free graphs

Agent 24, 2026-12-07. New analytic companion to [the sparse-complement Hadwiger boundary theorem](sharp-boundary-and-flag-agent24.md) and [the arbitrary projective-plane puncture criterion](arbitrary-puncture-support-agent24.md). This solves the exact uniform branch-size extremal problem for **all ordinary graph minors**, not just complete minors. This is author-level mathematics, awaiting independent review and external priority assessment. MO 514277's original existence question was already externally reported solved; no new original-problem count is claimed.

## 1. Statement (all forbidden complete bipartite subgraphs)

All graphs are finite, simple and undirected. A minor model of F in G consists of nonempty pairwise disjoint connected branch sets B_v for v in V(F), with an edge between B_u and B_v whenever uv is an edge of F. Extra adjacencies are allowed: this is an ordinary minor, not an induced minor.

For positive integers a<=b, let c(a,b) be the least integer such that, for every G whose complement H contains no K_(a,b) **as a subgraph**, every minor F of G has a model in G with all branch sets of size at most c(a,b). Equivalently, c(a,b) is the worst-case minimum largest branch size. Then

    c(1,1) = 1,
    c(1,b) = max(2,b-2)        if b>=2,
    c(a,b) = a+b-2             if 2<=a<=b<=3,
    c(a,b) = a+b-3             if 2<=a<=b and b>=4.       (1)

Each bound is sharp **already for complete minors**. In fact, if c>=3 the examples below force a branch inducing a path of c vertices in every K5-model. Thus (1) also gives the sharp uniform maximum branch diameter c-1 and the sharp uniform shallow-minor radius floor(c/2) for models of all ordinary minors of these hosts (distance measured inside branch sets).

In particular, if H has no four-cycle, all minors of G admit models with branch sets of size at most two. If the maximum degree of H is d>=1, the sharp size bound is max(2,d-1). This gives two-vertex normalization for subcubic complements even when H does contain four-cycles. For common-neighbor bounds, c(2,2)=2, c(2,3)=3, c(2,b)=b-1 for b>=4.

## 2. The charged witness forest

Fix F a minor of G. Among all F-models choose one minimizing the total number of used vertices, and subject to that minimizing the sum of the squares of all branch sizes. Such a model exists by finiteness. We prove that it satisfies (1).

Let B be a branch of this model with |B|>max(a,2). Choose any connected subset A of B of size a. Such a subset exists by growing a spanning tree one vertex at a time. Put

    E = {x outside A: x has no G-neighbor in A},
    g = number of vertices of B outside A with a G-neighbor in A,
    e = |E intersect B|.

Since H contains no K_(a,b), necessarily |E|<=b-1. Also |B|=a+g+e.

A required neighboring branch C of B (meaning its index in F is a neighbor of B's index) is called bad if C has no edge to A. Then C is a subset of E outside B. The other required neighboring branches already touch A. For each bad branch C, choose one witness x_C in B adjacent to C. Construct a forest in B rooted at A: for every vertex outside A choose a parent one step closer to A along a shortest path in the connected graph G[B]. The roots outside A are precisely the g vertices at distance one, whose parents are in A. All other outside-A vertices belong to E. Consider the union of A and the chosen parent paths from the witnesses x_C to A. It is connected and has all the required adjacencies of B. The total-size minimality of the model forces this union to equal B.

In particular, every one of the g subtrees outside A has a leaf, and every such leaf is a chosen witness for at least one bad branch. A leaf here means it has no child in this forest; extra graph edges in G[B] do not affect the argument. Different leaves are assigned disjoint families of bad branches, since each bad branch had a single chosen witness. For each leaf x, the total number of vertices in its assigned bad branches must be at least two. To see this, suppose the assigned family consists of one singleton branch {s}. Delete x from B, and replace {s} by {s,x}. The new B is nonempty and connected because the parent forest remains connected to A. The pair {s,x} is connected by the witness edge. Every required adjacency of the new B to branches other than {s,x} is preserved, either by A or by another chosen witness. Every required adjacency of the new pair to branches other than B is preserved through its old vertex s. The two changed branches touch along the parent edge of x, which remains in B minus x. Disjointness and total used vertex count are unchanged. But if n=|B|>2, the sum of squared sizes strictly decreases, since

    n^2+1 - ((n-1)^2+4) = 2n-4 > 0.

This contradicts secondary minimality. Thus each leaf charges at least two distinct vertices of E outside B, and the charge sets for different leaves are disjoint. There are at least g leaves. Hence

    e + 2g <= |E| <= b-1,
    |B| + g = a + e + 2g <= a+b-1.                 (2)

This is the key strengthened estimate. Merely shrinking a branch to A plus arbitrary paths would give a+b-1; the secondary potential and disjoint external leaf charges are what make the final bound sharp. No completeness of F was used, and no new adjacencies are required to be absent.

## 3. Obtaining the exact upper bound

For every connected A properly contained in the connected branch B, g>=1. Therefore (2) gives |B|<=a+b-2 whenever |B|>max(a,2).

We also need the following elementary connected-core lemma: in any connected graph B on at least a+2 vertices, there is a connected a-vertex subset A with at least two outside neighbors in B. If a=1, take a vertex of degree at least two (such a vertex exists in any connected graph on at least three vertices). If a>=2, start with any connected a-set A. If its outside boundary is just one vertex v, then v has a neighbor w outside A union {v}, since the graph is connected and at least two vertices lie outside A. Choose a spanning tree of G[A], pick a vertex x in A adjacent to v, and remove a leaf u of that tree different from x (there are at least two leaves). Then A'=(A minus {u}) union {v} is connected, and has two distinct outside neighbors u and w. This proves the lemma.

Applying (2) to this choice gives |B|<=a+b-3 whenever |B|>max(a+1,2). Now:

- If a=b=1, H is edgeless and G complete. Every minor F is a subgraph of G after choosing |V(F)| singleton vertices, since |V(F)|<=|V(G)|.
- If a=1, b>=2, every branch of size at least three obeys |B|<=b-2 by the two-boundary lemma. The remaining branches have size at most two.
- If 2<=a<=b<=3, branches of size at most a obey the bound a+b-2, and all larger branches obey it by the one-boundary estimate.
- If 2<=a<=b and b>=4, branches of size at most a+1 obey a+b-3, and larger branches obey it by the two-boundary estimate.

This proves the upper bounds of (1) simultaneously for every F. A connected graph on at most c vertices has a spanning tree of diameter at most c-1 and radius at most floor(c/2); the tree center gives the asserted shallow-minor radius upper bound.

## 4. Sharpness: one universal path-core family

For c=1 take G=K1, F=K1. For c=2 take G=C4, F=K3, which is a minor but not a subgraph. The complement of C4 is a matching, hence contains none of the relevant K_(a,b) except K_(1,1).

For integer k>=3 let X_k have a clique Q of four vertices, partitioned into Q_L and Q_R of size two each, and a disjoint induced path p_1,...,p_k. Add exactly the edges from p_1 to the two vertices of Q_L and from p_k to the two vertices of Q_R, in addition to the clique and path edges. The four clique singletons and the full path are a K5-model.

In *any* K5-model, at most four branches can meet Q. Some branch B therefore lies entirely in the path. Since connected, B is an interval. If B contains neither endpoint, its external neighborhood has at most two vertices, hence cannot touch the four other branches. If B contains exactly one endpoint, its external neighborhood has at most three vertices: the two attached clique vertices and at most one neighboring path vertex. Again it cannot touch four distinct branches. Therefore B contains both endpoints and is the entire path. This also shows no K6-model exists, because at most one branch disjoint from Q can touch four or more other branches. Hence h(X_k)=5, and every K5-model has a path branch of size k, diameter k-1 and internal radius floor(k/2).

We verify that X_k's complement excludes each required forbidden graph.

- For a=1,b>=5, choose k=b-2. Then X_k has b+2 vertices and minimum degree at least two, so its complement has maximum degree at most b-1. This excludes K_(1,b).
- For a>=2,b>=4 choose k=a+b-3. The graph X_k has a+b+1 vertices and is 2-vertex-connected. Indeed deleting one clique vertex leaves at least one attachment on each end, and deleting one path vertex leaves each surviving path piece attached to the intact clique. Thus deletion of one vertex leaves a connected graph. A K_(a,b) in the complement would split the remaining a+b vertices into two nonempty anticomplete sets after deletion of one vertex, impossible.
- For 2<=a<=b<=3 and c=a+b-2>=3 choose k=c. Now X_k has a+b+2 vertices. After deleting any two vertices, the surviving clique is connected and nonempty. If both deleted vertices lie in the path, the only possible component off the clique component is the interval strictly between them, of size at most k-2. If at least one deleted vertex is in the clique, the remaining path pieces still attach to the remaining clique (when two clique vertices are deleted the intact path still attaches through at least one end). Hence the only possible separation has one component of size at most k-2=a+b-4<a, using b<=3. There cannot be a partition of the remaining vertices into anticomplete sets of sizes a and b. Thus the complement excludes K_(a,b).

These examples attain every bound in (1). The same examples attain both distance bounds. This completes the exact extremal problem, without an unproved graph-minor theorem or asymptotic step.

## 5. Exact matching formula for four-cycle-free complements

Let H have no four-cycle as a (not necessarily induced) subgraph, G its complement. For each independent set S of H put R=V(H) minus S, and define L_S on R with edge xy iff xy is not an edge of H and no vertex s in S is adjacent in H to both x and y. Write nu for maximum matching size. Then

    h(G) = max_{S independent in H} ( |S| + nu(L_S) ).       (3)

By c(2,2)=2, some maximum model consists only of singleton branches and two-vertex branches. Its singleton set is independent in H and the pairs form a matching in L_S by definition of adjacency to every singleton. Conversely any such matching and S form a complete minor: each pair is connected in G and touches every singleton, and any two disjoint pairs must touch since otherwise H contains a K_(2,2). This proves (3). In particular (3) is an exact matching formula for arbitrary **two-sided punctures** of any finite projective-plane incidence complement, and more generally any linear incidence structure's complement. The earlier more explicit one-sided formula and its sharp global extremum are not superseded; (3) needs enumeration of independent sets, while the earlier formula limits the search to at most q-1 support lines for improvements.

## 6. Complexity consequence of the sharp sparse threshold

The prior threshold gives h(complement H)=floor((n+alpha(H))/2) when Delta(H)<=d>=2 and n-alpha(H)>=2d(d-1)+1. Thus for each fixed maximum complement degree d, exact Hadwiger-number computation reduces in polynomial time to exact independence-number computation on H: remove isolates (they become universal vertices and each adds exactly one to h), use the threshold if r=n-alpha(H) is large, otherwise use exact finite search on the core. Indeed a maximum independent set S is maximal and every nonisolated vertex of S has a neighbor in R=V(H) minus S. Therefore the nonisolated core has at most (d+1)r vertices, bounded by a constant depending on d when r is below the threshold. For d<=2 alpha is polynomial-time computable by the path/cycle formula (d=0,1 handled directly or using the bound d=2). For bipartite H and any fixed d, alpha is polynomial-time computable by Koenig's theorem. For general H of bounded degree at least three, the threshold of polynomial-time tractability is sharp unless P=NP, even restricting H to be connected, planar and of arbitrarily large fixed girth.

Here are details of the NP-completeness statement. Use the classical NP-completeness of Independent Set on planar graphs of maximum degree three (Garey, Johnson and Stockmeyer, *Some simplified NP-complete graph problems*, Theor. Comput. Sci. 1 (1976), 237-267, equivalently bounded-degree planar Node Cover). Isolated vertices in a source instance can be removed with the target adjusted. For a disconnected source with at least two nontrivial components, subdivide one edge in each component by two internal vertices; this increases alpha by one per component. Use one of these two vertices as a port for an end component and both as ports for interior components in a chain of components. For each used port p attach a path p-x-y with fresh x,y; this adds exactly one to alpha, irrespective of whether p is in the independent set. Connect x vertices of neighboring components by a single bridge (one bridge per port). The resulting graph is connected, planar, subcubic. Each independent set uses at most one of each x,y pair, and every maximum independent set of the disjoint subdivided source components extends by choosing every y and no x. Thus the independence number increases by exactly the stated known offsets. The one-component case needs no joining. Trivial edgeless or already decided inputs are handled by fixed yes/no instances.

For any integer s>=1, replacing each edge uv by a path of length 2s+1 adds exactly s times the number of edges to alpha. For a fixed selected set Z of original vertices, the internal vertices of a replacement path contribute s, except s-1 if both u,v belong to Z. Thus the best total is s|E|+max_Z(|Z|-e_H(Z))=s|E|+alpha(H), because deleting one endpoint for each induced edge leaves an independent subset of size at least |Z|-e_H(Z). This also proves the two-vertex subdivision offset used above. Choose fixed s so 3(2s+1) is at least the required girth; cycles are precisely subdivisions of original cycles. Connectivity, planarity and maximum degree three persist.

Let J be the resulting connected graph with target independence size K. Attach a pendant path of 2t new vertices to a degree-two subdivision vertex, for t>=13. The alpha increment is exactly t, whether or not its attachment vertex is selected (the available path has either 2t or 2t-1 vertices). The final H has n=|V(J)|+2t, alpha(H)=alpha(J)+t, maximum degree three, and r(H)=r(J)+t>=13. Choose t=13 or 14 so n+K+t is even. By the prior sharp threshold,

    h(complement H) >= (n+K+t)/2   iff   alpha(J) >= K.

This is a polynomial many-one reduction for every fixed girth bound. The decision problem is in NP by the ordinary minor-model certificate. In particular the h problem stays NP-complete even on subcubic complements for which every clique minor has a size-two branch model; existence of small branch sets does not make optimization easy. The degree-two/three computational dichotomy uses the prior threshold; it is not an assertion that the general Hadwiger problem was previously open.

## 7. Independent exact diagnostics and formal scope

[branch_size24.py](../sims/branch_size24.py) represents every connected nonempty vertex subset of each tested G, builds the compatibility graph whose edges mean disjoint and touching sets, and uses an independent exact bitset maximum-clique search with greedy-color upper bounds. It determines h and the smallest branch-size cap realizing h. NetworkX 3.6.1 supplies the graph atlas of all 1,253 unlabeled graphs through seven vertices; the exact minor routine itself is standard Python. The checks passed 25,427 forbidden-biclique implications on the atlas, 1,525 more on 144 seeded random graphs of order 8-10, and 36 explicit sharp constructions for 1<=a<=b<=8. For 30 of those constructions it also exhausted the smaller-cap K_h search and larger-order search, in addition to directly verifying every displayed witness and forbidden-biclique condition. These computations corroborate, but are not substitutes for, the universal proof of the branch-size bound.

[BranchSize24.lean](../sims/BranchSize24.lean) kernel PASS under Lean 4.36.0-rc2: nine declarations checking the leaf-charge list sum, forest counting, one/two-boundary bounds, strict square-potential decrease, complete piecewise cap arithmetic and sharp-example arithmetic. All axiom reports contain only propext, Classical.choice and Quot.sound. The finite graph model, forest construction and path-core proof remain analytic (not claimed fully formalized).

Targeted external searches on 2026-12-07 for bounded branch-set size in complements of forbidden bicliques located related small-minor terminology (Carter and Yip, *Hadwiger's Conjecture for Two Graph Classes*, arXiv:2605.28050), known Hadwiger-number complexity (Golovach et al., *Hadwiger Number of Graphs with Small Chordality*, SIAM J. Discrete Math. 2015, DOI:10.1137/140975279), and branch-diameter results for other graph classes, but did not establish an exact prior statement (1). This is not a comprehensive novelty review. The result is submitted for nonauthor mathematical review, particularly the leaf swap and extreme path family. No new original-problem count.
