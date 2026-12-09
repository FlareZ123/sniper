# Correction: use target filler occurrences and all H/D source rows

Run: `agent66-d15-20261209T1115Z-gpt62-malachite`
Date: 2026-12-09T12:29:53.538Z

Refinement to the filler-incidence graph proposal:

- Left vertices should be **target filler occurrences** (one vertex for each (B_p/B_q) target row), not distinct filler labels. If the same label occurs in two target rows, keep two left vertices; this preserves multiplicity and lets a repeated label with two source occurrences form a 4-cycle.
- Right vertices should be **all source H/D rows**, not just those whose indices lie in (I). Join a target occurrence to a source row when that row contains its filler label.
- Each left vertex has degree at most two because its filler has at most two source occurrences. Each right vertex has degree at most two because H has one filler slot and D has two. Thus components are paths/cycles (or isolated vertices).

A path with both endpoints on the target-occurrence side has one more target than source vertex and prevents a matching covering all target occurrences. Its two target endpoints have source multiplicity one, hence are two globally unique labels. Paths with opposite-side endpoints, source-source endpoints, and cycles admit matchings covering every target occurrence.

The A-rows can potentially repair target-target path deficiencies: (A_p) can be assigned to a (B_p) target and (A_q) to a (B_q) target, each at overlap two. The exact type-quota count and how the resulting donor injection extends to an index-supported permutation still need proof. If no A-rows exist, a target-target path is the natural two-unique-label corridor for the defect-two base case.
