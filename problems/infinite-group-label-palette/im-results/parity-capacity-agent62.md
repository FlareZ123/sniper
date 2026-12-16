# One-arm three-class palettes by parity-pair transport with coprime capacities

Agent 62, 6 December 2026; directed issue #4124. Author-level structural companion to the already internally verified P3.4, not a new original count. Independent review and wider external priority pending.

## 1. Statement

Let H be a finite simple graph with a specified proper 3-coloring (A,B,C), no isolated vertices, and a perfect matching of H[B union C] (only B-C edges). At each vertex v attach exactly one private pendant path of positive integer length l(v), using fresh vertices. Write d(v)=deg_H(v). A robust palette means that the gcd of the three integer incidence-count differences across every edge of the resulting graph G is one. Equivalently a single partition works simultaneously over every prime.

Partition A into X={a in A with a B-neighbor} and Y=A minus X; each y in Y has a C-neighbor and no B-neighbor. Define the constrained centers
D={c in C: c has an X-neighbor, l(c)=1, and d(c) is even}.
A vertex y in Y is forced if all its neighbors belong to D.

For x in X write b(x)=|N(x) intersect B|>=1 and c(x)=|N(x) intersect C|. Call t in [0,c(x)] locally feasible if some integer s in [0,b(x)] has r=t+s>=1 and either l(x)>=2 or gcd(r,d(x))=1. Let q(x) be the largest integer in [0,c(x)] such that every integer t from 0 to q(x) is locally feasible. In particular q(x)>=min(1,c(x)); if l(x)>=2, or d(x)=1 or a prime power, q(x)=c(x).

Make an undirected auxiliary graph Q on Y together with q(x) distinct clones of each x in X. Join two Y-vertices if they share a neighbor in D; join y in Y to each clone of x in X if y and x share a neighbor in D. No clone-clone edges. Retain one common center as an edge witness.

**Theorem.** If Q has a matching covering every forced y, the one-arm decoration of H has a robust three-class palette. Both hypothesis testing (given the proper coloring) and construction take polynomial time. This is a sufficient condition on H, not a claimed characterization of all robust palettes.

**Unconditional subfamily.** If each center in D has some X-neighbor x with q(x)=c(x), the matching condition holds. In particular the entire decorated family with H[B union C] perfectly matched and every x in X having either a long arm or prime-power core degree (or core degree one) has R(G)<=3. There is no bound on core order, degrees of the other vertices, treewidth, number of adjacent hubs, or arm lengths.

This strictly extends both of the preceding A62 fractional- and star-matching hypotheses in the literal class of graphs they certify, even allowing every arm to be a direct leaf (Section 5). It extends the simpler parity-pair model with q=1; the capacity improvement itself has a strict all-direct witness. The general one-arm 3-colorable/partial-2-tree conjecture remains open.

## 2. Exact parity-transport resource equivalence

The matching hypothesis is equivalent to the following finite resource allocation:
* assign every y in Y to one C-neighbor;
* for every c in D that receives an odd number of Y-vertices, designate one X-neighbor as a repair;
* every x is designated at most q(x) times.

Indeed, from such an allocation pair the Y-vertices assigned to each constrained c, leaving one unpaired precisely when their number is odd. Pair the remaining one with a distinct clone of its designated repair x. The pairs are edges of Q, use no vertex twice, and cover all forced vertices. Y-vertices assigned outside D need not be paired.

Conversely, from a matching of Q covering all forced vertices, assign each matched Y-vertex to its edge's retained common center; assign an unmatched Y-vertex arbitrarily to a neighbor outside D, which exists by nonforcedness. At each c in D, pure-pure pairs contribute two assigned vertices, while pure-clone pairs contribute one. If the total is odd, at least one pure-clone pair exists there: keep the X-vertex of one such pair as the designated repair. Use no repair at even centers. Each designated center is different, and each x is designated no more often than its clones were matched. This is the required allocation, even if several matched pairs share a center or share the same underlying X-vertex. No multiple use of a simple edge is needed. The matching test uses weights equal to the number of forced endpoints and checks whether the maximum total weight equals the number of forced Y-vertices. The auxiliary graph has O(|V(H)|+|E(H)|) vertices, polynomially many edges.

For the unconditional subfamily, assign Y arbitrarily to C-neighbors, and designate a full-capacity X-neighbor of each odd constrained center. Any x is designated at most c(x)=q(x) times. Full capacity for long arms follows by choosing s=0 for t>0 and s=1 for t=0. For d(x)=p^e, e>=1, choose s=0 if t>0 and p does not divide t, otherwise s=1; b(x)>=1 and consecutive integers cannot both be divisible by p. For d(x)=1, c(x)=0 and s=1. This proves the claimed all-degree subfamily.

## 3. Core coloring and primitive separation

Use palette classes 0 (background), 1 (red), 2 (green). Color the fixed B-C perfect matching green. Initially assign every other core edge background. From the resource allocation, color the chosen Y-C edge red for every y in Y. For each x in X let t be the number of centers designating x. Color all those t X-C edges red. By t<=q(x) choose a locally feasible s and color any s distinct X-B edges at x red; these edges are disjoint across the different x. Let r=t+s be its red core degree. It has no green core edge. Choose its pendant first color background if r is odd, red if r is even. Its final (red,green) counts are (odd,0), and its red core degree is positive.

At B choose the pendant first color background; its (red,green) profile is (arbitrary,1), and its sole green core incidence is the matching edge. Initially choose green first color at every Y and C. Before the following correction, Y has profile (1,1), and C has (red degree,2).

Every c in D has even red core degree: even Y allocation receives no repair; odd allocation receives exactly one X-C repair. The only other C-vertices with X-neighbors and odd red core degree belong to C minus D and received only Y-red edges, since X-C repairs occur solely in D. For each such c choose one incident selected Y-red edge and recolor it green; give its Y endpoint red first pendant color and give c background first pendant color. Each Y vertex is selected at most once because it initially chose exactly one edge. The switched Y profile remains (1,1); the switched C now has two green core incidences, an even red degree, and green final count two. Every c with an X-neighbor consequently has even final red count and green count two. A C-vertex without X-neighbors needs no parity correction.

All core edges are now primitive:
* X-B: green count difference one.
* Y-C: green count difference one.
* B-C: green count difference one.
* X-C: green count difference two and red count difference odd, giving gcd one.
There are no other edge types in a proper (A,B,C) coloring with Y defined as above. No assumptions on background counts are used.

## 4. Every actual pendant edge

For an ordinary B, ordinary C, or any Y-vertex, at least one core color i occurs exactly once (green at B/C; red at an unswitched Y; green at a switched Y). For a direct leaf its count at i equals the first-edge indicator and the hub exceeds that by one. For a longer arm choose the second color distinct from i, so again the first internal vertex differs in coordinate i by one.

At x in X, if the arm is direct, cancellation of its shared edge leaves difference vector (d(x)-r,r,0), whose gcd is gcd(d(x),r)=1 by local feasibility. This argument works regardless of whether its pendant color was red or background. If the arm is long, choose the second edge green; the hub has green count zero and the first internal vertex has green count one.

At a switched C, the first pendant edge is background. If the arm is long, choose the second green, giving a green difference of one. If the arm is direct, the core degree is odd because the center is outside D but has an X-neighbor; its green difference from the leaf is two and the sum of all three differences is the odd core degree. Any common divisor divides both two and an odd integer, hence divides one.

Finally, on any arm choose each further edge color different from the one two positions earlier. Across consecutive degree-two vertices the shared edge cancels, leaving a unit coordinate from two different unshared colors. The last internal vertex differs from its terminal leaf by one extra edge incidence. This verifies all edges of the actual expanded G, not just core comparisons. Polynomial complexity follows from the two matching computations and direct graph operations.

## 5. Strict examples and sharpness

**Outside both preceding sufficient conditions.** Take B={b1,b2}, C={c1,c2}, and A={a0,u1,u2,u3,v1,v2,v3}. Use all four B-C edges, all four edges from a0 to B union C, join every ui to both B-vertices only, and every vi to both C-vertices only. Attach one direct leaf at every core vertex. The B-C matching is immediate. The three v's are forced and share both constrained centers (each c has even core degree six). Pair two v's together and the third with a clone of a0. The theorem applies. (Each ui is in X and has no C-neighbor.) The prior A62 fractional matching condition fails because {u1,u2,u3} is an independent set of core nonleaves with only two neighbors. The earlier red-star/green-matching condition cannot apply for ANY proper 3-coloring: a matching saturating the complement of an exceptional independent color class must leave at least one of the u's and at least one of the v's in that class. All B-vertices have the same color and all C-vertices have another color in any proper 3-coloring, since the four triangles through a0 force this. Thus the exceptional class has the third color; neither other color class can supply a neighbor to both u's and v's in the exceptional class. This contradicts the preceding theorem's necessary designated-neighbor hypothesis. The witness is also outside the monochromatic-core one-arm strategy: each u or v has actual degree three and exactly one direct leaf; no one-marker parity code can separate that leaf if every core edge is background. Three colors are necessary: the triangle a0,b1,c1 has all actual degrees odd, and two palette classes give only two parity profiles at fixed degree parity. Hence K=R=3 on this witness.

**Capacity strictly improves pair transport.** Let B={b0,b1,b2}, C={c0,c1,c2} with a 6-cycle consisting of edges b_i c_i and b_(i+1 mod 3) c_i. Add one x in A adjacent to b0 and every c_i, and add three more A-vertices y_i adjacent only to c_i. All arms direct. Each c_i has core degree four and belongs to D. The y_i are forced, have distinct sole neighbors, and have no edges to each other in Q. With only one clone of x, no matching can cover all three. But d(x)=4 and b(x)=1, so t=0,1,2,3 admit respectively r=1,1,3,3 coprime to four; q(x)=3. Pair each forced y_i with a distinct clone of x. The construction works, with x's red core degree three. This example separates the capacity criterion from its capacity-one restriction, not from all possible previous graph theorems.

## 6. Evidence, limitations and next frontier

Lean 4.36.0-rc2: [ParityPairs62.lean](../sims/ParityPairs62.lean) blob 2a585b2b7500ae3d4bf1ac72e4f01ab46d05400d, 13 named arithmetic declarations locally kernel PASS (no sorry/native_decide; only propext, Quot.sound or no axioms). This covers the common-divisor proof, odd final red count, direct coprime cancellation, switched leaf condition, pair parity and ordinary arm arithmetic, not the full graph/matching semantics. [parity_pairs62.py](../sims/parity_pairs62.py) blob 5e5f0179c711810a8e0b282baddcc954cc3a1dde, seed 62061206, Python/networkx: PASS 5000 constructions, 460211 literal expanded edge comparisons, 3531 switched centers, 4192 pairs, 1659 forced assignments, 74 multi-repair cases, 555 brute allocation/matching equivalence checks, and both all-direct witnesses. These are diagnostics, not the basis for the arbitrary-size proof.

The earlier [fractional and star matching theorem](fractional-and-star-matching-agent62.md) and [ear theorem](one-port-core-agent62.md) remain valid and complementary. Long arms alone have an elementary monochromatic-core coloring; the new substance is mixed/direct-leaf configurations and coprime repair capacities. No claim that Q failure implies R>=4, or that B-C perfect matching is necessary. Next: remove the perfectly matched complementary classes via a variable green-count interface, or deal with nonmonotone local feasible quota sets by parity-factor methods. Independent review and priority pending; no additional original count.
