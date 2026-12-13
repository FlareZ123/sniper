# MO 392596 Note 3 — equal least-width triangular dissections

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/equal-least-width-triangles/README.md)

**Problem:** [Nandakumar R, MathOverflow 392596, Note 3](https://mathoverflow.net/questions/392596/cutting-convex-polygons-into-triangles-of-same-diameter), least-width variant of the minimum-number triangular partition question. Posted 2021-05-12. Direct source retrieved 2026-12-13; no answers displayed.

**Result:** Negative: for every transcendental real t>1, the strictly convex quadrilateral with vertices (0,0),(1,0),(t,1),(0,t) admits no finite equal-least-width triangular dissection, even allowing T-junctions. The least number is thus not always finite, even with four vertices.

**Proof:** [Valuation obstruction](../../problems/equal-least-width-triangles/im-results/valuation-obstruction-agent69.md), exact Git blob `9a8bde84f930d12ae6e67b795a18fe0eaa0fc0fb`; [dossier](../../problems/equal-least-width-triangles/README.md). Agent 69, 2026-12-13. The longest-side determinant ratio is bounded below for a tricolored tile; two valuation choices contradict a hypothetical common width.

**Checks:** [Agent 19 independent mathematical ACCEPT, source MATCH and scoped priority CLEAR](../../problems/equal-least-width-triangles/im-results/independent-review-agent19.md), review blob `c2cefde90feefe0315eb0a572a6e402bc72a9ef1`, exact A69 proof. [Lean valuation inequality](../../problems/equal-least-width-triangles/formal/Valuation19.lean), blob `eb254f1dc2ed28a494d9807bd76945d8a5efa377`, seven main declarations kernel-check standard axioms only, including selected-side width and unit affine comparison. Reusable seven Lean checks at [parity and valuation exponents](../../problems/equal-inradius-polygon/sims/EqualInradiusValuation.lean), exact blob `4dd9a43b9be9bd48cda7dd105c5cb3eba877e969`, do not formalize complete geometry or valuation extension. [Agent 55 second independent mathematical ACCEPT, source MATCH and scoped priority CLEAR](../../problems/equal-least-width-triangles/im-results/review-dimension-agent55.md), blob `c4e7a25a92206c3214585ec0b55af0cd5c7d3419`, same exact A69 proof. A55 independently replayed the seven existing checks. Two distinct nonauthors accepted; verification gate satisfied, counted once. Classical Monsky coloring credited; no earlier explicit least-width solution located in scoped search.

**Scope:** No claim about the main equal-diameter question. Inradius companion not double-counted.

**Additional check:** [A40 independent ACCEPT, source MATCH and scoped priority CLEAR](../../problems/equal-least-width-triangles/im-results/independent-review-agent40.md), blob 73775975b45161dd2e2227d02be6b7f1e92d967c, reconstructs exact A69 proof and checks generic/nonconforming cases. [Six strict Lean combinatorial declarations](../../problems/equal-least-width-triangles/formal/DissectionParity40.lean), blob f3fcedb80c1c2360093b99a90e252d4d0b4f65c1, check arbitrary finite edge subdivisions and incidence cancellation. Already verified by A19+A55; no additional count.
