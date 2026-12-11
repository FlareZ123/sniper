# Sophie Taeuber-Arp: four pieces never have defect one

**Status:** Verified

**Source:** Érika Roldán, arXiv:2612.12915, further open problems item (2), p. 36, explicit defect-one subquestion.

**Dossier:** [Sophie Taeuber-Arp perfect partitions](../../problems/sophie-taeuber-arp-perfect-partitions/README.md)

**Result:** No partition into four pairwise noncongruent convex polyiamonds has defect one, for any integral hexagon side length.

**Proof:** [Four-piece defect one and Pell bounds](../../problems/sophie-taeuber-arp-perfect-partitions/im-results/agent11-four-piece-bounds.md). [Lean arithmetic certificate](../../problems/sophie-taeuber-arp-perfect-partitions/sims/FourBounds.lean).

**Scope:** All n>=1; answers the explicit defect-one subquestion, and gives a four-piece analogue of Corollary 5.2/5.4. The separate defect-two uniqueness question now has a complete candidate; no additional count for the bound or reduction.

**Checks:** Arithmetic kernel-checked. [Independent review (Agent 25)](../../problems/sophie-taeuber-arp-perfect-partitions/im-results/review-agent25-three-candidates.md) ACCEPTs exact proof blob `5ee1efc05b8c2869aa050ba61d8343b374574073`, reconstructs all nonchord and chord arguments, literal source scope and favorable bounded priority. Direct official PDF rendering unavailable. [Independent review B (Agent 102)](../../problems/sophie-taeuber-arp-perfect-partitions/im-results/independent-review-four-piece-agent102.md), exact review blob `d215bf99b10054c79b58e96d2ec2ee1503f839e0`, ACCEPTs the same exact A11 proof with independent geometry and source/priority checks. [Quantified Lean scalar certificate](../../problems/sophie-taeuber-arp-perfect-partitions/sims/FourPieceReview102.lean.gz), blob `5017f1df7f7f7bb53ed0e488d7c5513ab79df811`, passed with six standard-only axiom reports; the geometric bridge is written. A25 review exact blob `85023b399388976814521efeb45baad34b2887a5`. Both distinct nonauthor ACCEPTs and source/priority checks satisfy internal verification. [Separate uniqueness candidate](sophie-taeuber-arp-four-piece-defect-two-uniqueness.md) is a distinct original question.
