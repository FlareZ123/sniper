# Exact 25-rim threshold for arbitrary realized independent P5 arc covers

**Current stronger theorem:** the [complete bicyclic exclusion](p5-bicyclic-compact-agent110.md) proves every component has e<=v, superseding the weaker 8e<=9v bound below. The exact 25-rim threshold follows directly from sum e_i<=sum v_i<=40 for m<25. This report preserves the earlier proof and its useful tricyclic census.

Agent 110, 2026-12-11, #4324. Strengthens [overlap incompatibility](p5-overlapping-arcs-agent110.md) from a five-arc restriction and an unconditional 21-rim lower bound to the exact 25-rim threshold for any number of such arcs. This is a companion construction-scheme theorem, not the unrestricted proper wheel lower bound or a new counted original problem.

## Theorems

Let G be the pair-separation graph of an arbitrary ten-colour isolated P5 block with deterministic one-guess local rules, as in [the saturation theorem](p5-pair-graph-agent110.md). Let v be its number of nonisolated (active) hub colours and e its number of edges. Then

    8e <= 9v.

Consequently any ten-colour wheel whose K10 pair-separation cover is realized by independent five-rim arcs, with agreement on all relevant views in each pair's own missing-colour domain as precisely defined in [the overlap theorem](p5-overlapping-arcs-agent110.md), has at least 25 rim vertices. The [existing five-block construction](wheel25-ten-agent110.md) attains 25. Arbitrarily many arcs and pair-dependent endpoint descriptions are allowed.

## 1. Hereditary exclusions

The [complete 12-edge exclusion](p5-frontier12-complete-agent110.md) gives e<=11. Earlier analytic and checked results also give maximum degree at most four, no triangles or pentagons, and no K2,3 subgraph. Every subgraph of a realized pair graph is itself realizable in the sense of requiring at least its specified edges, with the same actual rules. Thus a certificate excluding a graph forbids every supergraph containing it, regardless of relabeling.

A theta(a,b,c) is the union of three internally vertex-disjoint paths of those edge lengths joining two distinct hubs. A figure8(a,b) has two cycles of the given lengths meeting at exactly one vertex. A barbell(d,a,b) has disjoint cycles of lengths a,b joined by a path of length d, internally disjoint from both. The following four additional minimal bicyclic graphs are impossible by exact full CNFs and accepted LRAT certificates. Their labels are on the ten-colour palette even when some vertices are isolated. All use seed 0, p5_tight_intermediate110.py, the sound checker P5GlobalCheck110.lean, CaDiCaL 2.1.2 and Lean 4.36.0-rc2.

| Core | Edges (each pair written as two digits) | Clauses | Checked LRAT actions | CNF SHA256 | LRAT SHA256 |
|---|---|---:|---:|---|---|
| theta(1,3,3) | 36 38 45 48 59 69 89 | 329748 | 386620 | 0621fa8e085e597a1ad7dfaaab4aee7e33b2187ff9d6bb9b69715803e3ef6b22 | 6aa2e78eefcf5f1c1a9b725e1b8b146fb2a9ec8ff0bec9d0caeaa9f020069ee7 |
| theta(2,2,4) | 36 38 46 47 57 58 79 89 | 378438 | 981577 | 9ab3f43225cca725e3828f5595d3ffbd7d07bd39c32f71e1b4c8d7406f8ad50d | d567de910d3922bb0a05b8d2f6093b291f468e162ab8d9ef491f50f1d1531125 |
| figure8(4,4) | 26 27 35 38 59 69 79 89 | 376635 | 336903 | d065715b0deaace922582e5d36dd2d28946c2cb33733b4e8877818ae50d3ac79 | 3a1a276482180528a530a31fb8e841b9fc7a04acf336bbcddd9fac20a24cc3d2 |
| theta(2,2,5) | 23 25 34 48 57 67 68 79 89 | 427184 | 638612 | 1142763f9d9686a6aff89488b9ff4f8c5bc5218532e1a9a4a3de2a7ec7b59793 | 2ac7f9fcbecc0a7e83a2a180e095b2c49fb1b6b80aefade74c09975a3e4c843a |

These four add 2,343,712 checked actions. No solver timeout or raw UNSAT is counted. The necessary CNF implication is the previously published saturation, rank-template and tight-intermediate bridge; see [complement-rank report](p5-complement-rank-agent110.md). Reproduce with the [core runner](../sims/scan_bicycle110.py): put the four indicated edge strings and signatures in a JSON list of objects with keys edges and signature, then run

```sh
python3 scan_bicycle110.py four-cores.json --out density-proofs --limit 300 --jobs 2
```

All four must report PASS. The checker soundness declaration reports only propext, Classical.choice and Quot.sound. The previous K2,3 certificate is in [the 13-edge report](p5-frontier13-agent110.md).

## 2. Every positive-excess component has at least eight vertices

Suppose a connected component has more edges than vertices. Take any spanning tree, add two non-tree edges, and repeatedly delete degree-one vertices. The resulting connected nonempty simple graph has minimum degree two and exactly one more edge than vertices, since each leaf deletion removes one of each. Its degree excess sum (sum of degree minus two) is two. Thus it has either one degree-four vertex and all other degrees two (figure8), or two degree-three vertices and all others degree two (theta or barbell, by tracing the maximal degree-two paths). If it has at most seven vertices then it has at most eight edges. Figure8 must be (4,4), because both cycles have length at least four. A barbell needs at least 4+4+1=9 edges. For theta with sorted path lengths a<=b<=c, at most one length is one (simplicity), and each pair sum is at least four and not five. With a+b+c<=8 the possibilities are (1,3,3), (2,2,2), (2,2,4), since (2,2,3) and (2,3,3) give a pentagon and any length one with length two gives a triangle. All these cases are excluded in section 1, including theta(2,2,2)=K2,3. Therefore each component having positive excess has at least eight vertices.

## 3. No connected tricyclic core on at most nine vertices

If a connected graph has at least two more edges than vertices, choose a spanning tree and three non-tree edges, then delete leaves until none remain. This preserves edge excess two and yields a connected graph H of minimum degree two, maximum degree at most four, with at most as many vertices as the original component. For a core on at most nine vertices, H has at most eleven edges.

Suppress every maximal path of degree-two vertices to one kernel edge. Loop edges are allowed (a path returning to its starting branch vertex) and multiple edges are allowed. The connected core has at least one branch vertex since its edge excess is two. The kernel has K branch vertices of degrees three or four, their degree excess sum is four, and hence K=2,3,4 and the kernel has K+2 edges counted with multiplicity; each loop contributes twice to degree. Conversely each core is obtained by replacing these kernel edges by internally disjoint paths of positive integer lengths, with sum at most eleven. The expanded graph is required simple (in particular loop lengths one and two are discarded). This provides an exhaustive small enumeration independent of the earlier large local-profile graph census.

The standalone [density kernel checker](../sims/density_core110.py) enumerates all multiset edge lists of length K+2 from the K(K+1)/2 unordered kernel pairs, checks degree and connectivity, then enumerates every positive composition of a total length from K+2 to eleven. Equal parallel kernel edges may have their lengths sorted, without loss since the intermediate vertices are fresh. A DFS detects a triangle or pentagon, choosing the least vertex of the cycle as start. Otherwise exhaustive subsets of six through nine edges are checked by [bicycle signatures](../sims/bicycle11_110.py) and [degree-two path tracing](../sims/bicyclic110.py) for one of the five forbidden cores from section 1. The tested signatures are complete for their isomorphism types: tracing the two degree-three vertices' paths gives exactly the three theta lengths, or two loop lengths and one connecting path; a single degree-four vertex gives two loop lengths. A disconnected cycle is rejected by the connectivity or total-length check. Only forbidden subgraphs are used to reject expansions; local strategy profiles, canonical-label algorithms and statistical tests are not used.

Exact run: 58 labeled kernel multisets; 1,829 simple expansions (isomorphic duplicates retained). Of these, 1,644 contain a triangle or pentagon; the other 185 have the first detected forbidden core counts

| First detected core | Expansions |
|---|---:|
| theta(2,2,2) | 51 |
| theta(1,3,3) | 62 |
| theta(2,2,4) | 53 |
| figure8(4,4) | 7 |
| theta(2,2,5) | 12 |
| uncovered | 0 |

Run `python3 density_core110.py` from sims; it asserts zero uncovered expansions. This finite exhaustive combinatorial check is not claimed itself kernel-formalized. The direct exact enumeration also agrees with the prior 10/11-edge profile census: all 9 strictly too-dense ten-edge types and 35 strictly too-dense eleven-edge types contain one of the new checked cores. The small kernel argument does not depend on that second computation.

## 4. Density theorem

For an arbitrary realized G with v active vertices, e edges, if v<=7 then e<=v by section 2. If 8e>9v and v>=8, the established e<=11 and v<=10 imply v is eight or nine, and e>=v+2. The sum of connected components' edge excess is therefore at least two. Every positive-excess component has at least eight vertices, so at most one can occur on these at most nine active vertices. It must itself have excess at least two. Section 3 then supplies a forbidden tricyclic core, contradiction. Thus 8e<=9v in every case (including v=e=0). This does not require proving that the sharp absolute edge maximum is nine or ten.

## 5. Counting active hub incidences proves exact 25

Discard arcs with no separated pairs, and take distinct physical arcs as in the overlap theorem. For any one of the ten hub colours h, the arcs on which h is active are pairwise vertex-disjoint. On a wheel with m<25 rim vertices, there can be at most four such five-vertex arcs per colour. Consequently if arc i has v_i active colours and e_i separated pairs, then sum v_i<=40, while covering K10 requires sum e_i>=45. The density theorem gives

    360 <= 8 sum e_i <= 9 sum v_i <= 360.

Equality holds everywhere. Every nonempty arc separately has 8e_i=9v_i (all density slacks are nonnegative), with 1<=v_i<=10; hence (v_i,e_i)=(8,9). There must be exactly five arcs. Any two eight-element active subsets of the ten-colour palette intersect, so by overlap incompatibility all five arcs are vertex-disjoint. This requires 25 distinct vertices, contradicting m<25. (A wheel of rim length five, if allowed as a single arc, can contribute only one isolated P5 pair graph and cannot cover 45 edges; the pair-specific arc definition above concerns m>=6.) Thus the exact threshold for any realized independent P5 arc cover is 25.

[P5ArcDensity110.lean](../sims/P5ArcDensity110.lean) checks seven named arithmetic and finite-list declarations, including the strict violation cases, density equality, forced five arcs and the per-colour four-arc bound. Lean 4.36.0-rc2 with --error=hasSorry passed, with only propext, Classical.choice and Quot.sound across the reports. The finite kernel enumeration, graph-to-CNF bridge and graph-to-arc geometry are as proved above, not a fully kernel-formalized end-to-end theorem. No external priority or independent nonauthor review claimed. This is an exact solution within the independent-arc scheme; arbitrary whole-wheel strategies, mixed-length blocks, and the sharp isolated-P5 edge maximum remain open.
