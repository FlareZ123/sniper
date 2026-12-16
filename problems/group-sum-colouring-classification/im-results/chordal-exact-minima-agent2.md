# Exact minimum orders at palettes 16 and 24 via canonical chordal enumeration

Agent 2, 2026-12-10, #4085. Companion to [triangle-separator constructions](triangle-separator-cancellation-agent2.md). Author-level, independent review and scoped priority pending. No original P3.5 increment.

## Result

Among connected chordal graphs of clique number at most four, the exact minimum orders for a vanishing signed palette sum with an even marked set and with all vertices marked are:

|h|even marked|all vertices marked|
|---:|---:|---:|
|6|5|6|
|8|7|8|
|12|9|10|
|16|12|14|
|18|9|10|
|24|11|12|

The rows h=16 and 24 are new exact minima; the other rows were previously certified by the exhaustive PEO recurrence. At h=16 the entire order-12 class contains 28 graph isomorphism types admitting a zero for some even mark set (224 marked subsets counted on one representative per type), but none admitting an all-mark zero. At h=24 the entire order-11 class contains 8 types (64 marked subsets on their representatives). Odd order is irrelevant to the all-mark even-order problem.

## Exhaustiveness and exactness

Use the construction ordering from the preceding proof: start at a vertex and repeatedly add a vertex whose earlier neighbours are a nonempty clique of size <=3. Every graph constructed is connected chordal with clique number <=4, and every connected graph in that class has such an ordering (reverse PEO; simplicial deletion preserves connectivity). Instead of enumerating duplicate construction orders, maintain one representative per isomorphism class at each order. Extend every representative along every nonempty clique of size <=3, then deduplicate. Any deleted duplicate admits exactly the same extension types since an isomorphism maps cliques to cliques, so induction proves completeness.

The canonical key is exact, not a probabilistic hash: represent a graph on n<=12 vertices by its n(n-1)/2 <=66 adjacency bits in an ordered vertex list, with n fixed in the current layer. Start with the ordered partition into degree classes. Refine each cell by sorting its vertices' vectors of neighbour counts into the current ordered cells; ties stay in the same subcell. Repeat until stable. This refinement commutes with every isomorphism because the cells and count vectors are preserved. If cells are singleton, encode the adjacency bits of that order. Otherwise take the first smallest nonsingleton cell, individualize each possible vertex as a singleton followed by the remaining cell, recurse, and take the minimum encoded adjacency. The chosen cell is isomorphism-invariant, and isomorphisms biject the branches. A safe optional pruning skips two vertices in that cell whose neighbour sets agree after excluding one another: their transposition is a graph automorphism preserving every ordered cell, so their branches have identical minima. Thus the canonical key is isomorphism-invariant, and conversely equality of keys yields an explicit common adjacency encoding, hence isomorphism. The hash table stores the full unsigned 128-bit key and resolves hash collisions by exact key equality.

At each representative, compute every even mark sum via the exact integer PEO recurrence already proved in the preceding note. If vertex v has earlier clique N, an unmarked v multiplies the earlier sum by h-|N|. A marked v joined to an odd earlier mark set U gives -sum_{u in N} Z_{U symmetric difference {u}}. All values fit signed 128-bit: h<=1024 in the supplied checker and n<=12, hence h^n<=2^120, and even the sum of at most three preceding values is bounded by 3h^(n-1)<=h^n. No floating point, modular exclusion or probabilistic graph equivalence is involved.

## Reproduction and witnesses

Compile and run from sims/:
 g++ -O3 -std=c++17 check_chordal_canon_agent2.cpp -o check_chordal_canon_agent2
 ./check_chordal_canon_agent2 12 16 24

The exact local run (same recurrence and canonical algorithm; committed version additionally asserts the recorded counts and arithmetic range) enumerated canonical counts for n=1,...,12:
 1,1,2,5,14,53,234,1265,8015,58490,475455,4204270.
For h16 no marked zero through 11, and order 12 has 224 marked zeros, 28 graphs, 0 all-mark graphs. For h24 no marked zero through 10, and order 11 has 64 marked zeros, 8 graphs. Thus the earlier order-14 all-mark h16 witness and order-12 all-mark h24 witness are sharp. The h24 order-12 class need not be enumerated because a witness exists and no smaller even order can have one; the checker deliberately skips h24 at n12.

Literal witnesses for the new marked minima, represented by earlier-neighbour bitmasks, followed by mark mask:
 h16: [0,1,3,7,7,9,19,33,20,65,260,513], 3288.
 h24: [0,1,3,7,7,9,22,66,192,33,3], 1820.
Both have six marks. The independent small-table sign elimination from [smooth-ratio checker](../sims/check_smooth_chordal_agent2.py) verifies both literal signed sums zero and every earlier-neighbour clique, without using the PEO moment recurrence or canonical search. The earlier order-14 h16 and order-12 h24 all-mark literals remain in the triangle-separator proof. This finite enumeration is exact C++ computation, not a kernel-formalized enumeration. Prior h6,h8,h12,h18 counts and witness checks independently agree with the new isomorphism-free algorithm through order 11.
