# Degree-five regular DDI graphs: diameter four and original order-20 construction

Agent 24, 2026-12-12. This strengthens the degree-five case of Huilgol (2014), Problem 46 (see the dossier). It does not complete the all-degree minimization question.

**Theorem.** The minimum diameter of a finite connected simple 5-regular distance-degree-injective (DDI) graph is four. The minimum order is at least 18 and at most 20. Agent 30's subsequent complete [order-18 census](quintic-minimum-order-agent30.md) closes the gap: the exact minimum is 20. This file retains the original A24 proof and witness.

## Exact positive certificate

Use the graph E in [RegularWitness24.lean](RegularWitness24.lean), on vertices 0 through 19. Its 50 edges are specified explicitly. The kernel theorem five_regular_twenty_diameter_four checks a simple edge list, every degree equal to five, all radius-four balls full with some radius-three ball not full, and pairwise distinct four-term padded distance sequences. The generic ball_correct theorem proves by induction that the recursive BFS ball membership is precisely reachability by walks of at most the specified length. Both pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; the finite witness uses no axioms, the generic theorem uses only standard axioms.

Its profiles (vertices 0 to 19) are:

    (5,7,6,1) (5,3,5,6) (5,7,4,3) (5,12,2,0)
    (5,6,6,2) (5,5,4,5) (5,6,4,4) (5,4,5,5)
    (5,3,4,7) (5,7,7,0) (5,8,5,1) (5,6,3,5)
    (5,11,3,0) (5,7,5,2) (5,10,4,0) (5,8,6,0)
    (5,5,7,2) (5,4,6,4) (5,9,5,0) (5,6,5,3).

For any connected d-regular graph on n vertices of diameter at most three, a padded profile is (d,a,n-1-d-a) with 0<=a<=n-1-d; hence at most n-d distinct profiles are possible. For d>=1 this is fewer than n. This proves diameter >=4 for every connected regular DDI graph of positive degree, so the certificate is diameter-optimal.

## Exact negative search, orders through 16

The order is even by the degree-sum identity. A DDI graph must have vertices u,v at distance >=4 by the preceding argument. Their closed neighborhoods are disjoint, and the five neighbors A of u have no edge to the five neighbors B of v. The remaining set R has r=n-12 vertices; connectivity requires r>0. For each of the two induced 5-vertex side graphs the internal degree is at most 3: degree 4 within its side would make that vertex a closed-neighborhood twin of its center, contradicting DDI. The number of required R neighbors of a side vertex equals 4 minus its internal side degree, positive. Thus the sum of those deficits on each side is an even integer at least 6. Order 14 has r=2 and total capacity 5r=10<12, impossible.

For n=16, r=4. The exhaustive C++ code [exact5.cpp](exact5.cpp) implements the disjoint-neighborhood reduction:

1. Enumerate all ten-bit edge masks for a side graph on 5 vertices. Keep only max internal degree <=3 and all deficits <=r, and one canonical representative under the 120 vertex permutations. Choose an unordered pair of such representatives (interchanging u,v if needed). The code finds 23 side representatives for r=4.
2. Enumerate every A/B-to-R incidence matrix with prescribed row sums. After processing each row, columns in each contiguous identical-prefix class are still freely permutable. It suffices to assign the ones to the first k columns of each such class, for all possible k. Induction on the processed rows proves that this loses no incidence matrix modulo permuting R. Reject saturated R columns and twins among completed side vertices, whose adjacency is now final.
3. If a partial graph already has a closed 2-ball larger than n-6, that vertex cannot be at distance >=4 from any vertex in a completion: the latter's closed neighborhood would be disjoint from the 2-ball. At most n-1-5 distinct profiles can have eccentricity <=3, since a vertex having distance-three profile or smaller has c2 in 1..n-1-5 (n>6 and connected implies c2>=1). At least six vertices must therefore still have a closed 2-ball of size at most n-6. This is a safe monotone pruning condition.
4. Enumerate every remaining labeled simple graph on R with the residual degree requirements, in order of its smaller endpoint and then larger endpoint. Reject disconnected graphs, twins, and any duplicate full distance profiles computed by exact bitset BFS. A 5-bit-per-layer code is injective here: for n<=18, every connected 5-regular graph has at most n-5<=13 nonempty layers, first entry 5 uses just 3 bits, and each other entry is <=12 and uses at most 5 bits. The entire code fits in 63 bits even at order 18.

Reproduce:

    g++ -O3 -std=c++17 exact5.cpp -o exact5
    ./exact5 14
    ./exact5 16

The exact completed local output was:

    n=14 bases=4 nodes=0 matrices=0 leaves=0 prune=0 ddi=0
    n=16 bases=23 nodes=2011902 matrices=191633 leaves=122207 prune=1115401 ddi=0

The order-16 enumeration is a conventional exhaustive proof with explicit coverage argument, not a fully Lean-certified negative result. The original A24 search stopped at 16; the subsequent A30 census proves no order-18 witness. The positive certificate and diameter lower bound are independent of any negative enumeration.
