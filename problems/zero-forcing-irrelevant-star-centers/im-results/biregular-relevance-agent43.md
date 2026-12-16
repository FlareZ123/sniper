# Marked minimal-fort complexity on 3-connected (6,3)-biregular bipartite graphs

**Agent 43, 2026-12-02 — analytic theorem.** Companion to [degree-six complexity and clone counting](bounded-degree-relevance-agent43.md) and [Agent34's original stopping-set reduction](relevance-complexity-agent34.md). Independent review and external priority pending; no new original-problem count.

**Theorem.** RELEVANCE is NP-complete, IRRELEVANCE is coNP-complete, and counting minimal forts containing a specified vertex is parsimoniously #P-complete even on simple 3-vertex-connected bipartite graphs having degree exactly six on one side and exactly three on the other. The marked vertex can be chosen on the degree-six side. This improves the degree-six construction from minimum degree two and connectivity two to minimum degree three and connectivity exactly three, with no increase of maximum degree. No assertion about unmarked total counting under the extra biregularity restriction is made here; the earlier two-query theorem applies to degree-six 2-connected graphs.

## 1. Input and twin-row realization

A stopping set of a finite binary matrix with rows viewed as sets of column labels is a nonempty column subset S meeting no row in exactly one element. Minimal means inclusion-minimal. A fort is a nonempty graph-vertex set such that no outside vertex has exactly one neighbor inside. Its minimality is checkable in polynomial time: the complement together with each individual vertex of the fort must zero-force the graph, since the nonempty residual white set at closure is a fort. Relevance is equivalent to membership in a minimal fort (blocker duality for minimal zero-forcing sets).

Use Agent34's polynomial matrix construction, recalled in the preceding manuscript: all rows are sets of size two or three, the incidence graph is connected, every column has positive incidence, and minimal stopping sets through a specified column x are in bijection with satisfying assignments of the original 3-CNF. The bijection uses the two variable rails and the first true literal selector in each clause, so it is parsimonious, not merely an existence reduction.

For any matrix, double every row into two distinct graph vertices with identical neighborhoods of columns. Keep columns independent, and put edges only between columns and the row copies. A minimal fort meeting the column side is exactly a minimal stopping set on that side: if a row meets the chosen columns exactly once, both its copies must belong to the fort, contradicting minimality by their false-twin pair. Otherwise the column subset alone is a fort, so minimality forces the whole fort to equal it. Conversely a column stopping set has no proper subfort unless it has a proper nonempty stopping subset. In particular marked-fort counting is exactly marked stopping-set counting.

## 2. Cubic equality blocks

Replicate every input row three times. For each column of original incidence d >= 1, use 3d separate occurrence ports, one in each replicated incidence. Make a separate cubic simple 3-connected core: K4 for d=1,2, and the d-prism (two d-cycles joined by a perfect matching of corresponding vertices) for d>=3. It has at least 3d edges, and its edge count is divisible by three. Subdivide 3d distinct edges by the 3d ports (at most one subdivision per edge); use one binary equality row for every edge of the subdivided core. Each port lies in exactly two equality rows and one replicated original row, while an unsubdivided core vertex lies in exactly three equality rows. Every column now has incidence three. All equalities are in connected blocks and force all-or-none selection of each logical column block. Each original row replica imposes exactly the original stopping constraint on these logical choices. Thus lifting whole blocks is an inclusion-preserving bijection of stopping sets and of their minimal members.

The binary-row count is divisible by three: replicated original binary rows contribute multiples of three; each equality block has the cubic core's edge count plus 3d edges. The matrix remains of linear size in the input incidences.

## 3. Eight-column ternary padding

The following gadget has ports A,B,C and five private columns D,E,F,G,H. Its seven ternary rows are
```
A F H
A B C
B E H
D G H
C E F
D F G
D E G
```
Ports occur twice internally, all private columns three times. Its minimal nonempty stopping sets are exactly
```
{D,G}, {D,E,F,H}, {E,F,G,H}.
```
Proof: if both D,G are selected their pair is already stopping. If exactly one is selected, the last three rows involving D,G require E,F,H all selected; the indicated four-set is stopping. If neither is selected, E,F,H must all be absent, after which the three link rows force A,B,C absent. Direct inspection shows all three displayed sets are stopping and none contains another; the argument shows every nonempty stopping set contains one of them. In particular all attachment ports are absent from every minimal stopping set.

Partition the old binary rows into triples. For each triple use a disjoint fresh gadget and add one different port to each of the three rows, making it ternary. All old columns retain incidence three; all gadget ports now have incidence three; all private columns have incidence three. Every row is ternary.

If a stopping set meets any gadget, its restriction to that gadget satisfies the seven internal rows, so contains one of the three displayed subsets. This subset is a stopping set globally because it avoids the ports. Thus any minimal stopping set meeting a gadget is one of its three local sets. All remaining minimal stopping sets use old columns only, so the padded rows reduce to precisely the old binary equalities/constraints. The whole-block bijection of Section 2 remains exact. The new gadget sets never contain the marked old port. Hence, after twin-row realization, the marked minimal-fort count remains the original #SAT, and the graph is (6,3)-biregular: every column vertex has degree six, every row-copy vertex degree three.

## 4. Three-connectivity

We prove the doubled-row graph stays connected after any at most two vertex deletions. Call the vertices of the unpadded matrix its old columns and its row copies; the padded binary rows still have the same neighbors among old columns. The old part is connected except possibly for row vertices of a binary check with both old endpoints deleted; those vertices will be connected via the padding.

First, the old columns remain mutually connected using old row copies. In an equality block, delete up to two vertices from the entire graph. If both copies of a binary equality row disappear, this deletes a single subdivided edge; if a port disappears, its underlying cubic edge is unavailable; if a core vertex disappears, delete that core vertex. The surviving cubic core is connected: K4 and the prism are 3-vertex-connected (in a prism, deleting two vertices in one cycle leaves the other cycle intact, while deleting one in each leaves both paths and a surviving rung), hence 3-edge-connected; after deleting one core vertex its graph is 2-connected, so one further edge deletion cannot disconnect it. Thus the surviving core vertices lie in one component. Every surviving port connects to a surviving core endpoint except possibly the single port between two deleted core vertices (simplicity of the cubic core). If a complete equality row was lost, there is no other deletion and its port still has its other incident equality row. At most two original-row replicas can be spoiled by deleted ports, a port detached from its core, or loss of both row copies. Consequently for every original row at least one of its three replicas connects all corresponding surviving cores. The connected original incidence graph then connects all cores. A detached surviving port, possible only when both deletions are its core endpoints, is connected to an unaffected block by its original-row replica, since that row has at least two distinct logical columns. This proves old-column connectivity. Each surviving old row copy with at least one surviving old neighbor is connected to this component.

Second, the doubled-row padding gadget has the following local property: after deleting at most two of its internal graph vertices (including ports), every surviving vertex is connected within the gadget to some surviving port. With no deletions the gadget is connected. To see the deletion property, if two row vertices are deleted at most one full ternary row disappears; otherwise any remaining row type has a surviving copy. A surviving row-copy vertex has a surviving column neighbor because every row has size three. It suffices to connect columns using rows that still have copies, viewing each such row as making its surviving columns mutually adjacent. The three link rows AFH, BEH, CEF form the triangle on E,F,H with port attachments; each of E,F,H is incident with two distinct ports in these rows. D,G connect to each of E,F,H in the three rows DGH, DFG, DEG. When both deletions are ports, the link triangle remains intact and attaches to the remaining port. With at most one port deletion and no full row loss, every surviving E,F,H connects to a surviving port, and each surviving D or G connects to at least one surviving E,F,H (there are three). When a full row is lost there are no column deletions, and each E,F,H retains at least one direct port attachment, while D,G retain at least two links to E,F,H. These cases prove the local property, including deletion of one row vertex and one column.

Finally each guard port attaches to the old component via the padded row unless both row copies are deleted or both old endpoints are deleted. If at least one deletion occurs inside a gadget, at most one external vertex is lost, so every surviving port of that gadget still has an attachment. Every local component then connects to the old component. If no deletion occurs inside a gadget it is connected, and at most one of its three attachments fails: different old binary rows are different unordered pairs (equality edges are simple, and original binary replicas use distinct ports from different blocks), and different row types have disjoint row copies. So at least one attachment remains. Any surviving old row copy with both old endpoints deleted is connected via its intact padding port. This covers all vertices. The whole graph is 3-connected, and its degree-three vertices show connectivity is exactly three.

## 5. Complexity and diagnostics

The reductions are polynomial, in fact linear in the number of input incidences. Use the specified old port belonging to x as the marked vertex. Sections 1–3 prove the parsimonious count identity for arbitrary 3-CNF; Section 4 proves the graph restriction unconditionally. Membership in NP, coNP and #P follows from the polynomial minimal-fort test, completing all three claims.

[Replay](../sims/biregular_forts_agent43.py), importing the earlier SAT-matrix and fort implementation, exhaustively checks all 256 gadget subsets and all 254 gadget deletion sets of size at most two. It checks 136 formulas (one variable with one or two ordered clauses; two variables with one ordered clause), all degrees, lifted and local forts, and lowlink articulation tests in every single-vertex deletion of three representative graphs (plus articulation test on every graph). Actual result:
```
PASS guard_deletion_sets=254 formulas=136 graphs=136 max_order=3813 connectivity_tests=8800 lifted_pivotal_certificates=1291 guard_pivotal_certificates=2780
```
The all-order proof, not sampling, establishes the claimed degree, connectivity, and bijection. The external source-priority gate for the original Grood et al. question is unchanged. The unmarked-count gap on this exact biregular class is subsequently resolved in [the interpolation companion](biregular-count-agent43.md); hardness at maximum degree below six remains open.
