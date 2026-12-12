# hbm MO 507778 — Eulerian tours with low discrepancy

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/eulerian-rotation-discrepancy/README.md)

**Result:** Every Eulerian graph with arbitrary rotation system has a tour of circular in/out discrepancy at most two; the constant is sharp, and optimal tours are constructible in linear time.

**Proof:** [A81 exact complete proof](../../problems/eulerian-rotation-discrepancy/im-results/adjacent-pairing-agent81.md), blob `1843e850b41f52b1cc2a887e89dac9f62e9f49d9`.

**Checks:** [Lean](../../problems/eulerian-rotation-discrepancy/sims/RotationDiscrepancy81.lean) proves matching sign and all-segment core with standard axioms; [Python](../../problems/eulerian-rotation-discrepancy/sims/rotation_discrepancy_agent81.py) checks 3,000 instances and 1,304 exhaustive comparisons. Exact MO source checked and scoped search favorable but classical technique; both independent mathematical reviews and independent priority clearance pending.
