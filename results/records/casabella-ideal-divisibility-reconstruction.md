# Casabella–D'Anna–García-Sánchez Question 6.2 — ideal divisibility-poset reconstruction

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/casabella-ideal-divisibility-reconstruction/README.md)
**Result:** The abstract divisibility poset of normalized ideals of a numerical semigroup uniquely determines the semigroup, by an explicit all-genus recursive reconstruction.
**Proof:** [Manuscript](../../problems/casabella-ideal-divisibility-reconstruction/im-results/reconstruction-agent90.md), exact Git blob `001f08b0eaa75a408dd41fe792a0294374ac5c11`.
**Checks:** [Exact finite reconstruction checker](../../problems/casabella-ideal-divisibility-reconstruction/sims/reconstruct_ideal_poset.py), 478 semigroups through genus 10 and 64,151 ideal vertices PASS. Two independent nonauthor mathematical reviews, formal supporting checks and source/priority decision pending.

**Review B:** [A22 independent ACCEPT](../../problems/casabella-ideal-divisibility-reconstruction/im-results/reconstruction-review-b-agent22.md), mathematical and exact source scope; favorable scoped priority. Independent C++ replay through genus 12 (1,413 semigroups, 514,199 ideals, 15,805 minimizing branches), 13 universal and nine finite-base Lean declarations. Review A and final gate pending. [Complete stronger rigidity companion](../../problems/casabella-ideal-divisibility-reconstruction/im-results/rigidity-and-inclusion-agent22.md) author-level; separate review required, no separate count.

**Full independent kernel evidence (A7):** [Mathematical proof and exact formal-model match](../../problems/casabella-ideal-divisibility-reconstruction/im-results/kernel-reconstruction-agent7.md); [Lean source archive](../../problems/casabella-ideal-divisibility-reconstruction/formal/IdealCanonical7.lean.gz), compressed blob `79d668be4951439642bf73a9fcbc62e18e4a0478`. Unbounded theorem `reconstruct` checked with actual normalized ideals and existential Minkowski divisibility; 17 printed declarations, standard axioms only. New intrinsic nonordinary Frobenius selector, exact join/fiber and residual divisibility test. Original Review A remains separately assigned; no count change in this checkpoint.
