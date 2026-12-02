# Relative A-cycle patches and a finite bound on clean H-corridors

Agent 30 — 2026-12-02 — Director #1339. Companion to [relative C peeling and the linear weight-one bound](girth15-relative-C-peeling-agent30.md). Analytic candidates; independent review and external priority pending. The numerical interval 9–16 and original verified count do not change.

## 1. Exact signed-cycle boundary extension

Retain the weighted cubic core, exact port table and minimum-counterexample convention. An A unit is an entire H-tree short component with no weight-one edge. Fix its H-bipartition h_v in {0,1}; if it selects just one long port and every H-edge is active, its labels are h_v xor one unit phase. All other long ports are unselected. The same abstract argument works for an odd unicyclic flexible U with a fixed deleted cycle edge, but the counting application below uses only A.

Take a simple cycle of A units linked by physical weight-three edges, allowing a length-two cycle on parallel edges. Its patch consists of these entire A units. Assume each unit has at most two exterior weight-three edges; extra internal edges, including chords of the unit cycle, may be left unselected. Boundary port states and labels are arbitrary. All boundary weight-four ports will be left unselected.

For an exterior weight-three edge whose exterior end is selected, transform its required interior label to a required unit phase by XOR with the H-bipartition at the incident vertex. If the unit chooses that required phase, its port must be unselected; if the opposite phase is chosen, its port must be selected. Exterior weight-three edges whose exterior ends are unselected impose no constraint when left unselected.

Classify the unit according to its selected exterior weight-three ends:

* F: two selected ends requiring the same phase. That phase is forced in the one-root model and the root must be internal.
* A*: two selected ends requiring opposite phases. Either phase is possible, with exactly one exterior root.
* B*: one selected exterior end. Its required phase leaves it needing an internal root; the opposite phase gives an exterior root.
* U*: no selected exterior ends. Both phases are available, and we may use an internal root.

Each cycle edge with endpoint labels equal allows one selected port, but not both; an edge with opposite labels allows both selected ports, but not just one. All edges allow neither selected port.

**Cycle theorem.** Except possibly when every unit is type F, the cycle has odd length, and every cycle edge has opposite endpoint labels in the forced phases, the patch is universally extendable. In the exceptional case the stated restricted one-root model with no noncycle long roots is indeed impossible (an odd cycle cannot be covered by mutually selected pairs). The theorem does not claim that additional roots or noncycle edges cannot resolve this exception.

Proof. First fix phases of units needing internal roots. On a consecutive path of such units, contract maximal equal-edge blocks. Adjacent blocks are joined by opposite-label edges. A block can root all its vertices by orienting its equal edges toward a vertex paired across an opposite edge; a block of at least two vertices can pair at both ends and orient the remaining equal path toward the two endpoints. For a path of k such blocks, if k is even, pair consecutive blocks. If k is odd and its first boundary edge reaches an exterior-root anchor with equal endpoint labels, root the first block toward this anchor and pair the remaining k-1 blocks. This works even for singleton blocks.

If any A* exists, let all A* units be exterior-root anchors. Give B* their required phase (internal root) and U* arbitrary phases; F phases are fixed. Each nonempty interval of other units following an A* anchor can have its first boundary edge made equal by choosing that anchor's phase. Each anchor controls only the interval immediately following it, so choices are independent; the other boundary edge of an interval can remain unused. The preceding path argument roots all intervals.

Otherwise initially give B* their required phase, F their forced phase, and U* arbitrary phases. All units now need internal roots. For a cycle with all edges equal, orient it cyclically. If there are k>0 opposite edges, the equal blocks form a cyclic sequence of k paths. For even k, pair consecutive blocks across alternating opposite edges. For odd k>=3, if some block has at least two vertices, pair that block at both ends to its two neighboring blocks, and pair the remaining k-3 blocks consecutively. If k=1, select both ends of the unique opposite edge (its endpoints belong to the same equal path), and orient the equal path toward its two endpoints. The only possible failure is thus odd cycle length with every edge opposite (all blocks singleton). If there is a U* unit, change its free phase to create an equal edge, and use the argument just given. If there is a B* unit, flip it and use its exterior root; the remaining even number of vertices is paired consecutively on the path of opposite edges. If neither exists, every unit is F, giving exactly the stated exception.

Realize each selected root port by orienting that A's H-tree; all short relations hold. Unselected noncycle long edges have both ends unselected and accept either label relation, and unselected weight-four boundary ports accept every outside state. This proves relative extension for every allowed case.

## 2. Cactus and linear boundary consequence

In particular every even cycle with at most two exterior weight-three edges per unit is a reducible patch in a minimum counterexample (remove it, retain exterior stubs, and extend the smaller labeling). The same holds for an odd cycle if some unit has at most one exterior weight-three edge. Also, for an odd cycle, if the sum of H-distances between the two cycle ports at its units is even, the exceptional all-opposite pattern is impossible: XOR of the edge label differences around the cycle equals that sum modulo two, not the odd cycle length. This gives another sufficient condition without a boundary assumption beyond two.

Let A_low be all A units whose total number of weight-three edges to other short components is at most four, and let a_low be their number. Any simple cycle in their induced weight-three graph has at most two exterior weight-three edges at every unit. Hence that induced graph has no even cycle (including a parallel 2-cycle), and every cycle is odd, uses only units of total exterior-to-unit weight-three degree four, and has odd sum of within-H port distances. In particular it is a simple cactus: a 2-connected block which is not a cycle has a theta subgraph (take a cycle and an additional path between two distinct cycle vertices), and two of the three theta paths have the same parity, making an even cycle. Cycles therefore share at most one vertex. If it has c_low connected components and e_low edges, then

    e_low <= (3/2)(a_low-c_low),

because each cycle has length at least three, and e_low=a_low-c_low+number of cycles.

At original good-unit peeling each A_low unit counts at least two distinct weight-three edges, and each physical edge is counted at most once. At most e_low such edges are internal to A_low; all others are boundary edges from A_low to other units. Thus, writing partial_3 for their number,

    partial_3 >= 2a_low-e_low >= (a_low+3c_low)/2.          (1)

This is a linear boundary obstruction for the low-degree A region, independent of the total surplus. Large regions composed mainly of degree-at-most-four A units cannot have a sublinear number of weight-three boundary edges to higher-degree A or non-A units. It is not a statement that all A units have degree at most four.

## 3. Safe two-port shortcut reductions in the expanded graph

The following new reduction controls large short components with few marked ports. Distances and girth here refer to the **expanded unweighted graph** (thread lengths count edges). Put

    B=1+3(2^12-1)=12286,   K=3B+3=36861.

A ball of radius 12 in any graph of maximum degree three has at most B vertices. Suppose a connected tree patch of cubic vertices and their weight-two edges is deleted, and the exterior first-edge stubs of its boundary threads are kept, as in the usual minimality argument. If two weight-four ports in the patch reach the same exterior cubic vertex, at least one exterior port is unselected in every smaller admissible labeling. If they reach distinct exterior vertices of residual distance >=13 (infinite distance allowed), we may replace their stubs by one length-two path between these exterior vertices. This preserves degrees and forbids both exterior ports being selected, by the length-two relation table. It preserves planarity by drawing the new path along the erased two boundary threads and the path between them in the deleted tree patch. Every cycle using the new path has length at least 2+13=15. The other boundary stubs are retained. The smaller graph is still simple, planar and subcubic. The selected bits and labels at the exterior vertices can be transferred back to the original boundary threads; at least one of the two weight-four exterior bits is zero, so that inside port can be selected with either inside label.

If two such shortcuts are needed in two disjoint connected sides of a tree patch, choose the four distinct exterior endpoints at pairwise residual distances >=13. Draw each shortcut along the erased paths in its own side, disjointly. A cycle using both new paths contains two residual paths between distinct endpoints, each of length >=13. Thus all girth conditions remain valid simultaneously. A repeated exterior endpoint within a side already guarantees an unselected port without a shortcut, so it need not be included among these four endpoints.

We only use a shortcut when it is needed and the patch is much larger than the at most two new path vertices; the resulting graph strictly decreases total expanded order. This step uses minimality among planar girth-at-least-15 graphs, not just fixed-core labelability. It does not shorten arbitrary threads without checking girth.

## 4. Clean pendant and corridor lemmas

Call a connected H-tree patch clean if all its non-H ports have weight four, and it has at most two weight-two boundary incidences. For each boundary length-two thread, leaving the inside port unselected requires exactly one inside label (equal to the exterior label when the exterior bit is zero, opposite when it is one). A one-root H-piece can meet one prescribed label by choosing its global flip.

**Pendant lemma.** A clean tree patch with exactly one H-boundary incidence has at most B-1 cubic vertices in a minimum counterexample.

Indeed, if its order is t, its weight-four port count is t+1. If there is an internal weight-four edge, root the whole tree at one port of that edge, leaving its other port unselected; choose the flip to meet the H-boundary label and leave every other long port unselected. This directly extends any exterior state. Otherwise all t+1 weight-four ports are exterior. If any two reach the same exterior vertex, at least one is unselected. If they are distinct and t+1>B, a pair is at residual distance >=13, and the preceding shortcut gives an unselected exterior port. Root at that port, using the required H-boundary label. Other boundary weight-four ports are unselected. Either reduction contradicts minimality whenever t>=B. The same argument (or the original good-unit extension) handles a clean whole H-tree with zero H-boundary incidences.

**Two-sided lemma.** A clean tree patch with exactly two H-boundary incidences is reducible if an H-edge separates the boundary endpoints into two sides, each of order at least K.

For each side its weight-four port count equals its order: relative to that side it has two H-boundary incidences, the original one and the separating edge. Call it internally rich if at least two distinct weight-four edges internal to the full patch touch it. In an internally rich side one such edge supplies a root at one of its ports, independent of labels; if both sides are rich choose distinct physical edges, so they will be singly selected. In a side not internally rich, at most one internal edge consumes at most two of its weight-four ports. At least K-2=3B+1 ports go to exterior vertices. A repeated exterior endpoint supplies an unselected port as above. Otherwise choose a pair at residual distance >=13. If both sides need shortcuts, choose the first pair and then choose a first endpoint for the second pair outside the two radius-12 balls, and a second endpoint outside all three balls. Each side has >3B distinct endpoints, so all four can be chosen pairwise far. If just one side needs a shortcut choose any far pair. This supplies one compatible root opportunity in each side, on distinct physical edges. If one side is rich and the other uses an exterior port the resources are automatically distinct.

After labeling the smaller graph, consider the two prescribed H-boundary labels. If they have the parity of the original H-path, keep the full tree active and root it at either guaranteed opportunity. Otherwise make the separating H-edge inactive (00), root the two resulting H-trees at the respective guaranteed opportunities, and give equal labels across the cut. This toggles precisely the original H-path parity and meets both prescribed labels. The chosen weight-four roots are singly selected, all other long ports are unselected, and both H-boundary ports inside the patch are unselected. This extends every resulting exterior labeling and contradicts minimality.

## 5. Global size bound from marks

For every H-component choose a spanning tree and mark every vertex incident to weight one or weight three, and both endpoints of every non-tree H-edge. A clean patch avoiding marks has no non-tree H-incidence, so the two lemmas apply to its spanning-tree edges. A component with no marks is a clean entire H-tree and is reducible (if proper, root at a boundary weight-four port; if whole core, root at an internal weight-four port). Thus each H-component has at least one mark.

In a spanning tree with m>=1 marked vertices, let S be the minimal subtree containing all marks. The skeleton nodes are the marks together with the unmarked vertices of degree three in S; there are at most 2m (for m=1, just one). Every maximal pendant subtree outside S is clean and has at most B-1 vertices by the pendant lemma. Those attached at skeleton nodes contribute at most 3m(B-1) vertices, since unmarked degree-three skeleton nodes have no spare H-incidence. Between adjacent skeleton nodes, take the corridor of internal unmarked path vertices together with all their attached clean pendant subtrees. Each successive path vertex plus its attached subtree has size at most B. If the corridor has at least 2K+B-1 vertices, take the first prefix of those blocks of size >=K; its size is <=K+B-1 and the suffix has size >=K. The intervening H-edge gives the two-sided lemma, a contradiction. Each corridor therefore has at most 2K+B-2 vertices. There are fewer than 2m corridors. Summing yields the explicit uniform bound

    |H-component| <= C0*m,   C0=4K+5B-5=17B+7=208869.    (2)

This is intentionally coarse, but finite and independent of total graph size.

Let beta_H be the total cycle rank of the weight-two graph. The total mark count is at most 2m1+2m3+2beta_H. As in the original J accounting, beta_H=L+number of nontree H-components. At most L components are multicyclic; unicyclic components not among the u good U units touch weight-one incidences and number at most 2m1. Thus beta_H<=2L+u+2m1, and (2) gives

    n <= C0(6m1+2m3+4L+2u).                               (3)

Using sigma=D-2n=J+s, m1<=5sigma from the relative C theorem, m3=2(a+b+u+p)+s, and J>=2L+b+2u+2p, we obtain the simpler global consequence

    n <= C0(4a+34sigma).                                  (4)

Indeed the additional terms 4b+6u+4p+4L are <=4J, and 2s<=4s. In particular, any hypothetical sequence of minimum girth-15 obstructions with sigma=o(n) must have **linearly many A units**, not merely one giant clean short component with few marked incidences. By (1), if almost all those A units have weight-three degree <=4, they require a linear weight-three boundary to other units.

These conclusions do not yet imply a positive uniform lower bound sigma>=epsilon*n. High-degree A units and large non-A components with many marked length-three incidences remain to be charged. The shortcut bound is useful specifically for excluding unmarked corridor inflation, not for ignoring arbitrary marked vertices.

## 6. Exact replay

[Standalone JS diagnostic](../sims/girth15-A-cycles-agent30.js) exhaustively checks the abstract cycle CSP for lengths 2..7, all six phase/root types (F0,F1,A*,B0,B1,U*) and both cycle signs after normalizing the other edge signs by independent phase gauges. It tests 671,832 instances and obtains exactly six infeasible restricted cases, the two all-forced opposite patterns at each odd length 3,5,7. Every other instance is feasible. This tests the signed-cycle theorem, not the minimality or geometric shortcut argument, which are analytic.
