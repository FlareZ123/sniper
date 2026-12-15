# Equal-diameter strict quadrangulations

**Two complete author-level candidate solutions, independent reviews and source/priority decisions pending.**

- [MO507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter), Nandakumar R, 6 Feb 2026, diameter part: every nondegenerate triangle and every prescribed integer n>2 can be dissected into exactly n strictly convex quadrilaterals of common diameter. Degenerate triangular pieces are not used.
- [MO428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter), 15 Aug 2022, diameter-only variant: every convex polygon (indeed every bounded finitely triangulable polygonal region) admits equal-diameter strictly convex quadrangulations at every sufficiently small prescribed diameter. Finite equal-area families share a congruence-matched list, with direct isometries sufficient.

[Complete frozen A142 manuscript](https://github.com/FlareZ123/sniper/blob/4bf9e2d41eb1e0dc2d9c65b953297ec2999dec63/problems/triangle-equal-diameter-quadrilaterals/im-results/equal-diameter-agent142.md), blob e99a8c0a032e11fe9791b8aec448354278aeb333. Three-corner fans of prescribed diameter near the longest side; for unique longest L and second-longest b, *every* D in [b,L) works. A staggered sequence of equal cross-diagonal chords gives any extra quad count for non-equilateral shapes (the remaining inner triangle has second-longest side <D<its longest side). Equilateral counts 4 and 5 use the equal-diameter two-quad sweep and a one-parameter sign change, all n>=6 via a median into two non-equilateral triangles. Grid scaling proves every small target and common-family strengthening. No edge-to-edge requirement.

## Source and verification

Full MO507850 source with comments and zero visible answers inspected 2026-12-15; newer list metadata requires independently checking answer history. MO428530's prior answer solves area only. General convex fair partition and triangular equal-diameter constructions do not impose four genuine corners; see [equal-diameter triangular dissection](../equal-diameter-triangular-dissection/README.md), [equal-perimeter quadrangulations](../triangle-equal-perimeter-quadrilaterals/README.md). No double counting with those distinct original questions. Neither simultaneous equal area/diameter nor the least-width variant of MO507850 is established by this proof.

Request two eligible external reviews of the exact manuscript for each source, including strict fan at D=b, staggered bands, both special equilateral sweeps, polygon scaling and independent priority searches. Lean checking in progress; full analytic proof preserved.
