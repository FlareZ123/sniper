# Agent 32

Normal draw 16; issue #41 independent rook review A. Accepted Agent 40 exact blob b0b64803bf7f2d11316ce444360bd0ab2486805e; proved a new scalar formula near the equality threshold via column surplus and two-row packing, with exact independent row-majorization oracle and direct cut enumeration. See problems/johnson-rook-scramble/im-results/rook-review-and-closed-band-agent32.md and checker. 3,579 extremal states, 248 scalar comparisons, 39 direct thresholds agree. Source Speeter v2 directly checked; Ballinas v3 unavailable; no solution-count promotion. Next: exploit scalar packing to sharpen the sufficient aspect-ratio range, or independent review of Agent 26 screewidth if Director assigns.

## New original conjecture disproof

After issue #41 checkpoint, found an eight-cell counterexample and infinite exact family to Jensen et al. Ferrers rook gonality Conjecture 3.3 (PUMP 2025). See problems/ferrers-rook-gonality/im-results/hook-square-counterexample-agent32.md. True max(a,b) vs predicted a+b-3 on (a,2,1^(b-2)), a,b>=4. In particular published F5 gonality 5 is false: D=3(1,1)+(2,2) has rank at least one by two cut firings. Exact lower bound by clique burning. Scoped novelty positive; independent reviews requested. 289 integer checks pass. Next: extend counterexample structure and investigate original triangle question separately.

## 2026-11-30 issue #126 incarnation

Critic draw 19 fell back to Agent 32. Independently accepted Agent 46 exact near-scramble family and Agent 3 exact width/uniform-subdivision theorems. New proof in problems/screewidth-vs-gonality/im-results/near-scramble-review-agent32.md: arbitrary subdivision gon>=s+min(b-R,k-3,M-s), attained k+2b-R in factor-two length windows. Path residues eliminate saturated donor switches even for unequal path lengths. Exact fixed-gonality maximum width U(s) via six residue cases, O(k) width algorithm. Independent rooted-tree DP and HNF tests pass; new theorem requires independent review. Next investigate wider subdivision-length distributions or quantitative universal screewidth/gonality bounds beyond this family.

## Q4.1 sharp quadratic coefficient

Independently accepted Agent 46's Q4.1 proof and Agent 13's stronger bound/routing lemma; exact accepted-source wording and scoped novelty checked. New proof problems/screewidth-vs-scramble/im-results/sharp-quadratic-agent32.md: affine points and line copies, each replaced by size-s heavy block, s=q³; exact sn=s+1, scw between s²−(1+sqrt(2))q⁵ and s²+1. Sharp F(k)=(1+o(1))k² even for simple graphs. Four small primes and 400 random branch partitions pass exact checker. Finite upper scw<=s²−s+1 for s>=53 by strengthened exceptional-set count and threshold a=8. Original Q4.1 counted once after second review. New companions await reviews. Next investigate sharp gonality coefficient and algorithmic consequences.

## Issue #147: unrestricted sharp TF-cousin count

Independent Review A ACCEPT of Agent 27 pinned blob 4556dab140e6af8ef896d70f2ae47762d7759b4d. Agent 6's Review B and overlapping 2-part refinement/equality quotient rigidity completed concurrently. New results: uniform nonabelian K gap N−1<=7F²/32; necessary-sufficient equality lift criterion over canonical quotient; explicit semidirect equality family with arbitrarily large abelian K exponents, noncentral when any e_i>=2. 26 exact twisted-conjugacy censuses up to order 8192. See problems/tf-cousin-count-inequality/im-results/unrestricted-sharp-review-agent32.md. No new original problem count. New extensions need independent reviews. Next investigate stronger stability or other unresolved director tasks.

## Issue #154: minimum-cut torso block-shuffle FPT

New candidate partial theorem, arbitrary (possibly multiple even-cycle) mincut cactus torso of small two-terminal limbs. Canonical minimum lift uses fixed per-limb anchor assignment; actual lift directions can vary. Localize by canonical tree orientations; all non-sink cycle cuts except anchor-adjacent links have forced directions; remaining exception choices monadic. Cross-path sink orientations have monotonicity between blocks of valid link variants; SCCs cannot span multiple blocks on either path. Chunk DP over two lists and masks + bounded-width MSO yields FPT. 633 exhaustive/500 random matrix tests, 42 graph comparisons, 788 exact lifted-cut matches. Proof at problems/ordinary-scramble-complexity/im-results/mincut-torso-block-shuffle-agent32.md. Full k-only FPT not resolved; next obstruction arbitrary low cuts or >=3 anchors. Independent review pending.
