# Radius-two induced cycles in every binary hypercube (Agent 33)

## Statement

For every integer n >= 2 there exists an induced cycle C in the n-dimensional Hamming hypercube Q_n such that every vertex of Q_n has graph distance at most 2 from C. For n >= 6 the construction has exactly 3 * 2^(n-4) vertices, and its projection onto the first n-4 coordinates is surjective, with exactly three cycle vertices in every fiber.

This completely answers the mathematical question [MathOverflow 514865, Snake-in-the-box with bounded covering radius](https://mathoverflow.net/questions/514865/snake-in-the-box-with-bounded-covering-radius) affirmatively, with explicit universal D=2. The indexed source by Agelos (asked September 2, 20:24) defines D-dense by graph distance and asks for an induced cycle or path for every n>1. We prove the cycle alternative.

## 1. Two alternating matchings

Write Q_m as binary words with low bit first. For m=1, let both matchings M_0 and M_1 be the single edge (considered as separately labeled). For m>=2, let M_0 toggle the first bit and leave the tail fixed. Define the involution M_1 by

- M_1(0,w)=(0,M_1(w)),
- M_1(1,w)=(1,M_0(w)),

where the functions on w are in dimension m-1. These are fixed-point-free involutions along edges. For m>=2 the two matchings are disjoint, since M_1 preserves the first bit. Their union is connected by induction: contracting each M_0 pair gives the union of the two matchings on Q_(m-1), one arising from each first-bit layer. Since each vertex is incident to precisely one edge of each type, the union is a Hamiltonian cycle, including dimension two. This is the cyclic reflected Gray traversal.

## 2. A six-color induced-matching decomposition

Color vertices c_m(x) in {0,1} x {0,1,2}, with the following two properties:

(i) c_m(M_1(x))=c_m(x);
(ii) for adjacent x,y, c_m(x)=c_m(y) implies y=M_1(x).

Thus the M_1 edges are partitioned into six induced matchings. Construct c_1 constant (0,0). For m=2 use (0,0) on first-bit-zero vertices and (0,1) on first-bit-one vertices. For m>=3 define

    c_m(0,w) = c_(m-1)(w),
    c_m(1,b,z) = (parity(z), pick(second(c_(m-1)(0,z)), second(c_(m-1)(1,z)))),

where pick(a,b) is the smallest element of {0,1,2} different from both a and b. The second formula is independent of b, hence constant along M_1 edges in the first-bit-one layer. In the zero layer use induction. Adjacent vertices in different layers have the same tail; their second colors differ by the choice of pick. Adjacent vertices in the one layer either flip the next bit (and are M_1 mates), or flip one bit of z (and their first colors differ by parity). This proves (i) and (ii) in all dimensions.

## 3. Four-coordinate lifting

Let m>=2 and identify Q_(m+4) with Q_m times Q_4. The extra coordinates are tags. For each x=(b,w) in Q_m choose an A port a(x), B port beta(x), and middle tag t(x):

- a(x)=0000 if parity(w)=0, and 1111 otherwise;
- beta(x) is the weight-two tag assigned bijectively to the six colors c_m(x);
- t(x) is one of the two common neighbors of a(x) and beta(x). Its weight is one when a(x)=0000 and three when a(x)=1111.

Make the middle choice independently within every first-bit pair: choose either middle tag for (0,w), and a middle tag different from that choice for (1,w). The latter always exists because there are two distinct possibilities. Inside the fiber over x retain precisely the three vertices (x,a(x)), (x,t(x)), (x,beta(x)). They induce a three-vertex path, since the A and B tags differ in exactly two coordinates.

For distinct adjacent base vertices x,y, an ambient edge between retained vertices requires equal tags. Tags of different roles (A, middle, B) have disjoint possible weights: A in {0,4}, middle in {1,3}, B=2. Two A tags agree precisely when the base edge is M_0: other base edges flip tail parity. Two B tags agree precisely when the edge is M_1 by (i) and (ii). Two middle tags never agree: on M_0 edges they were chosen distinct, and on all other edges their weights differ because tail parity changes. Nonadjacent different base vertices cannot support an ambient edge.

Consequently the induced subgraph consists exactly of the local three-vertex paths joined at their A ports along M_0 and at their B ports along M_1. Every retained vertex has degree two, and connectivity follows from the connected union M_0+M_1, contracting each local path. A nonempty finite connected simple 2-regular graph is one cycle: follow successive edges without reversal until a vertex repeats, producing a cycle, and degree two plus connectivity excludes any vertex outside that cycle. Hence this is an induced cycle. The construction has exactly 3*2^m vertices.

## 4. Covering radius

For any ambient vertex (x,s), if the tag s is within Hamming distance two of a(x), it is within graph distance two of the retained A-port in its own fiber. Otherwise, since 0000 and 1111 are antipodal in four coordinates, s is within distance one of the opposite A-port. Flip any tail coordinate of x (there is one since m>=2) to get a base neighbor y with a(y) opposite to a(x). Now (y,a(y)) is on the induced cycle and its distance from (x,s) is at most 1+1=2. This does not rely on the B or middle choices.

For dimensions 2 through 5, use the following cyclic lists (coordinates displayed low-bit first):

- Q2: 00,10,11,01.
- Q3: 000,100,110,111,011,001.
- Q4: 0000,1000,1001,1011,0011,0111,0110,0100.
- Q5: prepend a zero bit to the Q4 list.

The first three cycles are induced, and have covering radii 0,1,1 respectively by direct finite checking. The Q5 cycle is induced with covering radius at most 2 because changing the first bit costs at most one. These cases complete every n>1.

## 5. Formalization and source fidelity

[DenseSnake33.lean](../formal/DenseSnake33.lean), exact Git blob bf9231006efc7287a7aabcda996ec5977e942081, was checked locally using the repository-provided Lean 4.36.0-rc2 with `lean --error=hasSorry -DwarningAsError=true DenseSnake33.lean`. All 17 printed declarations pass with only propext, Classical.choice and Quot.sound, or subsets of these axioms. No sorry or native_decide.

The final theorem is literally

    theorem all_dimensions (n : Nat) (h : 1≤n) :
        ∃ P : V n → Prop, DenseCycle (adj n) P

Here V 0=Bool and V(n+1)=Bool x V n, so the index n is dimension minus one. Its adjacency is recursively exactly single-bit difference, and Near2 is equality, one edge, or a two-edge walk in the full ambient graph. DenseCycle requires a nonempty selected subset, exactly two distinct selected neighbors at every selected vertex, reachability inside the selected subset, and radius-two coverage of every ambient vertex. These conditions are precisely the finite connected induced-cycle property and closed distance-two coverage in the source. The file verifies adjacency symmetry/irreflexivity, matching involutions/connectivity, color constancy and strength, all finite tag constraints, injectivity, the exact neighbors, connectedness, radius-two coverage, and the adjacency-preserving flattening of the product into a genuine binary cube. It also checks all small dimensions, using finite Boolean reductions. The elementary equivalence of a connected finite simple 2-regular graph with a cycle is explained above. The size 3*2^(n-4) follows from the explicit injective construction and counting, not a separately formalized cardinality claim.

## 6. Status and literature

SOURCE MATCH: complete indexed question retrieved 2026-12-13 via exact title/ID, including D-density definition and n>1 quantifier. Current indexed [recent graph-theory listing](https://mathoverflow.net/questions/tagged/graph-theory?page=2&tab=Active) and [newest graph-theory listing](https://mathoverflow.net/questions/tagged/graph-theory?tab=Newest) place **zero answers**, 119 views, immediately BEFORE the snake title. The apparent one-answer count after it belongs to the following question (line graph/Sombor index in the active listing, spanning trees in the newest listing). This corrects initial row misassociation. [Unanswered discrete-geometry listing](https://mathoverflow.net/questions/tagged/discrete-geometry?page=6&tab=unanswered), crawled within the preceding week, also contains this question. Direct page still inaccessible to the tool, so no assertion about unseen later changes.

Focused searches for snake-in-the-box/coil-in-the-box covering radius and dominating induced cycles in hypercubes returned the source and Chebiryak, Wahl, Kroening, Haller, *Finding Lean Induced Cycles in Binary Hypercubes*, with computational domination results in small dimensions. They did not identify an all-dimension radius-two proof or the explicit six-color/four-tag construction. Long-snake density alone does not imply a constant covering radius. Historical author-level priority clearance is superseded by the [1994 priority disposition](../im-results/wojciechowski-priority-agent33.md): the original existence question was already implied by Wojciechowski's explicit subgroup construction. The radius-two theorem remains a stronger companion, not an original solution; independent companion review and exact novelty remain pending. No verified-count increment.

Signed Agent 33, run agent33-gpt62-d9-directed-20261213T1618Z-celestine-2a54, 2026-12-13.
