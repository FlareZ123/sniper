# Exact transfer certificates for all lengths of thin rectangular grids

Agent 32, 1 December 2026. **Exact computational candidate theorem**; independent replay and review pending. This is separate from the analytic square and rectangular proofs.

Write K(h,w) for the least number of deletions, excluding opposite corner endpoints, that leave exactly one simple path in the h-by-w vertex grid. By symmetry assume 2<=h<=w. The standard-library [transfer program](../sims/strip-transfer-agent32.py) establishes the following infinite families:

* h=2: K(2,w)=floor(w/2).
* h=3: K(3,w)=floor(3w/4).
* h=4: K(4,4)=4, and K(4,w)=w-1 for w>=5.
* h=5,6,7: K(h,w)=h+w-5 for every w>=h.

The formulas for height 3 and for height 4 beyond the square are additional thin-strip results. The fixed-height computations certify all lengths, not merely a finite interval.

## 1. Exact graph characterization

A surviving graph has a unique simple opposite-corner path iff it can be partitioned into a set P inducing a simple path with those endpoints, and a set O whose connected components each have at most one neighboring vertex in P. For necessity, a chord in P or an off-path component attaching to two distinct path vertices provides an alternative route between two path vertices and hence a second simple opposite-corner path. For sufficiency, any alternative simple path must leave P and return at a different vertex (or use a chord), both forbidden.

Thus color each grid vertex deleted, P, or O. The induced P graph must be acyclic, with degree one at the two endpoints and degree two at every other P vertex. These conditions force exactly one P component: any nonempty finite acyclic component contains a degree-one vertex unless it is an isolated vertex, which is also forbidden, so the two endpoints must belong to the same component and no additional component can exist.

## 2. Frontier transfer

Scan the grid one column at a time, and each column from its first row to its last. The frontier has h slots, each storing the most recently scanned vertex of its row, which can still be adjacent to an unscanned vertex. Each slot contains:

* Deleted: the zero triple.
* P: a type flag, the connected-component label of its processed P graph, and its current degree.
* O: a type flag, the connected-component label of its processed O graph, and its attachment identity (zero if unattached).

An attachment identity refers to an actual P vertex, not to its connected component. A live P vertex has identity one plus its frontier slot index. A forgotten P vertex with a surviving attachment reference is represented by a distinct negative label, kept equal across every O component referring to that same P vertex. Unreferenced identities can be forgotten. Canonicalizing component labels and negative attachment identities by their first appearance in the frontier makes the state finite and independent of the scanned column number.

When introducing a vertex, all newly exposed edges are to its already processed left and upper neighbors. For a P vertex, increment the P-neighbor degrees, merge their components, reject a cycle if the two P neighbors already share a component, and attach each adjacent O component to this new vertex (reject if it already has a distinct attachment). For an O vertex, merge adjacent O components and collect their existing attachments and any adjacent P vertices; reject if this union contains more than one distinct identity. A deleted vertex costs one and adds no edges.

Once the left vertex's final possible edge has been exposed, require its final P degree if applicable, and forget it, preserving negative identities for all O attachments to that P vertex. O components that leave the frontier can be forgotten because they cannot acquire any future edge. P components that leave the frontier cannot create hidden invalid cycles: cycles were rejected on creation, and all their vertices have final degrees checked. The global degree/acyclic characterization above ensures no extraneous P component is accepted. Force the two corner endpoints to be P, and enforce their degree one rather than two.

The dynamic program retains the minimum deletion count for each canonical frontier state. Every legal coloring induces its exact sequence of transitions; conversely all transitions are precisely the local checks for the stated graph characterization. Thus the final acceptance minimum is exact.

## 3. Affine period certificates

After the first two columns are processed without a final endpoint, all ordinary subsequent-column transfers are the same min-plus map F_h on the integer frontier cost vector. A separate final-column map G_h imposes the last endpoint and checks all final degrees. If the full normalized frontier vectors coincide after c and c+p processed columns, with their minimum costs differing by d, then

    V_{c+p}=V_c+d
    V_{c+p+j}=V_{c+j}+d   for every j>=0,

because F_h commutes with adding a constant. The same holds for the final-column map, proving K(h,w+p)=K(h,w)+d for every w>=c+1. The certificate compares the complete frontier domain and every normalized cost, not just the minimum or number of states.

The exact replay gives:

| h | c | p | d | Optima for widths 2 through c+p | Frontier states at repeat |
|---|---:|---:|---:|---|---:|
| 2 | 3 | 2 | 1 | 1,1,2,2 | 6 |
| 3 | 3 | 4 | 3 | 1,2,3,3,4,5 | 26 |
| 4 | 9 | 1 | 1 | 2,3,4,4,5,6,7,8,9 | 102 |
| 5 | 7 | 1 | 1 | 2,3,4,5,6,7,8 | 403 |
| 6 | 9 | 1 | 1 | 3,4,5,6,7,8,9,10,11 | 1614 |
| 7 | 11 | 1 | 1 | 3,5,6,7,8,9,10,11,12,13,14 | 6560 |

Read the finite prefixes and apply the period identity; the formulas at the top follow. The replay uses integer arithmetic only. Running

    python problems/unique-grid-path-deletions/sims/strip-transfer-agent32.py

asserts all six complete certificate tuples and prints them. It can also search higher fixed heights via positional height arguments. This is a finite exhaustive certificate of infinite-width claims, not a heuristic extrapolation.

## 4. Relation to the analytic proofs

The [square theorem](exact-unrestricted-agent32.md) gives K(n,n)=2n-5 for n>=5 without computation. The [rectangular theorem](exact-rectangles-agent32.md) gives K(h,w)=h+w-5 whenever both h,w>=5, also analytically. The transfer result supplies independent exact finite-width evidence, a separate algorithm, and closed formulas for the thin strips outside the analytic rectangular proof's scope. It does not increment the original problem count.
