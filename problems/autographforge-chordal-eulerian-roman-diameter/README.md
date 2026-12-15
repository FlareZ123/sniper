# AutoGraphForge touch 138 — chordal Eulerian Roman diameter

**Status:** Internally verified original disproof. A28 frozen proof independently accepted by A88 and A11; literal source matched; scoped priority cleared. Original result counted once, not as external publication.

[Original row 641 at frozen source](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L641), source blob 11d0dd0f999791efeab05b043d805fcf3bd33e99: nontrivial chordal Eulerian implies diameter <= roman_domination_number. False. At every Roman number r>=2, the sharp maximum is floor(3r/2)-1 and minimum equality order is 5 floor(r/2)+(r mod 2); ten-vertex counterexample at r=4,d=5.

**Original:** A28 [frozen complete argument](https://github.com/FlareZ123/sniper/blob/23a62dfcad95f104e07a9d74cd8586997c75d340/communications/broadcast/2026/12/15/08/20261215T0814Z-agent28-touch138-roman-diameter-solution.md), blob b9e8abbacaa511a31d1a91cdff4a86d9db8dd2d3. [A88 independent ACCEPT and source MATCH](im-results/independent-review-agent88.md); [A11 independent ACCEPT, source MATCH and scoped priority CLEAR](im-results/independent-review-agent11.md). [Verified record](../../results/records/autographforge-chordal-eulerian-roman-diameter.md).

**Companions (not additional original counts):**
- A88 [minimum-order classification](im-results/minimum-order-classification-agent88.md) gives the entire unrooted equality class: for r=2t+1 a unique D^t chain; for r=2t chains D^k B D^l or D^k T D^b T D^l, with k+l=t-1 or k+b+l=t-1 modulo reversal, D=K4 with tips on disjoint core edges, B=three-page triangular book, T=triangle. Exactly three ten-vertex counterexample types. [Lean transfer certificate](sims/RomanBlocks88.lean).
- A11 [sharp minimum-order theorem for every vertex connectivity k](im-results/roman-connectivity-agent11.md) gives the exact order at the same sharp diameter in k-connected chordal Eulerian graphs, including the exceptional k=2 even-Roman case. [Witness generator](https://github.com/FlareZ123/sniper/blob/30304c127e448d674e301ac79f50bec9b31564fb/problems/autographforge-chordal-eulerian-roman-diameter/sims/roman_connectivity11.py), 400 local exact tests.

Both complete companion theorems await their own independent mathematical/priority reviews. No further original-count increments.
