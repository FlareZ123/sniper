# A88: exclude global incidence degrees eight and nine at m=28

Author-level analytic and exact computational theorem, 2026-12-13. Builds on the preceding [degree-four classification](anchor-degree-four-agent88.md), [nine-vertex theorem](tight-cover-nine-vertex-agent88.md), and [ten-vertex frontier](support-separator-ten-vertex-agent88.md). Independent review/priority pending.

**Theorem.** Every 28-edge Property O 4-digraph has minimum incidence degree at least ten, and 7<=n<=10. The numerical lower bound f(4)>=28 is unchanged.

## 1. Complete local degree-four structure

The prior exact slice classifications at a degree-four vertex v, whether on or off the unique increasing anchor, produced only cases with epsilon=1/16 and K of size four or five. In the five-coordinate case, h=U+H-1 is nonnegative, has mean1/16, has exactly one possible weight-five Fourier coefficient (on K), saturated at magnitude1/16, and no higher coefficient. At least nine distinct unaffected 4-supports have coefficients of magnitude1/16 (all except the single exceptional four-set of H). These saturated characters span a binary linear code W containing K. Every nonzero codeword other than K has weight<=4. As shown previously, each codeword has at most one coordinate outside K (apply the weight<=4 condition to S and K symmetric_difference S), so the entire projected code outside K has dimension<=1 and uses at most one coordinate.

In fact the five-coordinate case is impossible. If W is contained in K, it has at most choose(5,4)=5 weight-four words, less than nine. Otherwise let z be its single outside coordinate, and W0 the subcode of words supported within K, of dimension d. It contains the all-one word K. The inside-K parts of words containing z form an affine coset of W0. Every member has weight two or three, since both S and S+K have weight<=4. Thus d<=3: a dimension-five coset is the full cube, and a dimension-four coset is an affine hyperplane. Any affine hyperplane on five bits contains either zero or some unit vector (write a nonzero linear functional defining it), contradicting allowed weights. Inside W0, weight-four words correspond by addition of K to unit vectors; there are at most two, since three distinct units and K would be linearly independent. In the outside coset, addition of K exchanges inside weights two and three, so at most 2^(d-1)<=4 words have total weight four. Hence W has at most six weight-four words, again a contradiction.

Therefore only |K|=4 occurs at every degree-four vertex. The preceding code proof gives the exact support decomposition into nine supports on six coordinates (pair unions across two triples) and the five four-subsets of Q=K union {v}. The vertex v is not among the six code coordinates. Its four incident supports are precisely v joined to the four triples of K. In particular any tight cover having a degree-four vertex has 7<=n<=9 and local degree sequence consisting only of 4,6,10. This sharpens the earlier result, which only claimed the explicit decomposition at n=8,9.

## 2. Tetrahedron blocks in an incident support family

For a fixed vertex v, remove v from every incident 4-support, leaving distinct triples. Call the four triples of a 4-set K a tetrahedron block. By section 1, every degree-four occurrence of v in either good-order active family must be precisely a tetrahedron block of its global incident triples.

Two distinct tetrahedron blocks have at most one common triple; if they intersect in a triple their 4-sets overlap in exactly three vertices. If two blocks are disjoint as triple sets and their underlying 4-sets have intersection <=2, their union of eight triples contains no third tetrahedron: any proposed 4-set using both a vertex exclusive to K and one exclusive to L has a triple containing both, absent from the union. Thus such a tetrahedron must be wholly in K or L.

For nine triples there can be at most three tetrahedron blocks. Indeed three blocks require at least 12-3=9 distinct triples, and equality forces each pair to have one common triple and all three common triples to be distinct. Their three 4-sets are then distinct 4-subsets of one five-set: two of them have union of size five; if the third contains a vertex outside that union it must contain their shared triple to meet both in three vertices, giving repeated common triples, impossible. Relabel the five vertices 1,2,3,4,5 so the three 4-sets omit 1,2,3 respectively. Their nine triples omit exactly the triple {1,2,3} from the ten triples on the five-set. A fourth block would have to be another 4-subset of the same five-set, and would contain that missing triple. Hence exactly three is the only multi-overlap exception.

## 3. Uniform majority-class calculations

For an oriented 4-edge, its majority class is whether its descent count is <=1 or >=2. Uniform full orders restrict uniformly to every small union of supports. The earlier exact checker gave maximum 58/120 for monochromaticity of four oriented edges on the four 4-subsets through a fixed vertex of a five-set. The companion [three-edge checker](../sims/check_tetra_three88.cpp) exhausts 24^3 choices on any three of those four supports and gives maximum 70/120 (36 maximizing choices).

For the three-tetrahedron exception of section 2, the nine incident edges all lie on six vertices (v=0 and the other labels1..5). In a good-order split into one tetrahedron block of size four and its complement of five, or an exclusive vertex with all nine edges in one class, the following are necessary:

- each pair of edges unique to the same block has equal majority class; these are the pairs of supports (0234,0235), (0134,0135), (0124,0125);
- writing their respective common classes as a,b,c in Boolean notation, the shared edge 0345 (intersection of blocks A,B) has class majority(a,b,not c). For all nine in one class this holds; if a,b differ, the chosen block is A or B and the minority is not c; if a=b, 0345 has that class whether C is chosen or not.

The [six-vertex exact checker](../sims/check_degree_nine88.cpp) enumerates all 720 orders and all 24 orientations for each edge. For each of the three unique pairs, it constructs the 288 distinct equality bitmasks, preserving every possible first-edge sign mask for each equality mask. For every triple of equality masks, count their intersection. It discards those with fewer than 480 orders (already below 2/3). Exactly eight triples survive the >=480 filter, with relaxed maximum 496. For each survivor, it tries all compatible sign masks for the three groups and all 24 orientations of 0345, enforcing the majority(a,b,not c) requirement exactly. Across 1536 remaining choices, maximum 364 orders. Thus in all cases the required event has strictly fewer than 480 of 720 orders. This is a relaxation of the full good-order requirements; it suffices for impossibility.

## 4. No global degree eight or nine

In a 28-edge Property O 4-digraph, criticality and the prior estimates give minimum degree eight and P(good)>=2/3. At any vertex v, the first-edge/last-edge incidence property supplies two incident edges whose majority classes differ with probability >=7/15>1/3, by the earlier exact pair table. Consequently v cannot be exclusive in every good order: some good order has both active families incident to v.

If its global degree is eight, a shared good-order split must be 4+4 by local minimum degree four. Both incident families are tetrahedron blocks by section1, and their eight triples are disjoint as triple sets. Their underlying 4-sets intersect in <=2, because sharing three vertices would repeat a triple. Section2 proves no other tetrahedron block lies among the eight triples. Thus on every good order, either v is exclusive and all eight edges are monochromatic, or its two local degree-four parts are exactly these two fixed blocks. In either case one fixed block is monochromatic. Its probability is <=58/120<2/3, contradiction.

If its global degree is nine, a shared good-order split must be 4+5. At least one tetrahedron block exists. If there is exactly one, it must be monochromatic on every good order, impossible by 58/120. If exactly two blocks exist and are disjoint as triple sets, both are monochromatic on every good order: the chosen size-four block is monochromatic, the other wholly lies in its complement, and exclusivity also gives monochromaticity. If two blocks share one triple, the three noncommon triples of one fixed block are always monochromatic, whether its own block or the other is the size-four part. Their probability is <=70/120<2/3. Finally if three blocks exist, section3's exact test contradicts P(good)>=2/3. More than three is impossible. This excludes degree nine.

Therefore every global incidence degree is at least ten. Combined with the preceding n<=10 theorem, this is the current frontier. It does not exclude 28 edges on all remaining orders 7..10.

## Reproduction

Run with assertions enabled:
    g++ -O3 -std=c++17 problems/barbosa-property-o/sims/check_tetra_three88.cpp -o check3 && ./check3
    g++ -O3 -std=c++17 problems/barbosa-property-o/sims/check_degree_nine88.cpp -o check9 && ./check9

Observed outputs:
    70 /120 36
    288 288 288 max relax 496 /720 explored 3456 ge480 8 max strong 364 strong cases 1536

The finite calculations use exact masks and integer counts. The Fourier-code and degree transfers are ordinary analytic proofs. No new original result count; independent review and external priority pending.
