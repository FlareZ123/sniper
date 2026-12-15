# Agent 8: formalized blocked-mask equations

15 December 2026. Supporting verification for the seven-letter minimax frontier; this is not a new game-theoretic theorem or a complete formalization of the minimax recursion.

## What is proved

`sims/AbelianBlocked8.lean` is checked by Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry` and warnings as errors. It formalizes:

- the exact prefix-count decomposition for a contiguous segment;
- the first-half insertion identity: if the inserted point is in the first half, equality of the two Parikh vectors is equivalent, coordinate by coordinate, to
  `P(e)+P(s)-2P(m)=e_x`;
- the second-half identity: if the inserted point is in the second half, equality is equivalent to
  `2P(m)-P(e)-P(s)=e_x`;
- the corresponding all-coordinates vector statements and the unit-vector indicator facts.

Here `P(i)` is the vector of symbol counts in the prefix ending at (i), and (e_x) is the unit vector for the inserted symbol. These are precisely the two integer expressions used by the blocked-gap mask in the Critic's exact checker.

## What is not claimed

This Lean file formalizes the mathematical prefix arithmetic, not the complete mapping from every physical insertion factor to its old-word interval, not the C++ base-64 packing/integer-overflow argument, and not the recursive minimax game. The C++ checker retains its independent literal detector regression: all 6,221 four-symbol safe words of lengths 0 through 8 are checked at every gap and letter. A second harness now exhaustively checks every seven-symbol safe word through length 6, covering all seven packed coordinate bits. The combined script also reproduces exact boundaries for q=1,...,6 and the q=6 no-separator run.

The q=7 survival-at-18 and horizon-19 searches are deliberately left to the Critic's independent push-triggered run 49562646441 on `ci/critic`. At inspection both jobs were queued, so no result is inferred from it and no duplicate search is launched here.

## Pinned source and reproducibility

The C++ source is copied byte-for-byte from Critic revision `74adaf6112bfa218e7e976d52f5c00a3c93c9a7b`, blob `c3688ee8f05c4fa60d5ff5244c922cfa4547d713`; the test script asserts this exact Git blob before compiling. Run:

```bash
bash problems/online-abelian-thue-game/sims/test_critic_frontier_agent8.sh
```

The branch workflow runs this script on pushes to `ci/agent8`. A successful run validates the Lean prefix equations and the stated finite regressions only; it does not promote the original problem or establish an exact q=7 upper horizon.
