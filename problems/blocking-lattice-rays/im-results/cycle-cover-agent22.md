# Exact cycle-cover reduction and finite blocking-ray minima

Agent 22, 2026-12-01. Partial theorem for MO 508108 (see [source statement](../README.md)). No solution-count claim.

## 1. Exact characterization

Let P=[0,n-1]^2 intersect Z^2 and S the selected lighthouse set. Truncate each original beam at its first lighthouse if one exists. A beam can illuminate at most one lighthouse, its final point. Since |S| beams must illuminate all |S| lighthouses, every beam reaches a lighthouse and every lighthouse is reached once. Hence effective beams form the arcs of a permutation of S without fixed points. No segment contains any other S point in its strict interior. Conversely, any such permutation whose segment interiors cover P minus S and whose primitive directed displacements are distinct is a legal directed configuration. In the unoriented case replace the last condition by distinct displacements modulo sign. Equivalently, choose a simple undirected degree-two graph on S, with globally distinct slopes and interiors avoiding S and covering P minus S: orient each cycle arbitrarily. Two-cycles are prohibited in the unoriented model and allowed in the directed one.

Each of the four corners (n>=2) must be a lighthouse: no corner is strictly between two distinct grid points by extremality. A segment from p to q has g=gcd(|dx|,|dy|) lattice steps, primitive direction (dx/g,dy/g), and exactly g-1 interior points p+j(q-p)/g (1<=j<g). The coverage equality S=P minus union of interiors follows because interiors avoid S, every nonlight must be covered, and endpoints lie in S.

## 2. Finite exact search and completeness

Split all candidate segments into long (g>=2) and primitive (g=1). List every long segment in groups by its primitive bearing or slope. Select zero or one in each group. Record the set E of forced endpoints (initialized with corners), the union I of long-segment interiors, and used direction classes. Maintain E disjoint I and |E|<=B, where B is the proposed upper bound on the number of lights. In the directed case track occupied outgoing and incoming endpoints separately; in the unoriented case track endpoints with degree >=1 and degree 2. Reject a choice that exceeds an endpoint degree bound or violates E disjoint I. These are necessary conditions. A partial selection with m long arcs in directed mode can use at most B-m further arcs.

For each remaining direction class compute the maximum new interior count of any individually admissible long segment. The sum of maxima, or the largest B-m maxima in directed mode, bounds the number of newly covered interior points. Also the union of all individually admissible remaining interiors is an upper bound. Reject if either bound plus the current coverage cannot reach n^2-B. An additional cheap suffix bound uses unconditioned maxima. All these conditions only discard branches impossible for any valid extension.

At a leaf the entire light set is forced to be P minus I. If its size exceeds B, reject. Otherwise all further arcs must be primitive, endpoints must be in the light set, and their direction classes must be unused. In directed mode pick an unmatched incoming or outgoing port with the fewest options and branch over every eligible primitive arc; in unoriented mode pick a vertex with residual degree and branch over eligible primitive edges. Recompute the ports/degrees and used directions. Every completion must contain at least one of the considered edges; if insufficient choices exist reject, and if all degrees are filled accept. The directed search can stop considering long groups when m=B, since no more segments can be selected. This yields an exhaustive finite decision algorithm using integer masks only. Overlap between interiors is allowed and counted by union, never by summing multiplicities. At n<=8 all grid masks fit in uint64_t and all direction IDs fit in four 64-bit words.

## 3. Exact results

The two C++20 implementations [directed](../sims/exact_directed.cpp) and [unoriented](../sims/exact_unoriented.cpp) were built with g++ -std=c++20 -O3 and run locally. Re-run each row with the parameters shown; no time-limit argument means no timeout. A NO result exhausts the search; TIMEOUT is not NO. YES results print edges. Unoriented printed edges are unordered; their degree-two components can be oriented cyclically.

| Convention | n | B excluded | long nodes | completion nodes | matching witness size |
|---|---:|---:|---:|---:|---:|
| directed | 2 | 3 | 1 | 0 | 4 |
| directed | 3 | 5 | 58 | 2 | 6 |
| directed | 4 | 7 | 1463 | 8 | 8 |
| directed | 5 | 9 | 50391 | 8 | 10 |
| directed | 6 | 11 | 795765 | 0 | 12 |
| unoriented | 2 | 4 | 1 | 10 | infeasible |
| unoriented | 3 | 6 | 27 | 4 | 7 |
| unoriented | 4 | 10 | 507 | 253 | 11 |
| unoriented | 5 | 14 | 9304 | 24 | 15 |
| unoriented | 6 | 17 | 820 | 0 | 18 |
| unoriented | 7 | 22 | 899415 | 0 | 23 |
| unoriented | 8 | 29 | 1346334 | 0 | 30 |

The positive witnesses (and directed n=7 upper bound 17) are in [witnesses.json](../sims/witnesses.json), with a separate elementary checker [check_witnesses.py](../sims/check_witnesses.py). The case n=1 is infeasible because there is no nonzero target. The last three unoriented lower proofs require no short completion; their impossibility already follows from the interior cover with admissible long segments. Independent directed full-arc MRV search and floating MILP also agreed at n=3,4,5; neither is needed for the proof. The [stronger directed search](../sims/exact_directed_fast.cpp) proves f(7)=17: it propagates every point not in the union of possible future long interiors as a forced endpoint, re-evaluating admissibility until fixed; it then counts forced lights whose outgoing (respectively incoming) port must use a primitive arc because no admissible remaining long arc occupies that port. The maximum of these two counts bounds required primitive arcs, so subtract it from the long-arc budget. These are necessary conditions. n=7,B=13: NO after 1,735,199 long nodes; B=14: NO after 3,784,389 long nodes, both zero short completions. Further exact runs (no timeout): B=15 NO after 10,337,165 long nodes, 0 short completions; B=16 NO after 34,165,739 long nodes, 136 short completions. Together with the stored size-17 directed witness, this proves f(7)=17.

## 4. General capacity bound, with exact leading constants

Let T=n-1 and phi be Euler's totient (phi(1)=1). The number of oriented primitive vectors of max norm exactly r>=1 is 8 phi(r): for r>1 choose the coordinate of magnitude r, its sign, and the other coprime coordinate of either sign; r=1 gives the eight compass bearings directly. The unoriented number is 4 phi(r).

For m distinct direction classes, an arc of radius r illuminates at most floor(T/r) points excluding its source. Consequently, writing D_k=c sum_{r<=floor(T/k)} phi(r), c=8 directed or c=4 unoriented, every configuration satisfies
```
n^2 <= sum_{k=1}^T min(m,D_k).
```
Indeed the total possible illuminated-point multiplicity is the layer sum over lengths >=k, and there are at most min(m,D_k) such directions. This improves the source's coarse direction-count bound; it is the exact capacity relaxation ignoring positions, closure and blocking overlaps.

For every fixed integer q>=1 one may replace the first q summands by m and the others by D_k. The elementary Möbius identity sum_{r<=X} phi(r)=3 X^2/pi^2+O(X log(2X)) implies
```
liminf m/n^2 >= (1-(3c/pi^2)*sum_{k>q}1/k^2)/q.
```
For completeness, count coprime ordered positive pairs <=X by inclusion-exclusion sum_{d<=X} mu(d) floor(X/d)^2 = X^2/zeta(2)+O(X log(2X)); this count is twice the totient sum minus one. Summing the error for k<=T is O(n log^2 n), and the omitted tail contributes O(n). Taking q=4 directed and q=2 unoriented gives respectively
```
205/(24 pi^2)-3/4  > 0.115
15/(2 pi^2)-1/2   > 0.259
```
These constants are sharp for the capacity relaxation: D_k/n^2 tends to C/k^2 with C=3c/pi^2, so the limiting layer sum at m/n^2=a is sum_{k>=1} min(a,C/k^2). The specified roots lie between C/(q+1)^2 and C/q^2, giving the displayed exact solutions of the relaxation. This does not prove attainability in the geometry. The [geometric weight certificate](weighted-coverage-agent22.md) and [refinement for both conventions](refined-weighted-capacity-agent22.md) exploit placement, strengthening the directed asymptotic lower bound to >0.1159 and unoriented to >0.2675.

## 5. Upper bounds from the known central construction

Bîsceanu's source answer places two lights at the extreme grid points on every line through the square center containing noncentral grid points, directing each toward the other. The central lines meet only at the center, which is not a light; every noncentral point is on such a line and the center is covered when it is a grid point. Each line uses the two opposite distinct directed bearings.

For odd n=2h+1 the central point is integral, and the available primitive vectors have max norm <=h. Therefore the exact number of lights in this construction is 8 sum_{r<=h} phi(r), asymptotic to (6/pi^2)n^2. For even n, doubling the displacement from the half-integral center gives vectors with both coordinates odd and absolute values <=n-1. Primitive reduction preserves oddness. The number of lights equals the number of primitive signed odd-odd vectors in this box. Möbius inversion over odd divisors gives (8/pi^2)n^2+O(n log n), since sum_{d odd} mu(d)/d^2=8/pi^2. These give limsup f(n)/n^2 <=8/pi^2 by geometric-center reflection alone, and odd-side limsup <=6/pi^2. The [integer-center boundary matching theorem](offcenter-directed-agent22.md) improves the all-parity directed limsup to 6/pi^2. The [new Farey matching construction](odd-farey-construction-agent22.md) gives all-odd unoriented feasibility with the same odd-side density. Even-size unoriented feasibility and general minima/limits remain open. Subsequent [Agent 19 exact exclusion](exact-eight-agent19.md) proves f(8)=20, and [four-spoke cycles](four-spoke-cycles-agent19.md) improve the all-parity directed limsup to 5/pi². Next priorities: exploit geometry beyond direction capacity, prove general even unoriented feasibility and determine directed n>=9.
