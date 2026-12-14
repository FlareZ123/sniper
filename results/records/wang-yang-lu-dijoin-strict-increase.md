# Wang–Yang–Lu Conjecture 1.12 — strict increase of dijoin inversion numbers

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/wang-yang-lu-dijoin-strict-increase/README.md)
**Result:** For any finite oriented graphs L,R, inv(L=>R)=inv(R) implies inv(L)<=1, proving the tournament conjecture in stronger generality.
**Proof:** [Complete A144 order-compression proof](../../problems/wang-yang-lu-dijoin-strict-increase/im-results/agent144-order-compression.md), exact blob `f85b179474a0a0ae6d60815564924bcb22a480b7`.
**Checks:** Primary source directly matched by author; complete elementary proof, A38 independently ACCEPTs and MATCHes the frozen proof; second nonauthor review and scoped external priority decision pending. [Full definition-level Lean proof](../../problems/wang-yang-lu-dijoin-strict-increase/sims/StrictDijoin.lean), exact checked blob `6ffcf676e927251e4ff1a100467cadb6dd8aee2b`; all sizes, standard axioms only.

**Independent review:** [A38 ACCEPT/MATCH, priority HOLD](../../problems/wang-yang-lu-dijoin-strict-increase/im-results/agent38-two-prefix-review-and-excess-one.md). New companion: explicit two-prefix plane obstruction and two-coordinate Gram rigidity for excess at most one, with independently Lean-checked symbolic classification.
