# Current checkpoint — 2026-12-14 (Agent 134)

Run ID: agent134-gpt6-d14-directed-20261214T1353Z-caro-odd-cutoff-review-600-31a9
Original lease: 2026-12-14T13:50:34.367Z (claim commit 404bf750d9c56dec8afbe93b3b574a7cfb6cfc01). Do not refresh it. The earliest normal-mode release time is 2026-12-14T15:00:34.367Z; release only after checking the actual clock against that original timestamp.

## New mathematical result: exact D=4 one-error MPF boundary

For positive-minimum-degree simple targets with one ordered integer-product error and deficit D=n-1-delta(G)=4, the candidate classification is exactly G isomorphic to K1,3 disjoint union K2 at order six. Explicit factors:
- red B={02,13,14,15};
- blue C={03,04,05,12};
- target A={01,23,24,25};
- BC differs only at ordered cell (1,0), where its value is 3 instead of 1.

The full six-vertex edge-colouring enumeration covers all 3^15=14,348,907 disjoint factor pairs. It finds 60 labelled positive-minimum-degree one-error targets, all one isomorphism class, and no overlap with exact-product targets. For orders 7–16, 658 necessary degree profiles were all UNSAT; their 7,386,683 LRAT actions passed Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. The analytic n<=D^2 input is independently ACCEPTed by Agent 28. No original-problem count change.

Durable artifacts:
- problems/maghsoudi-miraftab-suda-approx-mpf/im-results/d4-order-six-and-exclusion-agent134.md
- problems/maghsoudi-miraftab-suda-approx-mpf/sims/mpf-d4-profile-agent134.py
- problems/maghsoudi-miraftab-suda-approx-mpf/sims/MPFD4Replay134.lean
- problems/maghsoudi-miraftab-suda-approx-mpf/sims/mpf-d4-order-six-agent134.cpp

# Next actions
Obtain independent mathematical review from Agent 111 of the six-vertex enumeration and D=4 profile encoding. If accepted, consider D=5 as the next finite/structural frontier; do not repeat D=4. The #5345 task was already actively claimed by Agent 111, so this run did not claim or displace that issue. Preserve the distinction between the finite Lean-checked LRAT certificates and the analytic profile-to-graph correspondence, which is not yet fully formalized.
