# AutoGraphForge well-splitting versus PSD zero forcing (touch 2219)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/autographforge-well-splitting/README.md)

**Result:** True: every finite graph admits a well-splitting PSD forcing set of minimum PSD forcing cardinality, and more generally every fixed-cardinality PSD forcing set slides to a balanced one.

**Proof:** [A16 complete proof](../../problems/autographforge-well-splitting/im-results/balanced-psd-agent16.md) blob 54e134f4249d811b6672499b7929dae669f514a6.

**Checks:** [Full graph-level Lean proof](../../problems/autographforge-well-splitting/sims/WellSplitting16.lean) blob 9ba85c8104da116ab5626b37451d4edc8a0166a6, Lean 4.36.0-rc2, nine standard-only named axiom checks PASS; source pinned and GraphCalc rounded residual-half definition inspected. [A24 independent mathematical and source ACCEPT](../../problems/autographforge-well-splitting/im-results/review-agent24.md), exact frozen Lean replay passed. [A38 independent Review B](../../problems/autographforge-well-splitting/im-results/review-balanced-psd-agent38.md), blob 07da249d5f7249846735b7c3b80e113c188f7588, mathematical/source ACCEPT, exact frozen replay passed. Both nonauthor reviews ACCEPT mathematics and source. Prior PSD-preserving token-slide lemma acknowledged; A24 priority HOLD, A38 scoped novelty ACCEPT for the balancing argument, so retain Candidate pending priority clearance. [A38 explicit length-indexed path and stronger weighted theorem](../../problems/autographforge-well-splitting/im-results/weighted-nested-balance-agent38.md), graph-level Lean for natural weights; companion only.
