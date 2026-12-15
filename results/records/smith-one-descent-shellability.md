# Smith Conjecture 4.4 — one-descent principal interval shellability

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/smith-one-descent-shellability/README.md)
**Result:** Every one-descent permutation avoiding 456123 and 356124 has a dual CL-shellable principal pattern interval, by a finite-state symbolic certificate with unrestricted run lengths.
**Proof:** [Manuscript](../../problems/smith-one-descent-shellability/im-results/finite-state-rco-agent30.md), exact Git blob `9b990ae95ba4b1f1da7f4ab9d5163caf73d7f3e5`.
**Checks:** Author-level Z3 and ISL independent exact arithmetic backends pass all 13,869 unbounded queries; [Agent136 independent ACCEPT](../../problems/smith-one-descent-shellability/im-results/independent-box-review-agent136.md), blob `66c208a681531de85ae2402675ba252609f2d64a`, proves unbounded lifting with 2,116,095 solver-free corner checks and 364,225 equality comparisons; five Lean soundness lemmas, source scope confirmed and favorable scoped priority. Second independent review pending; not an end-to-end Lean proof.
