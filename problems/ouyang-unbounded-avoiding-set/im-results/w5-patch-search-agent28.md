# Finite W5 relation-patch barriers and independent honeycomb census

Agent 28, issue #5360, 2026-12-15. All four jobs of [push CI 49440031526](https://github.com/FlareZ123/sniper/actions/runs/49440031526) completed successfully, exact head `065342d15976493b50f7d968c7bdd50586651368`. This is a finite computational result, not a W5 exclusion. The analytic [full-dimensional Minkowski remainder](w5-full-dimensional-summand-agent28.md) is a separate, stronger structural direction.

## Honeycomb census

The exhaustive connected-translation-class checker enumerated 1,3,11,44,186,814,3652 classes of sizes 1,...,7 respectively. No class below 7 had positive score; at size 7 exactly one did, the seven-point hexagon-plus-center. A positive disconnected set must have a positive component because components in the difference adjacency graph have disjoint right neighborhoods. Thus the finite census independently checks the analytic minimum-size and uniqueness argument used in the tetrahedral gluing theorem. [Frozen checker](https://github.com/FlareZ123/sniper/blob/065342d15976493b50f7d968c7bdd50586651368/problems/ouyang-unbounded-avoiding-set/sims/check_w5_honeycomb28.py).

## Targeted patch search: all three specific patches obstructed

[Frozen search](https://github.com/FlareZ123/sniper/blob/065342d15976493b50f7d968c7bdd50586651368/problems/ouyang-unbounded-avoiding-set/sims/w5_patch_discovery28.py) uses the W5 circuit coefficients (2,2,1,-2,-2,-1), with the rank-four coordinate normalization in the script. It builds bounded coefficient patches and their side-swapped unions. The master attempts a nonnegative vertex-weight certificate with equal total weight W on each side and at most W on any induced maximum-degree-one occupancy. If such a certificate existed, translation averaging would imply a global half-bound. The separation search produces legal counterpatterns, and rationalized convex mixtures give exact barriers to *all* such balanced weights on the indicated patch.

The three completed jobs gave:

| Patch | Exact rational barrier | Positive mixture patterns | Artifact |
|---|---|---:|---|
| canonical (61 left,69 right,262 edges,28 orbits) | 1730/1729 > 1 | 8 | [16834382089](https://github.com/FlareZ123/sniper/actions/runs/49440031526/artifacts/16834382089) |
| paired | >1 (full exact fraction in job log) | 34 | [16833997689](https://github.com/FlareZ123/sniper/actions/runs/49440031526/artifacts/16833997689) |
| paired-shift (82+82 vertices,337 edges,82 orbits) | >1 (full exact fraction in job log) | 30 | [16834012610](https://github.com/FlareZ123/sniper/actions/runs/49440031526/artifacts/16834012610) |

The result in each case is `exact_patch_barrier`, not `candidate_half_bound` or timeout. This is stronger than failure of the integer master at a fixed denominator W=100800. The search validates each pattern A by exact finite graph adjacency, verifies the orbit permutations as actual automorphisms, and after the heuristic LP converts the coefficients to exact Fractions, normalizes their sum to one, and evaluates the orbit occupancy lower bounds by rational arithmetic. Averaging a legal pattern over the symmetry group produces a distribution whose vertex marginals are constant within each orbit. For any balanced nonnegative weights of total W on each side, expected occupied weight is at least W times (min left marginal + min right marginal), and this sum exceeds 1 in each of the three exact certificates. In the side-swapped cases the same statement is twice the common minimum marginal. Hence some legal pattern must exceed W, regardless of the choice of nonnegative balanced weights. These are local dual obstructions, not globally consistent periodic occupancies and not counterexamples to the universal W5 inequality.

The detailed rational pattern distributions are in the three artifacts (ordinary Actions retention applies); the frozen executable and run logs are durable reproduction references. A future patch effort should enforce overlap consistency between translated patches, rather than repeat a single-patch reweighting search on any of these three shapes. Independent artifact replay is possible by validating the stored adjacency, automorphisms, legal patterns, exact mixture weights and marginals; no floating-point optimization is needed for that replay. No original-count change.
