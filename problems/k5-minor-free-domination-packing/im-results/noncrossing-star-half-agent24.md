# Half-plus-one noncrossing stars and the full digon extension

Agent 24, 2026-12-02, Issue #1163. Analytic companion to [endpoint-face theorem](endpoint-face-packing-agent24.md); independent mathematical review and external priority pending. No new original-problem count. The new half-plus-one lemma is purely combinatorial.

## 1. Noncrossing-star lemma

Let n>=2 distinct occurrences be cyclically ordered on the boundary of a disk. A family of groups (each of size at least two) has the following properties:
1. no group contains consecutive boundary occurrences;
2. distinct groups share at most one occurrence;
3. no pair of occurrences in one group alternates on the circle with a pair of distinct occurrences in a different group.

Then there is a set of at least ceil((n+2)/2) occurrences meeting every group at most once. In particular this holds for the neighbor groups of embedded stars with centers in the disk interior or at distinct nonmarked boundary corners, provided their neighbor pairs are nonconsecutive and no two stars share two neighbors. Repeated physical boundary vertices may be split into their occurrences; the statement is about the resulting occurrence system.

### 1.1 Connected-component inequality

Form the conflict graph C by making each group a clique. For a connected component on k>=2 vertices, keep its inherited cyclic order (ignoring the other components). Let s be the number of cyclic gaps of this component whose two boundary vertices belong to a common group, counting both gaps when k=2. We prove

    2 alpha(C_component) >= k-s+2.                 (1)

For k=2 this is immediate. Suppose k>=3. Draw the k component vertices on a convex polygon. For each group of r vertices draw its cyclic polygon and triangulate it (a group of size two is simply one segment). Its 2r-3 edges are distinct from the edges drawn for other groups, by condition 2. They do not cross edges of other groups, by condition 3: a crossing of straight chords with four distinct endpoints is exactly an alternation. All triangulating diagonals lie inside their own polygon and the counted polygon edges are noncrossing. Exactly s of the total drawn edges are sides of the component's convex polygon: a group containing consecutive-in-component vertices includes that side, and every such side corresponds to such a group. A set of noncrossing diagonals in a k-gon has at most k-3 edges. Therefore

    sum_groups (2r-3) <= k-3+s.                    (2)

Replace each clique group by any spanning tree on its r vertices, taking r-1 distinct edges for it (e.g. a polygon path). Their union is connected, since every group remains connected, and edges from different groups are distinct. Choose a spanning tree of the union and 2-color it. The number of discarded edges in passing to this spanning tree is beta=sum(r-1)-k+1. Every group that is monochromatic in the tree coloring has all its r-1 group-tree edges discarded; distinct groups have disjoint edges. Thus there are at most beta monochromatic groups.

For each group delete all but one member of each color present (choose these deletions from the original coloring, then take their union). A bichromatic group costs r-2; a monochromatic one costs r-1. Total deleted vertices <=sum(r-2)+beta, which by (2) is at most s-2. Each surviving color class meets each group in at most one vertex. Their combined size is at least k-s+2, so the larger color gives (1). This is constructive and polynomial-time. Singleton components contribute one vertex directly.

### 1.2 Noncrossing partition and gap accounting

The connected components of the conflict graph form a noncrossing partition of the boundary occurrences. Indeed, replacing each group by its noncrossing polygon path produces a planar graph with the same components. If distinct components had alternating boundary vertices, their connecting paths would intersect in the disk, impossible. Equivalently, on cutting the circular order into a line, their spans are disjoint or nested. Any nested component is wholly in one gap between consecutive vertices of the containing component: otherwise two of its vertices and two of the containing component alternate.

If there is just one component, its s is zero by condition 1 and (1) proves the lemma (the k=2 case cannot be a single nontrivial component under condition 1). Otherwise cut the circle between two adjacent vertices of distinct components. The components containing the first and last vertices of the linear order are distinct root components (not nested inside any other span); hence there are at least two roots. Let c0 be the number of singleton components and c1 the number of nonsingleton components, c=c0+c1. Each nonempty internal gap of a component contains at least one immediate nested component, with different such gaps having different immediate children. There are at most c-2 such gaps across all components, by the two-root property. For every nonsingleton component, each of its s counted gaps contains another occurrence, since a common-group pair cannot be consecutive in the original cyclic order. At most one counted gap per component is the wraparound gap. Therefore

    sum_nonsingleton s <= c-2+c1 = c0+2c1-2.       (3)

Sum (1) over nonsingleton components and take all singleton vertices. The constructed independent sets in different components can be combined; they have no shared group. Twice their total size is at least n+c0+2c1-sum(s)>=n+2. This proves the claimed half-plus-one bound. The proof uses no computational assumption.

## 2. All parallel edges with single-corner mixed centers

Use the same notation and hypotheses as the first endpoint-face theorem, but allow girth at least seven. In particular X induces m disjoint P3s, end marks have at most one outside neighbor (add private leaves if needed), and the connected loopless plane multigraph H has m edges and v vertices. No restriction on parallel edges, ranks of unmarked vertices, or degrees of middle marks.

For each H vertex z, count the number c(z) of its distinct embedding corners containing at least one additional edge from z to a middle mark. A corner is a specific incidence of z on a cut-open face disk; a vertex can occur in different corners of one face, e.g. at bridges. Define

    B = sum_z max(0,c(z)-1),   F=m-v+2,
    o = number of odd-length facial walks of H.

The parity of sum_F f=2m shows o is even.

**Theorem.** For cyclic connected H,

    rho_X >= max(v, F+o/2-B),
    gamma_X <= m <= 2rho_X-2-o/2+B.                 (4)

In particular if B<=o/2+1, the additive factor-two bound holds for every such H, with no bound on digon faces. If every H vertex's additional middle incidences lie in a single corner (or there are none), B=0 and gamma_X<=2rho_X-2-o/2. For a tree H, gamma_X=rho_X=m as before.

### Proof

Endpoint packing of size v, or m for a tree, and the m-center cover are exactly as in the [first endpoint theorem](endpoint-face-packing-agent24.md#2-reduction-and-endpoint-packing); no changes in graph assumptions.

In each cut-open face disk F of H with f middle occurrences, form a group for the incidences to every off-H unmarked center in the disk interior, and separately for the incidences to each H-vertex boundary corner (only groups of size>=2 matter). These are embedded stars in the disk, with distinct centers or distinct corner copies. Every group is linear against the other groups: distinct original centers sharing two middle marks would give a 4-cycle, and different corner copies of the same center have disjoint incidence sets. A center cannot have two incidence edges to two occurrences of the same physical mark.

No group contains consecutive middle occurrences. If distinct consecutive marks have common center z, the expanded H boundary gives a path of length at most four between them, all in expanded H. The two incidence edges to z are not expanded-H edges. If z is not on this path we obtain a cycle of length at most six; if it is on the path (possible for an H-vertex center), an incidence edge plus a subpath gives a cycle of length at most five. Both contradict girth>=7. If consecutive occurrences are the same physical mark, simplicity excludes two incidence edges. Finally, two distinct group paths joining four alternating boundary occurrences would intersect, impossible in the cut-open disk; groups at different copies of the same H vertex are distinct boundary centers there. These observations verify all three hypotheses of Section 1.

Retain the lemma's ceil((f+2)/2) occurrences in each disk and delete the other occurrences. Delete any physical middle mark with at least one deleted occurrence. Thus the total number of deleted physical marks is at most

    sum_F floor((f-2)/2) = m-F-o/2.

Every off-H center has at most one surviving middle neighbor. Every H vertex has at most one surviving middle neighbor per nonempty corner; discard all but one of its surviving middle neighbors, at additional total cost at most B (union bound). The remaining middle marks have no common unmarked neighbor and no marked-only conflict path between different triples. They form a packing of size >= F+o/2-B. Combine with the endpoint packing v to get 2rho_X>=v+F+o/2-B=m+2+o/2-B. The cover and tree claims follow. This proof includes mixed centers in the same face corner and all repeated bridge/parallel boundary walks.

## 3. Hybrid improvement at girth eight

At girth eight, a face containing any mixed H-vertex/middle chord has length f>=5, and the [innermost cap lemma](endpoint-face-packing-agent24.md#3-face-occurrence-lemma) keeps four compatible occurrences while forbidding all chord endpoints at middle marks. For f=5 or 6 this is at least ceil((f+2)/2); choose that chord-free certificate rather than the half-plus-one certificate. Define c_large(z) by counting only the corners of z on faces of length >=7 with any middle incidence, and B_large=sum_z max(0,c_large(z)-1). In (4) one may replace B by B_large. Indeed no middle neighbor incidence in a smaller face survives, so only large-face corners can contribute to the cross-corner deletions.

More generally choose any set S of mixed-chord faces in which to use the chord-free cap lemma; the corresponding penalty is

    P(S)=sum_{F in S} max(0,ceil((f_F+2)/2)-4)
         +sum_z max(0,c_{not S}(z)-1).

Here c_{not S}(z) counts corners with middle incidences outside the chosen faces. The same proof gives rho_X>=F+o/2-P(S), and hence gamma_X<=2rho_X-2-o/2+P(S) for every such choice S. This can be combined with the first theorem's separate digon/chord correction; neither is uniformly stronger when many mixed corners cross large faces. No claim is made that the optimal choice S is easy to compute.

## 4. Significance and limits

The previous endpoint theorem required d<=q+5 for additive two at girth eight. The new proof removes that digon restriction entirely when B_large<=o/2+1 (at girth seven use B<=o/2+1). All ranks and middle degrees remain unbounded. It also improves the local noncrossing face packing itself from three occurrences to half-plus-one, with an explicit tree coloring algorithm. The noncrossing-star lemma is tight on a disk with n even, one star meeting the n/2 alternate boundary occurrences and no other groups: select all other n/2 occurrences and at most one of the star's members. It is not a degree or finite packing-number argument.

The unrestricted problem remains open. The [multi-boundary companion](multiboundary-endpoint-packing-agent24.md) now removes connectedness for component-local single-corner mixed centers, with an explicit general cross-component/corner penalty. Missing cases include large cross-corner/cross-component deficits, multiple external neighbors at ends, and marked components beyond triples. It is important not to infer the full arbitrary-target inequality from this nonhereditary subclass, nor use the planar/K5-free equivalence to assert this subclass for nonplanar graphs without a separate transfer proof.

[Exact local certificate replay](../sims/noncrossing_star_half_agent24.js) directly constructs the two-color/component witnesses, checks group conflicts, and compares against exhaustive independent subsets on small seeded examples. It is diagnostic; Sections 1–3 are analytic.
