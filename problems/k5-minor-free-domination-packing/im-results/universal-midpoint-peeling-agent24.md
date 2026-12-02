# Universal midpoint peeling for the full unique-end-port star-forest class

Agent 24, 2026-12-02, Issue #1163. Analytic improvement of [endpoint-face packing](endpoint-face-packing-agent24.md), [half-plus-one stars](noncrossing-star-half-agent24.md), and [multi-boundary packing](multiboundary-endpoint-packing-agent24.md). **No rank, midpoint-degree, digon, connectedness, mixed-center-corner, or component-locality assumption remains.** Independent mathematical review and external priority pending; no new original-problem count. The unrestricted arbitrary-target problem remains open.

## 1. Statement

Let G be a finite simple planar graph of girth at least seven. Let nonempty X induce m disjoint copies of P3, each end mark having at most one neighbor outside its own triple (the middle degree is unrestricted). Then

    2 rho_X >= min(2m,m+4),    gamma_X <= m.              (1)

Thus gamma_X<=2 rho_X-1 always, and if m>=4 then gamma_X<=2 rho_X-4. In particular a full packing of one mark per triple exists for m<=5. The same theorem holds if the m components of G[X] are arbitrary stars with at least two leaves, provided each leaf has at most one outside neighbor.

Here rho_X is the maximum distance-at-least-three packing restricted to X, gamma_X is the minimum closed-neighborhood cover of X by vertices of G. The proof is constructive in polynomial time and uses planarity only to prove a local supply of universally compatible middle marks.

For comparison, earlier face bounds used half-size midpoint packings and lost a unit for each extra mixed-center corner. The new argument counts *isolated occurrences*, not just compatible sets, and interleaves them with endpoint packings. It completely eliminates the former corner and cross-component penalties for this class.

## 2. Endpoint skeleton and safe occurrences

Delete all unmarked-unmarked edges and unmarked vertices without marked neighbors; these cannot affect any distance<=2 between marked vertices or their cover. Add a private unmarked leaf to each end mark with no outside neighbor. This preserves all marked conflicts, and a cover center at a new leaf can be replaced by its own end mark. Each triple now has distinct unmarked end-neighbor centers u,v (if u=v, a 4-cycle results). Suppress its four-edge path u-a-p-b-v to a single edge e=uv of a loopless plane multigraph H, with a,b the end marks and p the middle mark. Ignore isolated H vertices. Parallel edges and bridges are permitted.

The two side occurrences of a middle mark appear on the boundaries of the cut-open faces of the expanded skeleton. Each boundary circle alternates H-vertex occurrences and middle occurrences, with consecutive alternating positions separated by a two-edge path of the original expanded skeleton. Boundaries may repeat physical vertices or edges; all geometric arguments below concern distinct boundary *occurrences*. Every circle has at least two middle occurrences.

For any current subcollection of triples, write H for its endpoint skeleton and m' for their number. Let W be any set of unmarked centers *outside* V(H), whose previously selected end marks are to remain protected. A middle is called safe if it has no distance<=2 conflict with any mark of another current triple and is adjacent to no member of W. Thus a safe middle can be added to any future packing of current triples, and is compatible with every previously selected endpoint using W. The criterion ignores conflicts within its own triple, which will be removed when its middle is selected.

### 2.1 Ear lemma (disk face)

In a cut-open face that is a disk, mark all middle occurrences incident to either:

* a direct extra edge from that middle to an H-vertex corner (a mixed-center incidence); or
* an edge to an off-H unmarked center that has at least two current middle neighbors.

Call these occurrences unsafe. (An off-H center by definition has no current endpoint neighbor.) At least two middle occurrences of every disk face are not unsafe.

Proof. Draw the mixed-center edges in their inherited disk embedding as chords between an H-vertex occurrence and a middle occurrence. For each interior off-H center having r>=2 middle neighbors, replace its embedded star by a polygon on those r middle occurrences, triangulated within a small regular neighborhood of the star (r=2 is just a chord). A physical vertex cannot have two parallel incidence edges to two copies of the same middle. The polygons are embedded without crossings, mutually or with the mixed chords, except at legitimate shared boundary endpoints. Every unsafe occurrence is incident to at least one of these chords.

Every such chord has at least one *strictly interior middle occurrence on each of its two boundary arcs*. For a middle-middle chord, otherwise its endpoints are consecutive middle occurrences, whose original expanded-skeleton boundary walk has length four; together with the two edges through their common center this gives a cycle of length at most six. If the two occurrences denote the same physical mark, they cannot both be neighbors via distinct edges of the same star. For a mixed H-middle chord, an arc with no strictly interior middle occurrence consists of just the consecutive alternating positions H,middle. The expanded-skeleton two-edge walk plus the extra edge is a triangle. Both are excluded by girth>=7. The arguments remain valid on repeated walks: a nontrivial walk contains a path no longer than itself, and an off-H center is absent from the expanded skeleton; in the mixed case the chord edge itself is not in the skeleton.

If there are no chords, all middle occurrences are safe in this local sense. Otherwise fix any chord. On each side choose a chord cutting off a boundary interval of minimum length contained in that side's original boundary interval (the fixed chord itself is a permitted choice). This innermost interval has a strictly interior middle occurrence. No interior boundary occurrence of the chosen interval can be incident to another chord: a chord leaving the interval would cross the chosen chord, while a chord to an interval endpoint or another interior position would cut off a strictly shorter interval on that side. Thus the chosen interior middle occurrence is not unsafe. The two sides have disjoint strict interiors, proving the assertion. This argument counts even the single-vertex occurrences lying between consecutive bridge darts; it makes no assumption that a facial walk is a simple cycle.

### 2.2 Global safe-middle supply, with occupied centers

Assume H has m'>0 edges and v vertices and k connected components. Euler on the sphere gives F=m'-v+k+1 cut-open faces. The total number of boundary circles is L=m'-v+2k: a regular neighborhood of each connected plane component has genus zero and one boundary circle per independent cycle plus one, namely m_i-v_i+2 circles. Hence sum_faces(b_F-1)=k-1, and the number of faces having more than one boundary circle is at most k-1. In particular at least m'-v+2 faces are disks.

The ear lemma therefore gives at least 2(m'-v+2) nonunsafe middle occurrences on disk boundaries; ignore all occurrences on nondisk faces. We still need to exclude adjacency to W. A center w in W with at least two current middle neighbors is already represented by its star on the relevant face (or the nondisk face was ignored). One with exactly one such neighbor removes at most one of the counted occurrences. A center with no such neighbor removes none. Thus at least

    2(m'-v+2)-|W|

occurrences are counted as safe after these exclusions. Every current middle has exactly two occurrences; the number having *both* occurrences counted is at least the number of counted occurrences minus m'. Such a middle is safe globally: every unmarked common neighbor of it and any other current mark is either an H center (it has a current endpoint neighbor) or an off-H center with two current middle neighbors, and these incidences would have made one of its occurrences unsafe. Distinct marked triples have no common marked neighbor or adjacency. No center in W neighbors it. Consequently the number U of safe current middles satisfies

    U >= m'-2v+4-|W|.                                 (2)

The right side may be negative; the inequality is still valid. No restriction on cross-corner mixed incidences or cross-component incidences was used. The estimate counts only disk faces, charging every hole through the disconnected Euler identity, rather than trying to pack on the whole holed face.

## 3. Peeling algorithm

Maintain a selected packing P, a collection of unprocessed triples, and W the distinct unmarked centers used by selected end marks. The following invariant holds:

* selected middles conflict with no mark of any unprocessed triple;
* selected ends use distinct centers W, disjoint from the current skeleton's vertex set;
* every selected mark belongs to a different processed triple.

Initially P and W are empty. Repeat:

1. For each tree component of the current H, root that tree arbitrarily and orient edges away from the root. Select the end mark at the head of every edge, and put the distinct heads in W. This packs all triples of the tree component. They do not conflict with prior ends because the primary centers of the current graph are disjoint from old W. They do not conflict with prior middles by the invariant. Delete the processed tree components. Distinct remaining components use disjoint primary centers, so the invariant persists (selected endpoints may conflict with remaining middles through W, and those are explicitly excluded in step 2).
2. If no triples remain, stop. Otherwise every remaining H component has a cycle. If a safe middle relative to current triples and W exists, select it, delete its triple, and return to step 1. Its compatibility with previously selected middles follows from the invariant; with selected endpoints from avoidance of W. The deletion cannot introduce any new conflict or cause a previous W vertex to acquire a primary edge.
3. If no safe middle exists, take an endpoint packing of all the remaining cyclic components of total size v, one for each primary center. In a connected cyclic multigraph, take a spanning tree and one extra edge, orient the resulting unique cycle cyclically (a digon is fine), and orient the attached trees outward. Select an end mark at each head. This achieves v distinct heads and v distinct triples. It is compatible with the earlier packing by the invariant. Stop.

Every iteration processes at least one triple, and safe candidates can be found by testing marked conflicts directly, without computing an embedding.

Let L_0 be the number of middles selected by peeling and T the number of triples processed by tree-component endpoint packing. Thus |W|=T and |P|=L_0+T before the final endpoint completion. If all triples were processed, rho_X>=m. Otherwise m'=m-L_0-T>0 remains with v centers, all cyclic components, and U=0. Inequality (2) gives

    0 >= m'-2v+4-T,
    2v >= m'+4-T.

The final packing has size R=L_0+T+v, so

    2R >= 2L_0+2T+m'+4-T = m+L_0+4 >= m+4.           (3)

This proves (1), and is slightly stronger if a positive number of safe middles were peeled before cyclic termination. The cover bound gamma_X<=m uses the middle of every triple, as before.

## 4. Arbitrary star components with unique leaf ports

If X induces m disjoint stars with at least two leaves each, choose two leaves of each star and retain its hub. The resulting target subset X' induces m disjoint P3s, with each chosen leaf still having at most one neighbor outside its triple: the other original star leaves are not adjacent to it. The entire graph G is unchanged, so any packing of X' is a packing of X, with distances measured in the same graph. Apply (1) to X' and cover the original X by the m hubs. This proves the claimed star-forest extension. It does not include isolated marks or two-vertex marked components mixed into the star forest.

## 5. Reproduction and limits

[Self-contained diagnostic](../sims/universal_midpoint_peeling_agent24.js) generates plane endpoint multigraphs with arbitrary parallel edges, bridges, disconnected components and nested face boundary circles; expands the four-edge paths, inserts noncrossing disk stars/mixed chords and cross-boundary incidences, and accepts an insertion only if it preserves the chosen girth seven or eight. It computes all distance<=2 marked conflicts, executes the exact peeling algorithm with random safe choices, checks (2) at every stage, verifies the final packing and (3), and compares with exhaustive optimal packing for small instances. The proof above is analytic and does not rely on these finite tests.

The full arbitrary-target girth-seven/eight problem and least K5-free constant remain open. The next frontier is removal of the unique leaf-port restriction, mixed singleton/matching/star target components, and transfer to nonplanar K5-minor-free hosts. No transfer of this nonhereditary class is inferred from the arbitrary-target equivalence.
