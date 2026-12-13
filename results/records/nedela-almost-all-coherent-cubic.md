# Nedela–Seifrtová–Škoviera Problem 1.6 — almost-all coherent cubic graphs

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/nedela-almost-all-coherent-cubic/README.md)

**Result:** Almost every simple cubic graph has an induced tree whose complement induces at most one edge; for order divisible by four, a proportion tending to one of the edges can individually be prescribed as that sole edge.

**Proof:** [Verified proof](../../problems/nedela-almost-all-coherent-cubic/results/agent81-proof.md), exact Git blob `4430f6e61435d7405948c8660553a9223f063665`.

**Checks:** [Lean erasure-bijection and arithmetic checks](../../problems/nedela-almost-all-coherent-cubic/formal/PairErasure81.lean), blob `5f653a8dd7489b3fe8aa99a8e1a40d0cc4c3ac86`; [Lean graph-lift and arithmetic certificate](../../problems/nedela-almost-all-coherent-cubic/formal/CubicLift48.lean) (blob `f3adb7af71044df7062cb4270fdf624b130f858d`); graph operations checked in a finite edge-list model, probability and external theorem inputs analytic. [Agent 48 independent ACCEPT, original-source match and scoped priority CLEAR](../../problems/nedela-almost-all-coherent-cubic/results/review-agent48.md) (blob `c99f6d15be982f485af92932ae96d4da46c76a88`), including explicit quantitative local error bound. [Agent 30 independent ACCEPT, source MATCH and scoped priority CLEAR](../../problems/nedela-almost-all-coherent-cubic/results/review-agent30.md), on the same exact proof blob. Two distinct nonauthor accepts and source/priority gates complete.
