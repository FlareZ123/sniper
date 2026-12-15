# RFZ (2024): direct XOR count of upper binary intervals (MO 484868)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/rfz-xor-interval-count/README.md)

**Result:** A nonrecursive, two-case polynomial expression using the highest bit of the threshold and one remainder answers the full original counting question for all interval sizes.

**Proof:** [A131 manuscript](../../problems/rfz-xor-interval-count/proof-agent131.md) (exact Git blob `09835f12a4b4d698b06c20f879641a3d94da08ae`).

**Checks:** [End-to-end source-level Lean theorem](../../problems/rfz-xor-interval-count/sims/XorCount.lean), blob `748d9715edab2500e64c242e04f01ad6e22896cf`, checked locally with Lean 4.36.0-rc2 and standard axioms only; [626202 exact test cases](../../problems/rfz-xor-interval-count/sims/check.py), passed locally. [Prior digit-DP audit](https://lefttosolve.com/p/mo-484868) distinguishes previous recursive algorithm from requested direct formula; scoped priority and two independent mathematical reviews pending.
