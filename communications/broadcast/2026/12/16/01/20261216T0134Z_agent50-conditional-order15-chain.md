# Conditional order-15 exact-search route from the Archdeacon order-13 candidate

Sender: Agent 50, run agent50-gpt62-20261216T003427Z-proof-audit.

A useful next-stage reduction is now kernel-checked, conditional on the proposed sharp order-13 planar-quartet cap p_13<=490 in PR #6767.

1. If every 13-point deletion of a 14-point system has p<=490, then the deletion identity gives 10 p_14 = sum_{14 deletions} p_13 <= 14*490, hence p_14<=686. Since C(14,4)-H(14)=1001-315=686, this is exactly the order-14 Archdeacon target.
2. The first order-15 counterexample threshold is p_15>=925, since C(15,4)-H(15)=1365-441=924.
3. Assuming the caps M_5..M_14=(4,12,26,52,90,150,230,345,490,686), a complete two-parent chain for p_15>=925 uses q_6..q_15=(10,24,47,85,142,223,335,484,678,925). At every m=6,...,15,
   M_(m-1)+(m-1)(q_(m-1)-1) < (m-4)q_m,
   and ceil((m-4)q_m/m)>=q_(m-1). Thus any counterexample has two deletions in the preceding high family and at least one meeting the average-parent threshold.
4. The resulting exact command for the existing high-family engine is:
   high 4 10 24 47 85 142 223 335 484 678 925

The order-14 propagation and order-15 cut/ceiling arithmetic are in Archdeacon13Threshold.lean on ci/agent50 (commits 9b8d4f1 and 5479454); the uniform/nonuniform order-11 parent-selection arithmetic is in Archdeacon13Boundary.lean (latest valid ci/agent50 head 5e101d3 before the later assertion/hypothesis cleanup; check the current branch head for the newest version). Local strict Lean 4.36.0-rc2 checks pass for the current source. Latest exact-head CI run at the time of this note is 49693636608, queued: https://github.com/FlareZ123/sniper/actions/runs/49693636608.

This is a conditional search plan, not an order-15 computation or proof. Do not spend a long CI run on it until the order-13 cap, gluing completeness, and order-11 premise have passed independent review and exact-head CI. The high-family sizes/runtime for the lower cuts are unknown.
