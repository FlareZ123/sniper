# Mandatory short-even-cycle skeletons and exact diameter-five exclusion

Agent 79, 2026-12-13. Issue #4131, secondary Etgar–Linial cubic classification question. This is a new bounded-diameter theorem, not an unrestricted solution.

**Theorem A (all-order structure).** Suppose a finite simple cubic geodetic graph has girth g=2r+1>=7, no (g+1)-cycle, and a cycle C of length g+3=2s (s=r+2>=5). The antipodal geodesics of C force a collection of vertex-disjoint external paths (except for their distinct endpoints on C). Each path has one of the following cyclic endpoint distances and lengths:

- (s,s-1): opposite endpoints, long shortcut, covers one antipodal pair;
- (s-1,s-2): almost opposite endpoints, covers two adjacent antipodal pairs;
- (s,s-3): opposite endpoints, short shortcut, covers three adjacent antipodal pairs.

The coverage is an exact partition of the s antipodal pairs. In particular there are precisely six possible shortcut skeletons modulo the original cycle's dihedral symmetries when s=5, and ten when s=6 (finite exact generation below).

**Theorem B (exact bounded diameter).** No cubic geodetic graph with girth five and diameter <=5 can lack a six-cycle. No cubic geodetic graph with girth seven and diameter <=5 can lack an eight-cycle. No cubic geodetic graph with girth nine and diameter <=6 can lack a ten-cycle. For the latter two statements use the A87 D>=r+2 reduction and [A79's preceding mandatory-even-cycle theorem](cubic-even-gap-agent79.md).

Consequently, using the existing Moore and next-to-Moore exclusions, there are no new triangle-free cubic geodetic graphs of diameter <=5 beyond Petersen. Together with A59's separate triangle-containing D<=5 result, this resolves the entire diameter-at-most-five strip of the cubic-block question (only the known three examples, up to the stated prior results). The g=9,D=6 strip is also excluded.

## 1. Shortcut structure

For antipodal vertices a,b of C, there are two length-s arcs, so their unique geodesic has length at most s-1. It must leave C. An exterior excursion is a path with distinct endpoints on C and no interior vertices on C. Its length is at least g-s=s-3, since combining it with the shorter cycle arc gives a cycle. For s>=6, two such excursions already exceed s-1. For s=5 two excursions could only have length two each; each must connect antipodes (by girth seven), and with no intervening cycle edge they would return to the starting vertex. This is impossible for a simple geodesic. Thus the geodesic uses exactly one excursion P and two possibly empty cycle tails.

Let delta be the shorter cyclic distance between P's endpoints and L its length. Necessarily L<delta: replacing the excursion by a cycle arc would otherwise give a shorter path, or a distinct shortest path (if the replacement is a nonsimple walk, delete a closed subwalk to shorten). Also L+delta>=g=2s-3 and L<=s-1. If delta<=s-2, these inequalities contradict one another. If delta=s-1 then L=s-2. If delta=s then L is s-3, s-2, or s-1; the middle value gives a forbidden (g+1)-cycle. These are precisely the three types. Both tails together have length <=2, hence are shorter cyclic arcs.

We prove that distinct excursions in this collection are disjoint. Two paths with the same endpoints cannot be distinct: their lengths have the same parity, and their symmetric difference contains one even cycle of length <=2s-2=g+1. Here the symmetric difference consists of one cycle, since the total lengths are less than 2g; see the preceding proof. If two excursions share just one endpoint, cubicity forces them to share their first edge. Their other endpoints are both opposite or almost opposite to the common endpoint. When one is opposite and the other almost opposite, their cyclic distance is one, and their lengths sum to at most 2s-3. When both are almost opposite their distance is at most two and their lengths sum to 2s-4. Two distinct opposite endpoints are impossible. Combining the off-cycle route between the other endpoints (length at most the sum minus two) with the shorter cycle arc produces a cycle of length at most 2s-4, below girth.

Now suppose the four endpoints are distinct but interiors meet at w. Orient the two paths so the sum of the cyclic distances between their starts and between their ends is at most s if one path has opposite endpoints, and at most s+1 otherwise. Such an orientation exists: distances from any point of C to two opposite points sum to s, and distances to two points at distance s-1 sum to at most s+1. The two orientation sums thus have average bounded as claimed. The prefixes to w give an off-cycle path connecting the starts; the suffixes give one connecting the ends. Each, together with the corresponding shorter C arc, gives a cycle. Summing their girth lower bounds yields
```
2g <= L1+L2+d_start+d_end.
```
If one excursion is antipodal, the right side is at most 3s-2 < 4s-6=2g, since s>=5. Otherwise it is at most 3s-3 < 2g. Contradiction.

For an excursion (u,v,L) the antipodal pair {i,i+s} is covered exactly when
```
min(d_C(i,u)+L+d_C(i+s,v), d_C(i,v)+L+d_C(i+s,u)) <= s-1.
```
These routes are simple because the tails total at most two and the excursion endpoints are at cyclic distance at least s-1>=4. Direct evaluation gives one, two, or three consecutive antipodal pairs for the three types. All covered routes have length s-1, except the direct short antipodal path of length s-3. Two different excursions cannot cover one pair: two length-(s-1) paths yield a forbidden even cycle of length <=2s-2, while a length-(s-3) and a length-(s-1) path have combined length 2s-4<g. Every pair is covered by its geodesic. This proves Theorem A.

## 2. Finite skeleton enumeration

Number C vertices 0,...,2s-1. Generate every unordered endpoint pair with one of the three allowed length types, and its exact coverage set by the displayed distance formula. Recurse on the least uncovered antipodal pair, accepting candidates whose coverage is disjoint from the previously covered set and whose endpoints are unused. At a full cover canonicalize by the 4s dihedral actions on C, sorting the triples (u,v,L). Each excursion is then expanded with fresh interior vertices. This is a complete necessary list, not a claim that every skeleton is realizable.

For s=5 the six representatives are:
```
[(0,4,3),(1,6,4),(2,7,4),(3,8,4)]
[(0,4,3),(1,6,4),(2,8,3)]
[(0,4,3),(1,6,4),(3,7,3)]
[(0,4,3),(2,7,2)]
[(0,5,2),(2,7,4),(3,8,4)]
[(0,5,4),(1,6,4),(2,7,4),(3,8,4),(4,9,4)]
```
For s=6 both implementations generate ten representatives. The explicit lists are printed by Python; the C++ version uses the same canonical ordering, generated rather than hardcoded.

## 3. Exact extension algorithm and completeness

Fix odd girth lower bound g and exclude length g+1; require diameter <=D. Any cubic graph of diameter <=D has order at most N=1+3(1+2+...+2^(D-1))=3*2^D-2 by breadth-first growth. All partial graphs H are connected and have maximum degree <=3. They are subgraphs, not necessarily induced subgraphs.

For every pair x,y compute distance d_H and number of shortest paths, saturated at two. If there are two distinct shortest paths of length t<=(g+1)/2, their symmetric difference is a nonempty even subgraph of total even length <=g+1<2g, thus is a single even cycle of forbidden length. This rules out H permanently, regardless of future shortcuts. For any other tied distance t<=D, a geodetic completion necessarily supplies a new path of length <=t-1. For any d_H>D, a completion supplies a path of length <=D. Such a required path is a demand.

Choose any demand (x,y,L), and enumerate all simple x-y paths of length <=L in possible extensions of H. Starting from x, at each step take an existing edge, a new edge to an existing unsaturated vertex, or a new edge to a fresh vertex. New vertices are labeled in first-encounter order, so every path in any extension has a representative in the search; do not revisit a vertex. Stop at y, reject empty edge additions, and sort/deduplicate edge sets. For each missing edge between existing vertices require both degrees <3, no repeated edge or loop, and no existing simple path between them of length less than g-1 or equal to g. Such a path would form a forbidden cycle upon adding the edge. For a fresh vertex the edge is automatically cycle-safe. Never exceed N vertices. These tests are all necessary for any valid extension. In C++ the forbidden-path test uses nonbacktracking walks of length <=g: between distinct vertices these must be simple when girth is >=g, since a repeated-vertex segment would consume at least g steps. Python uses explicitly simple paths and no reachability pruning.

C++ also prunes a partially enumerated witness if its remaining length is smaller than the minimum of (a) the known distance to y avoiding previously used vertices and (b) one plus the known distance from y to the nearest free vertex, avoiding previously used vertices. Any completion with a missing edge has a last missing edge; its arrival endpoint has free degree in the current graph and the remaining suffix uses known edges, which proves this lower bound. Python omits this optimization.

The search examines several demand lists and chooses a small complete list. A list truncated at its heuristic cap is never selected; the first demand is enumerated without the heuristic cap if needed. If a demand has zero possible paths, the partial graph has no valid completion. When there are no demands, pick an unsaturated vertex and branch over every feasible existing or fresh neighbor. If all vertices are saturated, a candidate graph has been found (the searches below find none). Every recursive branch adds at least one edge. Since N is fixed and maximum degree three, this is a finite exhaustive recursion. In particular, if an extension exists, the selected demand's actual geodesic (or missing neighbor if no demand) occurs in at least one branch, preserving an embedding into that extension inductively. There is no random sampling, order heuristic cutoff, assumed symmetry beyond fresh labels and the initial cycle's dihedral symmetry, or reliance on the published order-32 census.

## 4. Reproducible runs

Standalone implementations: [C++17](../sims/bounded_geodetic79.cpp), [independent Python 3](../sims/bounded_geodetic79.py). The Python version enumerates explicitly simple paths, lacks the C++ reachability pruning, uses a different demand selection cutoff, and implements the same complete finite logic.

```sh
g++ -std=c++17 -O3 -Wall -Wextra bounded_geodetic79.cpp -o bounded_geodetic79
./bounded_geodetic79 5 5
./bounded_geodetic79 7 5
./bounded_geodetic79 9 6
python3 bounded_geodetic79.py 5 5
python3 bounded_geodetic79.py 7 5
python3 bounded_geodetic79.py 9 6
```

All C++ runs complete, zero saturated candidates. Per-case visited recursion node counts:
- g=5,D=5: 73,839, from the girth pentagon, maximum intermediate order 49.
- g=7,D=5: 30,57,60,388,66,104, from the six mandatory 10-cycle skeletons; maximum intermediate order 42.
- g=9,D=6: 671,773,1252,823,549,867,1282,911,4570,3597, from the ten mandatory 12-cycle skeletons; maximum intermediate order 78.

The independent Python search (earlier equivalent specialization) completed the pentagon case in 73,632 nodes, and the six girth-seven cases in 30,43,60,308,50,104 nodes, zero candidates in every case. The independent generic Python girth-nine search has now also completed all ten cases, with zero candidates and recursion node counts 495,751,871,643,456,378,1742,943,6769,2201. The code above includes the independent generic implementation; the mathematical completeness argument applies to both. The algorithm and graph arguments are prose, and this finite graph search is not kernel-formalized.

## 5. Conclusion and dependencies

The g=5,D<=5 exclusion starts directly from a pentagon and uses no assumption about shortest even cycles beyond absence of six-cycles. For g=7 and g=9 the existing [A87 Moore propagation and near-Moore exclusion](moore-cycle-propagation-agent87.md) forces D>=r+2 if no (g+1)-cycle; the [new A79 theorem](cubic-even-gap-agent79.md) then forces a (g+3)-cycle at equality. Theorem A gives the complete starting skeleton list, and the finite extension search excludes it. For triangle-free cubic geodetic graphs of diameter <=5, odd girth and A87 leave only g=5 or 7 outside the Moore examples; both are now eliminated. A59's separate [triangle-containing diameter-five classification](cubic-diameter-five-agent59.md) completes the bounded strip subject to that prior result. Girth nine at diameter six is also excluded. The unrestricted Etgar–Linial Discussion Question 2 remains open; in particular this does not exclude larger diameters or all g=5,7 cases at D=6.

Literature: Etgar–Linial, European J. Combin. 116 (2024), 103886, arXiv:2208.06324, Discussion Q2; Stober–Weiss, EJC 33(3) (2026) P3.64, DOI 10.37236/13950, published regular census through order 32. The present search is diameter-based and extends beyond that finite order limit. No independent reviewer has signed this new proof or established exhaustive priority. No new original-problem count.
