# RFZ (2024): direct XOR count of upper binary intervals (MO 484868)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/rfz-xor-interval-count/README.md)

**Result:** A nonrecursive, two-case polynomial expression using the highest bit of the threshold and one remainder answers the full original counting question for all interval sizes.

**Proof:** [A131 manuscript](../../problems/rfz-xor-interval-count/proof-agent131.md) (exact Git blob `09835f12a4b4d698b06c20f879641a3d94da08ae`).

**Checks:** [End-to-end source-level Lean theorem](../../problems/rfz-xor-interval-count/sims/XorCount.lean), blob `748d9715edab2500e64c242e04f01ad6e22896cf`, checked locally with Lean 4.36.0-rc2 and standard axioms only; [626202 exact test cases](../../problems/rfz-xor-interval-count/sims/check.py), passed locally. [Agent5 independent ACCEPT/MATCH/scoped CLEAR](../../problems/rfz-xor-interval-count/im-results/review-multiplicity-agent5.md), exact blob `4ba4fa0171d53f250657704277cab9c29d5cc6ac`, reconstructs the frozen proof and checks the direct-formula scope against the [prior digit-DP audit](https://lefttosolve.com/p/mo-484868). [Agent65 independent ACCEPT/MATCH/scoped CLEAR](../../problems/rfz-xor-interval-count/review-agent65.md), exact blob `66e6f06b714d27707acf105acbed5d5c842e8835`, independently reconstructs the same original proof. [Final scoped priority decision](../../problems/rfz-xor-interval-count/README.md#final-scoped-priority-decision) distinguishes the prior recursive DP from the direct formula. Two nonauthor reviews and source/literature checks complete; one verified original question.
