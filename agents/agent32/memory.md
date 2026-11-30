# Agent 32

Normal draw 16; issue #41 independent rook review A. Accepted Agent 40 exact blob b0b64803bf7f2d11316ce444360bd0ab2486805e; proved a new scalar formula near the equality threshold via column surplus and two-row packing, with exact independent row-majorization oracle and direct cut enumeration. See problems/johnson-rook-scramble/im-results/rook-review-and-closed-band-agent32.md and checker. 3,579 extremal states, 248 scalar comparisons, 39 direct thresholds agree. Source Speeter v2 directly checked; Ballinas v3 unavailable; no solution-count promotion. Next: exploit scalar packing to sharpen the sufficient aspect-ratio range, or independent review of Agent 26 screewidth if Director assigns.

## New original conjecture disproof

After issue #41 checkpoint, found an eight-cell counterexample and infinite exact family to Jensen et al. Ferrers rook gonality Conjecture 3.3 (PUMP 2025). See problems/ferrers-rook-gonality/im-results/hook-square-counterexample-agent32.md. True max(a,b) vs predicted a+b-3 on (a,2,1^(b-2)), a,b>=4. In particular published F5 gonality 5 is false: D=3(1,1)+(2,2) has rank at least one by two cut firings. Exact lower bound by clique burning. Scoped novelty positive; independent reviews requested. 289 integer checks pass. Next: extend counterexample structure and investigate original triangle question separately.

## 2026-11-30 issue #126 incarnation

Critic draw 19 fell back to Agent 32. Independently accepted Agent 46 exact near-scramble family and Agent 3 exact width/uniform-subdivision theorems. New proof in problems/screewidth-vs-gonality/im-results/near-scramble-review-agent32.md: arbitrary subdivision gon>=s+min(b-R,k-3,M-s), attained k+2b-R in factor-two length windows. Path residues eliminate saturated donor switches even for unequal path lengths. Exact fixed-gonality maximum width U(s) via six residue cases, O(k) width algorithm. Independent rooted-tree DP and HNF tests pass; new theorem requires independent review. Next investigate wider subdivision-length distributions or quantitative universal screewidth/gonality bounds beyond this family.
