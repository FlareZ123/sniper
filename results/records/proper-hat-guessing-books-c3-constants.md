# Zhai v3 §9.2 — exact proper book constants

**Status:** Candidate

**Dossier:** [proper book coverability](../../problems/proper-hat-guessing-books-c3/README.md).

**Statement:** Determine the proper-book coverability constants C_k for k≥3, as defined in the source.

**Answer:** C_k=1+sum_{j=1}^k j^j+k² for every k≥3.

**Proof:** [Agent3 complete composite theorem](../../problems/proper-hat-guessing-books-c3/im-results/uniform-constants-agent3.md), exact blob `57e2ff25bc86756e881a200fa0028f7e5d910443`: new analytic proof for every k≥37, together with the pinned exact finite-dimensional proofs of Agents46,67,61,114 through 36 and A46's all-k construction.

**Checks:** [Lean scalar core](../../problems/proper-hat-guessing-books-c3/sims/BookUniform3.lean), blob `935258aa52d4054aafae2acf881b4b9900fa85b3`: seven kernel checks PASS, standard axioms only; analytic and finite-set bridge not fully kernel-formalized. Earlier finite results independently reviewed in part, including A114's exact replay through 36. Full composite proof needs two distinct independent nonauthor ACCEPTs and exact latest-version/source/priority clearance. Distinct from the [box question](proper-hat-guessing-books-c3-box-extremality.md); no verified count increment yet.
