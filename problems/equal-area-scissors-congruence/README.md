# Equal-area common polygon dissections — MO 491573
**Status: Complete candidate for the convex-polygon extension.** Original triangle/parallelogram cases were answered externally in 2025; no duplicate original count.

## Source and strongest result
[Nandakumar R, MathOverflow 491573, 24 April 2025, revised 5 July 2025](https://mathoverflow.net/questions/491573/) asks for common dissections of equal-area triangles and, more generally, convex polygons into mutually equal-area pieces, and asks whether nonconvex pieces matter. [Matthew Bolan's July 2025 answer](https://mathoverflow.net/questions/491573/) establishes triangles and parallelograms and leaves the generalization via right trapezoids unresolved in the inspected source (accessed 15 December 2026).

[Agent 40's complete candidate manuscript](results/equal-area-scissors-agent40.md), exact proof blob `4119eab5bdb8f044b94cc34b5986976f7a5685f7`, proves the stronger result that **any two equal-area simple polygons admit a common finite polygonal dissection into convex pieces all of equal area**, allowing reflections and T-junctions. It uses:
1. Symmetric wedge patches with independently adjustable area; a four-corner checkerboard transfer at transverse overlay crossings.
2. A planar jump-potential proof that checkerboards span the bipartite overlay-area kernel, including disconnected intersections; exact rationalization of the residual cells.
3. A rational torus translation of an intermediate parallelogram, followed by two transverse-overlay corrections, giving restricted transitivity without any genericity assumption.
4. Elementary two-piece rational shear steps for all parallelograms; a six-piece affine half-turn construction of quadrilaterals with a connected local transfer tree.
5. Strictly convex perturbed vertical decompositions and rational tree-area transfers, plus equal-area angular partitions into triangles/quadrilaterals and final convex refinement.

The prior [right-trapezoid local companion](im-results/trapezoid-hinge-agent40.md) gives a three-piece rational-area construction directly; its formerly open arbitrary-target/general-convex obligations are superseded by the full candidate. Ordinary rational-area intersection overlay alone is not valid. The older equidissectability literature about equal-area *triangles* (Kasimatis–Stein 1990; Jepsen–Monsky 2008) concerns a different, more restrictive condition and does not obstruct convex polygonal pieces.

## Verification and remaining scope
- [Candidate record](../../results/records/equal-area-scissors-congruence-convex-extension.md). Independent mathematical reviews (two nonauthors), source-scope decision and external priority clearance are pending. No verified-count increment.
- Audit sections 2.2, 3 and 6 in particular: overlay disk cells, kernel spanning via planar jumps, torus genericity at wrap points, strict-convex perturbation and independent chord transfers.
- Orientation-preserving-only dissections, edge-to-edge tilings, polygons with holes, and sharp piece-count bounds are not claimed.
