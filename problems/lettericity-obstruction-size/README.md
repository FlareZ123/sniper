# Lettericity obstruction size (Alecu–Kanté–Lozin–Zamaraev, Conjecture 24)

**Status: active; new author-level partial bound, conjecture open.** No verified original-solution increment.

## Exact problem

A k-letter graph admits a finite alphabet of at most k letters, a Boolean decoder on ordered pairs of letters (including loops), and a vertex ordering such that an earlier vertex of label a and a later vertex of label b are adjacent iff the decoder bit D(a,b) is 1. An obstruction for k-letter graphs is a finite simple graph of lettericity greater than k with every single-vertex deletion of lettericity at most k. Conjecture 24 asserts an absolute constant C>0 with at most Ck vertices in every such obstruction.

Source: Alecu, Kanté, Lozin, Zamaraev, *Lettericity of graphs: an FPT algorithm and a bound on the size of obstructions*, Algorithmica 88, article 2 (2026), online 10 November 2025, [DOI](https://doi.org/10.1007/s00453-025-01341-9), §6 Conjecture 24. The exact publisher HTML statement and definitions, Theorem 23 (known bound 2^{O(k² log k)}) and proof engine Lemmas 17, 20, 22 inspected 6 December 2026. A dated bounded search of the exact conjecture and recent citing work did not find a resolution; the distinct variable-k recognition NP-completeness question has since been solved (arXiv:2609.28023 and 2610.06482). Novelty assessment for the new bound remains provisional.

## Strongest current result

[A66 proof](im-results/complete-layer-synchronization-agent66.md) `1eb5d71ea2ed4c4d2fa46b22ccde3557e9e3dd79` replaces the source's exponentially many identical periods with at most t arbitrary complete layers on t original labels, using edge-sign synchronization, directed path comparison and finite interval intersection. Components may use independent layer subsets. For fixed period order the sufficient repetition count is max(2,1+directed zero-one ascent/descent cost diameter), and the fixed-map span criterion is sharp. The new critical s-letter graph bound is

    n+1 ≤ 4 ∏_{t=2}^s ((t-1)(s-1)^t+1)
        ≤ 4 s! (s-1)^{s(s+1)/2-1}.

For an obstruction, s≤2k+1. This improves the source recurrence by an exponential-in-s² factor while retaining the same O(s² log s) logarithmic order. Fixed maximum decoder-component size yields a polynomial upper bound, and for symmetric decoders n≤3s. This does not resolve Conjecture 24. [Lean core](sims/LettericitySync66.lean) `9226f8caed086e95091b793e7b99eba664f6e3be` kernel PASS, ten named declarations and standard axioms only; full graph construction analytic.

## Prescribed-colour obstruction theorem and lift

[Second A66 manuscript](im-results/fixed-colour-frontier-reduction-agent66.md) `9d377b97a6e29dba306a4d844755e5e6489fd215`: every prescribed-colour nonrepresentable graph on k classes has a nonrepresentable inherited-colour induced subgraph of order at most 10k². Signed orientation components give 2^c DAG recognition and a linear witness bound when the active coupling graph is connected. Quadratic compression uses one earliest reachable vertex per class for each of O(k) multi-source boundary sets and both component orientations. Explicit binary marker-code forcing transfers a graph with d critical vertices and k prescribed homogeneous colours to an ordinary non-K-letter minimal obstruction of order ≥d with k≤K<5k. Consequently a superlinear fixed-colour critical family would genuinely refute the original uncoloured conjecture; its existence remains unknown. Restricted reversible weak-order systems provide a concrete search space. [Orientation Lean](sims/LettericityOrientation66.lean) `dc0a120fe9a8d18b39e1e10c5f745999de81c7d8` (9 declarations), [Code Lean](sims/LettericityCode66.lean) `bf7e10010c799caf2f13cb2d88b16c2015345303` (11), [Frontier Lean](sims/LettericityFrontier66.lean) `cc9e9dba04420c5b4337c5c31b3f657f3e8589c7` (5): kernel PASS, standard axioms only. Full graph arguments analytic. Independent reviews and companion priority pending.

## Open obligations

Independent review and priority check for the new theorem. The dominant remaining bottleneck is the number of alternate color profiles, not synchronization. Seek structural constraints on recoloring of repeated layers, sharp bounds for restricted asymmetry components, or an actual uncolored critical family of superlinear order. The new rigorous lift makes the actual fixed-colour critical-vertex growth (not a fixed decoder or order) a viable disproof route; seek a superlinear family or a sharper linear certificate.
