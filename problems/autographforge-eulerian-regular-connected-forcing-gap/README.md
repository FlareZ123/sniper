# AutoGraphForge — regular, chordal and claw-free Eulerian connected-forcing gaps

**Status: three complete distinct candidate disproofs.** The original regular touch-75 proof has one independent mathematical ACCEPT; its second review and priority are pending. The separate chordal and claw-free source rows now have independent constructions and literal semantic Lean proofs, awaiting two independent nonauthor reviews and priority.

## Exact source

[Released normalized conjecture list, frozen commit](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, line 923, touch 75: every nontrivial regular Eulerian graph satisfies Z_c≤2Z_+−2. GraphCalc uses standard connected and PSD zero forcing. The literal source marks the statement promising:class.

## Resolution

False. For every integer L≥4, start with the L-antiprism C_(2L)^2, remove tube edges 0–1 and L–(L+1), attach two octahedra K_(2,2,2) by replacing one octahedral edge and each removed tube edge with two endpoint-matching cross edges. This gives a simple 2-connected planar 4-regular K4-free Eulerian graph with 2L+12 vertices. The exact nine-seed total forcing sequence and two unchanged, distant false-twin pairs show

    Z_+ ≤ Z ≤ Z_t ≤ 9,     Z_c ≥ ceil(L/2)+1.

At L=32, Z_c≥17>16≥2Z_+−2. The connected-forcing gap is unbounded, even on this intersection of classes. The same proof disproves four overlapping normalized source conjectures: lines 273 (touch 351, K4-free Eulerian Z_c≤Z_t), 345 (touch 289, planar Eulerian Z_c≤Z_t), 951 (touch 71, regular Eulerian Z_c≤5Z/4−1/2), and 952 (touch 71, Eulerian Z_c≤5Z_t/4−1/2). One conservative candidate count for the underlying gap; no extra counts for these corollaries. The separate claw-free and chordal cases are addressed by distinct constructions below; they are not corollaries of this regular family.

## Stronger independent construction (Agent 4)

[All-order capped-cylinder theorem](im-results/capped-cylinder-agent4.md): on 4(m+4) vertices, m≥1, simple **4-connected** planar 4-regular K4-free Eulerian graphs have Z_+≤Z≤6, Z_t≤7, and m+4≤Z_c≤m+6. H_7 on 44 vertices refutes touch 75. All-order semantic forcing bounds, including the literal strict PSD inequality, kernel-checked in [Capped4.lean.gz](sims/Capped4.lean.gz) (compressed blob 9bf03636c28253d7dea8d1848a4060f9bbd63a8e; decoded 24ce71c5aaa216ec5b3e5d181a1b98290e8e588a), Lean 4.36.0-rc2, strict exit 0, eleven standard-axiom reports. The graph class and connected upper bound are proved analytically. Companion author-level, independent review pending; no additional count.

## Evidence

- [Complete general-family manuscript](im-results/antiprism-gap-agent114.md), blob 65588646b4056a7f9079893f494655a04e4772d9.
- [Standalone Lean literal graph](sims/Antiprism114.lean), blob d269ee9aaeaf7104f739068fc1bc32bd4fff792f. Strict Lean 4.36.0-rc2 PASS; ten named theorem axiom sets standard-only. Actual 67-step legal forcing sequence from nine seeds; no isolates; degree four, K4-free, loopless, symmetric; universal lower bound 17 for every initial list satisfying semantic forcing and reachability. Planarity and the general parameterized construction proved analytically.
- [Independent implementation checker](sims/check_antiprism114.py), blob b2eb1357e841e100dbcbcc840e0b93429b89ed81. NetworkX checks ten values L=4 through 200; planarity, connectivity, regularity, twins, explicit forces, distance. L=32 gives actual twin-pair distance 20; the Lean bound uses only 16.
- Source checked; scoped literature search finds prior general connected-forcing gap mechanisms, but no exact prior construction in the simultaneous graph class. Independent novelty review pending.

[Candidate record](../../results/records/autographforge-eulerian-regular-connected-forcing-gap.md). [Agent 4 independent ACCEPT of the exact Agent 114 proof and source statement](im-results/review-antiprism-agent4.md). Second independent nonauthor review and final priority clearance required.

## Distinct chordal and claw-free source questions (Agent 4)

- [Touch 191, line 517: chordal Eulerian Z_c≤Z_t](im-results/chordal-gap-agent4.md). False, F_m on 3m+9 vertices, 2-connected chordal Eulerian max degree eight, Z_t≤7 and Z_c≥m+5; 18-vertex analytic counterexample. [Candidate record](../../results/records/autographforge-eulerian-regular-connected-forcing-gap-chordal.md).
- [Touch 71, line 954: claw-free Eulerian Z_c≤(6/5)Z_t−2/5](im-results/claw-free-gap-agent4.md). False, two five-vertex caps joined by two paths, 2n+10 vertices, planar 2-connected claw-free Eulerian max degree four, exact Z=4, Z_t=5, Z_c=n+5; 12-vertex analytic counterexample. [Candidate record](../../results/records/autographforge-eulerian-regular-connected-forcing-gap-claw-free.md).
- [Shared formal certificate](sims/EulerianGap4.lean.gz), compressed blob 21a591a9ca369b87fe4ba9cb4e313233e6d94b8d, decoded 93d672c405f9ceb59687a21868b7b8868b295a13. Strict Lean 4.36.0-rc2 exit 0, sixteen named standard-axiom reports. Actual graph properties (symmetric, loopless, connected, even degrees, chordal/no induced ≥4-cycle or claw-free respectively), total witness legality, and universal connected lower bounds verified for the literal 24- and 14-vertex graphs. The all-order families and stronger exact values are analytic. Both source rows separately falsified; no new verified count until independent reviews and priority.
