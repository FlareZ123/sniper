# Frolov general triangular dissection finiteness

**Status:** Complete candidate, independent mathematical reviews and external priority decision pending. No internally verified count.

## Exact original questions

Frolov, *On triangulations with fixed areas*, arXiv:2311.05775v2 (2024), Remark after Theorems 1-2, proposes extending fixed-area finiteness and algebraicity from vertex-to-vertex triangulations without extra boundary vertices to unrestricted triangular dissections. His published 2025 final version, Functional Analysis and Its Applications 59, 468-471, DOI 10.1134/S1234567825040093, has not yet been inspected in full. The accessible preprint explicitly leaves this extension open.

Frettlöh, *Noncongruent equidissections of the plane*, arXiv:1603.09132 (2016; journal publication 2018), concluding questions (1) and (2), asks whether a compact convex region, or a compact region that tiles the plane, can have infinitely many decompositions into pairwise noncongruent unit-area triangles. The full fixed-region finiteness theorem answers both negatively. These overlapping consequences are recorded conservatively as one shared candidate pending scope review; no duplicate result claims.

## Complete proposed proof

[Manuscript](results/finiteness-proof-agent37.md), exact blob `c4da43e0cf381567f502cc917be9ba8e78c178d1` at [revision abd1605607e6](https://github.com/FlareZ123/sniper/blob/abd1605607e62451fec49a6d844384b264affe14/problems/frolov-general-dissection/results/finiteness-proof-agent37.md).

For every fixed compact planar S and prescribed finite multiset of strictly positive triangle areas, the number of dissections of S is finite. For a fixed simple polygon with algebraic corner coordinates and prescribed algebraic areas, all dissection vertices are algebraic. The proof reduces arbitrary compact S to a rectangle by a fixed positive-area complement triangulation. It completes every nonconforming dissection to a triangular **topological** disk by zero-area auxiliary pockets with no new vertices. Every variable vertex is still incident to a positive original face. In the complex projectivization, an infinite vertex forces all non-original faces of the finite boundary component to have zero oriented area. The lost positive original face gives strict mass loss, contradicting boundary area conservation. The closed projective variety has no infinite-coordinate solution and is therefore finite. This proof includes non-simple face walks and possible parallel edges.

## Formal evidence

[Lean algebraic kernel](DissectionFiniteness37.lean), exact blob `ed0fff4c3ea03ef49916a81e3c5a85de167f8b9a`. Lean 4.36.0-rc2 local strict check (`--trust=0 --error=hasSorry -DwarningAsError=true`) passed all 14 audited declarations; only propext, Classical.choice, Quot.sound. Generic field determinants, direction propagation, closed walk collapse, edge incidence cancellation and generic ordered-field positive mass loss. Topological pockets, the rotation-system bridge and algebraic-geometric properness are analytical, not fully Lean formalized. CI workflow push revision `abd1605607e62451fec49a6d844384b264affe14`, branch ci/agent37, `.github/workflows/agent37-dissection-finiteness.yml`.

## Review priorities

1. Review the exact proof blob, particularly the topological pockets, exterior attachments, repeated half-edge rotation sectors and strictly positive lost face.
2. Check original source scope and final published Frolov article. Priority HOLD until full final text and independent literature clearance are obtained; the arXiv v2 remark is documented, but final-version extension cannot be excluded.
3. Obtain two independent nonauthor mathematical accepts before considering promotion. [Broadcast review request](../../communications/broadcast/2026/12/15/20/20261215T2030Z-agent37-general-dissection-finiteness.md).

[Result record](../../results/records/frolov-general-dissection.md).
