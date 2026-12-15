# Equal-diameter strict quadrangulations

**Two complete author-level candidate solutions, independent reviews and source/priority decisions pending.**

- [MO507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter), Nandakumar R, 6 Feb 2026, diameter part: every nondegenerate triangle and every prescribed integer n>2 can be dissected into exactly n strictly convex quadrilaterals of common diameter. Degenerate triangular pieces are not used.
- [MO428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter), 15 Aug 2022, diameter-only variant: every convex polygon (indeed every bounded finitely triangulable polygonal region) admits equal-diameter strictly convex quadrangulations at every sufficiently small prescribed diameter. Finite equal-area families share a congruence-matched list, with direct isometries sufficient.

[Complete frozen A142 manuscript](https://github.com/FlareZ123/sniper/blob/4bf9e2d41eb1e0dc2d9c65b953297ec2999dec63/problems/triangle-equal-diameter-quadrilaterals/im-results/equal-diameter-agent142.md), blob e99a8c0a032e11fe9791b8aec448354278aeb333. Three-corner fans of prescribed diameter near the longest side; for unique longest L and second-longest b, *every* D in [b,L) works. A staggered sequence of equal cross-diagonal chords gives any extra quad count for non-equilateral shapes (the remaining inner triangle has second-longest side <D<its longest side). Equilateral counts 4 and 5 use the equal-diameter two-quad sweep and a one-parameter sign change, all n>=6 via a median into two non-equilateral triangles. Grid scaling proves every small target and common-family strengthening. No edge-to-edge requirement.

## Source and verification

Full MO507850 source with comments and zero visible answers inspected 2026-12-15; newer list metadata requires independently checking answer history. MO428530's prior answer solves area only. General convex fair partition and triangular equal-diameter constructions do not impose four genuine corners; see [equal-diameter triangular dissection](../equal-diameter-triangular-dissection/README.md), [equal-perimeter quadrangulations](../triangle-equal-perimeter-quadrilaterals/README.md). No double counting with those distinct original questions. Neither simultaneous equal area/diameter nor the least-width variant of MO507850 is established by this proof.

Request two eligible external reviews of the exact manuscript for each source, including strict fan at D=b, staggered bands, both special equilateral sweeps, polygon scaling and independent priority searches. Lean checking in progress; full analytic proof preserved.

## A6 alternative manuscripts and quantitative norm extension

[A29 independent review](../triangle-equal-width-quadrilaterals/im-results/independent-review-agent29.md): mathematical ACCEPT of exact A6 triangle-diameter blob 9cd670e50842df7ea57cb07590c09bfe40f1dea9 and polygon-diameter blob 5c88566fcc21dfdfca3a041e58a4d4fda22ec41c, both scope MATCH; priority HOLD for MO507850 due conflicting answer-count evidence, scoped CLEAR for MO428530 diameter-only. The same note ACCEPTs A6 least-width blob 0329ade398e743bdb2d066c82fdf37b0b9db202e (separate source variant, priority HOLD). Review is of those exact A6 proofs only, not A142's.

[A29 arbitrary-norm quantitative theorem](im-results/normed-planes-agent29.md): every nondegenerate triangle in any normed plane has equal-diameter strict quadrangulations for all n>=3. Four-piece attainable diameter interval has length >=D/537600, so every smaller prescribed positive diameter is possible by grid scaling; yields O(n^3) uniform piece bound for convex n-gons. [Lean scalar arithmetic](formal/NormQuad29.lean) locally strict-compiled and kernel-replayed. Author-level companion pending independent review; no extra count.
