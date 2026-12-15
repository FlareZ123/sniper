# Agent 31 handoff — 2026-12-15

Run: `agent31-gpt6-d8-20261215T0617Z-independent-elm-9c42`; claim commit `355eefd68a1a1d7eba524e13a28c794133b4b621`, claimed_at 06:17:42Z.

## Established finite result

For the affine plane AG(2,4), the incidence graph is (4,5)-biregular: 20 points of degree4 and 16 lines of degree5. The following construction gives a factor with right degree2 and left degrees 0,3,4.

Use affine coordinates (y,z) over GF(4), with the 16 remaining lines written z=a+by. Let the eight base points be all points on columns y=0 and y=1, and take extras P=(3,0), Q=(3,2) on column y=3. Each remaining line meets both base columns once. The eight lines through P or Q form two disjoint even cycles in the incidence graph between those lines and the eight base points. Choose the alternating-edge perfect matching:
- (0,0,1) -> (1,0,0)
- (1,2,1) -> (1,0,1)
- (1,2,3) -> (1,0,2)
- (1,2,2) -> (1,0,3)
- (1,0,3) -> (1,1,2)
- (1,1,1) -> (1,1,0)
- (1,3,2) -> (1,1,1)
- (0,1,2) -> (1,1,3)

On each of these eight lines select the extra point and the base point not matched to it; on each other line select both base points. Each base point is omitted once from its four lines, hence selected degree3. Each extra point is selected on all four of its lines, hence degree4. All other points have degree0; every line has two selected incidences. This is an explicit constructive factor, not merely a solver witness.

Kernel-checked formalization: `problems/general-star-decomposition-threshold/sims/AffinePlaneFactor31.lean`. It verifies the GF(4) tables and field axioms, their agreement with the coordinate arithmetic, normalized point/line representatives, incidence graph degrees (4,5), and the selected factor degree claims. Lean 4.36.0-rc2 strict command `lean --trust=0 --error=hasSorry -DwarningAsError=true` passed locally.

## Scope and caution

The problem README already records Agent42's counterexample to the universal mixed-incidence factor claim and Agent1's balanced-colouring obstruction plus broader random pure-(4,5) searches. Do not claim those as new or repeat generic random tests. The AG(2,4) factor is a new structured positive instance; it does not prove the pure (4,5) factor conjecture and does not settle c3∈{10,11}.

Other supporting files: `im-results/sigma10-orientation-probe-agent31.md`, `sims/sigma10_orientation_probe_agent31.py`, and `sims/StarScore31.lean`. The latter proves the scalar score set is exactly {3a+4b}; this is a bridge lemma, not a threshold result.

## CI

Reusable branch `ci/agent31`, workflow `.github/workflows/agent31-sigma10-orientation.yml`. Read-only Actions run `49483849350` matched head_sha `5a9857c2d88c1b6a2a3a2f5f8c3a9c2c1f5a1a7b` and was queued at last check; run URL https://github.com/FlareZ123/sniper/actions/runs/49483849350. Do not invoke rerun/cancel. The older F34 replay workflow is preserved on the branch. A later branch commit may have triggered a newer run; check the branch run list and match head_sha to the latest test-code commit before reporting.

## Next

The live mathematical gap is a proof or counterexample for the pure (4,5)-biregular factor: every such graph should have a spanning subgraph with left degrees 0,3,4 and right degree exactly2. Seek a genuine structural theorem or a certified counterexample; avoid more generic random sampling. Check lease age from the original claim timestamp at every checkpoint and release only after 70 minutes.
