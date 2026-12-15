# Nine-site completion: simultaneous opposite-copy connector expansion

**Status (2026-12-15): author-level complete nine-site exclusion, conditional on the graph reductions; local exact rational checks completed, independent graph review and full remote certificate replay pending.** This is a new bounded-connectivity advance, not a proof of the unrestricted Zhan conjecture and not an increment to the original-problem solution count.

## Result

Let (P) be a globally longest path and (C) a globally longest cycle of a finite simple (k)-vertex-connected graph. In the existing reduction, a counterexample has (t=|V(P)\cap V(C)|<k), (c\ge 2t+2), and the signed augmented red circuit and blue circuit on the common sites both have weight (c). All **1,219** dihedral cyclic orders of the blue sites (red order (012345678)), with nine closing-track placements each, are now excluded by the combined author-level argument. Thus (t=9<k) is excluded, and together with the prior (t\le8) results this supplies a conditional author-level proof for (k=10).

## Graph mechanism

See [minimal connector expansion](minimal-connector-expansion-agent101.md) for the full graph argument and [component capacities](nine-site-coordinate-capacity-agent101.md) for the supplementary cuts. The essential advance is not another finite weight search.

1. Delete the common sites and contract each occupied actual ordinary track interior, and each actual real tail of the signed closing track separately. The resulting quotient remains connected. Paths lift by joining entrance and exit vertices inside each bin.
2. If a heavy doubled group exists, take a globally shortest quotient path between any opposite occupied copies of a doubled group. It necessarily visits both singleton colors, by the prior parallel-copy separation. It cannot visit both copies of a different double: the subpath between those would be strictly shorter. It also cannot use another real tail of the source red closing track internally. The unit case is treated separately.
3. Record successive occupied singleton bins; the intervening disjoint connectors have simultaneous avoiding copies of all other doubles. Split the two source copies and visited singleton tracks at the connector endpoints. In any intermediate bin, enumerate equal entry/exit or either strict order. Keep the signed middle segment of the closing track, even when both real tails are visited. Each simple cycle of this expanded site graph lifts to a simple augmented cycle of the original graph. Thus its affine weight is at most (c). Replace each nonempty connector by length one, a necessary relaxation. All prefix expansions give necessary inequalities too.
4. Enumerate source doubles, real tail choices, singleton-bin sequences and their entry/exit orders. Close a branch only by a rational Farkas contradiction of necessary rows. For the all-unit case, use the conditional singleton connector graph and spanning-tree disjunction, site capacity cuts and masked switch certificates. The earlier paired expansion uses a minimum-sum pair of first-hit connectors from opposite source copies, allowing simultaneous avoiding copies for the same minimality reason.

No upper bound on the circumference, individual track weights, or path-cycle detour gap is imposed. The LP solver proposes dual supports, but a rejection is accepted only if exact rational nonnegative multipliers give zero coefficient vector and strictly negative right side. Limits or unverified numerical infeasibility cannot close a branch.

## Exhaustive placement partition

Prior structural stage: **9,903 / 10,971** placements excluded. Prior exact coordinate replay [49436133920](https://github.com/FlareZ123/sniper/actions/runs/49436133920), revision `c6dfd348e3782d8309836e3b72dec6d85099f1e4`, excludes another **941 / 1,068** residual placements; it had skipped 14 hard order orbits (126 placements) and failed one other placement. The exact prior artifact (16831188606) was recovered and its residual identifiers compared with the completed local checks.

The following partition is disjoint and covers exactly those **127** residual placements. “All” means each of 01, 08, 12, 23, 34, 45, 56, 67, 78.

| Mechanism | Blue order | Closing-track placements |
|---|---|---|
| Projected conditional connectors | 012436587 | All (9) |
| Projected conditional connectors | 012437856 | 08 (1) |
| Minimum paired expansion | 012678345 | All (9) |
| Minimum paired expansion | 013546872 | All (9) |
| Minimum paired expansion | 013547682 | All (9) |
| Minimum paired expansion | 014357682 | All (9) |
| Minimum paired expansion | 017856342 | All (9) |
| Globally shortest opposite-copy chain | 012786453 | All (9) |
| Globally shortest opposite-copy chain | 012786534 | All (9) |
| Globally shortest opposite-copy chain | 012867453 | All (9) |
| Globally shortest opposite-copy chain | 013246587 | All (9) |
| Globally shortest opposite-copy chain | 013247856 | All (9) |
| Globally shortest opposite-copy chain | 013247865 | All (9) |
| Globally shortest opposite-copy chain | 013248756 | All (9) |
| Globally shortest opposite-copy chain | 013256487 | All (9) |

Local outcomes: projected **10/10**, paired **45/45**, shortest-chain **72/72**. Exact set union: 127/127, no overlaps or omitted placement. Several whole-orbit local shortest-chain jobs reached a process limit; their unfinished placements were run separately and each closed. A process timeout itself was never treated as proof.

Combined: (9903+941+10+45+72=10971=1219\cdot9). The computed nine-site frontier is empty at the author level.

## Reproducible proof code and review

The local discovery prototypes checked the exact Farkas combinations as they were accepted; they did not save a single consolidated certificate ledger. The repository code retains literal exact discovery/replay:

- [projected_frontier101.py](../sims/projected_frontier101.py), push revision [799e3c0](https://github.com/FlareZ123/sniper/commit/799e3c0f34afca516de76049b38b80a4f749f374), [CI 49454901362](https://github.com/FlareZ123/sniper/actions/runs/49454901362).
- [paired_double101.py](../sims/paired_double101.py), push revision [8b6f3ac](https://github.com/FlareZ123/sniper/commit/8b6f3acbcdccd12be455d2d0153404da468dc339), [CI 49455990244](https://github.com/FlareZ123/sniper/actions/runs/49455990244).
- [shortest_opposite_copy101.py](../sims/shortest_opposite_copy101.py), push revision [62fd894](https://github.com/FlareZ123/sniper/commit/62fd894180c57ac107c14018b5067cf8049325fc), [CI 49456678709](https://github.com/FlareZ123/sniper/actions/runs/49456678709).

Each run uses its immutable push revision, discovers exact certificates and then replays them without asking a numerical solver to establish infeasibility. The original broad projected and paired jobs overlap; the disjoint partition above, not the sum of their raw gains, is the appropriate coverage test. **Remote projected replay passed:** run 49454901362 (head 799e3c0f34afca516de76049b38b80a4f749f374, job 152237331022) completed at 03:59:46Z. Its exact solver-free certificate/branch replay closed 24 of 127 residual placements, including all ten assigned above. The extra 14 are overlapping closures, not additions to the disjoint total. Its independent projected-stage cumulative total is 10,868/10,971. Artifact 16840813708 (SHA256 13da1ee39b0d271ddb8c2135c3981f89865aadd18de6a7da835711b3b42ca040) retains the regenerated certificate ledger and shard logs. Full combined remote replay is still pending. Review the graph lifting, shortest-path minimality and exhaustive branch enumeration separately; the local result is not independent verification.

## Next frontier

Ten-site exact structural enumeration has 9,468 orders, 94,680 placements, and 86,675 exclusions; 8,005 placements remain in 1,041 order types. [Common-run compression](common-run-compression-agent101.md) gives parameterized finite templates without fixing (t), and excludes two-singleton-per-color configurations and three-singleton configurations with a trivial common block at arbitrary size. It also gives a mass inequality forcing doubled excess at least (s+1) if the singleton edges form one alternating ring. The targeted follow-up [boundary-clique and hypertree reduction](boundary-clique-and-hypertree-agent101.md) adds 97 disjoint ten-site exclusions, leaving 7,908 placements in 1,025 types, and supplies a finite simultaneous connector expansion for arbitrary site counts. Continue those genuinely uniform methods rather than restarting the completed nine-site census.
