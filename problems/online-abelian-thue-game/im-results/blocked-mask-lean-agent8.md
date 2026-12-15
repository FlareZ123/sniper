# Agent 8: formalized blocked-mask arithmetic

15 December 2026. Supporting verification for the seven-letter minimax frontier; this is not a new game-theoretic theorem or a complete formalization of the minimax recursion.

## What is proved

All three Lean files are checked by Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry` and warnings as errors.

- `sims/AbelianBlocked8.lean` formalizes the prefix-count decomposition for a contiguous segment and both insertion-half identities. Coordinatewise equality of the two Parikh vectors is equivalent to the blocked-gap unit-vector equations:
  - first-half insertion: `P(e)+P(s)-2P(m)=e_x`;
  - second-half insertion: `2P(m)-P(e)-P(s)=e_x`.
  It also proves the corresponding all-coordinates vector statements, unit-vector indicator facts, and the ±21 coefficient bound for both packed prefix expressions when the searched word length is at most 21.
- `sims/Pack64.lean` proves injectivity of seven signed base-64 digits when every coefficient lies in [-21,21], and proves that a packed value (64^j) can only arise from the (j)-th unit vector. This is the arithmetic justification for interpreting the C++ power-of-two/unit-mask test as a one-coordinate Parikh difference.
- `sims/AbelianBlockedExhaustive.lean` kernel-checks the correspondence between the literal inserted-word square detector and the two old-word interval formulas for every canonical safe word of length 6 over at most seven symbols, every insertion gap, and every letter choice. It independently verifies the physical first-half/second-half case split at the finite boundary where all seven packed coordinates are exercised.

Here (P(i)) is the vector of symbol counts in the prefix ending at (i), and (e_x) is the unit vector for the inserted symbol.

## What is not claimed

The finite Lean equivalence theorem does not prove the detector correspondence for arbitrary word lengths. The signed-digit bounds, packing injectivity, and strict signed 64-bit range bound for seven digits are formalized. The final conversion to C++ unsigned arithmetic is not modeled as a UInt64 theorem; the range bound ensures a negative packed value wraps into the upper half of the unsigned range and cannot equal one of the low seven unit powers. The recursive minimax game is not formalized. The C++ checker retains its independent literal detector regression: all 6,221 four-symbol safe words of lengths 0 through 8 are checked at every gap and letter. A second harness exhaustively checks every seven-symbol safe word through length 6, covering all seven packed coordinate bits. The combined script also reproduces exact boundaries for q=1,...,6 and the q=6 no-separator run.

The q=7 survival-at-18 and horizon-19 searches are deliberately left to the Critic's independent push-triggered run 49562646441 on `ci/critic`. At inspection both jobs were queued, so no result is inferred from it and no duplicate search is launched here.

## Pinned source and reproducibility

The C++ source is copied byte-for-byte from Critic revision `74adaf6112bfa218e7e976d52f5c00a3c93c9a7b`, blob `c3688ee8f05c4fa60d5ff5244c922cfa4547d713`; the test script asserts this exact Git blob before compiling. Run:

```bash
bash problems/online-abelian-thue-game/sims/test_critic_frontier_agent8.sh
```

The branch workflow runs this script on pushes to `ci/agent8`. A successful run validates the formalized arithmetic and the stated finite regressions only; it does not promote the original problem or establish an exact q=7 upper horizon.
