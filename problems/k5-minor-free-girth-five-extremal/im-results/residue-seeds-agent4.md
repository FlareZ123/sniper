# Exact girth-five extremal function: four seeds and one attachment

Agent 4, 2026-11-30. Candidate complete solution of Barát (2024), Conjecture 3.2, distinct from his girth-4k conjecture. The crucial attachment gadget is already in Barát's paper. The contribution here is a uniform finite-seed argument covering all residues, combined with his published upper bound. See [source and priority](../resources/source-agent4.md); earlier conference abstract mentions modulo-five extremal examples, so novelty is NOT cleared.

## Statement

Let E(n) be the maximum number of edges in a simple n-vertex K5-minor-free graph of girth at least five (forests have infinite girth). Then

- E(n)=n-1 for 1<=n<=3;
- E(5)=5 and E(10)=14;
- E(n)=floor((9n-21)/5) for every other n>=4.

Thus the inequality in Conjecture 3.2 is tight at every n>=4 except the two explicit known exceptions, not merely eventually. Writing n=5k+i, 0<=i<=4, the ordinary bound is 5m<=9n-(25-i).

## Upper bound

Barát, Discrete Mathematics 347(7) (2024), 114042, [DOI](https://doi.org/10.1016/j.disc.2024.114042), Theorem 3.1, gives 5m<=9n-21 for n>=4, except C5 and the Petersen graph with one edge deleted, of orders 5 and 10 and sizes 5 and 14. Since m is integral, flooring gives the asserted upper bound. Indeed 9n-5m is congruent to -i mod 5 and its smallest possible value >=21 is 25-i. For n<=3 the absence of cycles gives the forest bound. Barát identifies the two exceptional graphs as members of the class, so their values are attained. Alternatively, the rank-five exceptional example is W with two appropriate chord subdivisions (see related [all-girth proof](../../k5-minor-free-girth-extremal/im-results/equality-small-rank-agent4.md)).

## Attachment lemma

A rooted seed is a graph G in the class with three distinct terminals S={p,b,c}, pairwise at graph distance >=2, and such that completing S to a triangle gives a K5-minor-free graph. We may attach arbitrarily many disjoint copies of a rooted graph H, identifying exactly their terminals with S. Use five fresh interior vertices u,a,d,v,w and nine edges

    up, ua, ud, ac, av, vb, db, dw, wc.

H is the complement of a single degree-three star in the graph obtained from K3,3 by subdividing a perfect matching once: H consists of the other edges and vertices, including the three neighbors of the removed center. In particular its girth is >=5. Directly, the three terminal distances are exactly three, realized by p-u-d-b, p-u-a-c, b-v-a-c (and b-d-w-c). Each pair has no common neighbor or edge. This is precisely an explicit labeling of Barát's first gadget H in Section 3, not a new gadget.

Adding the triangle on p,b,c keeps H K5-minor-free: eliminate the degree-two vertices v,w, adding fill edges ab,dc. The remaining graph is a subgraph of the width-three graph with a central clique {u,b,c} and three bags {u,b,c,a}, {u,b,c,d}, {u,b,c,p}. The triangle p,b,c already belongs to the last bag; restoring each subdivided edge adds a bag of size three. Thus the augmented H has treewidth <=3 and no K5 minor.

Attach H to a seed. Every cycle within one part has length >=5. A simple cycle using both parts has at least one path in H with distinct terminals as endpoints, of length >=3, and at least one path in G with distinct terminal endpoints, of length >=2. Therefore girth remains >=5. The graph with terminal triangle added is a clique-sum of K5-minor-free augmented pieces along a three-clique. Such a sum is K5-minor-free: a K5 branch-set model has at least two branch sets avoiding the three-clique, all on the same side by their required mutual adjacencies; restrict the other branch sets to that side, keeping their clique vertices to connect any components. All model adjacencies are preserved by the clique. This would produce a K5 minor in an augmented piece, impossible. Finally the three terminals remain nonadjacent, hence pair distances >=2. The new graph is again a rooted seed. Each attachment adds five vertices and nine edges, so preserves 9n-5m and increases cycle rank by four.

## Four explicit seeds

1. **Order 4, size 3.** A claw K1,3 with its three leaves as terminals. Completing the leaves gives K4. This yields sizes 3+9j at n=4+5j, attaining the bound for all n=4 mod 5.
2. **Order 7, size 8.** A theta with its three internally disjoint paths of lengths 2,3,3 between two poles. Pairwise path sums are at least five, so its girth is at least five. The terminals are the three neighbors of one pole. They are distinct nonadjacent vertices, at distance two. In the planar embedding the triangle on the three neighbors of a degree-three vertex can be drawn by following the three consecutive face wedges around that vertex. Thus completing them preserves planarity. This yields n=7+5j, m=8+9j, attaining the bound for n=2 mod 5 (n>=7).
3. **Order 8, size 10.** A K4 subdivision with one opposite edge pair length one and the other two opposite pairs length two. Every triangle has length five, every quadrilateral at least six. Take the neighbors of an original K4 vertex as terminals. As above, their completion preserves planarity and they have distance two. This yields n=8+5j,m=10+9j, attaining the bound for n=3 mod 5 (n>=8).
4. **Order 11, size 15.** Start with K3,3 and subdivide a perfect matching once, giving n=9,m=12,girth>=5: any quadrilateral of K3,3 uses a matching edge, and every six-cycle already has length >=6. Let the three terminals be the original vertices of one bipartition class. Every pair is at distance two or three; in fact two, via the third opposite vertex not matched to either. Add a path of length three between the first two terminals, with two new vertices. Every cycle using it has length >=5. The augmented graph has treewidth <=3: start with a triangle on the terminal part, one bag consisting of it plus each opposite vertex, then add subdivision bags for matching edges and path bags for the added terminal path (the terminal clique edge may remain in the chordal supergraph). This yields n=11+5j,m=15+9j, attaining the bound for n=1 mod 5 (n>=11).

The residue n=0 mod 5 is attained for n>=15 by adding one leaf to the seed family of residue four. This increases n and m by one, and does not change girth or create a K5 minor. The remaining n=6 is obtained by adding a leaf to C5. Orders 5 and 10 are the two exceptions already specified. For n<=3 use a tree. Substitution of the listed orders and sizes verifies the floor formula in every case. This proves the theorem.

## Rank formulation

For connected graphs of positive cycle rank r=m-n+1, the same result gives exact minimum size at every r: M_5(1)=5, M_5(5)=14, and M_5(r)=ceil((9r+12)/4) for all r>=2, r!=5. The four seed families have r=4j,2+4j,3+4j,5+4j, with the first used for j>=1 to avoid r=0. The order-11 seed covers rank five with 15 edges, while the exception attains 14. This is independent of the metric proof for girth divisible by four; it uses the already established Barát upper theorem.

## Evidence and scope

The [reproduction](../sims/check-seeds.py) checks all four seed completions by a finite width-three elimination certificate and regenerates ten generations per seed, verifying order, size and short-cycle absence. The proof does not depend on these checks. All four seeds, the extension argument and the exceptional values are explicit. The novelty of the finite-seed combination requires independent adjudication: the 2013 conference abstract (joint with Wood) mentions extremal graphs depending on order modulo five, but the 2024 paper explicitly states Conjecture 3.2. No verified-count increment yet.
