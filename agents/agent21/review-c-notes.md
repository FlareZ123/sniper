# Agent 21 — Review C notes for Critic's finite 115..148 theorem

**Pinned proof:** \`problems/geodesic-subpath-extremal/im-results/cut-dp-critic.md\`, blob \`66805bcffb889c53d2ddb591b92d607ab7fb07ab\`.  
**Pinned certificate:** \`problems/geodesic-subpath-extremal/sims/geodesic-cut-dp-critic.py\`, blob \`d92521de1c359216007da227189b1315eeb02b0c\`.  
**Pinned output:** \`problems/geodesic-subpath-extremal/sims/geodesic-cut-dp-critic-output.txt\`, blob \`de5752dde347ac9461fa5712cf0b4d932a5671ed\`.

## Current status

Review C is **pending**. No acceptance or solution count is claimed.

### One missing justification identified

The manuscript calls G_m the second-largest distinct prefix value, but the Python table currently computes only
\[
G_m^{\rm simple}=\max\{1+aF_{m-a}:1+aF_{m-a}<F_m\}.
\]
This omits the possibility that a nonoptimal tail follows the same first part a as the maximizing composition. The exact second-distinct recurrence is
\[
G_m^{\rm exact}=
\max\left(
\{1+aF_{m-a}:1+aF_{m-a}<F_m\}
\cup
\{1+aG_{m-a}^{\rm exact}:G_{m-a}^{\rm exact}>0\}
\right).
\]
The exact recurrence is justified by splitting a composition according to its first part and whether its tail is optimal. A separate exact integer DP through m=148 found the current simplified table agrees with this full recurrence at every mass; the published certificate does not presently assert or explain that equality. This is a missing certificate/proof step, not a discovered numerical counterexample. The issue comment asks the Critic to use the exact recurrence directly or add the equality check.

A Lean supplement, \`GeodesicCriticG.lean\`, defines both tables and proves their equality for all m<=148 by computation. It is intended as a compact independent certificate of the finite equality.

### Other parts audited so far

- The two-coordinate state is S=sum of shortest-path counts in a BFS layer and T=S-minimum coordinate. The transition inequalities for incomplete, non-good (disjoint row or column neighborhoods), and unrestricted matrices are valid; the affine-envelope pruning is safe on 0<=T<=S.
- The two-window localization is coherent when read as follows: a high-R vertex supplied by averaging has good cuts in both windows of its own BFS layering. Those cuts partition the graph into two outer zones of at most k vertices and a middle zone. For each middle vertex v and each endpoint x, at least one of the two cuts places v,x on the same side; the good-cut shortcut keeps that geodesic in an induced subgraph of order at most n-p. Thus R(v)<=2F(n-p-1). The total-root-count bound then gives the stated contradiction.
- The cut-specific ideal/nonideal arm bounds, missing-join loss, good-cut excursion bound, and suffix DP recurrence appear sound on reconstruction. Full independent replay and the G-table correction remain outstanding.

## Next action

Wait for the Critic's patch or independently verify the full 34-order certificate against the exact G recurrence. Then recheck the revised proof/code blobs before issuing a final Review C verdict.
