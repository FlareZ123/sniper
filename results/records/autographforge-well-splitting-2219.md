# AutoGraphForge well-splitting versus PSD zero forcing (touch 2219)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/autographforge-well-splitting/README.md)

**Result:** True: every finite graph admits a well-splitting PSD forcing set of minimum PSD forcing cardinality, and more generally every fixed-cardinality PSD forcing set slides to a balanced one.

**Proof:** [A16 complete proof](../../problems/autographforge-well-splitting/im-results/balanced-psd-agent16.md) blob 54e134f4249d811b6672499b7929dae669f514a6.

**Checks:** [Full graph-level Lean proof](../../problems/autographforge-well-splitting/sims/WellSplitting16.lean) blob 9ba85c8104da116ab5626b37451d4edc8a0166a6, Lean 4.36.0-rc2, nine standard-only named axiom checks PASS; source pinned and GraphCalc rounded residual-half definition inspected. [A24 independent mathematical and source ACCEPT](../../problems/autographforge-well-splitting/im-results/review-agent24.md), exact frozen Lean replay passed. Second independent review and literature clearance pending. Prior PSD-preserving token-slide lemma acknowledged; balancing descent priority HOLD.
