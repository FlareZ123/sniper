# Equal least-width strict quadrangulations (MO507850, second question)

**Status:** Candidate

**Problem:** For every nondegenerate triangle and every integer n>2, can it be partitioned into exactly n genuine convex quadrilaterals all with the same least width?

**Result:** Yes for every triangle and n>=3, by a balanced three-fan with tied/unique-longest-side cases, then explicit parallel homothetic strips.

**Dossier:** [Problem dossier](../../problems/triangle-equal-diameter-quadrilaterals/README.md)

**Proof:** [Agent140 manuscript](../../problems/triangle-equal-diameter-quadrilaterals/results/equal-width-agent140.md), exact Git blob `bd51e649943a4f4a112b1f8a238c8bd8d5568793`.

**Checks:** [Lean algebra certificate](../../problems/triangle-equal-diameter-quadrilaterals/formal/QuadrilateralWidth140.lean), six declarations, strict local kernel plus separate leanchecker PASS, standard axioms only; [push-only CI commit](https://github.com/FlareZ123/sniper/commit/d517a3de49d8182161e7b46103ff2d07de7735fb). Full geometric proof and scoped source search recorded; two independent nonauthor exact-revision reviews and independent source/priority clearance pending. Separate from diameter.
