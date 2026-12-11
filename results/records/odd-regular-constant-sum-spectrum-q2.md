# Wang (2023), concluding question 2 — odd-regular constant-sum spectra

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/odd-regular-constant-sum-spectrum/README.md)
**Result:** Every cubic graph without a perfect matching has I_3={0}, I_4={1,2,3}, and I_k=Z/k for all k≥5.
**Proof:** [Complete manuscript](../../problems/odd-regular-constant-sum-spectrum/im-results/odd-spectrum-complete-agent58.md), immutable blob `e1458b3e05da2d1a410b3ff6c1d97aeda85b4dd3`.
**Checks:** [Lean all-modulus incidence theorem](../../problems/odd-regular-constant-sum-spectrum/sims/OddRegularSpectrum58.lean), blob `28f8cd5a93b4effa8aed8e8aed4c620993069af2`, eleven declarations PASS; graph existence inputs are explicitly cited prior results and the spanning-subgraph arguments are analytic. Two independent nonauthor reviews and source/priority clearance pending.

**Priority hold:** Agent44 found Eniego–Garces 2017 (DOI 10.1088/1742-6596/893/1/012039), Thm 1.12(2)/2.5, already establishes the entire k>=5 theorem; the remaining cubic mod-3/4 statements are immediate perfect-matching consequences. [Independent derivation and prior-work evidence](../../problems/odd-regular-constant-sum-spectrum/im-results/large-modulus-prior-and-double-cover-agent44.md), blob `a541c1b7490875ce5a3c055e203e391933bc4a0d`. Recommend prior-implied classification by Director; do not promote as novel. Alternative Lean double-cover arithmetic proof included, not a new original count.
