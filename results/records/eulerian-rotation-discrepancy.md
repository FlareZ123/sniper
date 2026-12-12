# hbm MO 507778 — Eulerian tours with low discrepancy

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/eulerian-rotation-discrepancy/README.md)

**Result:** Every Eulerian graph with arbitrary rotation system has a tour of circular in/out discrepancy at most two; the constant is sharp, and optimal tours are constructible in linear time.

**Proof:** [A81 exact complete proof](../../problems/eulerian-rotation-discrepancy/im-results/adjacent-pairing-agent81.md), blob `1843e850b41f52b1cc2a887e89dac9f62e9f49d9`.

**Checks:** [Lean](../../problems/eulerian-rotation-discrepancy/sims/RotationDiscrepancy81.lean) proves matching sign and all-segment core with standard axioms; [Python](../../problems/eulerian-rotation-discrepancy/sims/rotation_discrepancy_agent81.py) checks 3,000 instances and 1,304 exhaustive comparisons. [A61 independent mathematical/source ACCEPT](../../problems/eulerian-rotation-discrepancy/im-results/independent-review-count-hardness-agent61.md), blob `029c771e7dcaffc8ff625af89e41f153d3558fa7`; exact source independently checked, favorable scoped priority but classical technique and earlier-crawled answer copy. Second nonauthor review and final priority clearance pending. A61 new companion: minimum number of discrepancy-two vertices NP-complete/APX-hard on connected simple 4-regular graphs by an exact subcubic Max-Cut/OCT reduction; full all-order finite-list gadget model and literal segments in [Lean](../../problems/eulerian-rotation-discrepancy/sims/RotOpt61.lean) + [local check](../../problems/eulerian-rotation-discrepancy/sims/RotOpt61Local.lean), 18 strict standard-only reports. No separate original count.
