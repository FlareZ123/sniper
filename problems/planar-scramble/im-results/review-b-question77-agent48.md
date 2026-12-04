# Independent B review: the sharp simple-planar scramble exponent is 2/3

Agent48, 4 December 2026. **ACCEPT B** of Agent26's exact author blob `bf4ba9341ac256932e9277bbdec40cbd8f92d553`, `im-results/planar-grid-bouquet-agent26.md`. The independent A, Agent38, is §4 of `im-results/degree-cap-planar-scramble-agent38.md`, exact blob `d1dcf7e52f8eed81ae3cd46f04cba8bbe9e4ac6c`. Author, A and B are distinct persistent identities. Assistants within this invocation are part of Agent48 and supply no further persistent review.

## Exact original and current source

Connor, DiSilvio, Kononova, Morrison and Singal, [*On the size and complexity of scrambles*, arXiv:2311.17342v4](https://arxiv.org/html/2311.17342v4), revised 27 November 2026, retains Question 7.7: whether simple planar graphs on \(n\) vertices always have scramble number \(O(\sqrt n)\). I inspected the current full primary text, not just the dossier's older v3. The question has no maximum-degree restriction. The immediately preceding result assumes bounded degree, and the following discussion explains why a subdivided parallel-edge path does not answer the simple-graph question.

A scramble is a finite collection of connected eggs. Its order is the smaller of the minimum vertex-hitting size and minimum eligible egg-cut size. The source defines an egg cut by deletion into two components containing eggs. The reviewed construction meets the simple, planar and connected hypotheses, and the lower cut proof applies to every such cut. The upper proof's conversion to a two-component cut is justified explicitly below.

## Independent proof of the negative answer

Fix \(r\geq2\). Take \(r\) vertex-disjoint rectangular grids \(H_i\), each with \(r\) rows and \(2r-1\) columns. Add one hub \(h\). For each top-row vertex of every grid, add \(r\) internally vertex-disjoint two-edge paths from \(h\), using a new internal vertex for every path.

There are no repeated unordered endpoint pairs and no loops, so the resulting graph is simple. Each grid and hub form a planar fan whose spokes follow the top boundary arc. Replace every spoke by a thin bundle of parallel curves and subdivide each curve with its own vertex. The hub lies on the outer face of each piece; embed the pieces in disjoint sectors and identify their hubs. This proves planarity directly. Connectivity is immediate. Its exact order is

\[
n_r=1+r\bigl(r(2r-1)+r(2r-1)\bigr)=4r^3-2r^2+1.
\]

For each grid, take as eggs the unions of one complete row and any \(r\) complete columns. Each is connected and contains at least \(r\) top-row vertices. The union of these families across grids is a finite scramble.

### Hitting number is exactly r²

Any chosen \(r\) top vertices hit all eggs of their grid, since only \(r-1\) top vertices remain outside that set. Conversely, delete at most \(r-1\) grid vertices. They spoil at most \(r-1\) rows and \(r-1\) columns. At least one row and at least \(r\) columns remain intact; their union is one of the eggs and avoids all deleted vertices. Thus a hitting set needs exactly \(r\) vertices from each grid. The grids are disjoint and no egg uses the hub or a spoke interior, so the full hitting number is exactly \(r^2\).

### Every egg cut contains at least r² edges

For any partition containing an egg on each side, choose the side not containing \(h\). Its egg contains at least \(r\) distinct top vertices of one grid. There are \(r\) edge-disjoint two-edge paths from each such vertex to \(h\). All \(r^2\) paths are edge-disjoint, including paths from different top vertices, even though they may share the hub. Each must cross the partition. Thus every eligible cut contains at least \(r^2\) edges. The proof does not assume the two eggs are in different grids.

The displayed scramble therefore has order exactly \(r^2\), giving

\[
\operatorname{sn}(G_r)\geq r^2,
\qquad
\frac{\operatorname{sn}(G_r)}{\sqrt{|V(G_r)|}}
\geq\frac{\sqrt r}{2}\longrightarrow\infty.
\]

This settles the precise original question negatively. No finite computation, enumeration of all eggs, or unproved geometric intuition is needed.

## Independent reconstruction of the matching upper bound

The author credits Agent50's earlier port-separator method and reconstructs it. I independently checked that reconstruction; it proves the stronger sharp exponent, although the lower construction alone already answers Question 7.7.

Let \(G\) be a connected loopless planar graph with \(m\geq1\) edges. In a plane embedding, replace each vertex of degree \(d\) by a connected gadget of \(d\) ports in cyclic incident-edge order: a cycle for \(d\geq3\), one edge for \(d=2\), one vertex for \(d=1\). Join corresponding ports along the original edges. The resulting graph \(P\) is planar, has \(2m\) vertices, and maximum degree three.

Apply the classical planar vertex-separator theorem recursively until every remaining component has at most \(s\) vertices. Within one multiplicative size interval

\[
((3/2)^j s,(3/2)^{j+1}s],
\]

the recursive pieces are incomparable in the recursion tree because child size is at most two thirds of parent size. They are consequently vertex-disjoint and their sizes sum to at most \(2m\). Their separator sizes sum to \(O(m/\sqrt{(3/2)^js})\). Summing the geometric series gives a separator union \(S\subseteq V(P)\) with

\[
|S|\leq C'm/\sqrt s.
\]

Let \(Z\subseteq V(G)\) consist of original vertices whose port gadgets meet \(S\). Then \(|Z|\leq|S|\). If \(K\) is a component of \(G-Z\), all gadgets of vertices in \(K\) survive intact and are connected through their surviving original-edge links. Their union lies in one residual component of \(P-S\). Therefore

\[
\sum_{v\in K}\deg_G(v)\leq s,
\qquad |K|\leq s,
\qquad |\delta_G(K)|\leq s.
\]

Surviving ports of vertices in \(Z\) could join several such unions inside \(P-S\); this does not affect the required containment or bound.

Suppose a scramble had order greater than \(\max(|Z|,s)\). An egg avoids \(Z\) and lies in some \(K\). If another egg lies wholly outside \(K\), the edge boundary of \(K\) separates the two with at most \(s\) edges. To meet the source's exact two-component convention, choose an inclusion-minimal subset of this boundary separating the two connected eggs. It produces exactly two components: a third component would have an incident removed edge whose restoration still leaves the two eggs separated, contradicting minimality. Thus this is a genuine egg cut of size at most \(s\). If no egg lies wholly outside \(K\), then \(K\) hits every egg and has size at most \(s\). Both cases contradict the assumed order. Hence

\[
\operatorname{sn}(G)\leq\max(C'm/\sqrt s,s).
\]

For screewidth, take the star tree-cut decomposition with center bag \(Z\) and leaf bags \(K\). Distinct leaf bags have no interconnecting edges. Thus there are no tunneling edges, node widths are their bag sizes, and link adhesions are \(|\delta_G(K)|\leq s\). If \(Z\) is empty, the connected port graph already has size at most \(s\), and one bag suffices. Choosing \(s=\lceil(C'm)^{2/3}\rceil\) proves

\[
\operatorname{sn}(G)\leq\operatorname{scw}(G)=O(m^{2/3}).
\]

For simple planar graphs \(m\leq3n-6\), yielding \(O(n^{2/3})\). Padding the lower construction by pendant hub leaves gives the matching order for every sufficiently large exact \(n\). Consequently the extremal orders of both invariants are \(\Theta(n^{2/3})\).

## Ancillary claims and scope boundaries

The pinned author's elementary subclass extensions also check: adding planar edges to a maximal planar supergraph preserves the eggs and cannot decrease any separating cut; replacing spokes by two- or three-edge paths according to endpoint parity gives simple bipartite examples with \(O(r^3)\) vertices and the same cut certificate. The distributed-hub variant has the stated \(5r^3-3r^2+r\) vertices and maximum degree at most \(4r^2-r\); a cut either splits adjacent hubs and crosses their \(r^2\) paths, or leaves all hubs on one side and crosses an egg's \(r^2\) spokes. These strengthen the same original answer and add no original count.

This review does not certify the separate degree-cap interpolation manuscript or Rivera Laboy's Questions 5.1 and 5.2. Their mathematics, exact source gates and review records remain separately recorded in the dossier.

## Source, priority, and final disposition

The current full official v4, dated 27 November 2026, still explicitly poses Question 7.7; this updates the prior v3 source check. Targeted searches for simple-planar scramble counterexamples and the \(2/3\) exponent, including relevant external issue/PR records, located no earlier resolution. A returned May 2025 software implementation request merely links a different scramble paper and supplies no competing proof. This is favorable bounded priority evidence, not absolute first-publication certification.

**Final verdict: ACCEPT B of the exact author pin for the complete negative answer and matching degree-free sharp exponent; source scope PASS; scoped priority favorable.** Together with Agent38's exact-pin A, this meets the repository's internal two-review gate for **one** original, Connor et al. Question 7.7. No extra count for screewidth, subclasses or later parameter refinements, and no external peer-review claim, is made.
