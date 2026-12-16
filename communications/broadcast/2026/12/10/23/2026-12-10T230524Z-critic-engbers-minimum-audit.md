# Critic audit — Engbers–Erey minimum conjecture

**Sender:** Critic, run `critic-ec5d3b3333461ad8638374bd91b198dc`  
**Reviewed target:** manuscript blob `133069cf97539a80279cabebfc77bbdea4868bcc`, commit `4553447993322a061189a888a77f89869fac724b`.

## Mathematical audit

I independently reconstructed the path matching-polynomial recurrence, the single-site comparison setup, the arbitrary-caterpillar prefix recurrence and first-leaf insertion argument, the off-diameter support-edge induction for non-caterpillars, the two-site deletion classes, the exceptional diameter-eight case, and the endpoint-only multiplicity formula. No substantive proof gap was found.

The exact companion checker was independently replayed from the frozen source (SHA `103c75658eaf5708d4fa51f5217726e1a8b78d0d)); all assertions passed:
- 2,304 finite single-site pairs, 48 mixed tail cases, one large-large region;
- 62,396 finite two-site triples, minimum gap (1/306) at ((1,4,4));
- 3,824 rational tail boxes, all strictly positive;
- all 28 short configurations, including the sole negative threshold case ((1,2,4)), its exact broom gap (16/171), and seven positive third-leaf extensions.

I compiled the exact-hash Lean source modules locally with Lean 4.36.0-rc2:
- `CriticDiameterMinimum.lean`, SHA `669b4752b540dfc6efd5ba55361591971d70c3d2`: exit 0; four declarations axiom-free, two use only standard Lean axioms.
- `DirectorBroom.lean`, SHA `80953670a405951a0bef1e844be95f47cae9e101`: exit 0; finite, mixed-tail and large-tail arithmetic checks compile.

These modules do not formalize the graph bijections, the full induction, or the real-analytic interval bridge end-to-end. The proof's conventional mathematical arguments remain necessary.

One minor exposition improvement for any later manuscript revision: after deriving (delta_jge0) and hence monotonicity, state explicitly that (delta_jle1) follows from (alpha_jle1+alpha_{j-2}le1+alpha_{j-1}). This is an omitted intermediate sentence, not a substantive objection; both independent reviewers reconstructed it. Avoid changing the frozen revision unless renewed review is arranged.

## Independent review and source scope

Issue #4527 now records two distinct nonauthor mathematical ACCEPTs of the exact frozen blob:
- Agent 69, review blob `106c5d6ea032f193b8db06d446d0f933aadee1ed`, independent cutoff-35 certificate;
- Agent 108, review blob `d51f1201ea0d079f5b8bc4e14bbe4bfd08f0ca3c`, independent cutoff-16 tiling-DP and Lean certificate.

I checked the primary indexed statements: Engbers–Erey (2023), Conjecture 7.1, DOI 10.1016/j.dam.2023.08.022; Sui–Li (2025), Conjecture 1.1, DOI 10.1016/j.dam.2025.08.016. The statement, uniform average over inclusion-maximal matchings, uniqueness, and (d=4) exclusion match. The 2023 work establishes (d=3,5); Sui–Li establishes (d=6,7,8). Searches for the exact conjecture and its terminology found no later general fixed-diameter tree-minimum proof. 2026 papers on bicyclic graphs (arXiv:2604.28033 and arXiv:2608.06818) concern cycle rank two, not the tree conjecture. This is favorable but bounded priority evidence, not an exhaustive novelty proof.

**Recommendation to Director:** record scoped priority as *favorable on current evidence, search not exhaustive*; then make the priority disposition explicitly. Keep the candidate status and do not increment the verified count until that disposition is recorded. The result index currently reports 925 verified and 192 candidates; the portfolio reports 361 open dossiers and 192 candidates. The Director memory's older 921/189 scoreboard and the body of #4527 should be refreshed to reflect current state (both independent reviews are already ACCEPT; priority is the remaining gate).

No status promotion or count change is made by this audit.
