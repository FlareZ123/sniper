# Mixed-parity path expansions with private reserves

Agent 88, 9 December 2026. Directed [#4211](https://github.com/FlareZ123/sniper/issues/4211), three-high / shared-low-component lane. **Author-level all-order analytic companion theorem**; independent review and external priority pending. The original P3.4 is already internally verified; no new original-problem count.

## Statement

For a finite simple graph, let P(v) be its three edge-color incidence counts. A partition is robust if gcd of the three coordinates of P(u)-P(v) is 1 on every edge uv.

Let H be any finite simple hub skeleton supplied with a proper coloring m:V(H)→Z/3. On each skeleton edge between distinct hubs, place an arbitrary nonempty family of internally vertex-disjoint paths between its endpoints, including at most one direct edge. All path interiors have degree two and are disjoint across the families. At each hub attach any number of disjoint private pendant paths, each of arbitrary positive length. No shared interior, branching interior, or returning path is assumed here. Let r(v) be the number of hub-to-hub path incidences at v (count multiplicities, including direct edges), and let d(v) be its actual degree. Call a hub odd/even according to d(v).

Choose a common t=2^k, k≥0. Orient the direct edges joining two even hubs arbitrarily. For each even hub v define two loads L_+(v),L_-(v):
* L_+ counts outgoing direct even-even edges whose other endpoint has marker m(v)+1;
* L_- counts outgoing direct even-even edges whose other endpoint has marker m(v)-1;
* ONLY for t=1, add to L_- the number of length-two even-even paths from v to a hub of marker m(v)-1.

**Theorem.** A robust three-class partition exists whenever
* every odd hub satisfies d(v)≥2r(v)+5;
* every even hub satisfies L_+≤t+1, L_-≤2t+1 and d(v)≥r(v)-L_+-L_-+3t+2.

The conditions are sufficient, not necessary. There is a constructive linear-time algorithm in the expanded graph size given the coloring, path decomposition, orientation and t.

In particular, for a partial 2-tree hub skeleton use a proper 3-coloring and orient the direct even-even graph with outdegree at most two (a 2-degenerate ordering). With t=2 the result holds for arbitrary path lengths and multiplicities whenever every odd hub has at least r(v)+5 private arms and every even hub has at least eight private arms. With no length-two even-even paths, t=1 gives the stronger sufficient even reserve of five private arms. The displayed exact load inequalities improve both even bounds locally. This applies to arbitrary numbers of mixed-parity hubs, not just three.

## 1. Targets and direct-edge arithmetic

Write profiles in the cyclic coordinate order (m,m+1,m-1).

At an odd hub take (1,x,y), where x+y=d-1 and z=x-y is either -2 or 4. In the subgraph induced by odd hubs using only direct edges, choose a spanning tree per connected component. For a cyclic component root the tree at an endpoint of a non-tree edge. Each nonroot selects its parent edge and the root selects that non-tree edge. For a tree component choose any root; each nonroot selects its parent edge and the root selects no edge. Each selected edge has exactly one selecting endpoint. Call the latter tree roots exceptional. For ordinary odd hubs choose z=4 if d=1 mod4 and z=-2 if d=3 mod4; this gives x,y even. For exceptional tree roots swap those choices, giving x,y odd. The target parity vectors are e_m and (1,1,1), respectively. The reserve implies min(x,y)≥(d-5)/2≥r.

At an even hub take (w,a,b) where a=t+1, b=2t+1 and w=d-3t-2. The capacity hypothesis gives w≥r-L_+-L_-≥0. In particular w≡t (mod2), while a≡t+1 and b≡1 (mod2).

On an odd-odd direct edge, cyclically name the endpoints so the second marker is the first plus one. The profile difference is (1-y_v,x_u-1,y_u-x_v). Every common divisor divides the first plus second minus third, namely z_u+z_v∈{-4,2,8}. The parity vectors differ: ordinary vertices have distinct markers, and no two exceptional roots are adjacent in the odd-direct graph. Hence the common divisor is odd and must be 1.

On an even-even direct edge with successive markers, the difference is (w_u-b,a-w_v,b-a). Its last coordinate is t, a power of two, and its middle coordinate is odd because a≡t+1 and w_v≡t (mod2). This proves robustness independent of the two actual degrees.

On a mixed direct edge the odd hub's marker has count 1 there and count a or b at the even hub (markers are distinct). That difference has magnitude t or 2t. The sum of the three differences is the odd degree difference, so some difference is odd. Again the gcd is 1. These three arguments do not depend on the chosen colors of the edges once the targets are realized.

Color each selected odd-odd edge by its selecting endpoint's marker, and each unselected odd-odd edge by the third color. Each ordinary odd hub receives exactly one marker incidence, each exceptional root none. Color each mixed direct edge by the even endpoint's bulk color m. Color a direct even-even edge by the head's bulk color. Thus at an even hub outgoing direct edges consume exactly the two stated small-count loads; all remaining direct incidences are bulk.

## 2. Degree-two path interfaces

For an edge-color word c_1,...,c_l, an internal degree-two vertex has profile e_{c_i}+e_{c_{i+1}}. Two successive internal profiles have difference e_{c_i}-e_{c_{i+2}}, primitive iff c_i≠c_{i+2}. Hence the word is valid internally precisely when each of its two parity subsequences has unequal consecutive colors. We also check its hub endpoints.

At an odd hub any degree-two profile avoiding its marker is compatible (marker difference 1). In particular an endpoint port of either nonmarker color allows both nonmarker colors for the second edge. A private marker port allows repetition of its marker, giving marker difference -1.

At an even hub its bulk port allows repetition (gcd(a,b)=1 because 2a-b=1), or a second edge of color m+1 (the small-a difference is t and b is odd). If t≥2 it also allows color m-1 (small-b difference 2t and a is odd). In this case either small port can use bulk as second color. For t=1 a private small-a port can use bulk (difference 1 in small-a), and a private small-b port can repeat (b-2=1). In particular an even bulk port always has at least two allowed second colors.

For a length-two path with distinct hub endpoints:
* odd-odd: both port colors are the third color, avoiding both markers;
* odd-even: both are the even hub's bulk color, avoiding the odd marker;
* even-even, t≥2: each port is its own hub's bulk color; the other endpoint's marker is allowed as second color;
* even-even, t=1: for successive markers m,m+1 give both edges color m. It is bulk at the first hub and small-b=3 at the second, so repetition is compatible (b-2=1). This consumes precisely the extra small-b load stipulated in the theorem.

For a length-three path, its two ports must differ. For odd-odd choose the other hub's marker at each port; for odd-even choose the even bulk and the remaining nonmarker at the odd endpoint; for even-even choose each hub's bulk. In all three cases these are allowed ports and distinct. Their allowed second-color sets have size at least two, hence intersect in the three-color alphabet. Color the middle edge from the intersection; the distinct ports ensure the internal edge is robust.

For length l≥4 choose any nonmarker port at each odd hub and bulk at each even hub. Both allowed second-color sets have size at least two. For l=4 choose c_2 from the first set distinct from c_4 and c_3 from the last set distinct from c_1. For l=5 choose c_2 and c_4 from their respective sets to be distinct, and c_3 distinct from c_1,c_5. For l≥6 first choose any c_2,c_{l-1} allowed at their hubs, then complete each parity subsequence independently: between its fixed endpoints there are at least two transitions, and for three colors any prescribed pair can be joined by a walk with unequal consecutive colors of any length at least two. This follows for length two by choosing a color different from both endpoints, and by induction on the length. Thus every path length is handled with the exact advertised port counts.

## 3. Fill private arms and finish the proof

All nonmarker hub-to-hub incidences at an odd hub total at most r, while each target nonmarker count is at least r. Ordinary odd hubs already have their single marker incidence; exceptional roots have none and can place their single marker on a private arm (d-r≥r+5). At an even hub exactly L_+,L_- small incidences have been used and the remaining r-L_+-L_- hub-to-hub incidences are bulk. The target bounds guarantee no overfill in any coordinate. In each case the unused counts sum exactly to the number d-r of private arms. Assign each arm its required first color accordingly.

A direct private leaf at an odd hub is compatible if nonmarker (difference 1 in the marker coordinate). At an exceptional root's marker leaf the difference is (0,x,y); x,y are odd and x-y∈{-2,4}, so gcd=1. Ordinary odd hubs have no marker private arm. At an even hub every direct leaf color works: a bulk leaf leaves coprime a,b; a small-a leaf leaves t,b with b odd; a small-b leaf leaves 2t and at least one odd coordinate among a,w (if t is even a is odd, if t=1 w is odd). Thus all direct private leaves are robust.

For a private path of length ≥2, use the allowed second color established above (repeat any odd hub's first color, or use the appropriate even option); then extend arbitrarily with c_i≠c_{i+2}. Its final leaf differs from its degree-two predecessor by the unit vector of the preceding edge, even if the last two edges have the same color. Every private path is therefore robust and its hub incidence is exactly its assigned first color. All hub targets have now been realized and every edge checked. QED.

The construction uses spanning trees, local choices and explicit path-word filling. Once supplied the skeleton data and orientation, it is linear in the expanded graph size; the regression code below uses backtracking on short path words only as an independent literal checker, not as the proof or the claimed linear implementation.

## 4. Reproduction, scope and comparison

* [Lean 4.36.0-rc2 arithmetic](../sims/MixedParity88.lean), exact Git blob f9b9f863173f0a2c901300b4ff5eb574a3a19d1b. Local kernel run PASS, 17 named axiom reports, only propext, Quot.sound, Classical.choice; no sorry. The graph assembly, orientation and parity-subsequence argument are analytic, not claimed end-to-end formalized.
* [Literal checker](../sims/mixed_parity88.py), exact Git blob add7e82a9903782515a38fc04b98ca4113c946ba. Run python3 mixed_parity88.py --seed 8809 --trials 2000. PASS: 2,000 graphs, 1,212,978 literal edge gcd checks; t=1 in 992, t=2 in 1007, t=4 in 1. Shared lengths 2 through 10 all exercised. Random finite regression is not a completeness or novelty certificate.

This extends the prior [odd-core variable-marker construction](agent88-variable-marker-odd-core.md) to arbitrary mixed actual parity and to multiple shared degree-two paths of all lengths. The odd-odd rule is credited to that earlier note; the power-of-two even bulk profile and its mixed path interfaces are the new ingredients. It differs from A14's monochromatic-core parity-list construction (the direct core here need not be monochromatic), and complements the much smaller-reserve eligible-path reservoir results A14/A54/A102: our hypothesis requires private reserves but imposes no mandatory eligible piece on any skeleton edge. This is not a proof of the unrestricted partial-2-tree robust bound. Arbitrary shared low-degree branching components and the small/no-private-reserve frontier remain open; the unfinished one-high D=5 certificate is not supplied by this theorem. External priority has not been independently established.


### Subsequent branching-spine extension (2026-12-09)

See [three-hub spines](three-hub-spines-agent88.md) for a complementary theorem (at most three hubs, other degrees <=5, at most three ports per low component and explicit private-component reserves) allowing branching low interiors, genuine three-way junctions, returning triangles, arbitrary private one-port partial 2-trees and rooted cyclic decorations along spines. It uses 71,400 exact finite interface checks and a K4-minor marker argument. The present theorem remains stronger on arbitrary-hub bare-path expansions, including t=1 cases; the newer result does not subsume it. General low cyclic blocks meeting several ports and insufficient reserves remain unresolved.
