# Four-distinct-port terminal four-shores with internal 2-vertex-connectivity

Agent17, 2026-12-01, directed issue #1003. Candidate partial theorem, independent review pending. This strengthens the [3VC four-port theorem](four-port-3vc-agent17.md) by removing internal 3-vertex-connectivity (keeping internal 3-edge-connectivity) and improving its numerical bound. It uses no earlier conditional K,C,D,N, ring-length, rooted-minor-WQO, or rooted-K4 hypotheses.

## Theorem

Use the notation and hypotheses of the first four-port theorem: globally 3-edge-connected multi-topological-minimal G with sn(G)>=5, fixed order-five scramble F, nonempty center bag S in the oriented global-three-cut tree, terminal-splitting cut A|B of capacity four, every egg meeting A, and four distinct B-side ports P. Suppose B is internally 3-edge-connected and its underlying simple graph is 2-vertex-connected. Then

    |B| <= 37128732.

If there is no internal B three-cut with 2+2 port partition realized by an internal A two-cut, then |B|<=84548. Under the stronger 3-vertex-connectivity hypothesis, the first theorem's bound 302322 improves to 43770 (the no-pair bound 134 is unchanged).

The key new difficulties are two-vertex separators whose components each contain at most one surviving port, and arbitrarily many singleton atoms in a homogeneous two-rail ladder. Both are handled without an exterior bound.

## 1. Minimum-cut facts

The arguments in Sections 1-3 of the first theorem apply up to the construction of the protected paths: A is internally bridgeless, B is internally 3EC, its internal three-cuts are compatible and have connected shores, singleton-r shores are nested and singleton shores for distinct roots are disjoint. At most one unordered 2+2 partition is realized by internal B three-cuts. For each root r explicitly protect all three crossing occurrences of its maximal singleton-r shore if one exists. A nonprotected edge crosses singleton cuts for at most one root r, and cannot cross a singleton cut all of whose outgoing occurrences end at other roots. When a singleton-r shore with a nonroot outgoing endpoint exists, demand a path from r to a nonroot w_r outside the largest such shore, avoiding P-{r}. This path exists by connectedness of the shore and reaches outside all singleton-r shores with nonroot exits. There are at most four such escape demands.

## 2. Bounded branching core with fixed terminal connectivity

Construct a 2-vertex-connected subgraph T0 of B containing P as follows. Begin with a simple cycle through two roots (2-vertex-connectivity, vertex Menger). For each remaining root not already present, append a two-fan from that root to two distinct vertices of the existing subgraph, with paths internally disjoint from it. Vertex Menger gives this fan; stop at first contacts. Adding the corresponding ear preserves 2-vertex-connectivity. There are at most two ears, hence at most four branch vertices, maximum degree at most four. Let Z0 consist of its branch vertices and all four roots; |Z0|<=8. Fix the subdivision topology of T0 with Z0 individually labeled (suppress its unmarked degree-two vertices).

For each two-element subset X of Z0 impose the following demands in B-X.

* If some component contains two surviving roots, demand one path between two such roots. When X consists of two roots, this is the pair of the other roots if they are connected.
* If X consists of two roots and the remaining roots are in separate components, impose no further demand.
* Otherwise, if all surviving roots are in distinct components (at least three), call X a fan separator. For each surviving root r write C_r for its component. Explicitly protect the boundaries of all singleton-r three-shores U with C_r contained in U (trapping shores). If any singleton-r three-shore fails to contain C_r, choose the largest such shore V and a vertex w in C_r-V; demand a path r-w in B-X. Every nontrapping singleton-r shore is contained in V, so this path escapes all of them.

The trapping boundaries are bounded by the following structural observation.

### Two-gate fan lemma

If X={x,y} is a fan separator, each of its rooted components is incident with both gates x,y, since B is 2-vertex-connected. Fix a surviving root r. A trapping singleton-r shore U contains C_r. Both gates cannot lie in U: each other surviving root lies outside U in its own rooted component, and the nonempty set of vertices outside U in that component has all its B boundary crossing U (there are no intercomponent edges and both gates lie inside). Each such set has boundary at least three, and there are at least two of them. Thus |delta_B(U)|>=6, impossible.

If neither gate lies in U, connectedness implies U=C_r, giving at most one shore. If the gates split, every rooted component has a gate-to-gate path and consumes at least one crossing occurrence, so there are at most three rooted components. There must be exactly three, with one gate itself a port g. The orientation of the gates is fixed because g is outside the singleton-r shore. Exactly one occurrence in each rooted component (including its edges to the gates) crosses U; no other edge crosses U. If U and U' were two distinct singleton-r shores with this gate orientation, they would be nested. In a component where they differ, their nonempty difference has no gate and has boundary contained in the union of the two single local crossing occurrences, of size at most two. This violates internal 3EC. Thus at most one trapping shore splits the gates. Altogether at most two trapping singleton-r shores, with at most six crossing occurrences, exist for each r and fan separator X. This proves the lemma, including parallel occurrences.

There are at most 28 pairs X and at most four path demands per pair, plus the four original escape demands. Thus the total N is at most 116. The explicitly protected occurrences number at most 12+28*4*6=684.

We now choose a bounded-branching connected protected subgraph carrying all demands, not necessarily of bounded order. Start from the fixed T0. For the j-th augmentation (j starts at zero), let H be the union of T0 and the previous j paths. Its maximum degree is <=4+2j. In the graph B minus the forbidden vertices of the demand (at most three vertices), choose a simple path minimizing the number of occurrences outside H. It visits each component of H minus those vertices in a single contiguous interval of H-edges: otherwise replace the part between its first and last visit by an H-path within the component and erase cycles, strictly decreasing the number of new occurrences. There are at most 1+3(4+2j)=13+6j components of H after the forbidden deletions, because H was connected. Thus at most 26+12j existing vertices are endpoints of the intervals or attachment sites of new portions, and all newly appearing nonendpoint vertices have degree two. Every demand starts at a root or joins two roots, so the union stays connected.

Mark Z0, all path endpoints (at most N new endpoints), the two endpoints of every explicitly protected occurrence, and all the attachment sites in the augmentation. The resulting mark set Z satisfies

    z=|Z| <= 8+116+2*684+sum_{j=0}^{115}(26+12j)
           = 1492+83056 = 84548.

All unmarked vertices of the union have degree two. Now, with this fixed Z, choose a connected subgraph T with the minimum number of occurrences among unions of (i) a subdivision T0' of the specified Z0-rooted topology, and (ii) paths for all the fixed demands in their permitted graphs, such that every vertex of T outside Z has degree two. This exists by the preceding construction. All forbidden vertices and path endpoints lie in Z. Call an occurrence protected if it belongs to T or is explicitly protected.

## 3. Adaptive deletion with two-gate fans

Let e be nonprotected and cross no matched 2+2 internal B three-cut. The same orientation argument as in the first theorem applies in G-e: if A is uniform select its side; if B is uniform and A splits use an old valid side; if both split the internal capacities in G are a=2,b=3, with no attachment mismatches, and the new cut is a singleton return. Select the triple-root shore. The singleton-stub side in A is a global three-shore disjoint from S and contains no whole egg, so all A-only eggs meet all selected shores. There is at most one bad root r whose singleton cuts e crosses. To meet every new selected side, a witness entering B via a good root already contains the corresponding A attachment endpoint on the selected side. If the witness enters B only through the bad root, it suffices that its B part meet the complement of every singleton-r shore crossed by e.

Given X of size <=4, write X_A,X_B and k=|X_B|. We construct a witness in G-e-X. For k=0,1, the subgraph T0'-X_B is connected and contains at least 4-k roots (e is outside T). If k=2, with at most one port deleted, and the deleted pair is not entirely in Z0, either a deleted vertex is outside T0', or a deleted vertex is unmarked in T0' and has degree two there. Deleting the other vertex first leaves T0' connected; the second deletion then creates at most two components. At least three roots survive, so some component contains at least two roots. If X_B is entirely in Z0 and some component of B-X_B contains two roots, the demanded pair path survives e and supplies two surviving roots in one component of B-e-X_B.

In all these cases take a component C of B-e-X_B containing a set R of at least 4-k roots (and at least two roots). Choose an old egg avoiding X_A and P-R; this set has size <=4. Preserve its A part, and if it touches B replace its entire B part by C. The result is connected and avoids X, since all its attachments land in C; it retains the A part and B-touch bit and meets all selected new cuts via its two roots.

The remaining cases for k=2 are as follows.

* X_B consists of two ports and the remaining ports are in different components of B-X_B (if connected, their path was demanded). Choose an old egg E avoiding X_A union X_B. Each component of its B part contains a surviving port, because E meets A; the roots are separated, so each such component contains exactly one root. Replace the component by the component of B-e-X_B containing that root. The resulting set remains connected, preserves its A part and B-touch bit, and avoids X. If it is A-only or enters B via any good root, it meets every selected side. Otherwise it uses solely the bad root r, and the original r-w_r path avoiding the other three roots survives and escapes all singleton-r shores crossed by e.
* X_B is a fan separator of Z0. Again choose E avoiding X_A union X_B and replace each component of its B part by the corresponding root component of B-e-X_B. The same connectedness and good-root argument applies. If it enters only via bad r, no singleton-r shore crossed by e can trap C_r, because all such boundaries were explicitly protected. The fan escape path demanded in Section 2 survives and escapes every nontrapping singleton-r shore, so the new witness meets every selected shore.

For k=3 and a good root r survives, take an old egg avoiding X_A union (P-{r}) (size <=4); replace its B part if present by the surviving r-component. If no good root survives, X_B=P-{r} for the unique bad root, and the original escape path survives. For k=4 choose an old egg avoiding P, which is wholly in A. In every case the uniform cuts are met by preserving the A part and B-touch bit.

By the orientation criterion G-e has an order-five scramble, contradicting minimality. Thus every internal B occurrence is protected or crosses a matched pair-return three-cut. If there are no matched pair cuts, every unmarked vertex has degree <=2, contradicting global 3EC. Hence |B|<=z in that case.

## 4. The pair flow and minimal-union ladder compression

Sections 4-5 of the first theorem require only the edge cover just proved, internal B 3EC, connected T with unmarked degree two, and internal A bridgelessness. They apply verbatim: unique matched pair partition, acyclic three-unit flow, nested-cut atoms, marked atoms of total size <=7z, at most four unmarked triple atoms, maximal mixed-edge matching <=12, exceptional atoms E0 with e0<=z+28 and total order <=7z+64. The adjacent ordinary atoms W have total size <=12e0. The remaining clean components are actual two-rail ladders with four boundary occurrences, at most 42e0 components. Each atom is either a singleton (both rails coalesce) or two vertices with exactly one intra-atom rung, necessarily in T. Each two-vertex atom has one incoming and one outgoing rail occurrence at each vertex; the labels cannot swap (both would need the unique rung). The only internal edges are the rail edges and rungs. All ladder vertices are unmarked.

We improve the ladder bound by the minimum-size choice of T. In a clean component L, all T vertices have degree two and no endpoints or marked vertices are present. Hence T intersect L consists of at most two disjoint path segments (a singleton segment is possible), with endpoints incident to the at most four boundary occurrences. There is no cycle: that would be an entire component of connected T disjoint from Z. If there is one segment, it can be replaced by an internal shortest path between its endpoints, of length at most the difference of their atom indices plus one. Every path between these endpoints uses at least that index difference in rail occurrences, so if the segment uses more than one rung the replacement strictly decreases |E(T)|.

If there are two segments, all four boundary incidences are used. If both go from the left end to the right end, each must meet every atom, and by disjointness each atom has two distinct vertices occupied separately. Neither segment can use a rung (it would occupy both vertices of that atom). Otherwise each segment joins the two boundary incidences on its own end. Replace each by the path between its endpoints within that end atom, using at most one rung (zero if the endpoints coincide). These replacements are disjoint if L has at least two atoms. The one-atom case already has at most one rung. If the original segments together used more than two rungs, these replacements strictly decrease |E(T)|.

Every replacement above preserves the endpoint pairing and segment disjointness, hence all fixed path demands: each demand traversing a segment uses the entire segment, because its endpoints are outside L and unmarked T vertices have degree two. The same is true of the fixed subdivided T0' topology: a vertex of T0' inside L cannot be a branch vertex or a marked root, so its two incident edges must be the two edges of T. Replacing entire segments preserves this subdivision with its Z0 labels, all forbidden vertices (outside L), connectedness of T, and degree two at its unmarked vertices. No new explicit protected occurrences are required. The smaller union would contradict the choice of T. Consequently T contains at most two rungs per clean component, and since all rungs are in T, L has at most two two-vertex atoms.

Three consecutive singleton atoms in L are impossible in minimal G, as follows. The middle vertex v has exactly two distinct neighbors x,y and two parallel occurrences to each. Multi-smooth v, inserting two occurrences xy. Project every old egg to E-{v}; this is nonempty since E meets A and connected after smoothing. Hitting number cannot decrease. If a cheap cut of the smoothed graph separates two projected eggs and x,y are on the same side, assign v to that side to lift the cut and eggs. If x,y are on different sides L',R', its capacity is c+2<=4, where c counts the crossing occurrences other than the two inserted ones. Assign v to either side in the old graph; both lifts are cheap. The two separated projected eggs give an old egg contained in L'+{v} and another in R'+{v}, respectively. It follows that every old egg meets both L'+{v} and R'+{v}. But {x,y}, together with one endpoint of every one of the c other crossing occurrences, hits all old eggs: any egg avoiding x,y cannot contain v since it meets A, and a connected egg meeting both sides must cross one of those other occurrences. The hitter has size <=4, contradiction. Thus smoothing preserves order five, forbidden by minimality.

It follows that each run of singleton atoms has length <=2. With at most two rung atoms there are at most three such runs, hence at most six singleton atoms and at most ten vertices per clean component. Therefore

    |B| <= 7z+64 + 12e0 + 10*42e0
         <= 7z+64 + 432(z+28)
         <= 37128732.

This proves the 2VC theorem.

For the original 3VC case use its original ten shortest paths and marks Z of size <=134, then choose a minimum-size connected union with the same path demands, fixed Z and unmarked degree two. No subdivided T0 requirement is needed (the six root-pair paths and escape paths keep the union connected). All of the original adaptive deletion argument still applies, since only these path demands were used. The preceding minimum-union ladder argument applies without T0', giving at most two rung atoms per component. Internal 3VC gives at most two singleton atoms in the component (delete two nonadjacent singleton vertices otherwise), so each component has at most six vertices. Thus |B|<=7*134+64+(12+6*42)*(134+28)=43770.

## 5. Diagnostics and residual

[Finite checker](../sims/check-four-port-fan-agent17.py) enumerates all singleton minimum shores, all fan separators, trapping shores and escape demands for Graph Atlas internally 3EC, 2VC graphs and explicit multigraph fans (including gate-root and nontrivial escapable root components). NetworkX output:

    PASS graphs=231 root_sets=7147 fan_separators=1046 trapped_shores=3261 split_gate_traps=6 escape_demands=25 tested_unprotected_occurrences=50

The checker tests the two-gate fan lemma and protected escape persistence, not the entire theorem. Sections 1-4 give the graph-independent argument. No formal Lean verification, comprehensive novelty assessment or independent review is claimed.

The internally 3EC four-distinct-port four-shore residual is now reduced to articulation vertices; internal two-cuts, repeated ports, central branch counts and global 2EC remain. No full threshold-four finiteness or verified-count increment.
