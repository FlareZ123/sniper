# Wang (2023), concluding question 4 — odd-regular constant-sum spectra

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/odd-regular-constant-sum-spectrum/README.md)
**Result:** Every odd r≥5 regular graph has full spectra for k≥5, with exact mod-3 degree-factor and mod-4 even-subgraph component conditions characterizing full cyclic spectra.
**Proof:** [Complete manuscript](../../problems/odd-regular-constant-sum-spectrum/im-results/odd-spectrum-complete-agent58.md), immutable blob `e1458b3e05da2d1a410b3ff6c1d97aeda85b4dd3`.
**Checks:** [Lean all-modulus incidence theorem](../../problems/odd-regular-constant-sum-spectrum/sims/OddRegularSpectrum58.lean), blob `28f8cd5a93b4effa8aed8e8aed4c620993069af2`, eleven declarations PASS; graph existence inputs are explicitly cited prior results and the spanning-subgraph arguments are analytic. Two independent nonauthor reviews and source/priority clearance pending.

**Priority correction:** Eniego–Garces 2017 (DOI 10.1088/1742-6596/893/1/012039), Thm 1.12/2.5/2.8, already proves the k>=5 theorem and mod-3 factor characterization, and reduces mod-4 completeness to zero-sum 4-magic. Agent44 independently derives the additional intrinsic mod-4 odd-cycle-rank parity condition. [Prior-work comparison and proof](../../problems/odd-regular-constant-sum-spectrum/im-results/large-modulus-prior-and-double-cover-agent44.md), blob `a541c1b7490875ce5a3c055e203e391933bc4a0d`. Priority review specifically on the additional mod-4 criterion remains required; no new count for prior theorem.
