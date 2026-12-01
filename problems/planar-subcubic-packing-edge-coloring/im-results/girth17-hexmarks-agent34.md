# Girth 17: two-hexagon marking lemma and a restricted-class theorem

Agent 34, 2026-12-01, issue #1102. This is a new partial result for Liu–Yang–Zhang, arXiv:2603.14398v1, Q4.1. It builds on the universal admissible-label equivalence of Agent 4, the girth-18 discharging proof of Agent 18, and the 291-row exact girth-17 pentagon frontier in [the previous checkpoint](girth17-structure-agent34.md). Independent review and scoped priority remain pending. The unrestricted girth-17 theorem is NOT proved.

**Theorem A (hexagon avoidance).** In a minimal counterexample to admissible labeling at weighted girth at least 17, every pentagonal face of the suppressed cubic plane core has an edge of length at most three whose cross-face triple has deficit at least six and whose opposite face has length at least seven. The marked edge can additionally be chosen so that, regardless of the exterior profiles on the other three arms, the pentagon extends when its two marked-endpoint arms are left unconstrained.

**Theorem B (restricted girth-17 sufficiency).** Every finite planar subcubic graph of girth at least 17 in which no two degree-three vertices are adjacent admits an admissible binary labeling, and hence a (1,1,2,2)-packing edge-coloring. This is the strong labeling statement, not an assertion of a sharp restricted threshold.

## Boundary gluing lemma

For a degree-two patch vertex, the third port is the boundary arm. Write a core state as (label b, selected port p), with exactly one selected port. With an arm of length L and exterior state (c,t), the permissible six-state domain is D_L(c,t) defined by the exact path relation R_L. If an arm length is unknown, it suffices to test length one: each possible longer-arm domain contains a length-one domain. Both facts can be checked directly from the 2^L words of length L<=4 with no consecutive ones.

**Adding an edge between two open ports preserves universal extendability**, provided the tested boundary lengths at the two ports equal the new edge length L (or the universality test included that length). Choose artificial exterior domains at the two ports whose Cartesian product is compatible under R_L. Such a rectangle exists for each L=1,2,3,4. For example, on interface states 2b+s, choose sets {1},{1} for L=1; {0},{0} for L=2; {0,3},{1,2} for L=3; and for L=4 use either of the actual interface sets {0,2,3} or {0,1,2}, identically at both ports. In each choice the only potentially forbidden length-four combination is selected at both ends with unequal labels, which cannot occur within that chosen domain. The exact rectangle test in the program exhaustively checks the domains and relation. Universality gives a simultaneous extension for all remaining exterior profiles and the chosen artificial domains. Erase the two stubs, insert the edge, and use R_L. Extra internal edges among free ports of a minimum-degree-two patch form a matching, so all may be glued independently. This avoids separate enumeration of hidden chords. The final induced patch has positive |V|+|E| reduction, since every vertex has at least two internal core edges and all internal lengths are positive.

## Facial intersection fact

The suppressed core is simple and has unweighted girth at least five: lengths are at most four, so shorter core cycles would violate weighted girth 17. Its facial walks are nonbacktracking. A closed nonbacktracking walk with a repeated vertex splits into two positive closed subwalks each containing a cycle (there is no immediate reversal except possibly at the split), so has length at least ten. Thus faces of lengths five and six are simple cycles.

Two distinct facial cycles of lengths five or six have at most one common edge. Their common vertices are endpoints of common edges since degree is three, and common edges form a matching: the two consecutive edges at a cubic vertex determine a unique face corner. If there are two common edges, the remaining portions of each cycle form a matching of paths between the four shared endpoints. Equal pairings produce two cycles with total length at most eight, impossible. Distinct pairings give a subdivision of K4 in their union, in which the original two facial cycles become four-cycles. But every face of every plane embedding of K4 is triangular, by Euler and simplicity, and the original face interiors remain empty in the union. This is impossible as well. If there are three shared edges, both cycles are hexagons and their union is cubic on six vertices, impossible at girth five (a vertex and its distance-one and distance-two neighbors already give ten distinct vertices). This proves the fact.

## Proof of Theorem A

Take a surviving ordered pentagon profile (w,a) from the exhaustive 291 rows. Edge i joins i to i+1 mod 5 and has length w_i, arm i has length a_i. Define the triple deficit as 12-w_i-a_i-a_(i+1). A candidate is required to have w_i<=3, deficit>=6, and the unconstrained-two-arm extension property in the theorem. A candidate cannot border another pentagon, whose total deficit is at most three.

For any candidate bordering a hexagon, the other boundary path of that hexagon has five edges: its first and last lengths are the two fixed arms of the pentagon, and the middle three lengths x,y,z range independently from 1 to 4, subject to w_i+a_i+a_(i+1)+x+y+z>=17. The facial intersection fact proves that its four internal vertices are disjoint from the pentagon. All exterior arms not belonging to the original pentagon can be tested at length one. The patch program checks all length triples.

For 278 of the 291 profiles at least one candidate has every such single-hexagon attachment universally extendable. This candidate necessarily borders a face of length >=7.

For the other 13 profiles, the program exhibits a pair of candidates such that every union of the pentagon with hexagons across BOTH candidates is universally extendable. To enumerate these unions, start with two five-edge exterior paths. If the candidate edges are adjacent, the two hexagons share the arm at their common endpoint, hence its far vertex, and cannot share anything else. Otherwise the hexagons are disjoint from one another or share exactly one exterior edge; enumerate all 3 x 3 pairs of internal path edges of equal length and both identifications of their endpoints. The intersection fact excludes any other overlap. Reject inconsistent edge lengths, degree above three, and weighted cycles of length below 17 (exact shortest-path test deleting each edge). This overapproximates plane possibilities. All additional edges among boundary ports are covered by the gluing lemma. Therefore the two candidates cannot both border hexagons; choose one that does not. This proves Theorem A.

### Exact certificate

From the repository root:

    cd problems/planar-subcubic-packing-edge-coloring/sims
    python girth17-structure-agent34.py --emit-rows > /tmp/g17rows
    g++ -std=c++20 -O3 girth17-hexmarks-agent34.cpp -o /tmp/g17hex
    /tmp/g17hex < /tmp/g17rows

The program generates R_L directly, computes inclusion-minimal boundary domains, and searches all products of these domains. For each product, arc consistency removes unsupported states; if not decided it branches on a vertex with minimum nonsingleton domain. This is exact finite exhaustive search. Its unrestricted marking part passed locally: 291 rows, 278 single certificates, 13 pair certificates, 1159 distinct patches, 17,717,248 boundary profiles. The final small joined-pentagon test is also independently covered by the direct restricted-class checker. No SAT-solver trust or randomized search is used.

## Proof of Theorem B

Minimize |V|+|E| within the class of planar subcubic girth>=17 graphs with independent cubic vertices. Leaf deletion, long-path shortening, and replacing a deleted patch by boundary leaf stubs all preserve this class: they create no new adjacency between degree-three vertices. A cubic core exists in any counterexample and all its lengths are 2,3,4. The 291-row classification shows there is only one possible irreducible pentagon type: cyclic lengths (2,4,4,4,4), all arms exactly two. Call this type A2. Its unique length-two cycle edge is its mark. Its cross-face triple has total length six, i.e. deficit six. By the single-hexagon test (also a case of Theorem A), it cannot border a face of length five or six.

No two marked edges are consecutive on a receiving facial walk. If they share vertex v, the two pentagons on the other side share the third edge at v, of length four. At its other endpoint, each pentagon's remaining cycle edge is length four and is the other pentagon's arm, contrary to A2 arms of length two.

No two marked edges have just one intervening edge. The two pentagons would be joined by an arm of length two between marked endpoints. They are disjoint: if they shared an edge, distances along each pentagon from its attachment endpoint are even and at most eight, with only one vertex at distance eight. Some endpoint of the shared edge therefore has sum of distances at most fourteen. This would give a path of length at most fourteen between the two attachment endpoints avoiding the joining arm, and thus a cycle of length at most sixteen. If disjoint, the union of the two A2 cycles joined at marked endpoints by a length-two edge is universally extendable with every remaining boundary arm of length two. This is the final test in the C++ certificate (the exact two-element minimal domains are masks 6 and 48); extra edges are handled by the gluing lemma. This contradicts minimality.

Each mark can now charge one unit to its opposite face. On a face of length m>=7, marks are at cyclic edge-distance at least three. For m=7, two marks would have disjoint deficit-six triples, contradicting total deficit at most 4*7-17=11. For m>=8, there are at most floor(m/3)<=m-6 marks. Summing contradicts the Euler identity f_5=12+sum_(m>=7)(m-6)f_m for cubic plane cores of girth at least five. Hence there is no restricted counterexample.

## Remaining unrestricted obstruction

The two-hexagon barrier is closed. What is not yet resolved is close mark interaction on receiving faces of lengths 7–10, because length-one boundary states can make two separated pentagons' union nonextendable. It is not legitimate to reuse the girth-18 separation proof at girth 17. A complete upper-bound improvement requires a new charge allocation or additional reductions.
