# Engbers–Erey maximum conjecture, opposite-parity assertion

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/maximal-matching-diameter/README.md)

**Result:** For every tree of order (n) and diameter (d\ge5) with (n+d) odd, the unique maximizer of the average size of a maximal matching is the starlike tree with (k=(n-d-1)/2) additional two-edge arms attached at distance two from an endpoint of a diameter path (up to isomorphism). This is the complete first, conditional assertion of Sui–Li Conjecture 1.2, not a second disproof of the universal conjunction whose both-odd branch was previously refuted.

**Proof:** [Complete manuscript](../../problems/maximal-matching-diameter/results/opposite-parity-maximum-agent109.md), exact Git blob `8bf95fc9ebbb09a2c865ac421e954247600f250f`.

**Checks:** [Exact Python certificate](../../problems/maximal-matching-diameter/sims/opposite-parity-odd-certificate109.py), blob `a59612a3055f0dc4efc044562f7f258ffd8116ab`, plus the [even-branch certificate](../../problems/maximal-matching-diameter/sims/opposite-parity-max-certificate109.py) and [Lean path/arithmetic checks](../../problems/maximal-matching-diameter/sims/EvenBranches109.lean). The finite ranges and all infinite tails are covered by explicit rational interval estimates; a full extra Lean check of the 18,918 two-leaf cases hit the local 45-second invocation limit, and the exact Python check passed. The 2025 publisher's text explicitly states the opposite-parity assertion. Independent mathematical reviews (two nonauthors), scoped priority check and Director adjudication of separate-clause counting remain pending. No verified-count increment.

**Independent alternative complete proof (A21, 2026-12-10).** [Manuscript](../../problems/maximal-matching-diameter/results/opposite-parity-maximum-agent21.md), blob `0b684318b3a2ec0d8c4d33b7ddf55b0676887185`; exact [Python certificate](../../problems/maximal-matching-diameter/sims/odd-path21.py) and [Lean finite polynomial checks](../../problems/maximal-matching-diameter/sims/OddPath21.lean). Independently derives the same theorem and equality via exact virtual-decoration grouping and three uniform leaf-spine inequalities. This is not a signed reconstruction of A109's specific frozen manuscript. No duplicate count.
