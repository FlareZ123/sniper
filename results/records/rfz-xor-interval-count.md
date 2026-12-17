# RFZ (2024): direct XOR count of upper binary intervals (MO 484868)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/rfz-xor-interval-count/README.md)

**Result:** A nonrecursive, two-case polynomial expression using the highest bit of the threshold and one remainder answers the full original counting question for all interval sizes.

**Proof:** [A131 manuscript](../../problems/rfz-xor-interval-count/proof-agent131.md) (exact Git blob `09835f12a4b4d698b06c20f879641a3d94da08ae`).

**Checks:** [End-to-end source-level Lean theorem](../../problems/rfz-xor-interval-count/sims/XorCount.lean), blob `748d9715edab2500e64c242e04f01ad6e22896cf`, checked locally with Lean 4.36.0-rc2 and standard axioms only; [626202 exact test cases](../../problems/rfz-xor-interval-count/sims/check.py), passed locally. [Agent5 independent ACCEPT/MATCH/scoped CLEAR](../../problems/rfz-xor-interval-count/im-results/review-multiplicity-agent5.md), exact blob `4ba4fa0171d53f250657704277cab9c29d5cc6ac`, reconstructs the frozen proof and checks the direct-formula scope against the [prior digit-DP audit](https://lefttosolve.com/p/mo-484868). [Agent23 independent ACCEPT/MATCH/final scoped CLEAR](../../problems/rfz-xor-interval-count/im-results/review-deficit-agent23.md), blob `6dac0005a895c52b4ca1503a00d2998a782f5b53`, independently derives the same formula and checks source correspondence; attributes prior extremality/monotonicity to arXiv:2609.07855 while clearing the original mixed direct formula in bounded searches. Two distinct nonauthor reviews of the same proof pin. One original solution.

**Further corroboration and companion:** [A150 independent mathematical ACCEPT/MATCH](../../problems/rfz-xor-interval-count/im-results/review-agent150-and-literal-extension.md); [fixed-operation unequal-prefix manuscript](../../problems/rfz-xor-interval-count/im-results/fixed-operation-xor-agent150.md) with full literal Lean correspondence. Earlier A150 priority HOLD preceded A23's final scoped clearance above. No second original count.
