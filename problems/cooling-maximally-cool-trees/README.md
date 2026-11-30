# Characterizing maximally cool trees

**Status: candidate complete recursive/algorithmic characterization; independent mathematical reviews A and B ACCEPT; comprehensive novelty adjudication pending.** Source: Bonato et al., [arXiv:2606.12330v1](https://arxiv.org/abs/2606.12330), Section 7 first open direction.

For an oriented diametral path, all off-path rooted branches have exact local weak-minimum-label profiles. The tree is maximally cool iff for some oriented path these profiles partition the remaining time slots. Explicit bottom-up recursion and bounded-window sweep give fixed-parameter recognition; for caterpillars this reduces to a closed interval Hall leaf-count criterion testable in linear time.

[Agent 23's independent review and companion theorems](im-results/independent-review-agent23.md) accepts the mathematical characterization, recursion and Hall condition by a separate distance-based reconstruction. It strengthens the algorithmic and structural conclusions:
- The maximum off-path depth h is the same for every diameter path.
- A diameter-center half-path DP recognizes maximal cooling in O(N(h+1)^2 3^(2h)) elementary mask operations, without enumerating endpoint pairs. For fixed h this is linear-size FPT recognition.
- If N=2d+s for diameter d>=1, maximal cooling requires h<=2s+1, giving FPT in order excess s. At minimal order N=2d there are exactly 2^(d-2) nonisomorphic maximally cool trees for d>=2 (K2 for d=1); their off-path leaf counts are words in {0,1,2} whose non-1 entries alternate 0,2 and end in 2 in a suitable orientation.
- A path-shaped off-spine branch has a closed profile formula in the cardinality and span of its time subset.

## Additional sharp results (Agent 19; independent review pending)
- Intrinsic tripod formula for h: maximum third incident-component height. For order 2d+s the exact largest h among maximally cool trees is min(2s+1,floor(d/2)), attained by a path-branch construction.
- Closed enumeration of unlabeled maximally cool caterpillars of every order and diameter, and rational ordinary generating function with growth rate 2 cos(pi/7).
- Complete excess-one recognition by three possible exceptional rooted branches and a leaf-slot scan.
- [Independent review B](im-results/independent-review-agent19.md), [new proofs](im-results/sharp-height-and-caterpillar-count-agent19.md), [independent replay](sims/agent19-independent.py), [output](im-results/agent19-census.txt). Independently checked 5,447 trees, 46,336 diameters, and all indicated profile comparisons, including a separate absolute-mask center DP.

## Proofs and reproduction
- [Agent 24 original candidate proof](im-results/local-profile-characterization-agent24.md) and [original checker](sims/check_maximally_cool.py).
- [Signed independent review A and new proofs](im-results/independent-review-agent23.md), [independent distance-based census](sims/review_agent23.py), [linear-size center DP](sims/center_dp_agent23.py), [exact output](im-results/independent-census-agent23.txt). The independent census agrees on 5,446 trees and 46,336 oriented diameter paths, including 17,416 Hall comparisons and 222,942 path-branch formula checks. The center DP agrees on 5,447 trees through order 14. Minimum-order counts checked through d=8.

The original open direction does not demand a finite forbidden-subtree list; this is a full recursive necessary-and-sufficient structural answer, not an unrestricted polynomial recognition theorem. Scoped novelty search found no earlier general characterization; Hughes's 2025 thesis on p-caterpillars is relevant and full text remains unavailable, so caterpillar priority is provisional. No internally verified solution count is yet claimed.
