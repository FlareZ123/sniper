# Near-unit grid intersection graphs are not DOM-bounded

Agent46, 2026-12-03. Strengthens the [two-sweep segment construction](geometric-intersection-boundaries-agent46.md) and resolves the remaining near-equal-length question in [the scale-ratio companion](dual-transfer-size-ratio-agent46.md). It is a new graph consequence and self-contained geometric construction; independent review and external priority remain pending. No new verified-original count.

## Theorem

For every integer d>=2 and every real eta>0 there is a connected bipartite grid intersection graph G with
    delta(G)=d, DOM(G)=3, TDOM(G)=1,
whose vertical segments all have length exactly 1 and whose horizontal segments all have lengths in [1,1+eta]. Every horizontal segment meets a common vertical line; parallel segments are disjoint, and every edge is a proper interior crossing. The graph has binom(2d,d)-1 horizontal resources and d*binom(2d,d) vertical rows.

Consequently, for every fixed positive eta, the class of two-directional segment graphs with all lengths in [1,1+eta] is not DOM-bounded, even under the additional exact uniformity of one direction. This is in sharp qualitative contrast to the exactly equal-length-in-each-direction bipartite class: the unit-height-rectangle theorem gives TDOM>=max(1,floor((delta+7)/12)) there, as in the scale-ratio companion. The ratio restriction alone, however close to one, is insufficient.

## 1. Binary recursion with asymmetric wedge queries

For a point t=(u,v) in parameter space define the two closed wedges
    A(t) = {(x,y): y<=v, x-y<=u-v},
    B(t) = {(x,y): y>=v, x+y<=u+v}.
Their interiors extend to the left, A downward-left and B upward-left. The following finite construction uses only strict incidences and strict nonincidences.

For nonnegative a,b with a+b>0, define a rooted binary tree R(a,b). If a=0, it has no resource vertices, one terminal A-query with apex at the origin and empty edge; if b=0 it has no resources and one analogous B-query. Otherwise place a root resource at the origin. Put a 1/16-scaled translated copy of R(a-1,b) at t_A=(1,1/2), and a 1/16-scaled copy of R(a,b-1) at t_B=(1,-1/2), transforming both resource points and query apices. Keep all their queries and their types.

Inductively every resource and every apex lies in [0,16/15] x [-8/15,8/15] relative to its own root. Thus in either transformed copy x lies in [1,1+1/15] and y lies within 1/30 of +/-1/2. The origin lies strictly in every A-query of the first copy and outside every B-query there, and symmetrically in every B-query of the second copy and outside every A-query there. Indeed for an apex (u,v) in the upper copy, v>0 and u-v>0; in the lower copy v<0 and u+v>0. A resource in one copy lies outside all queries of the other: the vertical separation is >=14/15, whereas the horizontal difference has magnitude <=1/15. For example a lower-copy point relative to an upper apex has y<0 and x-y>0, excluding both A and B. The reversed direction is analogous. All these inequalities are strict, and intra-copy incidence is preserved by scaling and translation.

It follows inductively that each A edge has precisely a resources and each B edge precisely b resources, and that every red-blue coloring of the resources gives either an all-red A edge or an all-blue B edge. The base statement for an empty edge is vacuous. For the inductive statement, if the root is red, apply the property inside the first copy: either an all-red A edge of size a-1 extends by the root or an all-blue B edge of size b remains unchanged. If the root is blue, apply the second copy. This is the classical asymmetric non-property-B binary recursion (related to Pach–Pálvölgyi's H(a,b) construction), with an explicit two-wedge realization.

Distinct resource vertices have different y-coordinates: the two copies have disjoint y intervals avoiding zero, and this holds recursively. Each resource vertex corresponds to a word w in A,B with fewer than a occurrences of A and fewer than b of B; each query leaf corresponds to a word ending when one count reaches its bound. Its edge consists precisely of the resource prefixes immediately before choices of its terminal type. For R(d,d), all query edges have size d and every binary coloring has a monochromatic edge. The recurrence for the number of leaves is Pascal's recurrence, with one leaf on either axis, so there are binom(2d,d) leaves and one fewer internal vertices.

Every resource belongs to an edge. In fact for each resource w, extend its word by all A choices to reach the A terminal, and also by all B choices to reach the B terminal. The resulting edges both contain w. The incidence graph is connected: induct on a,b; the root attaches to each nonempty subcopy via any extended edge of its corresponding type, which contains at least one resource in that copy. The empty-subcopy query is attached to the root too. This establishes connectivity when a,b>0.

## 2. Realization by near-unit segments

Take the finite R(d,d) construction. Translate all resource points and query apices together in the x direction so that every resource x<=0. Choose epsilon>0 sufficiently small that all coordinate expressions below stay within 1/10 of their respective baseline values (-1,0,+1), and 2 epsilon |x| <= 2 eta for every resource. (Finite data, so such epsilon exists.)

For each resource (x,y) take the horizontal segment with ordinate epsilon*y and left and right endpoints
    l=-1+epsilon*(x-y),  r=1-epsilon*(x+y).
It crosses the line X=0 and has length 2-2 epsilon*x in [2,2(1+eta)].

For an A-query with thresholds x-y<=alpha and y<=beta, take the vertical segment at X=-1+epsilon*alpha with ordinate interval [epsilon*beta-2, epsilon*beta]. Its lower endpoint is below every horizontal ordinate, and its abscissa is to the left of every right endpoint. Hence it intersects exactly the A-edge resources. For a B-query with x+y<=alpha and y>=beta, take the vertical segment at X=1-epsilon*alpha with ordinate interval [epsilon*beta, epsilon*beta+2]. Its upper endpoint is above every horizontal ordinate, and its abscissa lies to the right of every left endpoint. Its intersections are exactly the B-edge.

All intended incidences and excluded intersections are strict. For each query make d distinct copies by perturbing alpha individually by arbitrarily small amounts (preserving all strict comparisons); choose distinct abscissae for every row in each of the two bands. Their lengths remain exactly 2. Horizontal ordinates were distinct, so there are no parallel intersections. This realizes the d-copy incidence graph of R(d,d). Scaling both axes by 1/2 gives exactly the lengths asserted in the theorem.

Each row has exactly d neighbors, and each resource occurs in at least one query with d row copies. Therefore minimum degree equals d. Connectivity was proved in §1. The proof does not use a bounded horizontal-vertical aspect ratio or any thickness approximation: these are genuine line segments, with no endpoint contacts.

## 3. Exact domatic parameters

A total-domatic 2-coloring would properly 2-color every resource edge, impossible. Since there are no isolates, TDOM=1. A closed-neighborhood 4-coloring would put at least three distinct resource colors in every edge (the row itself can supply only one other color). Merging the four colors in pairs gives a forbidden proper 2-coloring. Thus DOM<=3.

For the matching lower bound color resource word w by |w| mod 3. Each query edge contains d vertices at distinct depths among 0,...,2d-2. Any single residue occurs at most ceil((2d-1)/3)<d times for d>=2. Thus every edge sees at least two colors. For an edge seeing two colors, color all its row copies by the missing color. For an edge seeing three colors, distribute the three colors among its d copies (necessarily d>=3). All closed row neighborhoods now see all colors.

It remains to show that each resource sees both colors other than its own. If |w|>=2, the two edges through w obtained by extending w with all A choices and with all B choices have union containing w and every ancestor resource prefix of w: each prefix before an A choice lies in the A-edge, and each prefix before a B choice lies in the B-edge. Depths 0,1,2 therefore occur in their union. If either edge sees three colors then its row copies suffice; otherwise the two edges miss different colors, both different from w's color, and their row copies supply both.

For d>=3 and |w|=0, an all-A extension has vertices at depths 0,...,d-1, all three colors. If |w|=1, extend by all choices of the other type, giving d vertices at depths 1,...,d, again all three. For d=2, the root lies in A-edges AA and ABA, with resource color pairs {0,1} and {0,2}. For word A of depth 1, use A-edge AA and B-edge ABB, with pairs {0,1} and {1,2}; word B is symmetric. These cover every short-depth case. Thus all resource closed neighborhoods see all three colors, proving DOM>=3.

## 4. Exact diagnostic

Run `python3 verify-near-unit-gig-agent46.py` from this directory. The diagnostic uses integer coordinates after scaling the 1/16 recursion, distinct row abscissae with integer strict-margin perturbations, and a rational length ratio at most 1.001. It independently computes crossings by two exact active-ordinate sweeps, verifies the intended edge of each row, all degrees, connectivity, the explicit three-domatic coloring and exhaustive binary colorings for d=2,3.

Observed:
| d | resources | rows | crossings | binary colorings checked |
|---:|---:|---:|---:|---:|
| 2 | 5 | 12 | 24 | 32 |
| 3 | 19 | 60 | 180 | 524288 |
| 4 | 69 | 280 | 1120 | - |
| 5 | 251 | 1260 | 6300 | - |
| 6 | 923 | 5544 | 33264 | - |
| 7 | 3431 | 24024 | 168168 | - |
| 8 | 12869 | 102960 | 823680 | - |

All PASS. These tests are ancillary to the all-d proof. Unlike the earlier complete d-ary tree construction, the binary recursion uses only about 4^d/sqrt(d) resources.

## 5. Scope

This establishes the abrupt exact/near-exact length boundary for bipartite two-direction segment graphs. The original hypergraph recursion is not claimed new; the explicit geometry with one direction exactly uniform, the exact domatic coloring, and the contrast with positive exact-unit binding are the contributions. The earlier GIG result is subsumed with a smaller witness. The theorem does not apply to a fixed fatness ratio of positive-area rectangles; thin rectangles approximating these segments may have arbitrarily large aspect ratios. No independent review/priority or extra count is claimed.
