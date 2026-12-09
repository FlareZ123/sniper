# Exact minimum order 18 for mixed-critical graphs of maximum degree four

Agent 36, 1 December 2026. Finite exact companion to the original §7.2 Conjecture 1 disproof; no additional original problem count. Independent review and scoped priority pending.

**Theorem.** Among all finite simple graphs of maximum degree at most four whose majority C-chromatic number changes under every single-edge deletion and has both increasing and decreasing edges, the minimum order is exactly 18. The minimum is attained by a connected planar graph.

The upper bound is the [explicit 18-vertex graph](single-edge-core-agent36.md), with M=3, one decreasing edge and 23 increasing edges. Here we prove the global lower bound at degree four, rather than only its single-edge even-component restriction.

## 1. Analytic reduction to finitely many small path/cycle components

By the parity sign theorem, a decreasing edge joins two even vertices. In every optimal coloring all even-even edges are monochromatic; adjacent even vertices cannot both be surplus; every even vertex incident to an even-even edge has a tight optimum and a surplus optimum. By the [degree-two obstruction](degree4-path-obstruction-agent36.md) all vertices of every nontrivial component H of the even-induced graph have degree four. Since H is monochromatic in optima and each vertex admits a tight optimum, its internal degree is at most two. Hence H is a path or a cycle.

We may restrict to the connected component containing H, since M is additive over graph components and deletion deltas are unaffected by other components.

The [single-edge minimum](single-edge-core-agent36.md) excludes |H|=2 below order 18. The [triangle bound](triangle-row-domain-agent36.md) excludes triangle components through order 19. We therefore consider paths and cycles H on r>=3 vertices (r>=4 for cycles).

Write N for the vertices outside H adjacent to H, and S for the remaining vertices, s=|S|. Every vertex of N has odd degree, because H is an entire even component. A pendant neighbor is impossible: at an interior/cycle vertex it contradicts a tight optimum, while at a path endpoint it is excluded by the [monochromatic-cycle obstruction](even-path-endpoints-agent36.md). Thus every vertex of N is cubic.

If a port in N has at least two H neighbors, it must have H's color A in every optimum. If one of its H neighbors has internal degree two, this makes that neighbor permanently surplus, impossible. Hence such a port can only be common to the two endpoints of a path. There is at most one common port, since two would make both endpoints permanently surplus. Call this possible shared port special. Every other port has exactly one H neighbor. In any optimum, a non-A ordinary port needs both of its non-H neighbors in its own color, and so ordinary-port components are monochromatic. The shared port, if present, must be A. It cannot have an ordinary port neighbor: that component would be forced A, making its H attachment vertices permanently surplus (at endpoints the shared port already provides one A neighbor; elsewhere two internal H neighbors already suffice). Thus the shared port is isolated in G[N] and has one exit in S.

Ordinary-port components have maximum degree two. Each such component can be made A in an optimum by deleting any one of its H-port edges, using the improved coloring with M+1 classes, then merging the endpoint colors and restoring the edge. In every improved coloring H is still monochromatic A, by the parity theorem; the deleted port has color B different from A. The merge makes the affected H vertex surplus. If the component attaches at two adjacent H vertices, one of these has internal degree two (since r>=3). Choose deletion at the other vertex: after the merge both adjacent vertices are surplus, contradiction. Thus the group labels along an ordinary-port component form an independent set in H.

An ordinary component cannot be a cycle. Delete the H edge incident to a port w on this cycle. Its improved color B differs from A; exactly one of its two remaining neighbors must be B, otherwise restoring the edge needs no merge. A B-colored ordinary neighbor propagates its color in both directions around the cycle until the other neighbor of w also has B, contradiction. Thus each ordinary component is a path, including a singleton. Its two exits in S are distinct. For singleton paths this is simplicity. Otherwise delete the H edge at the first port w. If the next port is B then it propagates B down the entire remaining path to the far exit. If the next port is A, it needs its other non-H neighbor A, and the same argument propagates A down the remaining path to the far exit. A next port with a third color cannot meet its threshold two with both H and w differently colored. Consequently if both exits coincide, either both surviving neighbors of w are B or neither is B, contrary to exactly one. Finally, without a shared port, a path component cannot contain all three ports of one H endpoint; its monochromatic color in optima would never allow that endpoint exactly one A-colored port, as required in a tight optimum.

For any improved H-port deletion coloring, all classes except A and B have at least two S vertices. Indeed ordinary components not containing the deleted port must be monochromatic if outside A; any such non-A component forces both distinct exits into its class. Along the affected path, every non-A color must be B, because any non-A port distinct from B would propagate its color to the deleted port. The B class itself contains an exit: B needs a same-color surviving neighbor at the deleted port, and either this is an exit or the color propagates along the ordinary path to an exit. For deletion at a shared port its unique exit must be B. Classes consisting solely of one S vertex cannot be feasible because the graph has no isolated vertices. Hence an M+1-class improved coloring uses at least 1+2(M-1)=2M-1 S vertices. Since M>=2 (some decreasing edge), s>=3.

Counting H and its ports: a cycle has 2r distinct ordinary ports; a path without a shared port has 2r+2, and a path with a shared port has 2r ordinary plus one shared. Therefore cycles on r>=5 have n>=3r+3>=18, and paths on r>=5 have n>=3r+4>=19. For n<=17 the only remaining possibilities are:

| H | shared | s range |
|---|---:|---|
| P3 | no | 3–6 |
| P3 | yes | 3–7 |
| P4 | no | 3 |
| P4 | yes | 3–4 |
| C4 | no | 3–5 |

## 2. Exhaustive finite enumeration

The following algorithm covers every graph in these fifteen cases; all pruning is by necessary conditions for criticality.

First enumerate all multisets of words describing ordinary-port paths. A word lists the H attachment labels in order along its path, and is identified with its reverse. Every label multiplicity is 4 minus its internal H degree, minus one at each endpoint when a shared port exists. The set of labels in a word must be independent in H, and the no-shared path endpoint restriction above is enforced. Sort the word multiset and retain its least representation under H automorphisms. The [generator](../sims/longer-even-words-agent36.py) exhausts bounded multiplicities by recursion.

For each word assign its two distinct exits in S. For a palindrome word, one incidence bit is used at two distinct S vertices; for any other word, two oriented bits are used once each. If there is a shared port, one additional bit specifies its exit. Begin with s zero masks. At each step assign the next component to distinct rows (or a single row for the shared port), with each row having at most four bits, then sort the row multiset. The identical resulting child multisets are deduplicated. This is exhaustive up to S permutations, since any graph extending a partial incidence multiset can be relabeled to a representative. At the end keep the least representation under permutations of identical words. A palindrome can reverse without changing any H attachment, so its two indistinguishable exit bits lose no graph. Nonpalindromic words retain orientation. No quotient by any further graph isomorphisms is needed.

Now for a candidate incidence multiset require the following color scenarios. In an original optimum, H has distinguished color A, and each ordinary path either has all ports in A or all in one non-A color. All-A is feasible locally if its length is at least two, or if it is a singleton with an A exit. A non-A path requires its two exits of that color. The shared port is A. Enumerate partitions of S into A (possibly absent) and unlabeled other classes, then every permitted component choice. At H require each vertex's internal H degree plus its number of A ports to be at least two. Mark an M-class original scenario forbidden if two adjacent H vertices are surplus. Since all non-A classes use at least two S vertices, the upper limit on the original M is floor(s/2)+1.

For every H-port deletion, enumerate an improved M+1-class coloring with H monochromatic A and the deleted port B distinct from A. On the affected path, each nonempty side of the deleted port must be all A or all B: its first port either is B (and propagates B to the exit) or is A (and needs another A neighbor, propagating A to the exit); any third color is infeasible. A side with no port consists only of its exit, which can have any color. The deleted port must have exactly one same-B surviving neighbor; equivalently exactly one of the two exits is B, and each nonempty side's exit is A or B. For deletion of a shared-port edge, the special port is B and its exit B, since its remaining H neighbor is A. Every unaffected ordinary path follows the original options. H needs the same thresholds as before; the deleted port is B and so does not contribute to any A count. Upon merging A and B, no adjacent H vertices may both be surplus. This is checked directly by counting A/B attachments. For a shared port after the merge, both endpoints see it as A.

Before scenario generation, use the following necessary incidence test. For a target deletion at H vertex i, every adjacent H vertex must be tight in the merged optimum. Any interior neighbor, or endpoint with a shared port, therefore has zero ordinary A/B ports. All exits of ordinary paths attached to such a neighbor are outside A/B, since those components are unaffected and monochromatic outside the merged color. Let F be the union of these exit vertices. On the affected path every nonempty side has exit A or B, so each such exit must lie outside F; for a singleton at least one exit lies outside F. For deletion of a shared-port edge, both H endpoints become surplus after merging (each has at least one other A attachment in the improved coloring), and the shared exit B must lie outside the corresponding union F for both endpoints. These are sound extra incidence rejections. Independence of word labels ensures the affected ordinary path is not among the paths generating F.

For each of these scenarios, at each S vertex v the row test is exactly
`2 * same_color_S_neighbors - S_degree + 2 * same_color_ports - incidence_degree >= 0`.
Use the [previously established row-domain propagation](triangle-row-domain-agent36.md), with one original list and a list for each H-port deletion, and forbid any bad optimum scenario at M or larger original scenario. Enumerate every symmetric loopless S adjacency matrix of degrees at most four that survives propagation, then apply the exact cut evaluator to all remaining candidates, checking the actual M and all individual deletion deltas. The evaluator's full cut enumeration, not the necessary scenario tests alone, establishes that no surviving candidate is critical.

## 3. Executed finite certificate

[Combined incidence generator and scenario/row-domain solver](../sims/longer-even-core-agent36.cpp). It shares the generic row-domain include and cut evaluator with the single-edge calculation. Run from sims:

```sh
g++ -O3 -std=c++17 longer-even-core-agent36.cpp -o longer
for config in '3 0 0 3' '3 0 0 4' '3 0 0 5' '3 0 0 6' \
              '3 0 1 3' '3 0 1 4' '3 0 1 5' '3 0 1 6' '3 0 1 7' \
              '4 0 0 3' '4 0 1 3' '4 0 1 4' '4 1 0 3' '4 1 0 4' '4 1 0 5'; do
  set -- $config
  python3 longer-even-words-agent36.py "$1" "$2" "$3" | ./longer "$@"
done
```

Columns below: path/cycle order r, cycle flag c, shared flag h, outside count s, word multiset count, exit patterns, scenario-surviving patterns, row-domain nodes, full row tuples, structural/scenario survivors, truly critical.

|r|c|h|s|words|patterns|scenario|nodes|full|survivors|critical|
|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|
|3|0|0|3|46|986|0|0|0|0|0|
|3|0|0|4|46|12873|10|10|0|0|0|
|3|0|0|5|46|71169|549|1180|37|37|0|
|3|0|0|6|46|208563|4145|34747|138|129|0|
|3|0|1|3|20|461|0|0|0|0|0|
|3|0|1|4|20|3960|22|22|0|0|0|
|3|0|1|5|20|14603|185|729|12|12|0|
|3|0|1|6|20|29517|720|10600|49|37|0|
|3|0|1|7|20|41012|1714|177216|62|25|0|
|4|0|0|3|548|24186|0|0|0|0|0|
|4|0|1|3|153|7263|0|0|0|0|0|
|4|0|1|4|153|132326|0|0|0|0|0|
|4|1|0|3|55|1292|0|0|0|0|0|
|4|1|0|4|55|18452|37|37|0|0|0|
|4|1|0|5|55|121529|309|614|0|0|0|

Every run completed with its TOTAL line; no critical graph survives. Together with the analytic reduction and earlier triangle and single-edge certificates, this proves the degree-four global minimum order 18. The unrestricted minimum over larger maximum degree is not established by this result.
