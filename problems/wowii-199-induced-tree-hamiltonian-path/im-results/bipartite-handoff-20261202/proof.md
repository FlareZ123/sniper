# The bipartite case of WOWII Conjecture 199, with a sharp minimum-degree threshold

**Status (2026-12-02):** independently derived analytic partial result for the original unrestricted conjecture; no novelty or independent-review claim. Unleased research handoff, not an authoritative portfolio entry.

## Statement and source

For a finite simple connected graph G of order at least two, write t(G) for the largest order of an induced tree, κ(G) for vertex connectivity, and δ(G) for minimum degree. DeLaViña's Written on the Wall II, Conjecture 199, asks whether t(G) ≤ κ(G)+2 implies that G has a Hamiltonian path. Source: https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html (search-indexed statement accessed 2026-12-02); exact statement also at https://lefttosolve.com/p/WrittenOnTheWallII.GraphConjecture199.conjecture199. The unrestricted statement is not settled here. A scoped search did not identify this precise bipartite theorem; that is not proof of novelty. A repository portfolio literal search did not identify a matching entry.

## Theorem

Every connected bipartite graph G with at least two vertices and t(G) ≤ δ(G)+2 is traceable (has a Hamiltonian path). If δ(G)≥2 and G is balanced, it is Hamiltonian (has a spanning cycle). For δ(G)≥2, any such graph with bipartition classes A,B, |A|≥|B|, satisfies:

1. Every degree is δ or δ+1.
2. Any two distinct vertices in the same class have a common neighbor and their open neighborhoods have symmetric difference of size at most δ−1.
3. |B|≤2δ−1 and |A|≤|B|+1. In particular |V(G)|≤4δ−1.
4. κ(G)=δ(G); every minimum vertex cut is the open neighborhood of a minimum-degree vertex, and at most one component remaining after such a cut contains an edge.

This replaces vertex connectivity in the original premise by minimum degree. In fact, item 4 shows that the two premises are equivalent for connected bipartite graphs (for δ=1, κ=1 by connectedness and κ≤δ). The threshold is sharp for every δ≥1: K_{δ,δ+2} is nontraceable and has t=δ+3.

## Proof

Put d=δ(G), so d≥1. Each vertex and all its neighbors induce a star, since G is bipartite. Thus Δ(G)+1≤t(G)≤d+2, and all degrees belong to {d,d+1}. If d=1, G is connected with maximum degree at most two, and hence is a path or a cycle; it is traceable. Assume henceforth d≥2.

**Neighborhood lemma.** Let u,v be distinct vertices of the same class with a common neighbor w. The induced subgraph on {u,v,w} ∪ (N(u)△N(v)) is a tree: u and v are joined through w and every vertex in the symmetric difference is a leaf adjacent to exactly one of u,v. All these leaves and w are in the opposite bipartition class. Therefore

    |N(u)△N(v)| + 3 ≤ t(G) ≤ d+2,

so |N(u)△N(v)|≤d−1. For each of the two classes, define a graph on that class by joining distinct vertices whose neighborhoods intersect. It is connected, because a path in G between vertices of the class gives a walk through successive same-class vertices with a common neighbor. If this auxiliary graph had an induced three-vertex path u,w,v, then N(u) and N(v) would be disjoint, giving |N(u)△N(v)|=deg(u)+deg(v)≥2d, whereas the symmetric-difference triangle inequality and the two edges through w give ≤2(d−1), a contradiction. A connected graph with no induced three-vertex path is complete (otherwise the first three vertices of a shortest path between nonadjacent vertices give such a path). Thus every pair in either class has intersecting neighborhoods, and the bound holds for every pair.

**Connectivity and minimum cuts.** For same-class distinct u,v, the neighborhood lemma gives |N(u)∩N(v)| ≥ ceil((d+1)/2), since both degrees are at least d. Let S be a vertex cut. If two components of G−S each contain an edge, choose a vertex of A in each of those two components. Every common neighbor lies in S∩B, so |S∩B| ≥ ceil((d+1)/2). Choosing two vertices of B in the same way gives |S∩A| ≥ ceil((d+1)/2), hence |S|≥2ceil((d+1)/2)>d. If instead a cut has size at most d, there is at most one component containing an edge, and since the cut disconnects the graph, at least one component is a singleton {v}. Then N(v)⊆S and |N(v)|≥d, forcing |S|=d and S=N(v). This proves κ=d and the minimum-cut assertions. (For d≥2 the bipartite graph is noncomplete, so a disconnecting vertex cut exists and κ≤d.)

**Order bound.** Let a=|A|≥b=|B|. Since d≥2, b≥2. For x∈A write r_x=deg(x), so d≤r_x≤d+1. Double-count triples consisting of x and an unordered pair of vertices of B, exactly one adjacent to x:

    sum_{unordered {u,v}⊂B} |N(u)△N(v)| = sum_{x∈A} r_x (b−r_x).

The left side is at most (d−1)b(b−1)/2. Suppose b≥2d. Then b−d−1≥0, and every summand on the right is at least d(b−d−1). Using a≥b and dividing by b/2 gives

    2d(b−d−1) ≤ (d−1)(b−1).

But the left minus right is (d+1)b−2d²−d−1, which at b=2d is d−1>0 and increases with b. Contradiction. Hence b≤2d−1. Counting edges between the classes yields ad≤|E|≤b(d+1), so (a−b)d≤b<2d. Thus a−b≤1.

**Hamiltonian closure lemma (Moon–Moser).** A balanced bipartite graph H, each class of size m≥2, is Hamiltonian if every nonadjacent pair x,y in opposite classes has deg(x)+deg(y)≥m+1. Here is a self-contained proof. If H is not Hamiltonian, add edges across the partition until obtaining an inclusion-maximal non-Hamiltonian graph H′. The degree condition is preserved, and H′ is not complete bipartite because K_{m,m} has an alternating Hamiltonian cycle. Choose a missing cross edge xy. Adding it gives a Hamiltonian cycle containing xy; removing it gives a Hamiltonian path in H′, written x=x₁,y₁,x₂,y₂,…,x_m,y_m=y. The index sets {i:xy_i∈E(H′)} and {i:x_i y∈E(H′)} have total cardinality at least m+1, so intersect at some i. Then the path from x₁ through x_i, the edge x_i y_m, the reverse path from y_m through y_i, and the edge y_i x₁ give a Hamiltonian cycle in H′. Contradiction.

If a=b=m, then m≤2d−1, so every cross-pair degree sum is at least 2d≥m+1. The lemma gives a Hamiltonian cycle. If a=b+1=m, then m≤2d. Add one new vertex to B adjacent to every vertex of A. This yields a balanced graph with classes of size m. A missing cross edge has its A endpoint of degree at least d+1 and its B endpoint of degree at least d, so its degree sum is at least 2d+1≥m+1. The lemma gives a Hamiltonian cycle in the augmented graph; deleting the new vertex leaves a Hamiltonian path of G. This completes the proof.

**Sharpness.** In K_{d,d+2} no path can cover all vertices, because a bipartite path alternates and its two class counts differ by at most one. Every induced tree has at most one vertex in one of the classes (two vertices on each side would induce a four-cycle), and the largest star has d+3 vertices. Thus t=d+3 and δ=κ=d. Consequently, every nontraceable connected bipartite graph satisfies t≥δ+3, with equality attainable for each d≥1.

## Computational check

`check.py` is an independent literal checker of the theorem's conclusion and intermediate neighborhood, order, and minimum-cut bounds. It enumerates every labelled bipartite graph with 1≤a≤b≤4, checks connectivity, filters the necessary degree bound, computes t by induced-subset edge count and connectivity, and tests traceability by exact subset/endpoints dynamic programming. It also checks Hamiltonian cycles in balanced qualifying graphs of minimum degree at least two and six sharp examples. Executed locally:

    labelled graphs=70510; connected=38410; after degree filter=3546; hypothesis=224; balanced delta>=2=220; sharp examples=6; PASS

This computation is supplementary, not the proof. No Lean formalization was performed. Next actions: independently verify the proof and novelty, investigate extensions to nonbipartite triangle-free graphs (the symmetric-difference tree can fail because of extra edges among leaves), and incorporate the result into the portfolio if a leased researcher confirms scope and provenance.
