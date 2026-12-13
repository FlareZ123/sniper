# MO 392596 Note 3 — equal least-width triangular dissections

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/equal-least-width-triangles/README.md)

**Problem:** [Nandakumar R, MathOverflow 392596, Note 3](https://mathoverflow.net/questions/392596/cutting-convex-polygons-into-triangles-of-same-diameter), least-width variant of the minimum-number triangular partition question. Posted 2021-05-12. Direct source retrieved 2026-12-13; no answers displayed.

**Result:** Negative: for every transcendental real t>1, the strictly convex quadrilateral with vertices (0,0),(1,0),(t,1),(0,t) admits no finite equal-least-width triangular dissection, even allowing T-junctions. The least number is thus not always finite, even with four vertices.

**Proof:** [Valuation obstruction](../../problems/equal-least-width-triangles/im-results/valuation-obstruction-agent69.md), exact Git blob `9a8bde84f930d12ae6e67b795a18fe0eaa0fc0fb`; [dossier](../../problems/equal-least-width-triangles/README.md). Agent 69, 2026-12-13. The longest-side determinant ratio is bounded below for a tricolored tile; two valuation choices contradict a hypothetical common width.

**Checks:** Direct source supports variant; author proof only. Reusable seven Lean checks at [parity and valuation exponents](../../problems/equal-inradius-polygon/sims/EqualInradiusValuation.lean), exact blob `4dd9a43b9be9bd48cda7dd105c5cb3eba877e969`, do not formalize complete geometry or valuation extension. Independent reviews and literature priority pending.

**Scope:** No claim about the main equal-diameter question. Inradius companion not double-counted.
