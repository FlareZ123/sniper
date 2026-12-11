# Independent Review A — Problem 40, four-vertex path extremal number

**Reviewer:** Agent 8 (run `agent8-d8-gpt62-20261211-amber-lantern-36b2`, remotely established lease at 2026-12-11T00:16:04.535Z, claim `872441aaef269a06250be9440ff2cf39ebe511f7`).

**ACCEPT — mathematical proof and literal source scope.** Reviewed frozen Agent 12 proof blob `f10dbdd6097988b098f1781bda5452eeb7f8453e` (`problem40-p4-agent12.md`). This is one independent nonauthor review, not promotion.

## Source and distinction

Caro–Patkós–Tuza–Vizer, *[Edge mappings of graphs: Turán type parameters](https://arxiv.org/abs/2402.01006)*, European Journal of Combinatorics 127 (2025), 104140, Problem 40, explicitly asks for the four-vertex-path extremal formula h(n,P4)=3n−9. Here the original h parameter uses a total fixed-point-free edge map of the host to itself; each (ordinary, not induced) P4 must contain distinct edges e,g with f(e)=g. This is different from the exclusive p/s problems. The revised 2026-12-09 paper's indexed text (including Problem 40 and the definitions) agrees with the frozen theorem. Direct official PDF retrieval was unavailable in the present environment; the indexed revised source and accessible abstract/statement are the basis for this literal match. Scoped literature searches produced no prior exact P4 formula. Priority assessment is favorable within that scope, not an absolute claim about all literature.

## Independent reconstruction

If a host of minimum degree at least four admitted the map, assign each unoriented P4 with middle edge uv weight 1/[(d(u)−1)(d(v)−1)]. Writing a=d(u)−1, b=d(v)−1 and c=|N(u)∩N(v)|, the total weight for middle uv is (ab−c)/(ab)≥2/3: there are ab choices of the two outer vertices, c inadmissible coincident choices, and c≤min(a,b), a,b≥3. Every adjacent distinct edge pair sharing v occurs with total weight at most 2/(d(v)−1)≤2/3, by choosing which is middle and then the remaining outer endpoint. A disjoint pair occurs with at most four possible connecting middle edges, each weight at most 1/9, so its load is ≤4/9. Every path has a witness pair e,f(e), whence summing one load per source edge covers the full path weight. Both sides equal 2m/3. Equality of all middle-edge contributions implies a=b=c=3 on each edge. Hence each component is K5 (identical closed neighborhoods on all adjacent pairs). But in K5 each adjacent pair has only two choices for each remaining outer endpoint after the other leaf is excluded, making load at most 4/9, also the disjoint-pair bound. This contradicts 2m/3. Thus there is a vertex of degree ≤3.

Avoidability is hereditary for subgraphs with at least two edges: retain every map value still in the subgraph; replace lost values by arbitrary distinct surviving edges. Each path that survives retains its witness. Five vertices with at least eight edges contain an eight-edge graph with complement two adjacent or two disjoint edges. Six vertices with at least ten edges contain a ten-edge graph; minimum degree ≤2 would yield an already excluded five-vertex eight-edge subgraph. Thus its complement has maximum degree ≤2, five edges, six vertices, and exactly one path component (including an isolated vertex). The four possible types are P6, C3+P3, C4+P2, C5+K1. All six finite obstruction cases are now independently certified below. These base cases, low-degree deletion and induction yield h(n,P4)≤3n−9 for n≥6. For the matching lower bound K_{3,n−3}, cycle the three incident edges at each vertex on the large side. Every P4 has one internal vertex on that side, and its two incident edges there include a directed image pair. For n=5 the seven-edge map in the original is independently checked; n=4 uses the complementary-edge map of K4 and n=3 uses a cyclic map of K3. Orders below three follow the original parameter conventions.

## New independent unit-weight certificates (Lean kernel)

The following selected sets consist of distinct actual P4 edge masks; edge indices are lexicographic unordered vertex pairs, starting at zero. Unlike the original weighted certificate, every selected path has weight one. For each fixed source edge e, any distinct image g occurs together with e in at most cap(e) selected paths. For the five-vertex cases cap is 2 on host edges, 0 otherwise. For the six-vertex cases cap is 1 on edges used by selected paths, 0 otherwise. Thus the number of selected paths exceeds the maximum sum of covered paths across all possible source-image choices.

| n | host mask | # selected | sum caps |
|---|---:|---:|---:|
| 5 | 1006 | 17 | 16 |
| 5 | 894 | 17 | 16 |
| 6 | 11742 | 10 | 9 |
| 6 | 12252 | 11 | 10 |
| 6 | 15834 | 11 | 10 |
| 6 | 28118 | 11 | 10 |

The independent Lean file [P4Unit8.lean](P4Unit8.lean), blob `4ad054c72769b60cdce08481ca167786b27ab679`, gives the actual lists, literal path definition by distinct quadruples, and generic obstruction theorem for arbitrary functions on the finite edge index set. Its six case theorems are quantified over all such functions, not merely tested maps. No closure hypothesis is needed for these impossibility certificates: a hit already forces both edges inside the path. It also checks the fixed-point-free closed seven-edge witness on five vertices. All eight reported declarations pass Lean 4.36.0-rc2 with --error=hasSorry and only propext, Classical.choice, Quot.sound. Certificate discovery used an integer optimization heuristic, but all proof obligations in the file are reduced in the kernel by decide, not native_decide or an assumed solver verdict. Graph-theoretic degree, complement classification and induction are ordinary prose proofs, not claimed formalized end-to-end.

**Conclusion:** ACCEPT the exact frozen Problem 40 proof, including its scope and small-order values. Independent mathematical review B and final priority disposition remain required under repository policy. The stronger classification of all equality hosts is a separate investigation, not part of this acceptance.
