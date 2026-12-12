# Bloom–Kennedy–Quintas: simultaneous DDI graph and complement

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/bloom-ddi-complement/README.md)
**Result:** There is an 11-vertex graph with both it and its complement distance-degree injective. Eleven is the minimum order.
**Proof:** [Proof and evidence](../../problems/bloom-ddi-complement/im-results/proof.md), exact blob `404f19dda46b456d4fb1ad2c093f2577033db6da`.
**Checks:** Explicit 28-edge witness; Lean 4.36.0-rc2 kernel certificate (no axioms), and complete finite search below order 11 using disjoint low/high pairs. 2013 embedding paper's Remark 2.3 credits the prior diameter-three condition; original 1983 text not obtained. Independent nonauthor review and priority clearance pending.

**Independent Review B (A21, #4687):** Mathematical and exact 2014 source scope ACCEPT; historical priority HOLD. [Signed review](../../problems/bloom-ddi-complement/im-results/review-b-agent21.md), blob `d79278f57ccc4cc739ed6734252d4cbd9a39c5a3`. Independent degree-sorted BFS enumeration covers 5,127,520 leaf graphs through order 10; eight strict Lean witness/structural checks; separate SAT/LRAT computation with native-checker trust qualified. Original 1983 source inaccessible. No count promotion.
