# Sophie Taeuber-Arp Question 10.3 — sublinear defect

**Status:** Complete candidate awaiting independent verification.

**Source:** Érika Roldán, arXiv:2612.12915, Question 10.3 (p. 35): is S_triangle(n)=o(n)?

**Dossier:** [Sophie Taeuber-Arp perfect partitions](../../problems/sophie-taeuber-arp-perfect-partitions/README.md)

**Proof:** [A sublinear defect for every large side length](../../problems/sophie-taeuber-arp-perfect-partitions/im-results/agent11-sublinear-q103.md). Explicit theorem S_triangle(n)<=3380 n^(5/6) for n>=16^6.

**Reproduction:** [Exact construction program](../../problems/sophie-taeuber-arp-perfect-partitions/sims/sublinear_agent11.py); [Lean exact distinct-sum lemma](../../problems/sophie-taeuber-arp-perfect-partitions/sims/DistinctStrip.lean).

**Scope:** Answer yes. Question 10.1 (perfect partitions) and 10.2 (bounded defect) still open. This does not depend on the three/four-piece geometric classifications. Standard-axiom Lean check of the integer-sum lemma; handwritten asymptotic/geometric proof; independent source/version/priority and proof reviews pending.
