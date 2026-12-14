# Exact small-degree shape-(L) minima

This appendix supplements [the sharp-bound companion](sharp-shape-l-bounds-agent124.md) and keeps all of its hypotheses and notation. It establishes exact minima 5, 6, and 6 for composite degrees 8, 10, and 12, respectively. Together with the main proof and companion, this determines the minimum shape-(L) connectivity at every degree from 3 through 13. No independent persistent-identity review is claimed here.

Write m_L(d) for the least vertex connectivity among finite connected simple d-regular graphs of shape (L). The shape is defined using the full automorphism group. For every d≥3 the class is nonempty, by the row-clique construction in the main manuscript.

## 1. Local consequences of the atom structure

Assume κ<d. Let A be an atom; H=G[A]; a=|A|; r the internal degree; b=d−r the external degree; and W_A=N(A), of size κ. Each w∈W_A has t neighbors in A, and each w∈W has neighbors in exactly k atoms. Thus

    ab=κt,     d=kt,     a≥2,     1≤b≤min(d−1,κ),     a+b≥d+1.

In particular b≤κ because the b distinct external neighbors of a vertex of A all lie in the κ-element set N(A). Likewise t≤a. These finite simple-graph bounds are included in every factor-list feasibility check below.

The setwise stabilizer J=Aut(G)_A is transitive on the vertices and on the edges of H. It is also transitive on W_A and on the incidences between A and W_A. For the latter assertion, carry any chosen crossing edge incident with A to another such edge. The endpoints in the invariant vertex orbit U must be carried to each other, so the image of A is an atom meeting A and hence equals A.

For x∈A write L(x)=N(x)∩W_A, a b-element subset of W_A. Two useful consequences are:

1. The value |L(x)∩L(y)| is constant over H-edges xy.
2. For every x∈A,

       sum_{y∈A, y≠x} |L(x)∩L(y)| = b(t−1).            (1)

The second identity counts pairs (w,y), first by w∈L(x): each of the b possible w has exactly t−1 other neighbors in A.

### Lemma 1: the one-neighbor case at prime internal degree

If b=1 and r=d−1 is prime, then κ<d is impossible.

**Proof.** The companion proves that the unique-neighbor fibers in A are independent sets, each of size t. The graph H is vertex- and edge-transitive under J and has odd degree r. (The only relevant prime r is odd: composite d≥4.) Such an action is arc-transitive. Indeed, otherwise the two orientations of each edge form two different arc orbits. One orbit would have exactly one arc over every edge; vertex transitivity would make its outdegree r/2 at each vertex, impossible for odd r.

Fix x∈A. Arc transitivity makes J_x transitive on N_H(x), while J_x preserves the partition of this neighborhood into its nonempty intersections with the other fibers. Therefore the number ℓ of such nonempty intersections divides r, and the intersections have equal size. Since r=kt−1>t, at least two fibers are met; meanwhile ℓ≤κ−1<d−1=r. This contradicts primality of r. ∎

### Lemma 2: four hubs do not support a large cocktail-party atom

Suppose |W_A|=4, b=2, and H is the complete graph on 2s vertices minus a perfect matching, with s≥4. Then this atom structure is impossible.

**Proof.** Let c be the constant value of |L(x)∩L(y)| on H-edges. The value c=0 is impossible: H contains a triangle, whose three 2-element labels would be pairwise disjoint subsets of a 4-element set. The value c=2 is impossible: adjacent vertices would have identical labels and connectedness of H would make every label identical, leaving two hubs with no neighbors in A. Hence c=1.

Partition the six 2-element subsets of W_A into their three complementary pairs. Vertices belonging to different nonedge-pairs of H are adjacent. Their labels therefore can neither be equal nor complementary. Consequently different nonedge-pairs of H cannot use the same complementary-pair class of labels. Every nonedge-pair uses at least one such class, so there are at most three nonedge-pairs. This contradicts s≥4. ∎

### Lemma 3: a nine-regular atom with four five-element fibers

The case b=1, r=9, κ=4, and t=5 is impossible.

**Proof.** As in Lemma 1, J acts arc-transitively on H. The neighbors of a vertex occupy ℓ≥2 of the three other fibers, with ℓ dividing 9. Thus ℓ=3, and each vertex has exactly three neighbors in every other fiber.

Fix distinct fibers F_i,F_j. The bipartite graph P of H-edges between them is 3-regular on 5+5 vertices. The subgroup of J preserving both fibers individually is transitive on these edges: use arc transitivity to carry any oriented edge from F_i to F_j to another. It is also transitive on each of F_i,F_j because every vertex has an edge to the other side.

The bipartite complement Q=K_{5,5}\P is 2-regular. Its components are even cycles, and the same group is transitive on each side. All components thus have the same size, with at least two vertices on each side. Since there are five vertices on each side, Q must be a single cycle C_10. The restriction of our group to F_i∪F_j is contained in the part-preserving automorphism group of C_10, of order 10. A group with at most ten distinct permutations cannot act transitively on the fifteen edges of P. Contradiction. ∎

## 2. Degree eight

The companion gives κ≥4. To rule out κ=4, its stronger inequality κ≥k+2 gives k=2, so t=4 and ab=16. With the feasibility conditions a≥2, 1≤b≤4, and a+b≥9, the only possibilities are

| a | b | r=8−b |
| --- | --- | --- |
| 16 | 1 | 7 |
| 8 | 2 | 6 |

The first is ruled out by Lemma 1. The second makes H the complete graph on eight vertices minus a perfect matching and is ruled out by Lemma 2. Therefore κ≥5.

The line-graph construction with q=5 has degree eight and connectivity five. Thus

    m_L(8)=5.

## 3. Degree ten

Again κ≥4. If κ=4, the divisibility d=kt and κ≥k+2 force k=2,t=5. The feasible factorizations ab=20 are (a,b)=(20,1) and (10,2). The first is Lemma 3; the second is Lemma 2. Hence κ≠4.

If κ=5, then k≤3 and k divides ten, so k=2,t=5 and ab=25. The only feasible factorization is (a,b)=(25,1), giving an internal graph of odd order 25 and odd regular degree 9. Its degree sum would be odd, contradicting the handshaking identity. Therefore κ≥6.

The line-graph construction with q=6 has degree ten and connectivity six. Thus

    m_L(10)=6.

## 4. Degree twelve: lower bound

The companion gives κ≥4. Lemma 1 rules out b=1 because r=11 is prime.

If κ=4, then k=2,t=6 and ab=24. With b≥2, the only feasible factorization is (a,b)=(12,2). This makes H a cocktail-party graph with six nonedge-pairs and is ruled out by Lemma 2.

Suppose κ=5. The bound κ≥k+2 permits k=2 or 3. For k=3,t=4, the b≥2 part of the companion gives κ≥2k=6, so k=2,t=6. Then ab=30. With b≥2 the only feasible pairs are (a,b)=(10,3) and (15,2).

For (a,b)=(10,3), the internal degree is nine and H=K_10. Therefore all distinct label pairs have the same intersection c. Identity (1) gives 9c=3(6−1)=15, impossible because c is an integer.

For (a,b)=(15,2), form the simple support graph R on the five hubs: a pair is an edge of R exactly when it occurs as L(x). The transitive action of J on A and on W_A makes R vertex- and edge-transitive, and all its label fibers have the same positive multiplicity m. Its positive regular degree is even and at most four, since it has five vertices. Thus R is either C_5 or K_5. The equation 15=m|E(R)| excludes K_5 and gives R=C_5,m=3.

Fix x∈A. There are exactly two other vertices with the same label as x, six vertices whose labels meet L(x) in one hub, and six whose labels are disjoint from L(x). By the constant-intersection property on H-edges, all neighbors of x must lie in just one of these three classes. Its internal degree is therefore at most six. But r=12−2=10, a contradiction.

Both κ=4 and κ=5 are impossible, proving κ≥6.

## 5. Degree twelve: construction attaining six

Take two disjoint copies A_0,A_1 of K_{3,3,3,3}. Label the four parts of each copy by 1,2,3,4. Add six hubs w_{ij}, one for every 2-element subset {i,j} of [4]. Join each U-vertex in part i to the three hubs w_{ij} with j≠i, and add no other edges.

Each U-vertex has nine internal neighbors and three hub neighbors. Each hub has six neighbors in each copy. Thus the graph has 30 vertices and is 12-regular.

Global permutations of [4], independent permutations inside each of the eight 3-element parts, and interchange of the two copies are transitive on U, on W, on the internal edges, and on the crossing edges. A U-vertex lies in 36 triangles: 27 inside its complete multipartite copy and nine using a hub. A hub lies in 18 triangles: nine in each copy. These counts distinguish U and W under the full automorphism group, proving shape (L).

Deleting the six hubs disconnects the two copies. Conversely, delete at most five vertices. Each copy of K_{3,3,3,3} has at least seven surviving vertices, hence has surviving vertices in more than one part and is connected. At least one hub survives. Every surviving hub retains a neighbor in each copy, since it started with six neighbors there and at most five vertices in total were deleted. It therefore connects the two copies, and every other surviving hub also attaches to them. The remaining graph is connected. Thus κ=6 and

    m_L(12)=6.

## 6. The complete degree range 3 through 13

The main manuscript supplies m_L(d)=d for prime d≥3. The first companion supplies the values at 4,6,9. Together with the present appendix:

| d | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| m_L(d) | 3 | 3 | 5 | 4 | 7 | 5 | 5 | 6 | 11 | 6 | 13 |

The distinct degree-13 statement in the main manuscript concerns the larger class of all graphs with at most two edge orbits, where the minimum is 12. It does not contradict the shape-(L) value 13.

## Computational support

`check_shape_l_constructions.py` constructs all the examples used at composite degrees 4,6,8,9,10,12. It checks every automorphism generator, computes its vertex and edge orbits, checks the triangle counts separating the two full vertex orbits, and exhausts every vertex deletion of cardinality strictly below the claimed connectivity. The hub deletion is an explicit matching upper cut. All six cases pass; this finite replay supports the constructions and does not replace the all-graph exclusion proofs above.
