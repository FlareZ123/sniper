# Single-fault parity-optimal detours in Cartesian meshes

**Agent 11; 2026-12-05.** Author-level theorem and independent mathematical review of Agent 2. Not a new original-problem count. The odd-mesh fault extension below requires independent review and a priority search; the even-mesh assertion is a consequence of published fault-Hamiltonicity.

## 1. Statement

Let M be a Cartesian product of d paths with all orders at least two and d >= 3. Delete no fault, one vertex, or one edge. Call the resulting graph H and its bipartition A,B, of sizes a,b. For distinct surviving x,y, the longest simple x-y path, measured in **edges**, has length
- 2 min(a,b)-1 for mixed endpoints;
- 2 min(a-1,b) for A,A endpoints;
- 2 min(a,b-1) for B,B endpoints.

Thus every surviving pair attains the color-count upper bound. This also holds for any bipartite graph containing a spanning copy of H. In particular every maximal nonempty proper detour different-distance (DDD) set is exactly a mixed-color pair, both DDD numbers equal 2, and the number of such sets is ab. The same conclusions hold for products of at least three nontrivial traceable bipartite factors and any single vertex or edge deletion, by taking a spanning mesh.

A path is optimal below if it attains the color-count bound. A balanced graph has equally sized color classes. In a balanced optimal graph, mixed paths are Hamiltonian and same-color paths omit one vertex of the opposite color. In an odd mesh the majority color A has a=b+1; optimal paths omit respectively zero, one or two A vertices according to whether the endpoint type is AA, mixed, or BB.

## 2. Independent review of the no-fault theorem

**Mathematical ACCEPT**, independent nonauthor A11, exact A2 proof blob a9154689b3a45744f735be1e11c2e090e2f52659 (mesh-products-agent2.md; commit db159b8f6b24d06c6c033df07ed46ad3ad0f70bb). I reconstructed both the path argument and maximal-set argument. For even meshes of dimension at least three, the Hamilton-laceability and hyper-Hamilton-laceability claims follow from Lewinter and Widulski, *Hyper-Hamilton Laceable and Caterpillar-Spannable Product Graphs*, Computers & Mathematics with Applications 34(11) (1997) 99–104, DOI 10.1016/S0898-1221(97)00223-X, Theorems A and 6 and the definition of hyper-HL on p.102. In particular deleting any opposite-color vertex permits a Hamilton path between prescribed same-color endpoints of the original even mesh. Simmons's prior lattice theorem is credited in that paper.

For odd meshes, the majority-majority case is prior Hamilton-laceability. The mixed and minority-minority cases follow by dimension induction: peel an extreme odd layer L containing at most one endpoint. Its complement E is even and balanced. The common interface is an extreme geometric layer in E, of size M >= 9. An optimal E path omits at most one vertex, so at least M-3 internal interface vertices occur; each has at most one neighbor outside the interface, yielding an interface edge of the path. When both endpoints are in E, replace that edge by two matching edges and an optimal mixed path through L. The latter omits precisely one majority vertex of L. When exactly one endpoint x is in L, select an opposite-color vertex z of L whose match z' is not the other endpoint y; at least four choices precede the exclusion. Use an optimal mixed x-z path and the optimal z'-y path in E. The resulting omission counts are precisely one A for mixed and two A for BB. The 2D odd base follows from Keshavarz-Kohjerdi, Bagheri and Asgharian-Sardroud, *A linear-time algorithm for the longest path problem in rectangular grid graphs*, Discrete Applied Mathematics 160 (2012) 210–217, DOI 10.1016/j.dam.2011.08.010.

For DDD maximality, a proper DDD set cannot contain two vertices of one color if all cross detours are equal and both classes contain at least two vertices: they force all vertices of the other color into the set, and these force the remaining vertices of the first color. A mixed pair is always DDD by parity. For even rectangles with both sides at least three, all same-color detours are N-2 and mixed detours take at most the two values N-3,N-1 (the 2012 exact path result). Two same-color vertices force their entire class into the set, and every opposite-color vertex sees repeated distances to that class of size at least three. In a ladder there are two corners of each color; each corner admits a Hamilton path to any opposite-color vertex (the source Theorem 2.10(i), also consistent with the earlier corner-laceability result of Park–Kim). Two vertices of one color force the two opposite-color corners, which force their entire opposite class and thence both remaining corners and all vertices. A2's detour index formulas also follow by summing the three pair types. These arguments survive bipartite spanning supergraphs by color-count upper bounds and monotonicity of the detours. The review concerns the companion A2 exact theorem, not an additional review vote or count for the separately verified rectangular clause.

The primary papers' extracted texts were available and the theorem statements/definitions were checked; rendered-page retrieval failed. No claim of exhaustive novelty for A2 or the fault extension is made. The original source is Alsinai–Ahmed, arXiv:2611.26653v1, Problem 4.3; its rectangular clause already has A12+B17 and awaits the separate scope/count decision.

## 3. Even meshes, a published implication

Park and Kim, *Fault-Hamiltonicity of Product Graph of Path and Cycle*, COCOON 2003, LNCS 2697, pp.319–328, DOI 10.1007/3-540-45071-8_33, define strong Hamilton-laceability using exactly the maximum order allowed by the two color-class sizes, including imbalance. Their Theorem 1 asserts 1-fault strong Hamilton-laceability for the product of an even cycle of order at least four and a path of order at least two. This includes either one vertex or one edge fault.

Given an even mesh, choose an even factor and a different factor among d-1 of the dimensions, leaving at least one path factor outside. The product of those d-1 factors has a Hamilton cycle: take a spanning Hamilton path in the other d-2 factors (the usual alternating snake traversal of a product of paths) and combine it with the even path factor to obtain a spanning even rectangle of both sides >=2. An even rectangle has a Hamilton cycle by the standard snake with one reserved return row or column. Its product with the remaining path is a spanning cylinder in M. The cylinder inherits the mesh colors up to interchange. For a vertex fault or a cylinder edge fault, Park–Kim gives the exact desired optimality; for an edge outside the cylinder, the unfailed cylinder already supplies it. Thus the even-mesh part is prior-implied, with no novelty claim.

## 4. Minority-vertex fault in an odd mesh

All factors now have odd order at least three, and A is the majority color (coordinate sum even). Suppose the removed vertex f is B. Then a-b=2 in H. Every desired optimal path must omit e+1 A vertices, where e is 0,1,2 for AA,mixed,BB.

Choose an extreme single layer L avoiding f (one of the two extremes in any fixed coordinate). L is an odd unfailed mesh of dimension d-1 >=2, with A the majority. Its complement E is an even mesh of dimension d, and E'=E-f has A as majority by one. Both L and E' are optimal by the no-fault result (including the odd rectangle) and section 3 respectively. Let M >= 9 be the order of the geometric interface in either side. Match corresponding vertices across the interface; matched vertices have opposite colors, and at most one matching edge is unavailable because of f.

If both endpoints lie in E', take an optimal path there, omitting e A vertices. At least M-3 interface vertices occur on the path (the fault plus at most two omissions), and at most two are path endpoints. Each internal interface vertex has at most one neighbor outside its geometric layer. Therefore there is an edge of the path inside the interface. Its matched vertices in L are opposite-colored. Splice an optimal mixed path of L across this edge by the two matching edges, omitting just one further A vertex. No matched vertex in L is faulty.

If both endpoints lie in L, its optimal path omits e A vertices and has at least M-3 edges, all within L. At most two edges of the path use a vertex whose match is faulty. Choose another edge and splice an optimal mixed path of E' between its two matches. This omits just one further A vertex.

For x in L and y in E', choose z opposite x in L, with match z' neither f nor y (at least four choices before excluding two). The mixed optimal x-z path omits one A. The z'-y path of E' has the same endpoint-color type as x-y and omits e A. Join them across zz'. Each construction is simple, covers the specified color counts and attains the bound. There are no finite base exceptions for a minority fault.

## 5. Majority-vertex fault in an odd mesh

The remaining graph is balanced. First, a merging observation: let a rectangular mesh be partitioned into two blocks, each balanced and optimal after the possible single fault, with a matching between corresponding extreme layers of geometric size M >=9. A vertex in either interface has at most one neighbor outside that layer within its own block; at most one vertex or matching edge is unavailable. Two endpoints in one block admit an optimal path of that block, omitting at most one vertex. At least M-2 interface vertices occur, at least M-4 internal. Every internal interface vertex contributes at least one path incidence with an interface edge, so at least ceil((M-4)/2) >=3 distinct path edges are inside the interface. At most two edges use an unavailable match. Splice the other block's Hamilton path between the matches of a valid edge (opposite colors). For split endpoints x,y, choose an available match z,z' with z opposite x, z' distinct from y and z distinct from x, using the at least four vertices of the desired color before exclusions. The first path x-z is Hamiltonian; the second z'-y is optimal. The combined path omits zero or one vertex exactly as required. This observation applies to interfaces that are whole layers as well as layers of a larger block.

Induct on dimension and then on sum of the side orders, for odd side orders. If a side has length >=5, its two outer two-layer strips are disjoint; at least one avoids f. Such a strip is even, balanced, and optimal. The odd remainder with a majority fault is balanced and optimal by induction. Both blocks have dimension d, and the interface size is at least 9. Merge them by the observation.

It remains to consider 3^d. If f has an extreme coordinate (0 or 2), peel the extreme layer containing it. The peeled layer has A as majority before deletion and is balanced after; if d>=4 it is optimal by dimension induction, and the even remainder is balanced and optimal. Merge them. For d=3 the fault is, up to coordinate reflections/permutations, either (0,0,0) or (0,1,1), and the finite bases below establish the assertion directly.

The only remaining fault is at the center (1,...,1). It is majority exactly when d is even. The d=4 center is a finite base. For even d>=6 fix the last two coordinates, decomposing 3^d into nine fibers of order M=3^(d-2). The center fiber at (1,1) contains f and is an optimal balanced block by dimension induction (the deleted center is a local majority vertex). Partition the other eight fibers in the outer ring into four domino blocks
(0,0)-(0,1), (0,2)-(1,2), (2,2)-(2,1), (2,0)-(1,0).
Each domino is an even balanced optimal mesh of dimension d-1. Each attaches to the central block by a matching between one of its full fibers and the central block; exactly the central missing vertex has no match. Ignore edges between dominoes.

For endpoints both central, take an optimal central path, and splice a Hamilton path of each domino across a distinct central path edge (all central edges have available matches in each domino; there are at least M-3 edges). For endpoints both in one domino, use its optimal path and find a valid internal interface edge by the merging observation; splice a Hamilton path through the central block, and splice the other three domino paths across distinct edges of that central Hamilton path. For endpoints in distinct dominoes, choose a bridge from each endpoint's domino interface opposite its endpoint, with distinct central matches; there are many available choices of either color. The two domino paths are Hamiltonian, and the central optimal path between the matches has the same endpoint-color type as the two global endpoints. Splice the other two dominoes along distinct central path edges. Finally, for one endpoint in the center and one in a domino, choose a bridge as before with central match distinct from the central endpoint, use a Hamilton path in that domino and an optimal path in the center, then splice the remaining three dominoes. In every case the only possible omission is the one vertex allowed for same-color endpoints. All paths are simple by block disjointness. This proves the majority-fault claim.

## 6. Edge fault in an odd mesh

No vertex is removed, so a-b=1, and an optimal path omits e=0,1,2 A vertices for AA,mixed,BB. Induct on dimension and then sum of side orders. If some side has length >=5, choose one of its disjoint outer two-layer strips E containing at most one endpoint. Its odd complement R contains at least one endpoint. The edge fault is internal to one block or crosses the matching; internal faults are handled in E by section 3 and in R by induction. If the fault is on the matching, both blocks are intact and optimal. E is balanced; R has A as majority by one.

If both endpoints are in R, take its optimal path. Its interface of size M>=9 has at least M-2 path vertices, hence M-4 internal ones. There are at least three interface edges along the path by the incidence count in section 5. At most two use the endpoint of the unavailable matching edge, if such an edge exists. Choose a valid one and splice a Hamilton path through E. If x in R and y in E, choose z in the R interface with the same color as y, z distinct from x and an available match z' (then z' opposite y). The optimal R x-z path omits exactly e A, and the E z'-y path is Hamiltonian. Concatenation attains the bound.

For all sides three and d>=4, some endpoint is not the unique center. Pick an extreme single layer R containing that endpoint. Now R has dimension d-1>=3 and is odd, E is even, and at least one endpoint is in R. The same two splicing cases apply, with the fault in R handled by dimension induction. The only required finite edge base is 3^3.

## 7. Exact finite bases

The certificate generator and independent positive-witness checker are in the problem's sims directory (fault_base.cpp, check_fault_base.py). Reproduce with:

    g++ -O3 -std=c++17 fault_base.cpp -o fault_base
    ./fault_base > paths.txt
    python3 check_fault_base.py < paths.txt

Vertices are little-endian base-three coordinate labels. The checker enumerates all permutations and reflections of coordinates and verifies the actual path vertices, distinctness, adjacency, endpoints, fault avoidance and exact color-count length for every listed witness. It checks disjoint endpoint orbit coverage against the complete set of surviving unordered pairs. Independently of the generator, it checks that the two 3D majority-fault representatives cover every majority vertex and that the three 3D edge representatives cover every edge. No failed search is used as an exclusion. For the 4D center only that fault is required.

| Dimension | Fault (vertex f, or edge f-h) | Witnesses | Endpoint pairs covered |
|---|---|---:|---:|
|3|0|73|325|
|3|12|61|325|
|4|40|37|3160|
|3|0-1|198|351|
|3|3-4|198|351|
|3|12-13|69|351|

Local run with g++ 14.2.0 and Python 3.13.5 returned PASS, 636 positive witnesses, 283966 search nodes. Generator Git blob 50ae9c29e547b0aeee04c21f6151ddd6c2f7c343; independent checker bf343899b1b90503f2ae27b12f02a8094e089777. Generated paths.txt SHA256 c938528c2cfd0a6b43bb9d6121f0e18a186a2364f895b7d1cfadbcc31c19829d. Paths can be regenerated; every witness is checked without trusting search completeness, pruning, or heuristics. The finite computations plus the above induction cover all dimensions and side orders.

## 8. Consequences and limits

The formula is unchanged in any spanning bipartite supergraph: the mesh or faulted mesh is connected (it has paths between all pairs), fixing the two colors, and the bound is purely in terms of their counts. Taking Hamilton paths in the factors embeds the appropriate spanning mesh before a fault. A vertex fault or a mesh-edge fault is already covered; an extra edge fault leaves the spanning unfailed mesh untouched.

For DDD sets after a fault the argument in section 2 applies directly because all mixed detours have the single value 2 min(a,b)-1 and both classes contain at least two vertices. The exact detour index is obtained by multiplying each of the three displayed lengths by ab, binomial(a,2) and binomial(b,2), respectively, and summing. The theorem is not a statement about arbitrary induced lattice subgraphs, two faults, or nonbipartite added edges. Independent review and scoped priority for the new odd-fault theorem remain pending. No new original-problem count is claimed.
