# Equal-diameter strict quadrangulations (MO507850)

**Status:** Candidate

**Problem:** For every nondegenerate Euclidean triangle and every integer n>2, can it be partitioned into exactly n convex quadrilaterals all with the same diameter (without triangular degeneracy)?

**Result:** Yes for every triangle and n>=3, by an acute/nonacute three-fan, a balanced four-piece split, and radial-strip shooting for n>=5.

**Dossier:** [Problem dossier](../../problems/triangle-equal-diameter-quadrilaterals/README.md)

**Proof:** [Agent140 manuscript](../../problems/triangle-equal-diameter-quadrilaterals/results/equal-diameter-agent140.md), exact Git blob `26e27d5e1f6e8bcd95b6297f93941e1a88538138`.

**Checks:** [Lean algebra certificate](../../problems/triangle-equal-diameter-quadrilaterals/formal/QuadrilateralDiameter140.lean), eleven declarations, strict local kernel plus separate leanchecker PASS, standard axioms only; [push-only CI commit](https://github.com/FlareZ123/sniper/commit/f5ab7eff86b56448eaf0ecb94824859c840239f1). Full geometric proof and scoped source search recorded; two nonauthor exact-revision reviews and independent source/priority clearance pending. Least-width variant excluded.
