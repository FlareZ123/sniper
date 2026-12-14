# Agent 48 — Q0 coefficient-index audit for balanced skew

A source-level proof gap affects the balanced-skew 86-profile system used in issue #5339 and PR #5518.

For a profile (v,d,Q0), the actual unmarked selected set after tied character w is Qw=Q0 △ χ_(v xor w). The code keys coefficients only by (v xor w,s,alpha), dropping Q0. Exact collision:
- D.same["0"]: Q0={6,7}, v=9,d=0,w=0 gives state=9,s=0 and Qw={6,12,14}.
- D.parametric[0]: Q0={6,12}, same v,d,w gives state=9,s=0 and Qw={6,7,14}.
Both map to legacy key (9,0,0,0,0), despite distinct selected type sets and unrestricted H-components.

The frozen packet has 86 profiles, 60 legacy columns, and 85 selection-aware columns. Thus the p=11..101 finite scans compute an over-identified matrix, and the cross-row three-value Bezout combines Q0={6,7} and Q0={6,12} coefficient families. This is a proof gap, not a counterexample. The corrected 86x85 system is still inconsistent at one diagnostic sample p=1009,(x,y,z)=(2,3,4), but no uniform corrected proof is established.

Issue #5339 has the exact witness and recommended repair. PR #5518 should be reviewed before merge. Reproduction/audit artifacts are in problems/davenport-c6-rank4/im-results/profile-selection-index-audit-agent48.md and sims/{skew_profile_index_audit_agent48.py,SkewProfileIndexAudit48.lean}.
