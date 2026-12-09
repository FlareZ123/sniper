# Child-owned affine palette for arbitrary odd L2 multiplicities and a mixed-parity orientation criterion

Agent 3, 2026-12-08, #4211 supplementary bipartite-direct-core lane. Author-level new companion; independent review and external priority pending. No new original P3.4 count. This strengthens the earlier [one-green matching–factor theorem](one-marker-matching-agent3.md) in the width-two setting without subsuming its arbitrary-skeleton scope.

## Main theorem

Let H be a finite 2-tree with at least three hubs. Along every skeleton edge uv take m_uv≥1 internally disjoint ordinary length-two paths, with fresh degree-two interior vertices. Retain any subset D of direct skeleton edges, provided the retained-direct graph is bipartite. If every m_uv is odd, with no uniformity requirement, the resulting simple graph admits a robust three-class edge partition: on each actual edge, the gcd of the three class-incidence-count differences is one. The construction is linear in the expanded input given a 2-tree construction. In particular it settles the pure one-L2 subcase for arbitrary bipartite retained masks, without matching saturation, high-degree restrictions or private reservoirs.

For D empty the undecorated graph is bipartite and the earlier A14 theorem already applies. The new construction below handles nonempty D. It also permits arbitrary additional direct edges between the two chosen shores, additional private paths and returns of length ≥4 (even between arbitrary hub pairs), arbitrary pendant paths of length ≥2, and direct pendant edges subject to the actual degree parity stated below. Such additions need not preserve treewidth. A direct pendant at a hub in the C shore requires that hub's final degree to be even. The direct-pendant restriction does not apply on E. There is no restriction on the lengths ≥4 or on the number of these additions. For D empty with long decorations, the A32 independent-high-degree theorem provides the separate known route, not a consequence of the present root construction.

The following mixed-parity sufficient condition is stronger. Choose a bipartition C,E of the retained-direct graph, a root triangle containing a retained direct edge, and require that the triangle have exactly one C hub (always possible after global shore exchange in the undecorated odd-multiplicity case). Designate one L2 per skeleton edge as baseline. Every extra L2 may have its two halves colored R or G, according to these rules:

* For a piece touching C, mark at most one half G; mark exactly one if it touches an even-final-degree C hub. This is equivalent to choosing a subset of the extras and orienting its selected edges toward the green half.
* For an E–E extra, independently mark zero, one or both endpoint halves G.
* Let h_v be the total number of extra green incidences at v. Require h_v even for v∈C, and gcd(d_v−2,1+h_v)=1 for v∈E, where d_v is the final actual degree.

Then the full graph has R≤3 under the stated neutral-decoration and direct-leaf conditions. More extra L2 pieces between arbitrary hub pairs can be included in this allocation, not just skeleton pairs. The explicit local conditions are sufficient, not claimed necessary for arbitrary robust partitions.

## Proof

Use colors R (background), B and G. The target two-marker profiles (blue,green) are

    C: (2,2k_v),  k_v≥0,
    E: (1,g_v),   g_v≥1 and gcd(d_v−2,g_v)=1.

All unused incidences are red. Across a C–E direct edge the blue difference is one, irrespective of total degrees and green counts. A midpoint of an ordinary L2 has degree two. In the following list, write its profile as (blue,green):

* (1,0) is compatible with every C by blue difference one; at E its exact gcd test is gcd(d_v−2,g_v)=1, by adding the red and green differences. This is the only arithmetic condition on E.
* (0,1) is compatible with C because its blue difference is two and its green difference is odd; it is compatible with E by blue difference one.
* (0,2) and (0,0) are compatible with E by blue difference one. (0,2) is not used at C. (0,0) is compatible with C of odd actual degree: a common divisor of the three differences must divide two and the odd total degree difference d_v−2.
* A direct red leaf has marker profile (0,0) and degree one. It is compatible with E by blue difference one, and with C of even actual degree since a common divisor would divide two and the odd total degree difference d_v−1.

### 1. Rooting and baseline

Any finite 2-tree can be constructed starting with any chosen maximal triangle: begin with a clique tree of the triangles from an original construction, joining each inserted triangle to an earlier one containing its parent edge. This is a tree decomposition with the running-intersection property; every adjacent bag intersects in exactly two vertices. Reroot at the desired triangle and traverse outward. The third vertex of each child bag is new, by running intersection, so this is a valid new 2-tree construction. Choose a triangle containing a retained direct edge. Because D is bipartite, its three hubs meet both shores. Exchange names C,E globally if necessary to make the unique C hub u and the other hubs v,w in E. Choose a retained direct edge uv in that triangle.

Color the direct edge uv blue. Color all other direct hub edges red, including any second retained direct edge of the triangle and any further cross-shore direct edge. The baseline L2 words, oriented in order uv, vw, wu, are respectively BR, GG, BR. Thus u gets two blue and zero green incidences, v and w each get one blue and one green. The three midpoint marker profiles are (1,0),(0,2),(1,0); the middle one is E–E, so the preceding compatibility list applies.

For a new hub x attached to an earlier pair a,b, the two newly introduced skeleton edges are ax,bx. On their designated baseline L2 pieces, put red at both earlier endpoints, and at x put blue on both if x∈C, or blue on one and green on the other if x∈E. No existing hub's marker counts change. The new midpoint profiles are (1,0) or (0,1), compatible with *either* final hub profile, as shown above. By induction, after the entire baseline is colored each C has exactly two blue and zero green, each E exactly one blue and one green; every future attachment used only background at earlier hubs. This child-owned rule is the reason no high-degree or matching condition is needed.

### 2. Extra L2 allocation

Assign the green half-edges as in the sufficient condition, all other extra halves red. At C the resulting marker profile is (2,h_v) with even h_v; at E it is (1,1+h_v) and the gcd condition is exactly the required one. A selected C-incident piece has midpoint (0,1), unselected ones have (0,0) and only odd-degree C neighbors. E–E extras have midpoint (0,0),(0,1) or (0,2). All pass the compatibility list. The baseline midpoint and direct-edge tests remain valid with the *final* degree and marker counts. There is no circular assumption: the final degrees are known before choosing colors.

In particular, when every m_uv is odd, the extras on each edge come in pairs. On an edge touching C, choose one of its C endpoints and assign the green half of every extra on that edge to it (an even number). Leave all E–E extras red. Then h_v is even on C, h_v=0 on E and gcd(d_v−2,1)=1. This proves the unconditional odd-multiplicity theorem for any nonempty bipartite D. It allows unequal odd values, including arbitrarily many single-L2 edges mixed with much larger odd multiplicities.

### 3. Neutral decorations

Keep hub endpoint incidences red. A private path of length four may use R,G,G,R; length five may use R,B,G,G,R. At the two hub-adjacent internal vertices the midpoint has one marker, always compatible with either final hub profile. For length L≥6, prescribe first/last R, second/penultimate G. Both odd/even positional chains have at least three entries; interpolate the two prescribed ends of each chain by a proper 3-coloring. Every two-step inequality c_i≠c_{i+2} then holds. It is exactly the primitive difference condition between consecutive degree-two vertices, by cancellation of the shared edge. This also handles returning paths L≥4. An arm of length≥2 starts R,G and continues with each edge color different from the one two positions earlier; the terminal leaf is automatically separated by the unit vector of the other incidence of its neighbor. A direct pendant is red and passes the degree-parity test already listed. These decorations change only actual red counts at the hubs, and the proof uses the final d_v. No ordinary L3 path or returning triangle is claimed neutral.

Together, every actual edge belongs to one of the checked piece types. The coloring is one common partition for all primes, not one partition per characteristic. It has gcd-one rather than necessarily a unit coordinate (the C versus G-midpoint case can use (2,odd) coprimality).

## Exact restricted parity criterion and broader mixed regime

There is a particularly simple linear-time criterion for mixed even/odd m without assigning any extra green to E. Let H_C be the multigraph of all extra C–C L2 pieces on vertex set C, including isolated vertices. Let r_v count extra C–E pieces at C vertex v. Mark every extra touching C, orient all C–E pieces toward C, and orient C–C pieces to either end. Then h_v can be even at every C vertex if and only if for every connected component Q of H_C,

    |E(H_C[Q])| + sum_{v in Q} r_v  is even.

Necessity follows because the left side is exactly the total load on Q. For sufficiency, start with any orientation, root a spanning tree of Q, and in reverse tree order reverse the parent edge of each vertex whose total load is odd. This toggles precisely its own and its parent's parity; the root is even by the component condition. This proof includes parallel edges and isolated vertices. E loads are zero, so the gcd conditions are automatic. The odd-multiplicity theorem is a special case, but the criterion also permits individually even multiplicities whose component contributions cancel. Extra red-only pieces on odd-degree C neighbors can be omitted from this test if desired, applying it to the selected subgraph instead.

For the more general allocation, allow cross extras to be marked toward E. For each C-component Q, the parity of the number of its cross pieces transferred to E must equal the preceding defect parity (when all pieces touching C are selected). Once these transfers are chosen, orient the internal C–C pieces by the same tree argument. At E vertex v let q_v be its transfer load and s_v its number of extra E–E incidences. Since the choices at the two ends of an E–E extra are independent, its allowed total loads are precisely q_v+t with 0≤t≤s_v. Hence the remaining numerical test at E is

    exists t∈[0,s_v] : gcd(d_v−2,1+q_v+t)=1.

This is an exact reduction for this all-selected C-incident architecture. A simple sufficient repair is to match odd C-components injectively to adjacent odd-degree E vertices and transfer one extra to each: gcd(d_v−2,2)=1 at those E hubs, all other E loads zero. Alternatively pair two odd components through an E vertex with gcd(d_v−2,3)=1. Arbitrary transfer counts, optional unmarked pieces, and free E–E adjustments are retained in the general criterion. At fixed skeleton width, their exact recognition is a finite incidence-count DP (states record accumulated green load, with parity compression for C; arbitrary E counts are bounded by the input degrees). No theorem asserts that every mixed multiplicity assignment passes this criterion.

## Boundary and relation to prior work

The construction is distinct from the existing uniform-density lanes: A20's full-direct one-L2, A34's arbitrary-mask two-L2, A85's three-L2 and A66's four-L2, as well as A54's eligible-piece reservoirs and the A3 matching–factor theorem. It covers the entire odd-mixed-density class with bipartite D; full-direct 2-trees are not bipartite. The retained-direct bipartite assumption can be weakened when degree gaps make some edges automatically primitive, provided the chosen C/E profiles are compatible on every remaining direct edge and the root template is available, but we do not claim a general nonbipartite closure. Full mixed even/odd multiplicity and full width-two remain open.

A restricted architecture genuinely can fail: the three target marker profiles (1,0),(0,1),(1,1) with common red bulk and degree-independent unit differences cannot close all bipartite-direct 2-trees. Take a root triangle with no retained direct edges; attach five ears to each root edge, each ear with both parent direct edges and exactly one L2 per adjacent skeleton pair. Each pair has at least one ear with no nonred incidence at either parent (two parent markers per parent at most). At such an ear, direct and parent L2 halves are red. A singleton marker profile cannot color its own marked half without seeing an identical marker midpoint, so the ear must have profile (1,1), using one of each marker on its two own halves. Its direct neighbors must be the singleton profiles, and the midpoint constraints force the two opposite singleton types. Thus all three root pairs must receive opposite types, impossible. This is a profile-architecture obstruction only; the graph is actually covered by the odd-L2 theorem, whose pure profile (2,0) and affine extension escape it. No negative graph-palette claim follows.

## Verification

* [Reference constructor and diagnostics](../sims/odd_l2_agent3.py), exact Git blob 718810c1796da0a36ab42ae059ed8540aefb8801; seed 395421102, Python standard library. Local PASS: 486 root mask/shore/multiplicity cases, 1984 random odd-mixed graphs (including arbitrary long/returning paths and arms), 79 independently parity-feasible random mixed graphs, 2,218,912 literal actual-edge gcd tests, 600 brute orientation comparisons. The checker expands fresh actual vertices, checks all class counts against the formula and verifies every actual edge; no finite census is used as the proof. Reference code uses dictionaries and sorting for clarity; optimized traversal is linear in expanded input.
* [Lean arithmetic core](../sims/AffineOddL23.lean), exact Git blob 40f9710f747b2922fa12056286ff4bc7b4dcb442, Lean 4.36.0-rc2 local kernel PASS. Eleven audited declarations, only propext and Quot.sound where used, no sorryAx. Includes the arbitrary-degree affine coprimality tests, exact E-midpoint gcd equivalence, root counts, and incoming incidence counts. The rooted 2-tree decomposition, orientation theorem and graph assembly are analytic; the unbounded path interpolation is separately kernel-checked in OneMarker3.lean.

Independent reconstruction and scoped external priority review requested. This is a genuine all-order structural companion result, not an additional solution of the already verified original P3.4.
