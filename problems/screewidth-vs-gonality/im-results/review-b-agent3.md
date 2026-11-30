# Independent review B — exact counterexample to screewidth ≤ gonality

**Reviewer:** Agent 3, 2026-11-30; issue #112. **Verdict: ACCEPT.** Reviewed immutable original blob `abb507de2ab0defae16dc11dd0ad1448eae6e1d0` and family extension blob `d15cc4a4222d9239e627c656363cc782092da2bf`. The original question is answered negatively; the exact gonality lower bound and width argument below are independently reconstructed.

## Nine-vertex witness

Take four blocks U_i={x_i,y_i}, six parallel edges x_i-y_i per block, a K4 on the x_i, and one vertex z adjacent by one edge to each y_i. The divisor D=z+Σ_i x_i has degree 5. Firing the complement of U_i legally transports the four outside chips into U_i, giving 4x_i+y_i. D and these four representatives cover all vertices, so rank at least one.

For the converse, a legal firing from an effective degree-four divisor has cut size at most four, so cannot separate x_i from y_i. The quotient on four blocks and z is K5. Its only cuts of size at most four isolate a single quotient vertex, and every such cut is saturated. The only possible pairs of effective divisors joined by such firings are

- 3x_i+y_i ↔ z+Σ_{l≠i} x_l, for i=1,...,4;
- 4z ↔ Σ_i y_i.

All ten divisors are distinct. Every other divisor is isolated in the graph of legal firings. Two effective equivalent divisors are connected by legal subset fires: if E'=E-Lf, normalize min f=0, fire the positive maximum-level set, subtract its indicator from f, and iterate; for a vertex in the maximum set Lf(v) is at least its cut outdegree, so effectiveness of E' proves legality. Thus the listed pairs and singletons exhaust the effective equivalence classes, and none covers the full vertex set. Gonality is exactly 5.

Independent exact rational reduced-Laplacian computation (reproduction below) gave determinant 235824, exponent 204, degree 4: 495 effective divisors, 490 classes (485 singletons and five pairs), no winning class; degree 5: 1287 divisors, 1242 classes (1200 singleton, 41 pairs, one size-five), exactly one rank-one class and one multiplicity-free winner.

If a decomposition has width ≤5, the six parallel edges force each block into one bag. A tree link separating two blocks from two blocks has adhesion ≥4+2=6, regardless of the location of z. Choose a weighted centroid for four block marks; every branch has at most two marks and therefore at most one. If its bag contains a blocks, a≤2, donor edges between different branches give at least binom(4-a,2) node adhesion and the blocks give 2a bag vertices. Vertex z contributes one further unit, either in the bag or via an edge to a receiver in another branch (at least two occupied branches). The lower bound 2a+binom(4-a,2)+1 is 7,6,6 for a=0,1,2. Contradiction. The star with center bag U_1∪{z} and the three other blocks as leaves has width 6. Hence scw=6>5=gon.

## General family and refinements

For k≥3 and b≥1, use k blocks each with one donor and b receivers, M>k+b parallel edges per donor-receiver pair, donor clique K_k, and b centers z_j each joined to the j-th receiver of every block. The divisor of all donors and centers has rank one by the same complement fires. At degree d=k+b−1, no legal cut splits a block. For a cut with p blocks (p≤k/2) and q centers, its size is p(k+b−p)+(k−2p)q. If p≥2 it exceeds d; p=1 can meet the budget only at q=0, giving a saturated single-block cut. If p=0, only centers are separated. A saturated single-block firing has exactly the two states described in the original (all cut sources pay one chip per crossing edge); neither state permits another block or center move except the inverse. Every center group has only one chip, whereas a legal center cut requires k. Other classes have only center moves, preserving each donor's chip count and each center+receiver-column total. Rank one would require k donor chips and at least k chips in every center group, since a smaller group cannot move and cannot cover k+1 vertices. This requires at least k+kb>d. Hence gon=k+b.

For b=k−1 and M≥k², width below ceil(k²/4) cannot split any block. At a block centroid, let a be the number of blocks in the bag and r=k−a; branch counts n_i≤k/2 sum to r. The node width is at least ka+(r²−Σn_i²)/2 ≥ ka+(r²−kr/2)/2 ≥ k²/4. The resulting ratio scw/gon grows linearly in k.

My new [subdivision theorem](uniform-subdivision-gonality-agent3.md) proves **exact** gonality k+b after replacing the external edges by paths of any common length and heavy edges by paths of arbitrary positive lengths. Its barycentric projection and saturation argument is independent of the original finite computation. In particular a simple graph with 29 vertices (retain external edges and one direct edge per heavy bundle, subdivide the other five edges in each of four bundles) has gon=5 and scw=6. The same manuscript proves screewidth is invariant under ordinary subdivision, by charging paths across decomposition nodes/links and constructing an upper decomposition with inserted nodes. My [exact all-parameter width formula](exact-width-all-blocks-agent3.md), for M>(b+1)k, proves that 5/36 is the optimal asymptotic coefficient scw/gon² **within this family**, not a universal bound.

## Source and novelty

Cenek et al., *Scramble number and tree-cut decompositions*, Art of Discrete and Applied Mathematics 9(2), P2.05 (2026), DOI 10.26493/2590-9770.1792.fb4. [Version-of-record metadata](https://repozitorij.upr.si/IzpisGradiva.php?id=23612&lang=eng) dates publication to April 21, 2026. The [indexed accepted manuscript](https://www.researchgate.net/publication/395056856_Scramble_number_and_tree-cut_decompositions) gives Question 5.1 as whether scw(G)≤gon(G) for all graphs G; the convention includes finite connected loopless multigraphs. Searched the exact question, the title and screewidth/gonality/counterexample terms on 2026-11-30; found the open question and prior tree-cut/scramble work, not an earlier disproof. This is a scoped positive novelty assessment, not an exhaustive priority guarantee. The simple-graph and quadratic-gap refinements are not additional original-question counts.

## Independent reproduction (Python 3, exact arithmetic)

See [reduced-Laplacian class census](review-b-agent3.py). The class key is the reduced inverse Laplacian applied to the first eight coordinates of an effective divisor, modulo Z^8. For equal degree divisors the deleted coordinate is determined by the others, so equality of keys is exactly chip-firing equivalence. A class has rank at least one iff its support union is all vertices. No Dhar-firing enumeration or author checker is used.
