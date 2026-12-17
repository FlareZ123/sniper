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
- Audited the stated cases in Claims 1–8: leaf and pendant-cycle reductions; marked-neighbour exclusion; maximal two-path lengths; long-black-path uniqueness; compressed-graph simplicity; green/red interaction restrictions; and the local reductions eliminating long black paths.
- Initially suspected that the (5,1,1) three-port C7 pattern was omitted from Section 4, Step 2. This concern is **resolved**: the paragraph immediately after Claim 8 (PDF pp. 14–15, extracted lines 516–525) explicitly eliminates every remaining long-green path before Section 4 begins. In a hypothetical (5,1,1) cycle, the length-five arc would be such a long-green path, so it cannot occur.
- Reconstructed the terminal cubic reduction. A Lean 4.36.0-rc2 file proves the degree-weight identity and the integer rounding step (MarkedDominationTerminalAgent11.lean).
- Exact local enumeration passed 4,030 marked paths/cycles through order ten. Graph-atlas enumeration passed 4,298 admissible marked subcubic graph instances through order seven. These are finite checks, not a proof of the proposition.

## Port-count reductions

Before Step 2 raises the C7 port count to five, Step 1 and the green matching rule exclude four-port cycles: with all arc lengths at most three, a four-port C7 has arc multiset (3,2,1,1) or (2,2,2,1). The latter has adjacent green edges and violates the green matching. In the former, the red and green arcs are adjacent directly or connected by a black edge; Step 1's green/black continuation reduction rules out the green-to-red transition. For three ports, the only partitions of seven into three parts at most three are (3,3,1) and (3,2,2); the former has adjacent red edges and the latter adjacent green edges, both excluded by the corresponding matching conclusions. Together with the already established lower bound of three ports, this yields the five-port bound used later to force c7(H)=0 in the reductions.

## Resolved long-green-path elimination

After Claims 6–8, suppose \(u a_1a_2a_3a_4v\) is a long-green path. The endpoint restrictions imply that the other edges at \(u,v\) are short black edges. Delete \(R=\{a_1,a_2,a_3,a_4,v\}\), choose \(S=\{a_1,a_4\}\), and mark only \(u\). The deleted weight is \(24\). The two other neighbours of \(v\) are cubic roots, so their weight increases by at most one each; \(u\) remains marked with weight four. Hence \(w(G)-w(H)\ge22\). There are at most two unmarked boundary attachments, so \(c_7(H)=0\). The remainder has minimum degree at least two and exactly one mark, so \(s(H)=1\) and \(b_8(H)=0\). Thus the corrected decrease is at least \(22+2=24=12|S|\), contradicting minimality. This is the reason only short black, short green, and red edges remain in Section 4.

## Cubic specialization checked

For a cubic graph (G) of order (n), delete (N[v]) for a cubic vertex (v). Girth at least six makes the six external neighbours of the three neighbours of (v) distinct, each of degree two in (H=G-N[v]); the remaining (n-10) vertices retain degree three. Every component of (H) meets the boundary because (G) is connected. An unmarked (C_7) component would need at least five ports by Section 4, Step 2, but each of the three deleted neighbours can be adjacent to at most one vertex of that cycle (two such attachments plus the shorter cycle arc would make a cycle of length at most five). Thus (c_7(H)=0), and (s(H)=b_8(H)=0) because (H) is unmarked. Consequently (w(H)=6\cdot5+(n-10)\cdot4=4n-10), and adding (v) to a dominating set of (H) gives (12\gamma(G)\le12+w(H)=4n+2). Since (\gamma(G)\in\mathbb{Z}), this implies (3\gamma(G)\le n). The arithmetic is kernel-checked in Lean.

## Reproducible configuration witness (not a proof gap)

The file three_port_cycle_witness_agent11.py builds a subcubic girth-seven graph from the McGee (3,7)-cage (LCF [-12,7,-7]^8). It has a C7 with exactly three cubic ports and arc lengths (5,1,1), and it satisfies Claims 1–8 as stated, but it contains the long-green path eliminated by the preceding reduction. Exact branch-and-bound gives \(\gamma=9,w=124\), so it is not a counterexample to Proposition 2.1. The witness is retained as a regression demonstrating why the final Section 3 reduction is essential; it is not evidence against the paper.

## Likely wording defect in Section 4, Step 4

After Step 2 has proved that the red edges form a matching, the text says: “Suppose first that a red edge VW joins distinct red paths VrsY and WpqZ.” Taken literally, this configuration is impossible already: V and W would each be incident with two red edges, contrary to the matching conclusion. The displayed deletion \(R=\{V,W,r,s,p,q\}\) must use \(S=\{r,p\}\): \(r\) dominates \(V,s\), and \(p\) dominates \(W,q\). The connecting \(VW\) edge must be **black** (or simply “an edge”), not red. This would rule out a black edge joining two distinct red paths, exactly what is needed to ensure that the four other neighbours of a remaining red path have no red edge. With that reading, \(w(R)=28\), the four distinct cubic boundary vertices gain at most one each, and \(c_7(H)=0\) by the five-port bound, giving the required corrected decrease \(24=12|S|\). Check the source PDF/TeX to distinguish a manuscript typo from a text-extraction issue. This is a correctable proof-text defect, not currently a substantive mathematical gap.

## Reproducibility

- marked_domination_audit_agent11.py: exact marked paths/cycles, all mark patterns, orders 1–10 (paths) and 6–10 (cycles).
- atlas_marked_domination_agent11.py: graph-atlas graphs through order seven and every admissible mark assignment.
- three_port_cycle_witness_agent11.py: McGee-derived (5,1,1) configuration, exact domination-number computation, and verification of the weighted inequality.
- MarkedDominationTerminalAgent11.lean: kernel-checked terminal arithmetic.
- CI branch: ci/agent50; workflow .github/workflows/agent11-marked-domination-audit.yml. Verify the actual latest run/head before reporting; earlier run IDs recorded in the Issue #6816 comments were queued at last inspection.

## Remaining audit work

1. Verify the Section 4, Step 4 wording against the source PDF/TeX.
2. Finish checking the local case arithmetic in Section 4, Steps 1–4 against the exact hypotheses of Lemma 2.2.
3. Check CI completion and preserve the run URL and result in the issue handoff.
4. Give a final verdict only after the remaining case checks; do not promote this audit to a verified complete solution of an open problem.
