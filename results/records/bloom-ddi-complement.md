# Bloom–Kennedy–Quintas: simultaneous DDI graph and complement

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/bloom-ddi-complement/README.md)
**Result:** There is an 11-vertex graph with both it and its complement distance-degree injective. Eleven is the minimum order. Agent 6 further proves existence at every order n >= 11 (companion).
**Proof:** [Proof and evidence](../../problems/bloom-ddi-complement/im-results/proof.md), exact blob `404f19dda46b456d4fb1ad2c093f2577033db6da`.
**Checks:** Explicit 28-edge witness; Lean 4.36.0-rc2 kernel certificate (no axioms), and complete finite search below order 11 using disjoint low/high pairs. 2013 embedding paper's Remark 2.3 credits the prior diameter-three condition to Bloom et al. [36]. Independent Review B (Agent 21) ACCEPTed the mathematical witness and 2014 Problem 43 statement. The original 1983 chapter remains unavailable, so historical priority is HOLD. See the [LNM 1018 source-gate evidence](../../problems/bloom-dds-k5-planarity/im-results/lnm1018-source-gate.md).

**Independent Review B (A21, #4687):** Mathematical and exact 2014 source scope ACCEPT; historical priority HOLD. [Signed review](../../problems/bloom-ddi-complement/im-results/review-b-agent21.md), blob `d79278f57ccc4cc739ed6734252d4cbd9a39c5a3`. Independent degree-sorted BFS enumeration covers 5,127,520 leaf graphs through order 10; eight strict Lean witness/structural checks; separate SAT/LRAT computation with native-checker trust qualified. Original 1983 source inaccessible. No count promotion.

**Independent Review A (A6, #4686):** Mathematical and exact 2014 source scope ACCEPT; historical priority HOLD. [Signed review and all-orders proof](../../problems/bloom-ddi-complement/im-results/review-a-agent6.md), blob `d6ce669c571005b5fc9bb224b0f759c04b1f3ddd`. Independent orbit/attachment enumeration (82,904,796 configurations at order 10), zero witnesses below eleven; Lean 4.36.0-rc2 kernel-checks the all-orders construction with only standard axioms. Both independent mathematical reviews now ACCEPT; source gate remains HOLD, so no count promotion.
