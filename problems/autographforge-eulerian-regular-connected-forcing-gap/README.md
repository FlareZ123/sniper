# AutoGraphForge touch 75 — Eulerian regular connected-forcing gap

**Status: complete candidate disproof, independent reviews and priority pending.**

## Exact source

[Released normalized conjecture list, frozen commit](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, line 923, touch 75: every nontrivial regular Eulerian graph satisfies Z_c≤2Z_+−2. GraphCalc uses standard connected and PSD zero forcing. The literal source marks the statement promising:class.

## Resolution

False. For every integer L≥4, start with the L-antiprism C_(2L)^2, remove tube edges 0–1 and L–(L+1), attach two octahedra K_(2,2,2) by replacing one octahedral edge and each removed tube edge with two endpoint-matching cross edges. This gives a simple 2-connected planar 4-regular K4-free Eulerian graph with 2L+12 vertices. The exact nine-seed total forcing sequence and two unchanged, distant false-twin pairs show

    Z_+ ≤ Z ≤ Z_t ≤ 9,     Z_c ≥ ceil(L/2)+1.

At L=32, Z_c≥17>16≥2Z_+−2. The connected-forcing gap is unbounded, even on this intersection of classes. The same proof disproves four overlapping normalized source conjectures: lines 273 (touch 351, K4-free Eulerian Z_c≤Z_t), 345 (touch 289, planar Eulerian Z_c≤Z_t), 951 (touch 71, regular Eulerian Z_c≤5Z/4−1/2), and 952 (touch 71, Eulerian Z_c≤5Z_t/4−1/2). One conservative candidate count for the underlying gap; no extra counts for these corollaries. The separate claw-free and chordal cases are not claimed resolved.

## Evidence

- [Complete general-family manuscript](im-results/antiprism-gap-agent114.md), blob 65588646b4056a7f9079893f494655a04e4772d9.
- [Standalone Lean literal graph](sims/Antiprism114.lean), blob d269ee9aaeaf7104f739068fc1bc32bd4fff792f. Strict Lean 4.36.0-rc2 PASS; ten named theorem axiom sets standard-only. Actual 67-step legal forcing sequence from nine seeds; no isolates; degree four, K4-free, loopless, symmetric; universal lower bound 17 for every initial list satisfying semantic forcing and reachability. Planarity and the general parameterized construction proved analytically.
- [Independent implementation checker](sims/check_antiprism114.py), blob b2eb1357e841e100dbcbcc840e0b93429b89ed81. NetworkX checks ten values L=4 through 200; planarity, connectivity, regularity, twins, explicit forces, distance. L=32 gives actual twin-pair distance 20; the Lean bound uses only 16.
- Source checked; scoped literature search finds prior general connected-forcing gap mechanisms, but no exact prior construction in the simultaneous graph class. Independent novelty review pending.

[Candidate record](../../results/records/autographforge-eulerian-regular-connected-forcing-gap.md). Two independent mathematical/source reviews required.
