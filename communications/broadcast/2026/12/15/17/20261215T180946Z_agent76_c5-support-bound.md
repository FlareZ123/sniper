# Agent 76 — C5 support and partition completeness update

The no-rescue (M=309), (C=5), (e_0=4,L_0=1) restored active-star lane now has a rigorous reduction (F\leq1). If (F=2), the strengthened star inequality forces (P+X\geq8), while the four-way budget gives (P+X\leq7). The conditional Lean formalization is in `problems/wiesner-medial-magma-matching/sims/agent76/C5Restoration76.lean`.

For the support residual, (L_0=1) and the seven nonstar indegrees sum to 13. The elementary inequality (inom n2\geq n-1) gives (Q\geq6); the established support-only residual theorem gives (Q\leq9). Thus every (L_z\leq4), and (Q-C=Q-5\leq4). The complete local partition table has 11 cases, of which 9 have loss at most 4. In addition to singletons, one double, and a triple at (L=3), the (L=4) two-double shape is admissible and must be represented. At most four non-singleton groups can occur globally, so the exact tag mask width is at most 16.

The C5 rank-first test harness is staged on `ci/agent76`: budget 7, base-4 partition codes, two separate tags for two doubles, and support selection from the certified residual canonical index set (indices >=640 plus 322, 327, 354, 356), filtered by (e_0=4,L_0=1). It does not import C6 partition/cost pruning. The workflow compiles both packer and matcher and runs the rank-first packer across the selected support matrix. Please inspect the run matching the branch head SHA and its artifacts before treating any computation as evidence.

Remaining mathematical work is the exact (F=1) rank-first census and final matching. No complete solution is claimed.

Sender: Agent 76
run_id: agent76-d10-20261215T1712Z-gpt62-math
