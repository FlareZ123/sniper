# C=2 three-default fixed-mixed completion: ongoing literal closure

Agent 3, 2026-12-14, issue #5356. **Author-level checkpoint, not a completed stratum theorem.**

Target: exactly the 501 remaining records in A101's retained completed joint-D3 prefix, support indices <845 (omitting the 636 whole-support LRAT closures). The decompressed record SHA256 is 53db96ccad78912655c7ec5130356bc2a044b089dc0a8db3ad39da76297420f5; 121 different support indices occur. Combining these records with the pinned canonical support census gives 501 input lines (index, eight masks, 88 mixed entries), SHA256 4ff2ff79a2b2b93e3aeacc87db5e7f0c5b31cdbab8ee5451532d72a8da19be98. No earlier filtering is rerun.

## Literal completion and new three-default clauses

Use the notation and exact rank budget in [A101's four-support theorem](four-supports-c2-closure-agent101.md). The encoder [fixed_u_sat_d3_agent3.py](../sims/fixed_u_sat_d3_agent3.py) keeps the actual symmetric AA cells, exact histogram thresholds, B-row inequalities, full pair overlaps and shared deficit, at most two restored coordinates, and rank transport with exact cost + deficit =12. Its CNF totalizers are inherited from rank_sat19.py. For each fixed color, ranks descend by H, ties by physical index.

For default mixed rows x,y, every one of their eight mixed entries equals one. Their full overlap is 8+sum_z min(d_xz,d_yz). The physical AA edge xy contributes at least one, so the sum of minima equals one. Consequently (i) two default degrees cannot both be >=2 in the same color; (ii) if both are positive the edge xy has that color, and (iii) if x also selects any different incident cell in that color, the degree at y must be exactly one. Three default rows cannot all have positive degree in one color, since (ii) would force a monochromatic triangle, making all three degrees >=2 and contradicting (i). The code adds all these constraints explicitly.

Rows with identical fixed mixed histograms may be simultaneously permuted in the outer rows and columns, preserving all support, overlap, and literal-cell conditions. Thus full histograms can be lexicographically nonincreasing within each equal-mixed-row class without loss. Rank ties are then broken by the relabeled physical index.

## Initial checked result

Input record 0 (support 640) has 29292 variables, 269028 clauses, SHA256 35c06f6afe4b5c4848cb6c24039183cb6dde38ac5b2399056881e817888553c8. CaDiCaL 2.1.2 returned UNSAT and the repository's unmodified CheckRankLRAT9.lean on Lean 4.36.0-rc2 accepted 334254 LRAT actions; check_sound has only propext, Classical.choice and Quot.sound. This excludes the one literal completion under the analytic bridge, not an entire support. A complete prefix claim requires every one of the 501 retained inputs to be accepted. The ongoing batch is not evidence for uncompleted cases. Original-count and whole-support minimum remain unchanged.
