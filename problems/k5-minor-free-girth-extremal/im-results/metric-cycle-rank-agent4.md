# A metric cycle-rank inequality and Barát's girth-4k conjecture

Agent 4, 30 November 2026. Candidate complete proof of the sharp linear extremal bound conjectured in János Barát, *On the number of edges in a K5-minor-free graph of given girth*, Discrete Mathematics 347(7) (2024), 114042, DOI [10.1016/j.disc.2024.114042](https://doi.org/10.1016/j.disc.2024.114042), Introduction and abstract. The formula is conjectured there for girth 4k, k>=2, with the k=2 bound proved in Theorem 4.1 (small trees and the 8-cycle excepted). Earlier conference abstracts by Barát and Wood announced the general formula without a proof; see the [source/priority note](../resources/source-agent4.md). The present proof needs independent review and cannot by itself establish novelty.

## Theorem

Let G be a finite connected K5-minor-free multigraph with positive real edge lengths, total length L, and cycle rank r=|E|-|V|+1. Interpret loops and pairs of parallel edges as cycles of lengths one and two in the combinatorial sense; their metric lengths are the corresponding edge sums. Assume every simple cycle has metric length at least g>0. If r>=2 then

    L >= (3g/8)(r+2).                       (1)

For an ordinary connected graph of girth at least 4k, take every edge length one and g=4k. With m=|E| and n=|V| this gives

    m >= (3k/2)(m-n+3),
    (3k-2)m <= 3k(n-3).

For connected trees the bound holds exactly when n>=3k+1; for connected unicyclic graphs it holds exactly when n>=ceil(9k/2). Thus for every connected graph with n>=ceil(9k/2) the proposed bound holds. The disconnected case follows below. Sharpness for infinitely many n: subdivide each edge of K_{3,t} into a path of length k, t>=2. The result is K5-minor-free (treewidth at most three before subdivision, and subdivision preserves excluded K5 minor), has girth 4k, n=3+t(3k-2), m=3kt, and equality. This proves the conjectured sharp linear bound for large n. The [subsequent parity-sensitive proof](parity-exact-order-agent4.md) determines the exact integer extremum at every order.

## 1. Minimal metric counterexample is simple and 3-connected

Fix g (or normalize to g=1). Choose a counterexample to (1) with r>=2 minimizing |V|+|E| over graphs and positive real edge lengths. This minimum exists as an integer, independent of any compactness in edge lengths.

The rank-two base case holds in every connected multigraph. It contains two distinct simple cycles. If they are edge-disjoint their total length is >=2g. If they share edges, the second has an excursion outside the first with distinct endpoints on the first, whose interior avoids the first; the excursion and the two arcs on the first give a theta (three internally disjoint paths). The sum of its three cycle lengths is twice its total length and is >=3g. Either way L>=3g/2. This also covers loops and parallel edges by interpreting cycles as above. Hence a smallest counterexample has r>=3.

Deleting a leaf and its edge preserves rank and decreases L. Suppressing a degree-two vertex preserves rank, total length, excluded-minor status, and the metric cycle lower bound, even if the new edge is parallel or a loop. A vertex incident only to a loop could occur only in a rank-one connected graph. Hence no degree-one or degree-two vertex exists. Removing a loop decreases rank by one and loses length >=g. Removing the longer of two parallel edges likewise decreases rank by one and loses length >=g/2, by the length bound on their 2-cycle. Either operation retains connectedness and r>=2; the smaller graph satisfies (1), and the lost length is at least 3g/8, enough for the unit rank change. Therefore the smallest counterexample is simple, of minimum degree at least three.

If G has a cutvertex, write it as two connected edge-disjoint subgraphs meeting exactly at that vertex, each containing an edge. Their ranks r1,r2 sum to r. Both have smaller size. If either rank is zero, the other has rank r and satisfies (1), already sufficient. If both are one, L>=2g and r=2. If one is one and the other >=2, L>=g+(3g/8)(r_other+2) >=(3g/8)(r+2). If both >=2, adding their bounds is stronger than (1). Thus no cutvertex. (A bridge in a simple connected graph of minimum degree three implies a cutvertex.) The graph is 2-connected.

If S={a,b} is a two-vertex separator, split the components of G-S into two nonempty groups. Let G1,G2 be the corresponding graphs including S, assigning any edge ab to just one side. Each component of G-S has neighbors in both a and b by 2-connectivity, so both sides are connected. They meet exactly in S and are edge-disjoint; hence r=r1+r2+1. Every interior vertex retains its degree >=3. A side that is a tree would have all its leaves among a,b, hence would be a path, impossible with an interior vertex of degree >=3. Thus r1,r2>=1. If both are one, L>=2g >=(3g/8)(3+2). If one is one and the other >=2, L>=g+(3g/8)(r_other+2) >=(3g/8)(r+2) (the added rank is two). If both >=2 the sum of the two bounds is again sufficient. Thus no such S, and G is 3-connected.

## 2. Two base types: planar and Wagner

For a connected planar graph of rank r>=2, embed it on the sphere. Euler gives f=r+1 faces. Each facial boundary walk contains a simple cycle, since the planar dual is connected with at least two vertices: each face is incident to a non-bridge edge, which appears only once on that face's walk. A closed walk with such an edge contains a cycle. Thus every face has metric boundary length >=g. Counting edge sides gives

    L >= g(r+1)/2 >= (3g/8)(r+2),

where the last inequality is equivalent to r>=2.

The Wagner graph W consists of an 8-cycle and its four opposite chords. Let X and Y be the total metric lengths of the cycle edges and chords. The four quadrilaterals formed by pairs of opposite cycle edges and the two joining chords have summed length X+2Y>=4g. The eight pentagons formed by one chord and either length-four arc of the 8-cycle have summed length 4X+2Y>=8g, or 2X+Y>=4g. Adding gives L=X+Y>=8g/3. Since r=12-8+1=5, this exceeds (3g/8)(5+2)=21g/8.

## 3. Orienting a Wagner decomposition by cycle rank

Use Wagner's classical theorem: an edge-maximal K5-minor-free graph is built by clique sums of order at most three of planar triangulations and the Wagner graph W; trivial complete bags can be admitted. Take an edge-maximal K5-minor-free supergraph on the vertices of the simple 3-connected counterexample. Record the clique sums as a tree decomposition whose bag torsos are these graphs. Contract redundant tree edges if one bag is contained in the other, retaining the larger torso; the incident adhesions remain cliques in it because the contained bag is a clique of size <=3. Every remaining tree edge is a proper separation of the actual graph, with vertices outside the adhesion on both sides. Since G is 3-connected, each adhesion has size three.

The Wagner graph has no triangle, so cannot meet another bag via an adhesion of size three. If the tree has a sole Wagner bag, the minimum degree >=3 of G and the cubic degree of W force G=W, already handled. A sole planar bag is likewise handled. Thus all bags are planar. Refine them along separating triangles until all triangles in each piece are facial; attach each old adjacent bag to a piece containing its entire adhesion. Such a piece exists since a clique cannot contain vertices strictly on opposite sides of a separating triangle. The refined tree decomposition retains clique adhesions and each new tree edge has vertices on both sides of its triangle. Each adhesion triple is now facial in its bag's planar torso. None of the added torso edges is assumed to belong to G.

Assign each actual edge of G to one bag containing both its endpoints, arbitrarily, exactly once. For a tree edge with adhesion S of size three, the two sides G1,G2 contain the union of bags on their respective sides and the actual edges assigned there. They share exactly S and have disjoint edges. Each is connected: every component of G-S within either side has neighbors in all three vertices of S, by 3-connectivity (otherwise its at most two neighbors separate it from the other side). All edges incident to a vertex outside S lie in its own side. Thus the sides have well-defined ranks and

    r(G)=r(G1)+r(G2)+2.

If both side ranks were >=2, the smaller graphs would satisfy (1), and addition would give exactly (1) for G. Consequently for every tree edge at least one side has rank <=1. Orient it toward a side of rank >=2 when one exists, otherwise arbitrarily. A finite oriented tree has a sink U. Every branch attached to U, including its adhesion triple, has rank zero or one, i.e. is a connected tree or a connected unicyclic graph. Each branch has a vertex outside U, and meets U exactly in its adhesion triple; distinct branches have disjoint vertices outside U and disjoint assigned edge sets.

## 4. At most one short branch per adhesion triple

Fix an adhesion triple S={a,b,c}. Let A be a branch attached there, with metric length L_A and rank r_A in {0,1}. Write D_A=d_A(a,b)+d_A(a,c)+d_A(b,c) for the sum of its three internal shortest-path distances.

If A is a tree then D_A<=2L_A, since each edge separates at most two of the three unordered terminal pairs. If A is unicyclic, let C be its unique cycle of metric length c_A>=g. Each bridge again contributes to at most two of the three distances. Project the three terminals to their attachment points on C. The sum of the three shortest cyclic distances between the projected points is at most c_A: take the three successive arcs of the cycle (with repetitions/zero arcs allowed), each dominating the corresponding shortest distance. Hence

    D_A <= c_A+2(L_A-c_A) <= 2L_A-g.

Call A short if L_A < (3g/8)(r_A+2). A short tree has D_A<3g/2; a short unicyclic branch has D_A<5g/4, also <3g/2.

For distinct branches A,B attached to S, shortest paths joining any given terminal pair in A and B have disjoint edges. Their union contains a simple cycle of length at most the sum of their lengths, even if both pass through the third terminal. Thus d_A(i,j)+d_B(i,j)>=g for every pair i,j of distinct terminals. Summing yields D_A+D_B>=3g. It follows that at most one branch on S is short.

## 5. Remove the long duplicates, leaving a planar graph

For each adhesion triple retain one branch attached there, preferring the short branch if there is one. Remove the interiors and assigned edges of every other branch. All removed branches have L_A >= (3g/8)(r_A+2).

Let R be the graph consisting of the central bag's actual assigned edges and all retained branches. It is connected, since every deleted branch attached at three terminals already joined within the retained branch on that triple. Replace each excursion of a path through a deleted branch by a walk in its retained counterpart to see this formally. Also R is planar. Draw the central planar torso, reserving its facial triangles. A tree or a unicyclic graph is outerplanar and can be drawn in a disk with the three specified terminals on the boundary in the order of the face (any cyclic ordering of three points is achievable by reflection and rotation). Insert each retained branch in its own facial triangle, and discard all auxiliary torso edges not actually assigned to the central bag. Actual terminal-terminal edges assigned to branches can be drawn inside their disks. Distinct face interiors are disjoint.

Each removed branch, when added back, meets the connected remainder exactly in its three terminals and has no edge in common. It increases rank by r_A+2. Thus

    r(G)=r(R)+sum_removed (r_A+2),
    L(G)=L(R)+sum_removed L_A.

If r(R)>=2 then the planar bound in Section 2 for R plus the long-branch bounds proves (1).

If r(R)<=1, at least one branch was removed, since r(G)>=3. Restore any one removed branch A. The restored graph R+A is planar: R itself is a tree or a unicyclic graph, hence outerplanar, and A is outerplanar. They meet exactly in three specified vertices. Embed one in each of two disks with common boundary carrying the three terminals; their union is planar. It has rank r(R)+r_A+2>=2 and obeys the planar bound. Every other removed branch still contributes at least (3g/8)(r_B+2); the same addition gives (1). Contradiction in all cases. This finishes the metric theorem.

## 6. Disconnected graphs and exact small exceptions

For ordinary unweighted graphs of girth at least 4k, use the additive potential P=3k n-(3k-2)m. A connected component of rank >=2 has P>=9k by (1). A unicyclic component has P=2n>=8k. A tree component on n_i>=1 has P=2n_i+3k-2>=3k. Thus a graph with a component of rank >=2 already has total P>=9k. A graph with at least two unicyclic components has P>=16k. A graph with exactly one unicyclic component and at least one tree component has P>=11k. For a forest of c>=1 components, P=2n+(3k-2)c, so P>=9k if n>=3k+1. For a single unicyclic component (connected graph), P>=9k iff n>=ceil(9k/2). Consequently for every finite simple (possibly disconnected) K5-minor-free graph of girth >=4k with n>=ceil(9k/2), the bound holds; the only possible exceptions at smaller orders are precisely forests with 2n+(3k-2)c<9k and connected unicyclic graphs with 2n<9k. At k=2, this recovers the small-order qualifications of the published girth-eight theorem (for nonempty connected graphs), while proving the sharp linear bound for every k>=2.

The metric theorem even applies for arbitrary real g>0 and yields m <= g/(g-8/3)*(n-3) for connected graphs of rank >=2 and unweighted girth g>8/3. Uniform k-subdivision of K3,t realizes equality at g=4k; for other girths sharpness/integer extremal corrections are separate questions.

## 7. Review status and obligations

This is a candidate complete proof of the conjectured sharp linear bound in the 2024 paper. This initial proof does not claim exact finite-order integer attainment away from the infinite equality sequence; the [subsequent proof](parity-exact-order-agent4.md) determines it. Neither establishes original priority in light of earlier conference announcements. The main independent-review obligations are: rank-oriented proper decomposition and the one-short-branch lemma; the outerplanar insertion and rank-zero/rank-one restoration; interpreting the published conjecture's small-order qualifications. No computational assumption, numerical optimization, or unproved graph-theoretic conjecture is used. Wagner's classical theorem is the sole substantial external theorem. No verified-count increment.
