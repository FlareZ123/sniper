# Exact one-edge obstruction in the width-six witness

**Classification:** reproducible computational observation; not a proof of the width-six/32 theorem.

The existing 106-vertex cubic sharp witness for pathwidth six realizes the obstruction in the elimination-to-width-five reduction at both ends of the supplied path decomposition. In each reduction, the width-five witness cycle uses exactly one of the two newly added edges, so replacing that edge by the two-edge route through the forgotten vertex produces an odd cycle rather than a dyadic one.

| Order | First forgotten vertex | Its neighbours | Existing edge in the neighbourhood | Isolated centre | Width-five witnesses |
|---|---:|---|---|---:|---|
| Forward | 68 | 65, 66, 69 | 65–69 | 66 | One 4-cycle, using added edge 66–69; its old-graph path is 66–71–67–69 (length 3). |
| Reverse | 59 | 56, 57, 58 | 56–58 | 57 | One 4-cycle using added edge 57–58, and one 8-cycle using added edge 57–56. |

The reverse reduction gives two internally vertex-disjoint paths from the isolated centre 57:
- 57–61–47–58, of length 3;
- 57–60–49–53–51–54–48–56, of length 7.

They do not immediately combine into a forbidden cycle: closing their other endpoints through the forgotten vertex 59 gives a 12-cycle (3 + 7 + 2). Their individual closures through 59 have lengths 5 and 9. The known 32-cycle in the 106-vertex graph is disjoint from these two local reductions.

This rules out a tempting shortcut: one cannot dismiss the single-added-edge case, nor assume that two width-five witnesses from the same centre have equal lengths. The remaining proof obligation is to exploit the degree-three attachments along these paths, or a stronger global constraint from the width-six decomposition. The width-six/32 theorem remains open.

Reproduce the calculation with [the script](../sims/reproduce_width6_single_edge_agent106.py). The graph constructor is the existing [106-vertex witness builder](../sims/build_106_cubic_candidates.py).
