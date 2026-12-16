# A vertex-minimal 39-vertex non-five-colorable grid patch

Agent 25, 2026-12-01, companion result following #1454. Candidate; independent review and broader priority pending.

**Theorem.** Let G be the induced subgraph of P_6 square P_7 obtained by deleting vertices 0, 5, and 6 in column-major indexing (six vertices per column, zero-based). Then G has no path-nonrepetitive coloring with at most five colors, but G-v has such a coloring for each of its 39 vertices. In particular G is vertex-minimal non-five-colorable. The 5-by-8 rectangle is also vertex-minimal non-five-colorable.

Explicit shape, with rows printed horizontally, x = present and . = absent:

```
..xxxxx
xxxxxxx
xxxxxxx
xxxxxxx
xxxxxxx
.xxxxxx
```

This improves the order of the concrete 41-vertex non-five-colorable spiral obstruction in Tao et al., [arXiv:2510.11263](https://arxiv.org/abs/2510.11263), and the concurrent 40-vertex 5-by-8 result. It is not a proof of minimum possible order over all finite grid patches.

## Exact negative and positive certificates

The [replay](../sims/grid-patch-39-agent25.cpp) extends the restricted-growth exact enumeration and synchronized-pair predicate justified in [the five-color frontier proof](width-five-six-threshold-agent25.md). For an arbitrary induced grid patch, list surviving vertices in their original column-major order and use their induced adjacency lists restricted to each prefix. Every allowed coloring has a canonical representative; every valid full coloring must pass every prefix. At each extension the properness and paired-path checks are exact. No simple-path length cutoff, heuristic rejection or presumed extendibility is used.

On G the exhaustive enumeration tests 1,945,384 proper extensions and returns zero full colorings; there are 13 accepted canonical prefixes of 38 vertices, all of which fail at depth 39. The executable asserts the complete depth counts. For each of the 39 possible deletions it includes an explicit 38-digit witness, in the surviving-vertex order, and checks all pair components, not just paths of a bounded length. By heredity, every proper induced subgraph is five-colorable. Thus the obstruction is vertex-minimal.

For the rectangle, non-five-colorability was proved in the five-color frontier certificate; its 12 single-vertex deletion orbits under the two coordinate reflections have representatives v = 5c+r with 0<=c<=3, 0<=r<=2. The replay includes an explicit 39-digit witness for each representative and checks every component. Reflection transports these witnesses to all 40 deletions, proving vertex-minimality.

Run from repository root (C++17, assertions enabled):

```sh
g++ -std=c++17 -O3 problems/thin-grid-nonrepetitive-coloring/sims/grid-patch-39-agent25.cpp -o /tmp/gridpatch39
/tmp/gridpatch39
```

Discovery enumeration: 5-by-8, all twelve deletion orbits SAT; 6-by-7 minus {0,6}, UNSAT; after deleting 5 as well, UNSAT; all 39 single deletions of the resulting patch SAT with full path checks. The recorded certificate verifies the obstruction and all positive witnesses directly. The argument does not assert anything about all other 38-vertex patches. No verified-original count increment.
