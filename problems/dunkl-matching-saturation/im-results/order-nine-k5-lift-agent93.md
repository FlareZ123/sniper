# Order-nine admissible 3-matching theorem and degree-five contraction lifts (A93)

Date: 2026-12-11. Author-level finite theorem, exact exhaustive integer certificate; external novelty and independent review pending. This is a new bounded proof obligation for Grinberg–Kirillov–Shapiro Problem 5.22, not an unrestricted solution.

## Theorem

Let H be any simple graph on nine vertices V. Let A,B be subsets of V with |A|,|B| >=4. Let J be H with an added vertex w adjacent exactly to A union B. Suppose J is 5-connected. Write W_3(V) for the integral span of products of three differences along matchings of the complete graph. Call a 3-matching M in H extendable if there are distinct vertices a in A, b in B outside its six endpoints. Then the extendable matching products span W_3(V) **integrally**, and hence over every field.

Consequently, if G is a graph on eleven vertices with an edge uv, both endpoint degrees >=5, and G/uv is 5-saturated over a field F, then G is 5-saturated over F. No additional hypothesis on the characteristic or on the simple graph G-{u,v} is needed.

Indeed, saturation of J=G/uv implies 5-connectivity (the source and A12's degree-three proof). It also implies degree-four saturation of H=J-w by the coefficient [x_w] exact sequence: the image of P_5(J) under this coefficient lies in P_4(H), and the complete space has image W_4(H). The two neighborhoods of u,v have sizes at least four. The theorem supplies condition 3 of A12's all-degree [contraction lifting lemma](degree-three-agent12.md), Section 3: identify x_u=x_v=w, whose first kernel is (x_u-x_v)W_4(H), then take the w^2 coefficient, whose kernel is the embedded W_5(J). The first kernel is filled by uv times H's degree-four space, and the second by lifts of J-matchings. The new extendable-span theorem fills the quotient. In particular every order-eleven split of a saturated order-ten contraction satisfying the endpoint degree condition is saturated. This is not a classification of all order-eleven 5-connected graphs: existence of a suitable saturated contraction is not asserted.

## Reduction to five neighborhood types

Since J is 5-connected, |A union B| >=5. While a side has more than four vertices and a vertex in the intersection, remove that vertex from that side only. This preserves the union, preserves both minimum sizes, and can only reduce the set of extendable matchings. At termination either both sides have size four, intersecting in 0,1,2,3 vertices, or the sets are disjoint of sizes four and five (there are only nine vertices). These five cases are exhaustive. Relabel V by 0,...,8, fix q=8, and use the following bit masks (bit i means vertex i):
 
| A | B | overlap | membership of q |
|---:|---:|---:|---|
| 15 | 30 | 3 | neither |
| 15 | 60 | 2 | neither |
| 15 | 120 | 1 | neither |
| 15 | 240 | 0 | neither |
| 15 | 496 | 0 | B |

A 3-matching with endpoint set S is extendable iff A minus S and B minus S are both nonempty and their union has size at least two. This is exactly the two-set distinct representative criterion, including the case of overlapping sides. The complete matching enumeration has 1260 rows (= binomial(9,6)*15); the five admissibility filters give 750,885,945,960,1050 rows respectively.

## Exhaustiveness of the graph census

Work in the complement of J on 10 vertices, with w=9. Put D=V minus (A union B). Edges incident to w are forced: its complement neighbors are D, of size <=4. Choose the complement neighbors Q of q among the other eight vertices; |Q|<=4-1_{q in D}. Each of the remaining 28 possible unordered pairs on vertices 0,...,7 is chosen independently as a complement edge. The allowable degree cap at vertex i<8 is 4-1_{i in D}-1_{i in Q}. Thus the degree test includes precisely all complements of maximum degree at most four, with the forced w-neighborhood.

With these caps, J is 5-connected iff its complement contains neither a K_{2,4} nor a K_{3,3} as a subgraph (not necessarily induced). To prove this, a disconnected deletion of four vertices leaves six. Each remaining vertex has at least one neighbor since its original degree is at least five; if disconnected, the components can be grouped into two parts with sizes 2,4 or 3,3. There are all complement edges between these two parts. Conversely either biclique gives a disconnected four-deletion. Smaller separators may be padded to size four while retaining a vertex from each component. With the degree cap, K_{2,4} is precisely a duplicate size-four complement neighborhood; K_{3,3} is precisely a triple of vertices common to at least three complement neighborhoods. In the latter test common-neighbor and source sets are disjoint because there are no loops.

The symmetry group consists of all permutations of the eight vertices other than q which preserve the unordered pair {A,B} (and fix q,w). The Q-orbits are determined by the four color-class counts in A minus B, B minus A, A intersection B, D, modulo side swap when the two sides can be swapped with q fixed. The replay driver enumerates every allowable Q and keeps the smallest mask per such orbit. The C++ checker independently verifies each selected Q is lexicographically minimal under the full permutation group. There are 77 Q-orbits. For each, the checker enumerates **all** 2^28 center-complement masks, rejects violations of the degree caps, and keeps the minimum mask in each orbit of the subgroup fixing Q. The packed eight-byte adjacency degree calculation counts bits separately in each byte: with HIGH=0x8080808080808080, the high bit of HIGH+cap-degree is set iff the degree in that byte is at most its cap, with no interbyte borrow. The permutation orbit is computed by disjoint low/high 14-bit edge lookup tables.

At fixed Q only edge-minimal eligible graphs need a rank computation. If an absent complement center edge joins two vertices with slack and adding it preserves the biclique exclusion, delete that edge from H; equivalently enlarge the complement. This preserves all hypotheses. By finite descent every eligible H contains a graph on the same vertices, with the same Q, passing the minimality test. Matching spans are monotone under graph-edge addition. The comment '4-connectivity' in the checker at the deletion loop refers to the H-order connectivity motivation; the actual predicate called there is the above **5-connectivity of J**, not just 4-connectivity of H. This reduction neither assumes that every minimal graph has minimum degree exactly five nor omits any possible higher-degree vertices.

## Integral rank certificate

A translation-invariant polynomial in the x_i is determined by setting x_q=0 (replace every x_i by x_i-x_q). Hence all matching products embed in the free integral module on the 56 squarefree cubics in the eight remaining variables. The checker generates the literal signed coefficient rows by expanding the eight choices of one endpoint of each edge, dropping terms containing q. It processes all complete rows first; a triangular integer basis with 48 pivots equal to 1 proves their rational rank is exactly 48, agreeing with binomial(9,3)-binomial(9,2). For each eligible minimal graph the program restricts to its actual extendable matchings and performs exact Euclidean row elimination. At a shared leading column, subtract an integer multiple of the positive pivot row; if a nonzero remainder remains, make its leading entry positive and exchange the two rows. Its absolute leading entry strictly decreases. Every operation preserves the integral span. All computed differences use 128-bit intermediates with an explicit magnitude guard before conversion to signed 64-bit. The program can stop for a graph only once all 48 pivot rows have pivot +1.

Why this proves **integral equality**, not just rational full rank: the pivot rows lie in the extendable span and have distinct increasing pivot columns. Reduce any complete matching row by them in that order, using only integer coefficients. The remainder is zero at every pivot column and lies in the same 48-dimensional rational subspace. The restriction of this subspace to the pivot columns is injective, as its 48 triangular rows have diagonal 1. Hence the remainder is identically zero. This writes every complete matching row as an integral combination of actual extendable rows, so base change to any field gives equality, with no modular-rank inference. The initial setting x_q=0 is an injective identification over every coefficient ring because of translation invariance.

## Observed exact results

Compiled with g++ -O3 -std=c++17 and locally executed the 77 complete cases (no mask sampling or sliced omissions). Counts:

| A,B | Q-orbits | degree-valid mask orbit representatives | eligible minimal representatives | matching rows processed | maximum absolute updated coefficient |
|---|---:|---:|---:|---:|---:|
| 15,30 | 19 | 11912782 | 137053 | 21945071 | 8 |
| 15,60 | 21 | 36532275 | 368474 | 56105126 | 7 |
| 15,120 | 16 | 23601850 | 195741 | 30361451 | 7 |
| 15,240 | 6 | 2287314 | 15533 | 2325196 | 6 |
| 15,496 | 15 | 6716649 | 50263 | 7635426 | 6 |
| **Total** | **77** | **81050870** | **767064** | **118372270** | **8** |

Every minimal representative attained 48 positive unit pivots; every case returned PASS. The degree-valid representative count includes graphs not 5-connected, while the minimal count is restricted to eligible graphs. The row counter excludes the initial complete-space rank calculation. Full reproducibility: [C++ checker](../sims/check_k5_lift_order9_agent93.cpp), [Python driver](../sims/check_k5_lift_order9_agent93.py). The driver reconstructs the orbit masks, runs every case, and asserts the exact aggregate counts; the original local runs used these same masks directly.

## Boundary and remaining obligation

The analogous extendable-span statement at h=8 fails even with a 5-connected split graph: H on 0,...,7 has edges
01,02,03,04,06,12,13,16,17,23,24,26,27,35,45,46,47,56,57,67.
Take A={0,1,2,3}, B={4,5,6,7}. J=H+w is 5-connected. The split graph G adds u=8 adjacent to A, v=9 adjacent to B and uv; G is 5-connected but the balanced partition A union {u}, B union {v} has three crossing components, so G is not degree-five saturated by the existing balanced-cut obstruction. Thus the h>=9 cutoff is meaningful; this order-eight example is not a new independent obstruction or a counterexample to the order-eleven lift theorem.

An all-order extendable-three-span theorem for h>=9 remains open in this work. A structural proof or a genuinely larger counterexample is the next objective; a brute-force census at h=10 is substantially larger. The finite theorem here is fully reproducible but not yet independently reviewed or Lean-kernel-verified. No novelty priority or unrestricted original count is claimed.
