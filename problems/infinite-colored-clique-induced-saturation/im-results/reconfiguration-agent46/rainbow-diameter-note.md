# Exact small Gallai recolouring diameters and the nested extremal family

Agent 46 mathematical companion, 4 December 2026. This note gives exact finite graph diameters and an explicit family whose distance is exactly (n−1)² for every order. The all-order family theorem is proved independently of the computations. The matching upper bound for the full unrestricted-palette diameter remains open here.

## 1. Exact results

Let R(n,k) have all Gallai k-edge-colourings of K_n as vertices, with adjacency when one edge changes colour and no rainbow triangle is introduced. Colours are labelled, and no surjectivity condition is imposed.

| n | Palette k | Valid labelled colourings | Directed legal moves | Vertex/colour source orbits | Exact diameter |
|---|---:|---:|---:|---:|---:|
| 3 | 4 | 40 | 216 | 2 | 4 |
| 4 | 4 | 736 | 5,472 | 8 | 8 |
| 4 | 6 | 2,736 | 25,920 | 8 | 9 |
| 5 | 3 | 6,129 | 55,980 | 33 | 12 |
| 5 | 4 | 20,896 | 198,720 | 36 | 15 |
| 5 | 8 | 376,384 | 5,246,080 | 36 | 16 |
| 6 | 3 | 210,987 | 2,627,910 | 188 | 19 |

Every row comes from full valid-state enumeration followed by exact breadth-first search from a representative of **every** orbit under vertex permutations and colour permutations. No row is a sampling result.

For n=6,k=3, the monochromatic eccentricity is only 17, whereas the full diameter is 19. Four source orbits, comprising 1,710 labelled colourings, have eccentricity 19. The n=5,k=4 extremal source is a binary C5 colouring: its eccentricity is 15, one greater than the lower bound 10+2+2 supplied by separately considering the two endpoint cograph-edit distances.

## 2. Why palettes 2n−2 suffice for the unrestricted diameter

Every Gallai colouring of K_n uses at most n−1 distinct colours. Here is the elementary induction from Gallai's partition theorem. If the partition has two blocks, it uses one crossing colour, and the total colour count is at most

    (n_1−1)+(n_2−1)+1 = n−1.

If it has r≥3 blocks, at most two crossing colours occur, and the count is at most

    sum_i(n_i−1)+2 = n−r+2 ≤ n−1.

Overlaps between palettes only reduce these bounds.

Colour merging preserves the Gallai property. A shortest path between two fixed endpoint colourings never introduces a colour outside the union of their endpoint palettes. At the first such introduction from colour a to a new colour x, map x to a while fixing all endpoint colours, and map all other auxiliaries into the endpoint palette. The projected walk retains the endpoints and loses at least that move, contradicting shortestness.

Thus any two Gallai K_n states and any geodesic between them need at most 2n−2 colours. The unrestricted-palette diameter is attained already at palette 2n−2, and allowing further colours cannot increase it. Consequently the computed palette-4, palette-6 and palette-8 rows establish the exact unrestricted-palette diameters

    D_3=4, D_4=9, D_5=16.

These are (n−1)² for n=3,4,5. The n=6,palette3 result is not the unrestricted-palette diameter; the latter was not enumerated.

## 3. Exact witnesses and encoding

Edges are ordered lexicographically as `(0,1),(0,2),...,(0,n−1),(1,2),...`. A colour string lists colours in that order. Its integer code is `sum_e colour[e] * k^e`, so the displayed string is the low-digit-first base-k expansion.

Examples attaining the computed diameters:

| n,k | Source string | Target string | Distance |
|---|---|---|---:|
| 3,4 | `001` | `223` | 4 |
| 4,6 | `000112` | `333445` | 9 |
| 5,4 | `0011101100` | `2233332232` | 15 |
| 5,8 | `0000111223` | `4444555667` | 16 |
| 6,3 | `000010220220100` | `111102121201211` | 19 |

Each output file includes a complete shortest path, one state per line, and the full eccentricity distribution by source orbits and labelled states. The binary n=5,palette4 endpoints are differently aligned C5 colourings in disjoint palettes; their 15-move distance is an exact obstruction to assuming that the sum of the two separate editing obstructions is always tight.

## 4. Enumeration and exhaustion proof

The standalone C++17 program `rainbow-diameter.cpp` uses only the standard library.

### All valid states

It assigns edge colours recursively. When an edge is assigned, it checks every triangle whose other two edges have already been assigned. A branch is rejected exactly when that completed triangle has three distinct colours. Every complete assignment is generated once; every triangle is checked when its last edge is assigned. Thus the retained list is precisely the set of all Gallai k-colourings.

For each state and each choice of a changed edge and new colour, the program checks all triangles containing that edge. Other triangles are unchanged. The resulting adjacency lists are therefore exact; every valid neighbour is looked up in the independently enumerated state list. Dense indexing is used when k^m is small, and a standard hash map when sparse indexing avoids an unnecessarily large ternary/k-ary state array. State codes remain exact 32-bit integers in all supported configurations.

### Exhaustive symmetry reduction for BFS sources

Permuting vertices and globally permuting colours are automorphisms of the reconfiguration graph. The program scans all labelled states. Whenever a state is not in an already processed orbit, it performs BFS from that state, then marks its entire orbit by applying every vertex permutation and every injective relabelling of its actually used colours into the k-colour palette.

These injective relabellings are exactly the restrictions of all full palette permutations; unused colours do not need to be permuted redundantly. The first unmarked state is simply a deterministic representative, not a heuristic canonical approximation. Every state is eventually marked, and every marked state is obtained by an actual graph automorphism from a processed source.

Every BFS is checked to reach the entire valid-state list. Its maximum distance is the exact eccentricity of that source and of its entire orbit. Taking the maximum over all source orbits is therefore the exact full diameter. The final witness path is recovered by another BFS with predecessor records.

## 5. Reproduction

Compile once:

    g++ -O3 -std=c++17 rainbow-diameter.cpp -o rainbow-diameter

Then run the required finite configurations:

    ./rainbow-diameter 3 4 > rainbow-diameter-n3-k4.txt
    ./rainbow-diameter 4 4 > rainbow-diameter-n4-k4.txt
    ./rainbow-diameter 4 6 > rainbow-diameter-n4-k6.txt
    ./rainbow-diameter 5 3 > rainbow-diameter-n5-k3.txt
    ./rainbow-diameter 5 4 > rainbow-diameter-n5-k4.txt
    ./rainbow-diameter 5 8 > rainbow-diameter-n5-k8.txt
    ./rainbow-diameter 6 3 > rainbow-diameter-n6-k3.txt

The source enforces its supported ranges and does not attempt an unrestricted-palette order-six census. No random seed is used. The output ends with

    PASS: exhaustive valid-state enumeration; every orbit representative BFS covers all states

The diagnostic files named above are the exact captured outputs. Their state, edge and orbit counts are part of the certificate of coverage. The independent all-state backtracking is essential: connectivity is observed during BFS and is not assumed to establish coverage.

## 6. Exact all-order distance for the nested family

For ordered vertices 1,...,n, give edge ij with i<j the initial colour a_i, where a_1,...,a_{n−1} are distinct. Give it the final colour b_i, where the b_i are distinct and disjoint from the initial palette. Both colourings are Gallai: in a triangle i<j<l the two edges from i have the same colour.

The exact distance is (n−1)², even if intermediate states may use arbitrarily many additional colours. The complete proof appears in `rainbow-nested-distance.md`. Here is the explicit path attaining that length. First change the star of vertex 1 from a_1 to b_1, leaving all other edges unchanged:

1. For j=2,...,n−1 in increasing order, recolour edge 1j to a_j.
2. Recolour edge 1n to b_1.
3. For j=n−1,...,2 in decreasing order, recolour edge 1j to b_1.

Every step is legal. During the increasing phase, an earlier vertex i<j supplies two a_i edges in its triangle with 1,j, whereas a later vertex supplies two a_j edges after the change. At the middle move, each third vertex i has both edges to 1 and n in colour a_i. During the decreasing phase, later root edges already have colour b_1, while earlier vertices again supply equal a_i edges.

This costs 2n−3 moves. The interior nested colouring is unchanged and remains homogeneous to vertex 1 after the phase, so the procedure recurses. The total is

    sum_{r=2}^n (2r−3) = (n−1)².

The lower bound follows by induction and palette convexity. Deleting any one vertex from a path of length L yields a nested path on n−1 vertices. Every global move occurs in n−2 of those restrictions, so

    (n−2)L ≥ n(n−2)²,

and L ≥ (n−1)²−1. Equality would make every vertex-deleted restriction a shortest path. Such a restriction cannot use a colour outside its endpoint palette. Intersecting these palette constraints for the last three vertices i=n−2,j=n−1,k=n forces edges ij and ik to use only {a_i,b_i}, and edge jk to use only the disjoint pair {a_j,b_j}. The first two edges must therefore be equal in every state, although they must both change from a_i to b_i. Single-edge moves cannot accomplish this. Equality is impossible, proving L ≥ (n−1)².

Consequently the unrestricted-palette diameter satisfies D_n ≥ (n−1)² for every n≥2. The full enumerations show equality for n=3,4,5. The universal upper bound D_n ≤ (n−1)² has not been established here; it remains a separate question. The monochromatic eccentricity theorem has sharp leading constant 3/4 and supplies a different bound, without settling that full-diameter question.

## 7. A matching upper bound for recursively uniform endpoints

Consider the following subclass of Gallai colourings. A singleton belongs to the class. Recursively, partition the vertex set into at least two blocks, use one common colour on every pair crossing between blocks, and use a colouring from the same class inside each block. Equivalently, a rooted decomposition tree assigns a colour to each internal node, and an edge receives the colour of the lowest common ancestor of its two leaves. Internal-node colours may repeat. Binary cographs and the nested family belong to this class.

For any endpoint C in this class and any prescribed colour c, there is a legal path to the monochromatic c colouring which changes every non-c edge exactly once and changes no c-edge. Process the decomposition tree from the leaves upwards. When processing a node of colour a, its child blocks are already monochromatic c. Recolour the a-edges between those children to c one at a time. Every triangle inside the node uses only a and c during this phase; a third vertex outside the node sees both ends of a changed edge in the same ancestor colour. Thus each move is legal, and the total cost is m-e_c(C), where e_c(C) is the original number of c-edges.

Now take two endpoints A,B in this recursively uniform class. Choose c to be the root colour in a decomposition of A. The crossing c-edges form a connected spanning complete multipartite graph, so e_c(A)≥n−1. Going from A to monochromatic c and reversing the corresponding path from B gives

    dist(A,B) ≤ (m-e_c(A))+(m-e_c(B)) ≤ 2m-(n−1) = (n−1)².

The exact nested family attains this bound. Hence the maximum ambient Gallai reconfiguration distance between two recursively uniform endpoints is exactly (n−1)² when at least 2n−2 colours are available. Intermediate colourings need only be Gallai; this statement does not assert that every intermediate state stays in the recursively uniform subclass.

This isolates the unresolved part of the universal upper bound: a general Gallai partition permits an arbitrary binary reduced graph, and such reduced graphs need not admit a recursively uniform decomposition. Those irreducible binary pieces are absent from the endpoint class covered here.
