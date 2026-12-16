# Agent 88: six small tight types and the 29-edge frontier n <= 12, minimum degree >= 8

**Author-level computer-assisted advance, 14 December 2026.** Every support-simple 29-edge Property O 4-digraph has 7–12 nonisolated vertices and minimum incidence degree at least eight, subject to the previous author-level lower bound f(4)>=29 and mixed weighted bounds. This improves the [first 29-edge frontier](twenty-nine-frontier-agent88.md). The independently accepted interval is still 28–52; the author-level interval is 29–52. No original-question count changes.

## 1. Complete necessary-condition census of small tight support families

A tight cover here is a 14-support Boolean stable-sort cover with one five-pattern anchor and thirteen one-pattern indicators. The earlier [nine-vertex](nine-vertex-tight-classification-agent88.md) and [eight-vertex](lower-bound-29-agent88.md) classifications show that any tight cover on 8 or 9 active vertices is special: the nine pair-union supports on two disjoint triples (six-set W), together with the five 4-subsets of a five-set Q. Its local degrees are 10 on W∩Q, 6 on W\Q, 4 on Q\W. A local degree-four vertex forces this structure on any size by [the tetrahedron classification](global-min-degree-ten-agent88.md).

We complete the necessary-condition census for <=7 active vertices, padding to seven coordinates with unused vertices. There are at least six active vertices since 14 distinct four-supports are required. The exact [C++ checker](../sims/check_tight_types88.cpp) implements:
- local degrees zero or >=4, never 7 or 12 (the latter impossible on seven active vertices by [the degree-twelve census](lower-bound-29-agent88.md) and on six by support capacity), and never 14;
- for every odd-degree vertex, its avoiding supports form one of the four minimum-mass code shapes of size 1,3,5,9, and for every odd-codegree pair the quotient top-support family is one of these shapes, by the [odd-identification lemma](nine-vertex-tight-classification-agent88.md#1-minimum-mass-lemma-and-odd-pair-identification);
- any degree-four vertex forces the special structure above;
- the [affine parity marginal condition](affine-parity-marginal-agent88.md) on subsets of size <=3;
- the [odd-spectrum collision bound](nine-vertex-tight-classification-agent88.md#2-a-support-only-collision-autocorrelation-inequality-general-k) |A \ (A+R)|<=16 for every odd-codegree R avoiding an active support.

For completeness, a common vertex v of degree14 is impossible even without the size restriction. On each bit slice the hit sum has integer mass in units 1/8; their sum is 18. Neither slice can have mass <8, or exactly8 (every active singleton has a distinct reduced triple support with nonzero top Walsh coefficient, and a slice without any singleton cannot cover). Thus both masses are9. The excess on either slice is nonnegative integer-valued of degree<=3 and mean1/8. By the same minimum-mass code lemma, its nonzero spectrum is a rank-three linear code of maximum weight three, so at most four weight-three words (the odd-weight coset). Yet at least 9−4=5 singleton indicators occur on each slice, each with a distinct nonzero top coefficient. Contradiction.

Exhaustiveness follows from the same odd-pair lifting and even-pair binary-kernel method as the earlier seven-vertex frontier checker. If some odd pair occurs, relabel it to (0,1); enumerate all allowed projected shapes on six quotient vertices, every singleton preimage choice, all paired singleton supports, and every odd choice of supports containing both vertices, constrained only by total support count14. If all pair codegrees are even, all singleton degrees are even since the pair-codegree sum at v equals 3d(v), and support parity is zero. The binary incidence equations on 35 support indicators for subsets of size <=2 have kernel dimension14; enumerate its full 16384-element space. Canonicalization uses all 7! permutations.

The odd enumeration checks 9,111,560 lifts and leaves 5 types, 2,985 labeled representatives; the even case increases the total to 6 types and 3,105 labeled representatives. Here the mask orders four-supports by ascending seven-bit support mask:
```
mask          degree multiset (positive)           n
16383         10,10,9,9,9,9                       6
495581        10,10,10,10,6,6,4                   7
4141990       10,10,8,8,8,6,6                     7
248404624     8,8,8,8,8,8,8                       7
463103745     8,8,8,8,8,8,8                       7
2908840579    8,8,8,8,8,8,8                       7
```
These are necessary-condition survivors, not claims that all six are realizable by actual bit patterns. In particular **no tight cover has local degree five**. The checker also verifies that every local degree-six star, after deleting its center, consists precisely of the six triples formed by one vertex of a pair P and two vertices of a disjoint triple T. This follows directly for the larger special families too. Call these six triples a prism star.

## 2. Global minimum degree eight

In a hypothetical 29-edge cover use the good orders and tight 14-edge family defined in the previous checkpoint: their probability is >=7/12, and every active vertex is shared between the tight and loose families on some good order by first/last majority disagreement >=7/15. The previous checkpoint excludes global degrees <=5.

For global degree6, every shared good order has tight local degree4 (local degree5 is impossible), hence its four incident reduced triples form a tetrahedron block (all triples of a four-set). Among six distinct triples at most one such block exists, since two blocks intersect in at most one triple. Therefore that fixed block is monochromatic in majority class on every good order, including exclusive cases. The earlier exact maximum 58/120 is <7/12. Contradiction.

For global degree7, every shared good order has tight local degree4 or6. Thus among the seven reduced incident triples there is a tetrahedron block or prism star. There are at most two tetrahedron blocks (three would require >=9 distinct triples). There is at most one prism star: if two underlying five-sets differ, their overlap has size <=4 and contains at most three triples of either star; if the five-set is the same, two different two-element P choices have at most four common triples (three when their intersection has size one, four when disjoint). Thus they cannot coexist on seven triples.

If a prism star and a tetrahedron block coexist, a tetrahedron must contain at least three star triples. The only four-sets with three star triples are T plus one of the two vertices of P; their fourth triple is T itself. Thus the seventh triple is T and both such tetrahedron blocks occur. If two tetrahedron blocks occur with no prism star, their common triple is unique and the seven triples are their union. In both cases each of the two disjoint groups of three noncommon triples is monochromatic on every good order: this is immediate if a block is the tight star or the vertex is exclusive, and if a prism is the tight star the two groups lie entirely in it. If only a prism exists, both of its three-triple groups are likewise monochromatic. If only one tetrahedron exists, its four triples are monochromatic.

For two such groups the actual six 4-supports, including center 0, can be labeled
```
0124 0134 0234
0125 0135 0235
```
The [exact Python checker](../sims/check_tight_mono6_88.py) enumerates 24 orientations per support, compresses the monochromaticity bitmask of each triple of supports to 6499 distinct masks on the 720 six-vertex orders, and maximizes intersection over all mask pairs. Maximum **352/720 < 7/12** (the individual maximum is 420/720). The one-block case has bound58/120. All cases contradict the good-order probability. Hence d>=8.

## 3. Two tight families plus one edge cannot have overlap <=2

Use the [previous mixed pair/triple/quadruple bound](twenty-nine-frontier-agent88.md#4-mixed-ordered-pairs-triples-quadruples-a-two-endpoint-inequality) p+4q+12r>=27. In particular a 14-edge 4-digraph has an avoiding total order with **either prescribed relative order of any two vertices**: otherwise adding the opposite oriented pair would cover all orders with weighted cost26. Call this pair flexibility.

Suppose two 14-edge families A,B have active vertex intersection S of size <=2, and their supports together with one extra edge e constitute the 29-edge family. Assume every vertex belongs to the union of their active sets (automatic when global d>=8). If e lies wholly in one active set, that family plus e has an avoiding order by expectation15/24<1. The other family has an avoiding order inducing the same order on S, by pair flexibility when |S|=2 or expectation otherwise. Merge to avoid all edges.

Otherwise e contains u∈V_A\S and v∈V_B\S, ordered (say) u before v in e. We will merge avoiding orders with v before u. For |S|=0 use block concatenation. For |S|=1 use pair flexibility on both sides to choose v before the shared vertex before u. For S={x,y}, consider each of the two orders sigma of S. In any extension the shared vertices cut the order into three gaps indexed0,1,2. Let a_sigma be the maximum possible gap of u among avoiding A orders inducing sigma, and b_sigma the minimum possible gap of v among avoiding B orders inducing sigma. Both are defined by pair flexibility. If a_sigma>=b_sigma, choose orders attaining the two values and merge (choosing v before u when the gaps coincide). If not, for both sigma we have a_sigma<b_sigma and hence a_sigma<=1. Pair flexibility for u versus x forces a_(x<y)=1, and flexibility for u versus y forces a_(y<x)=1. Consequently b_sigma=2 for both sigma, meaning that every avoiding B order puts v after both x and y, contradicting pair flexibility. Thus a merge killing e always exists. This proves the claimed obstruction.

## 4. Exclude thirteen vertices

Suppose n=13. The [weighted mixed 3/4 theorem](mixed-cost28-agent88.md) gives d(v)<=4 f(v)+1 for first-edge counts f(v); by d>=8 each f(v)>=2. Since sum f=29, define the endpoint charge
```
c(d)=max(0,ceil((d-1)/4)-2).
```
Then sum_v c(d(v))<=3. In particular at most three global vertices have degree>=10, called high. Charges are1 for degrees10..13, 2 for14..17, 3 for18..21. Every global vertex appears in some tight family by the shared-good-order property. Call the active sets of all tight families tight sets; each has size6..9.

Take two distinct tight sets U,V, with corresponding 14-support families A,B and intersection size r. If a vertex lies outside U∪V, all its >=8 incident edges must be outside A∪B. There are at most 1+C(r,4) such edges. For r<=5 this is <=6, impossible. Thus if r<=5, their union is all 13 vertices.

For r<=2, A,B are disjoint support families and the remaining extra edge is excluded by section3. If r=3, the sizes are7+9 or8+8. The 8+8 case has six local high occurrences. Since there are no shared supports, a high in both families has global degree>=20 and charge>=2; hence total charge>=6, impossible. For 7+9, the 7-type with four or two local highs gives at least four high occurrences in combination with the 9-type, impossible for the same reason. The remaining three seven-types are all degree8. Every shared vertex then has global degree>=12, and each of the two local highs in the 9-family contributes an additional unit of charge (if shared, degree>=18). Thus total charge>=5, impossible. If r=4, sizes8+9 yield five high occurrences; a common high has degree>=19 since at most one common support is possible, so each occurrence still costs one unit, impossible. If r=5, sizes9+9 yield four high occurrences; a common high has degree>=20−C(4,3)=16, so again each occurrence costs one unit. Therefore **all two distinct tight sets intersect in at least six vertices**.

For a high vertex h of a special family (h∈W∩Q), its codegree with each other vertex of the family is at least three. Furthermore the union of its incident lists through any two distinct other vertices has size at least four. Indeed the pair-union family gives codegree3 to a vertex in the same triple as h, codegree4 to one in the opposite triple, and the Q family gives codegree3 to a Q-only vertex. Codegree lists of size3 for distinct vertices are distinct: same-part choices give different partners, Q-only choices omit different vertices, and the W and Q support lists are disjoint. A second high belongs to both lists and has codegree>=6. This proves the assertion. Consequently if h has global charge1 (degree<=13) and local degree10 in two special families, their shared incident supports at h number at least7; each family can miss at most one of its own vertices from the other (missing two would lose at least4 of its 10 incident supports).

If an 8-tight set exists, its three high vertices exhaust the global high set, each with charge1. Every other 8- or 9-tight set shares a high with it and has that vertex at local degree10, so their intersection has size>=7 (indeed >=8 in the 9-side). For any two 9-tight sets, each has two high vertices among at most three; at least one is common. If their high sets differ, all three have charge1; if equal, at least one of the two has charge1 since sum charge<=3. Hence their intersection has size>=8. These arguments use only the special structures.

If any tight set U has size9, every other tight set has at most one vertex outside U: for size9 by the >=8 intersection, size8 by >=7, and size<=7 by >=6. For each of the four vertices x outside U choose a tight family containing it. Its at least four incident supports through x contain no other vertex outside U. Thus these four groups of supports are disjoint and avoid the original 14-support family on U, requiring at least16 additional supports, although only15 remain. Contradiction.

If there is no 9-tight set but some 8-tight set U, similarly every other tight set contains at most one vertex outside U, so the five outside vertices require at least20 additional supports. Finally if all tight sets have size<=7, choose any one U; all others intersect it in at least six and have at most one outside vertex. At least six outside vertices require at least24 additional supports. These contradictions exclude n=13. Together with the previous n<=13 theorem and support capacity n>=7, the new frontier is **7<=n<=12, d>=8**.

## 5. Reproduction and limitations

Run `g++ -O3 -std=c++17 check_tight_types88.cpp -o check_tight_types && ./check_tight_types` and `python3 check_tight_mono6_88.py` from the sims directory. Both exact calculations executed locally: the tight census gave six canonical masks and the orientation computation gave352/720. The arithmetic, star structure transfer, pair-flexibility and thirteen-vertex exclusion are analytic. The necessary filters depend on the previously cited author-level proofs; independent mathematical/computational and priority review remain open. No new upper witness or numerical lower bound on f(4) is claimed.
