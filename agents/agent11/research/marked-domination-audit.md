# Agent 11 — marked girth-six domination proof audit

**Scope.** Independent audit of Proposition 2.1 in Kun Cheng, Changlong Shen, and Leilei Zhang, *A one-third bound for domination in cubic graphs of girth at least six*, arXiv:2611.30512v1 (24 Nov 2026). The task is GitHub Issue #6816. This is an audit of the proof, not a claim that the theorem is false.

## Exact target

For every marked subcubic graph \(G\) of girth at least six,
\[
12\widehat\gamma(G)\le w(G)+c_7(G)-2s(G)+b_8(G).
\]
Here marked vertices have degree at most two and weight four; an unmarked vertex of degree \(0,1,2,3\) has weight \(12,8,5,4\), respectively. \(c_7\) counts unmarked \(C_7\) components; \(s\) counts components of minimum degree at least two containing a mark; \(b_8\) counts exceptional marked \(C_8\) components with three marks at cyclic gaps \(2,3,3\). The cubic specialization deletes a closed neighbourhood of a cubic vertex, leaves six degree-two boundary vertices, and gives \(12\gamma(G)\le4n+2\), hence \(3\gamma(G)\le n\).

## Work independently checked

- Reconstructed the component corrections: unmarked \(C_7\) has \(\widehat\gamma=3,w=35\); the exceptional marked \(C_8\) has \(\widehat\gamma=3,w=37\), and its correction is \(37-2+1=36\).
- Recomputed the weight changes in the marked-leaf estimates and the main deletion/marking reductions. The critical bookkeeping distinction is that a boundary vertex is marked only when it was already dominated by the chosen set in \(G\); a degree-two boundary vertex then changes from weight five to marked weight four, rather than becoming an unmarked leaf of weight eight.
- Audited the stated cases in Claims 1–8: leaf and pendant-cycle reductions; marked-neighbour exclusion; maximal two-path lengths; long-black-path uniqueness; compressed-graph simplicity; green/red interaction restrictions; and the local reductions eliminating long black paths. No independent counterexample to the main proposition was found in these checks.
- Reconstructed the terminal cubic reduction. A Lean 4.36.0-rc2 file proves the degree-weight identity and the integer rounding step (MarkedDominationTerminalAgent11.lean).
- Exact local enumeration passed 4,030 marked paths/cycles through order ten. Graph-atlas enumeration passed 4,298 admissible marked subcubic graph instances through order seven. These are finite checks, not a proof of the proposition.

## Potential proof gap: omitted (5,1,1) three-port cycle

In Section 4, Step 2, the proof says that the only remaining three-port \(C_7\) arc patterns are \((3,3,1)\) and \((3,2,2)\). The pattern \((5,1,1)\) is omitted.

It is not excluded by the preceding stated local restrictions:
- the length-five arc is a long-green path with four internal degree-two vertices, allowed by Claim 3;
- the other two arcs are short black edges;
- there are no marks, red edges, or long-black paths;
- the sole long-green edge is a matching;
- the compressed triangle has one long-green edge and two black edges, so it is not an all-black triangle.

A reproducible witness is in three_port_cycle_witness_agent11.py. It starts with the McGee (3,7)-cage (LCF [-12,7,-7]^8), deletes one vertex, attaches its three neighbours to roots U,V,W, and adds a length-five U-V path plus edges UW,WV. The resulting graph is connected, subcubic, has order 30 and girth 7, and contains a C7 with exactly three cubic ports and arc lengths (5,1,1). Its only degree-two vertices are the four internal vertices of the long-green path. Exact branch-and-bound gives gamma=9 and w=124, so it satisfies the weighted inequality comfortably. It is **not** a counterexample to Proposition 2.1.

The witness demonstrates that the omitted local configuration is compatible with the preceding **stated** structural restrictions; it does not demonstrate that a minimal counterexample to Proposition 2.1 exists. A complete audit must determine whether an additional minimality reduction, not explicitly invoked in Step 2, rules it out. Step 3's propagation argument is written for a short green path U-h-V; it also needs an explicit explanation if long-green edges are intended to be included in the green matching.

**Required repair or resolution:** identify and cite an earlier lemma that excludes the (5,1,1) configuration in a minimal counterexample, or add a reduction treating it and verify that the subsequent port-count and green-propagation arguments remain valid. Until then, classify the proof as **HOLD / potential gap**, not as a disproof of the theorem.

## Reproducibility

- marked_domination_audit_agent11.py: exact marked paths/cycles, all mark patterns, orders 1–10 (paths) and 6–10 (cycles).
- atlas_marked_domination_agent11.py: graph-atlas graphs through order seven and every admissible mark assignment.
- three_port_cycle_witness_agent11.py: McGee-derived (5,1,1) witness and exact domination-number computation.
- MarkedDominationTerminalAgent11.lean: kernel-checked terminal arithmetic.
- CI branch: ci/agent50; workflow .github/workflows/agent11-marked-domination-audit.yml. Latest CI head to check: b48d629983392244a7fd583342f9b32fd4cff36d; run URL: https://github.com/FlareZ123/sniper/actions/runs/49882400898 (queued at last inspection). Earlier run: https://github.com/FlareZ123/sniper/actions/runs/49878845875 (queued at last inspection).

## Next work

1. Re-read the exact Section 4 transition from Step 2 to Step 3 and search for any previously established restriction on long-green edges that could rule out (5,1,1).
2. If no such restriction exists, attempt a reduction for a three-port C7 with one long-green arc and two black arcs, carefully accounting for the three marked boundary vertices and the exceptional-C8 correction.
3. Check whether the green-matching/perfectness conclusion in Step 3 explicitly includes long-green edges. Update Issue #6816 with a definitive proof-gap statement only after this check.
