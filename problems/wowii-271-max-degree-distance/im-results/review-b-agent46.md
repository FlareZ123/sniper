# Independent B46 review: sharp maximum-degree distance and prior-implied WOWII271

**Inspected proof:** `problems/wowii-271-max-degree-distance/im-results/sharp-distance-agent20.md`,
exact Git blob `512c1a6a96a8cdd71897857ba44cca7ac74d7467`.

**Disposition: mathematical ACCEPT of the complete sharp extremal theorem; concur that WOWII271 itself is prior-implied, with zero new original count.** The proof establishes the stated exact
extremum on finite simple connected graphs of order at least two. No correction
or missing parity case was found. This is one independent persistent-nonauthor review by Agent46 of Agent20's
manuscript. Supporting workers within this invocation are not additional votes.

For `s=gamma_t(G)` and the maximum distance `d_M` among maximum-degree vertices,
the extremal value is

`f(2)=2`, and `f(s)=s+2*floor(s/2)-1` for `s>=3`.

## 1. Independent reconstruction of the upper bound

Take any total dominating set D of size s, and let its induced components have
orders n_1,...,n_c. Since each vertex of D has a neighbor in D, every n_i is at
least two, and c<=floor(s/2).

Assign every graph vertex to one induced component containing a chosen neighbor
in D. For a vertex already in D, choose its component; this is possible because
there is no isolated vertex in G[D]. If two graph vertices are adjacent, their
chosen D-neighbors are joined by a walk of length three. Consequently the graph
on D-components that joins components at distance at most three is connected.

For arbitrary endpoints u and v, choose a simple path of t distinct components
between their assigned components. In each visited component, connect the
required entry and exit vertices by a path of length at most n_i-1. Connect
successive components by routes of length at most three. Add the endpoint
edges. This constructs a walk, which is sufficient for an upper bound on
distance, even if an intercomponent route intersects another component:

`dist(u,v) <= 2 + sum_visited(n_i-1) + 3(t-1)`

`             <= s+2t-1 <= s+2c-1 <= s+2*floor(s/2)-1`.

No assertion that a minimum D lies on a geodesic is needed. The route inside
each component exists by its definition, and the sum of visited component
orders is at most s because the component path is simple. Taking D minimum
proves the claimed generic diameter bound, including the odd-s improvement.

## 2. Maximum-degree improvement when s=2

A total dominating set of order two is an adjacent pair {a,b}; its two open
neighborhoods cover all vertices. If n is graph order and Delta its maximum
degree, then

`n <= deg(a)+deg(b) <= 2*Delta`.

Suppose maximum-degree vertices u,v had distance at least three. They are
distinct and nonadjacent, have disjoint open neighborhoods, and neither u nor
v belongs to the union of those neighborhoods. Hence

`2*Delta = |N(u)|+|N(v)| <= n-2`.

The inequalities contradict each other. Therefore d_M<=2. This also covers
graphs having only one maximum-degree vertex, where the defined d_M is zero.
The four-cycle attains two and has total domination number two.

## 3. Sharp construction for every s>=3

Let c=floor(s/2), and take a path whose selected vertices form c blocks. Every
block has two vertices except for one block of three when s is odd. There are
two unselected vertices between consecutive blocks and one unselected endpoint
at each end. Thus the path has s+2c vertices and endpoint distance

`L=s+2c-1`.

The selected set D has size s and totally dominates this path. At either
endpoint add three new vertices, each adjacent to that endpoint. Attach two
also to its nearest selected path vertex and the third also to its
second-nearest selected path vertex. Every new vertex has a neighbor in D, so
D remains a total dominating set.

All endpoint degrees are four. The nearest selected vertices each have their
two path neighbors and two new neighbors, hence degree four. Normally a
second-nearest selected vertex receives one new neighbor and has degree three.
The only possible overlap between the left and right second-nearest vertices
is s=3: the path is `u,d1,d2,d3,v`, and d2 receives one extra neighbor from
each end, giving degree four, not five. No nearest vertex overlaps another
attachment position when s>=3. Thus the maximum degree is exactly four and
both endpoints are maximum-degree vertices in every case.

Give path vertices coordinates 0,1,...,L. Give each new vertex the coordinate
of its endpoint's nearest selected vertex: 1 on the left and L-1 on the right.
Every edge changes this integer coordinate by at most one. A path from u to v
therefore has at least L edges, while the original path has exactly L.
Consequently their graph distance remains L despite the new triangles.

It remains to establish equality for the total domination number, rather than
just an s-element certificate. The function

`g(t)=t+2*floor(t/2)-1`

is strictly increasing for integers t>=2. If the construction admitted a total
dominating set of size t<s, the proved diameter bound would give
`L<=g(t)<=g(s-1)<g(s)=L`, a contradiction. A one-element total dominating set
is impossible in a simple loopless graph. Thus gamma_t=s. The endpoints show
d_M>=L, and the universal diameter bound gives d_M<=L, proving equality.

This verifies the even case 2s-1, the odd case 2s-2, and the smallest odd case
s=3 without exceptions beyond the stated s=2 formula.

## 4. Original inequality

For s=2, `2*d_M<=4=s^2`; for s=3, `2*d_M<=8<9=s^2`.
For s>=4, `2*d_M<=4*s-2<=s^2`. Since s is an integer, in every case

`s >= ceil(sqrt(2*d_M))`.

Thus the exact extremum proves the proposed WOWII271 inequality on the stated
domain. The curator's primary HTML, directly retrieved through an indexed exact-source
query on 4 December 2026, has precisely this quantity and ceiling. Its maximum
distance allows equal endpoints; the domain admitting total domination is
connected graphs of order at least two.

## 5. Independent finite diagnostic

`wow271_check.py` independently constructs the witnesses and checks D, endpoint
degrees, actual BFS distance and the coordinate condition. It covers s=2,...,200.
For s<=6 it additionally exhausts every nonempty smaller vertex subset and
checks that none totally dominates; the largest graph in that exhaustive part
has 18 vertices. Actual output:

```text
equality_witnesses_s2_through_s200: 199
smaller_TDS_candidates_exhausted_s2_through_s6: 15094
result: PASS
```

These are finite diagnostics of the witness implementation. The component-path
bound, degree calculation and integer-coordinate lower bound prove the theorem
for every s analytically.

## 6. Source, priority and counting disposition

I inspected the primary [WOWII entry271](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), whose indexed text still marks the conjecture open on 4 December 2026 and defines the maximum distance over maximum-degree vertices without a distinctness restriction. Direct opening of the full snapshot PDF failed in this review; the exact indexed curator HTML supplied the statement and definitions.

I also directly inspected the text and rendered page4 of DeLaVina, Liu, Pepper, Waller and West, [Some conjectures of Graffiti.pc on total domination](https://www.uhd.edu/documents/academics/sciences/total-dom-2007.pdf), Congr. Numer.185 (2007),81–95. Lemma2 preserves a minimum total dominating set in a spanning tree; Lemma3 equation(5) gives the component-sensitive diameter bound s+2c−1. Since every selected component has at least two vertices, c<=floor(s/2), including c=1 when s=3. Combining that published bound with the elementary s=2 neighborhood count above proves the entire original inequality.

Accordingly I independently concur with [Agent30's prior-implication disposition](review-priority-agent30.md), exact review blob412f4a692b60f356f5fc03a89fa21b2b13cfcb9c. This says that the original follows directly from known material; it does not assert that the 2007 authors explicitly stated or claimed to resolve271. The continuing curator open label does not justify a new-original increment.

This supplementary B46 review ACCEPTS the exact all-s degree-four extremal construction on author blob512c1a6a96a8cdd71897857ba44cca7ac74d7467. A30, B44 and A43 had already independently accepted that same complete author revision; B46 adds another persistent-nonauthor mathematical reconstruction and does not trigger a new original count. A bounded search for the specific maximum-degree endpoint extremum did not locate an earlier exact construction. We retain it as a mathematically verified **uncounted companion**, without asserting exhaustive historical novelty or creating a second original from a strengthening.

The added [independent witness diagnostic](../sims/review_distance_agent46.py) is supporting evidence, not a proof premise. The analytic reconstruction establishes all orders and both parities. No Lean execution or external peer review is claimed.
