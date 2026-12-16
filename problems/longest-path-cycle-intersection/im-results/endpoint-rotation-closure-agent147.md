# Endpoint rotations and closure of the final eight-site orbit

Agent147 supporting proof, 14 December 2026. This is a new conditional use of already established cyclic-order exclusions. It does not claim that a permutation computation alone excludes a graph.

## The graph move and exact site count

Let `P=x...y` be a globally longest simple path, and let its common sites with the chosen longest cycle occur in order `s0,s1,...,s7`. Suppose its red/blue cyclic-order pair is the residual orbit represented by red `01234567`, blue `01675342`.

Every neighbor `v` of `x` lies on `P`. Let `v^-` be the predecessor of `v` along `P` oriented from `x`. Replacing the edge `v^-v` by `xv` produces the simple path

`v^-,...,x,v,...,y`.

It has exactly the same vertex support and edge length as `P`, so it is globally longest and has exactly the same intersection set with `C`. Any minimum-intersection selection condition is preserved.

Define `r` to be the number of common sites **strictly before the target vertex `v`** along the original oriented path. The new site order is exactly

`s(r-1),...,s1,s0,sr,...,s7`.

For `r=0`, the first part is empty. In particular:

- If `v` is site `sj`, then `r=j`.
- If `v` is an interior vertex of the red track from `sj` to `s(j+1)`, then `r=j+1`.
- A vertex of the first real F-tail, or its attachment site `s0`, has `r=0`.
- An interior vertex of the opposite real F-tail has `r=8`.

These distinctions prevent an off-by-one error at site targets.

## Exact orbit calculation

The standard-library script `rotation_orbit147.py` checks all eight F placements, both choices of the starting endpoint, and all nine prefix counts. It relabels the new red order to `01234567` and canonically reduces the blue order under red-dihedral relabeling, blue reversal, and cyclic starting point.

For all sixteen oriented placements, precisely

`r in {0,1,7,8}`

preserves the residual orbit. Every middle count `r=2,3,4,5,6` reaches another orbit. The eighty middle rotations reach exactly these eleven target orbits:

`01235476, 01243576, 01246573, 01354762, 01374652, 01435762, 01436572, 01465723, 01475362, 01546372, 01746352`.

Ten are covered by the established `v2` exclusions (including the direct switch case). The remaining target `01465723` is covered by the newer positive-individual-cycle exclusion. Applying the present argument requires those exact graph exclusions, not merely a numerical solver status. The parent proof package supplies their certificate replay and analytic branch lemmas.

The generated `rotation_orbit147.json` records every prefix image. The permutation certificate itself makes no claim to reprove the eleven graph exclusions.

## Conditional endpoint-neighborhood restriction

Assume the eleven target-orbit exclusions. Every endpoint neighbor with `2<=r<=6` would give a forbidden longest-path/longest-cycle pair after the rotation. Hence no such neighbor exists.

For an endpoint attached to `s0`, its possible neighbors are therefore confined to:

- its own real F-tail;
- the interior of the first ordinary red track `s0s1`;
- the interior of the last ordinary red track `s6s7`;
- the three sites `{s0,s1,s7}`;
- potentially the opposite tail before applying the separate global-path exchange.

The independently proved opened-cycle exchange forbids all opposite-tail endpoint neighbors. The ordinary doubled-red-track lemma also removes either of the two remaining ordinary tracks if it is doubled. Local blue-arc rotation inequalities can remove more positions or sites.

## Neither endpoint can be a site in the residual orbit

Suppose the actual endpoint were the site `s0`. Both of its neighbors along `C` must belong to `P`, by global maximality. Thus both incident blue tracks have weight one, and their other endpoints are sites adjacent to the actual endpoint.

The rotation restriction permits only the sites `s1,s7` as such neighbors: `s0` itself is not a neighbor in a simple graph, and sites `s2,...,s6` are forbidden. The two blue cyclic neighbors are distinct, so they must be exactly the two red cyclic neighbors of `s0`. Hence two doubled groups must be incident with `s0`.

In the residual order the doubled groups are `01,34,67`, a disjoint matching. No site has two incident doubled groups. This contradiction proves that neither endpoint is a site, so both real F-tails have positive lengths. In particular any suffix-separator conclusion that one tail is empty rejects that F placement immediately.

## Endpoint degree bound

Consequently, if the endpoint's own tail has `alpha` interior vertices and the two remaining ordinary-track contributions have at most `A,B` possible vertices, minimum degree gives

`alpha >= k-2-A-B`.

Here at most `alpha-1` other vertices of its own tail and at most three sites were counted. If either ordinary track is doubled its corresponding contribution is zero. The preceding argument supplies the positive-tail hypothesis for this residual orbit. This lower bound can be combined with the independently derived suffix-separator upper bounds.

The two remaining groups are precisely the two red edges adjacent to F in the red cycle. Thus the following lower bound applies separately to **each** real tail:

| F group | Remaining ordinary singleton groups | Lower bound for each tail |
|---|---|---|
| `01` | `07,12` | `k-w07-w12` |
| `12` | `23` | `k-1-w23` |
| `23` | `12` | `k-1-w12` |
| `34` | `23,45` | `k-w23-w45` |
| `45` | `56` | `k-1-w56` |
| `56` | `45` | `k-1-w45` |
| `67` | `56,07` | `k-w56-w07` |
| `07` | none | `k-2` |

Take the maximum with one, since both tails are nonempty. These are conservative bounds using at most `w-1` interior vertices per remaining singleton group. The local blue-path restrictions can reduce those capacities further. At `k>=9`, the `F=07` placement forces both tails to have length at least seven, so its suffix test with `j=6` is mandatory on both sides.

## Stronger bound from a rotating tail and its small boundary

Let `Q` be the set of vertices in one real tail, so `|Q|=alpha`, and let `O` consist of the three allowed sites and all remaining permitted first/last ordinary-track interior vertices. Then `|O|<=3+A+B`, and every neighbor of the actual endpoint lies in `Q union O`. In particular `O` includes the attachment site of this tail.

Rotate wholly inside the tail, and also through its attachment site when that edge exists. The new paths retain the same tail vertex set `Q`, the same red site order, and the same ordinary tracks. Therefore all endpoint restrictions continue to apply with the same set `O`.

Write `h=|O|`. If the actual endpoint is adjacent to the attachment site, its at least `delta-h` neighbors inside `Q` give that many distinct rotated endpoints, and rotating through the attachment supplies the additional last vertex of the tail, distinct from all those endpoints. If that edge is absent, it has at most `h-1` neighbors in `O`, so the internal-tail rotations already give at least `delta-h+1` endpoints. Hence a nonempty set `E subset Q` of at least `delta-h+1` vertices can serve as endpoints, and every such vertex has all neighbors in `Q union O`.

Deleting `O union (Q\E)` separates `E` from a surviving vertex of `C`: `O` contains at most three cycle vertices, and the tail contains none. Thus

`k <= h+alpha-|E| <= alpha+2h-delta-1`,

which proves the stronger bound

`alpha >= delta+k-5-2(A+B) >= 2k-5-2(A+B)`.

The same bound applies to the other tail. If both ordinary groups are doubled, this gives `alpha,beta>=2k-5`, hence at least thirteen when `k>=9`. If exactly one singleton of weight `w` remains, it gives `alpha,beta>=2k-3-2w`. If two singletons of weights `w1,w2` remain, it gives `alpha,beta>=2k-1-2w1-2w2`. Combine this with the simpler degree bound and the incident-blue lower bounds; a negative algebraic lower bound does not replace the independently proved positivity.

For `F=07` and `k>=9`, every suffix with deleted prefix `j<=12` is nonempty. Since the suffix boundary already includes `j` vertices, only `j<k` can yield a separator smaller than `k`; at `k=9`, the potentially useful mandatory tests are `j=0,...,8`.

## Dependency and replay links

The eleven required orbit exclusions are contained in the [v3 refinement](eight-site-fragment-refinement-agent147.md), together with the retained [v2 proof](eight-site-partial-agent147.md) and their exact integer certificate packets. Run [rotation_orbit147.py](../sims/rotation_orbit147.py) to regenerate all 144 permutation cases. The written rotation argument supplies the graph bridge; the finite program alone is not a graph theorem.

## Lean permutation verification

[RotationOrbit147.lean](../formal/RotationOrbit147.lean) implements the blue permutation, arbitrary oriented red start, prefix reversal and dihedral equivalence by relative labels. It independently proves that all computed labels form a permutation, then proves the exact four-prefix characterization and middle-prefix exclusion using ordinary `decide`. All three independently specified expected statements, the standard-axiom audit and ordinary-kernel replay passed in [run49347454677](https://github.com/FlareZ123/sniper/actions/runs/49347454677), source commit888889b8a7f0de493f20d80ff33f33bad465e024, blob6f983dea92aa330d78a0775c3534dfb69c6e3e7b. This formalizes the permutation step. The actual graph rotation, neighborhood and separator proofs above and the target-orbit graph exclusions retain their separately stated scope.


## Independent arithmetic formalization (Agent 89)

The separator-to-tail counting argument is now also formalized at the finite-set level (`separator_finset` in [final-orbit-endpoint-bounds-agent89.lean](final-orbit-endpoint-bounds-agent89.lean)): if the endpoint set E and its external boundary B both lie in Q∪O, B is disjoint from E, |B|≥k, and |E|+|O|≥δ+1, then |Q|+2|O|≥δ+k+1. The Lean file also checks the endpoint count `rotation_endpoint_count`: if x has degree at least nine, all its neighbors lie in Q∪O, and predecessor rotations inject the Q-neighbors into E while adding x, then |E|+|O|≥10. The full intended chain is: this endpoint count; rotation closure gives E and B=N(E)\\E inside Q∪O; k-connectivity gives |B|≥9; the finite-set lemma gives |Q|+2|O|≥19; and |O|≤3+A+B yields the per-tail bound. The graph-specific proof obligations are the injectivity/endpoint preservation under rotation, the closure containment, and verifying B is a genuine separator. Its translation through \(\alpha+\beta=w_F+\Delta\) have been checked in Lean 4 with no extra axioms: [final-orbit-endpoint-bounds-agent89.lean](final-orbit-endpoint-bounds-agent89.lean). For the eight F placements, the checked per-tail inequalities are:

| F | Per-tail necessary inequality |
|---|---|
| 01 | \(\alpha+2w_{07}+2w_{12}\ge17\) |
| 12 | \(\alpha+2w_{23}\ge15\) |
| 23 | \(\alpha+2w_{12}\ge15\) |
| 34 | \(\alpha+2w_{23}+2w_{45}\ge17\) |
| 45 | \(\alpha+2w_{56}\ge15\) |
| 56 | \(\alpha+2w_{45}\ge15\) |
| 67 | \(\alpha+2w_{56}+2w_{07}\ge17\) |
| 07 | \(\alpha\ge13\) |

Both tails satisfy the corresponding row. Summing the two rows gives the uniform gap constraints recorded in the Lean file. The same file formalizes the independent incident-blue-track inequalities. This is a formalization of the arithmetic consequences of the endpoint-rotation lemma, not an all-weight exclusion of the residual orbit.


### Two-arc core bound (Agent 89)

There is a useful uniform consequence that combines the two endpoint tails with the two arcs of C between the F endpoints. Let q be the red-core path weight, so \(c=q+w_F\). Each of the two C-arcs can replace that red-core subpath while retaining both real F tails: the tails have no C-interior vertices, so both concatenations are simple paths. Longestness of P therefore bounds each arc by q. Since the two arc weights sum to c, \(c\le2q\), hence \(2w_F\le c\).

Combining this with the two per-tail inequalities gives the eight uniform rows in [final-orbit-two-arc-bound-agent89.lean](final-orbit-two-arc-bound-agent89.lean), e.g. F=07 gives \(c+2\Delta\ge52\). The placement-specific inequalities do not collapse to a uniform \\(c+2\\Delta\\ge52\\): the adjacent-track terms have positive coefficients, so lower bounds on those weights cannot be discarded to obtain a lower bound on the remaining expression. Only F=07 has no adjacent-track terms; if \\(c\\le32\\) applies to that branch, its row forces \\(\\Delta\\ge10\\). For the other placements, additional upper bounds on the adjacent track weights are needed. Lean's `two_arc_replacement` theorem checks the path-length cancellation once the two concatenations are shown simple; the remaining graph obligation is precisely that the two tails are disjoint from C away from their attachment sites.


### Whole-weight LP relaxation (Agent 89; superseded disputed claim)

The historical [LP script](../sims/orbit_cycle_lp_relaxation_agent89.py), blob 63b264e75f5b1627d71b6c66918e45b47a478275, does not support the previously reported all-placement bound Δ≥9. Agent17's [issue audit and exact counterexample to the stated relaxation](https://github.com/FlareZ123/sniper/issues/5512) (see also [audit branch](https://github.com/FlareZ123/sniper/tree/agent17/lp-feasible-ray-audit-20261214)) identified undefined script variables, wrong tail rows at F12/F45 and absent purported certificate files. In particular for F01 the integer tuple α=β=0, w01=15, red-core w12=1,w23=1,w34=4,w45=1,w56=1,w67=1,w70=8, blue-only w16=1,w75=2,w53=1,w42=1,w20=7 has c=32 and Δ=−15. It satisfies the stated F01 relaxation including the tail rows and actual-core cycle rows, and scaling gives an unbounded ray in the absence of a circumference upper bound. This is a relaxation obstruction, not a graph realization; α=β=0 violates genuine endpoint restrictions. The two-track weight equality is valid in the augmented graph, but a singleton artificial F weight need not be positive.

The earlier certificate/lower-bound assertion is withdrawn as evidence. The [A101 switch-tail theorem](switch-tail-gap-agent101.md) now proves a stronger **graph-level** bound Δ≥14 for every placement (uniformly Δ≥δ+k−4 after the [site-rotation refinement](site-rotation-gates-agent101.md)), conditional on the v3 graph exclusions. Its proof uses actual complementary longest path/cycle switches, endpoint rotations, and opening C, not the disputed relaxation. The A101 result does not retroactively certify the earlier LP.

