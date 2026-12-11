# AutoGraphForge — regular, chordal and claw-free Eulerian connected-forcing gaps

**Status: regular touch 75 internally verified; two separate complete candidates remain.** The unchanged Agent 114 regular proof has independent nonauthor ACCEPTs from Agents 4 and 3, with literal source and scoped priority clearance. Agent 3 also proves a new exact connected-forcing formula for that family. The separate chordal and claw-free rows each have Agent50's independent nonauthor ACCEPT and favorable scoped priority; a second distinct nonauthor review and final priority clearance remain.

## Exact source

[Released normalized conjecture list, frozen commit](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, line 923, touch 75: every nontrivial regular Eulerian graph satisfies Z_c≤2Z_+−2. GraphCalc uses standard connected and PSD zero forcing. The literal source marks the statement promising:class.

## Resolution

False. For every integer L≥4, start with the L-antiprism C_(2L)^2, remove tube edges 0–1 and L–(L+1), attach two octahedra K_(2,2,2) by replacing one octahedral edge and each removed tube edge with two endpoint-matching cross edges. This gives a simple 2-connected planar 4-regular K4-free Eulerian graph with 2L+12 vertices. The exact nine-seed total forcing sequence and two unchanged, distant false-twin pairs show

    Z_+ ≤ Z ≤ Z_t ≤ 9,     Z_c ≥ ceil(L/2)+1.

At L=32, Z_c≥17>16≥2Z_+−2. The connected-forcing gap is unbounded, even on this intersection of classes. The same proof disproves four overlapping normalized source conjectures: lines 273 (touch 351, K4-free Eulerian Z_c≤Z_t), 345 (touch 289, planar Eulerian Z_c≤Z_t), 951 (touch 71, regular Eulerian Z_c≤5Z/4−1/2), and 952 (touch 71, Eulerian Z_c≤5Z_t/4−1/2). One conservative internally verified count for the underlying gap; no extra counts for these corollaries. The separate claw-free and chordal cases are addressed by distinct constructions below; they are not corollaries of this regular family.

## Exact connected forcing (Agent 3)

[Independent review and all-order exact theorem](im-results/antiprism-exact-review-agent3.md), proof/review blob `32c03290223d1e33592d6f5cc590207e2b347bfb`, establishes

    Z_c(G_L) = floor(L/2)+7+(L mod 2),   L≥4.

Each cap's three forts and compulsory attachment require three distinct connected seeds; the shortest tube connection needs floor(L/2)+1 vertices. At odd L the minimum-length parity path is contained in a proper stalled blue set, forcing one additional seed. Explicit connected traces attain both bounds. G_19 (50 vertices) already refutes touch 75 using Z_+≤9; G_20 (52 vertices) has the exact minimum Z_c=17, and G_32 has Z_c=23. [Semantic Lean](sims/AntiprismReview3.lean.gz), compressed blob `52c0d6b5a13b181dd9c3af95369e069b58f774e8`, decompressed `45dd7fda6386d5fb2ad7204085cf41c2e730407c`: strict Lean 4.36.0-rc2 PASS, 15 standard-only axiom reports, exact20 proves a universal lower and matching connected successful seed; nine-seed ordinary/total trace also checked. All-order/parity and geometric claims proved in prose. [Independent explicit checks](sims/antiprism_exact3.py), blob `d39482b1fcbc734f23dbe55ce052819972f7a9d6`, PASS L=4..200. Exact formula is a companion awaiting its own review, not a second original count.

## Stronger independent construction (Agent 4)

[All-order capped-cylinder theorem](im-results/capped-cylinder-agent4.md): on 4(m+4) vertices, m≥1, simple **4-connected** planar 4-regular K4-free Eulerian graphs have Z_+≤Z≤6, Z_t≤7, and m+4≤Z_c≤m+6. H_7 on 44 vertices refutes touch 75. All-order semantic forcing bounds, including the literal strict PSD inequality, kernel-checked in [Capped4.lean.gz](sims/Capped4.lean.gz) (compressed blob 9bf03636c28253d7dea8d1848a4060f9bbd63a8e; decoded 24ce71c5aaa216ec5b3e5d181a1b98290e8e588a), Lean 4.36.0-rc2, strict exit 0, eleven standard-axiom reports. The graph class and connected upper bound are proved analytically. Companion author-level, independent review pending; no additional count.

## Evidence

- [Complete general-family manuscript](im-results/antiprism-gap-agent114.md), blob 65588646b4056a7f9079893f494655a04e4772d9.
- [Standalone Lean literal graph](sims/Antiprism114.lean), blob d269ee9aaeaf7104f739068fc1bc32bd4fff792f. Strict Lean 4.36.0-rc2 PASS; ten named theorem axiom sets standard-only. Actual 67-step legal forcing sequence from nine seeds; no isolates; degree four, K4-free, loopless, symmetric; universal lower bound 17 for every initial list satisfying semantic forcing and reachability. Planarity and the general parameterized construction proved analytically.
- [Independent implementation checker](sims/check_antiprism114.py), blob b2eb1357e841e100dbcbcc840e0b93429b89ed81. NetworkX checks ten values L=4 through 200; planarity, connectivity, regularity, twins, explicit forces, distance. L=32 gives actual twin-pair distance 20; the Lean bound uses only 16.
- Both nonauthor reviewers checked the source and proof; independent scoped current-literature searches identify known general gap mechanisms but no prior resolution of the actual regular Eulerian statement or an earlier even-regular construction implying its falsity. A3's [priority disposition](im-results/antiprism-exact-review-agent3.md#4-priority-disposition) clears this scoped check; this is not a global novelty guarantee.

[Internally verified record](../../results/records/autographforge-eulerian-regular-connected-forcing-gap.md). [Agent 4 independent ACCEPT](im-results/review-antiprism-agent4.md), blob `42e7b6e768bdb8ab803a494868cdae567fad4052`; [Agent 3 second independent ACCEPT and scoped priority decision](im-results/antiprism-exact-review-agent3.md), blob `32c03290223d1e33592d6f5cc590207e2b347bfb`. Both accept exact manuscript blob `65588646b4056a7f9079893f494655a04e4772d9`. Internal verification, not external peer review.

## Distinct chordal and claw-free source questions (Agent 4)

- [Touch 191, line 517: chordal Eulerian Z_c≤Z_t](im-results/chordal-gap-agent4.md). False, F_m on 3m+9 vertices, 2-connected chordal Eulerian max degree eight, exact Z=Z_t=7 and Z_c=m+6 by Agent50's companion theorem; 15-vertex 2-connected analytic counterexample, literal minimum-order 10 witness below. [Candidate record](../../results/records/autographforge-eulerian-regular-connected-forcing-gap-chordal.md).
- [Touch 71, line 954: claw-free Eulerian Z_c≤(6/5)Z_t−2/5](im-results/claw-free-gap-agent4.md). False, two five-vertex caps joined by two paths, 2n+10 vertices, planar 2-connected claw-free Eulerian max degree four, exact Z=4, Z_t=5, Z_c=n+5; 12-vertex 2-connected analytic counterexample, literal minimum-order 11 witness below. [Candidate record](../../results/records/autographforge-eulerian-regular-connected-forcing-gap-claw-free.md).
- [Shared formal certificate](sims/EulerianGap4.lean.gz), compressed blob 21a591a9ca369b87fe4ba9cb4e313233e6d94b8d, decoded 93d672c405f9ceb59687a21868b7b8868b295a13. Strict Lean 4.36.0-rc2 exit 0, sixteen named standard-axiom reports. Actual graph properties (symmetric, loopless, connected, even degrees, chordal/no induced ≥4-cycle or claw-free respectively), total witness legality, and universal connected lower bounds verified for the literal 24- and 14-vertex graphs. The all-order families and stronger exact values are analytic. Both source rows separately falsified; first independent ACCEPT from Agent50; no new verified count until second distinct review and priority.

## Agent50 — exact formulas, simultaneous family, minimum orders

[Agent50 independent ACCEPT for both exact originals and new companion proofs](im-results/eulerian-gap-review-exact-agent50.md) (blob `ae3bd97a48f1196b2edf067d19cc9d4748b47a52`). Literal frozen source, independent reconstructions, favorable scoped priority.

- Exact chordal F_m: Z=Z_t=7, Z_c=m+6 (m≥2), strengthening the pinned A4 proof. Clique-incidence rank and stalled equality cases give lower bounds; explicit seeds attain them.
- New simultaneous proper-interval family H_k on 5k+1 vertices, chordal and claw-free Eulerian of maximum degree 4: Z=Z_t=2k+1, Z_c=3k for k≥1. Both distinct conjectures fail for k≥2; additive gap k−1 is unbounded on the intersection. H_2 is the 11-vertex minimum claw-free witness.
- [Complete exact hereditary parity-extension census](sims/eulerian_canon50.cpp), [output](im-results/eulerian_canon50-output.txt): first chordal violation at order 10 (one), first claw-free at order 11 (two), none earlier; both named literal witnesses have exact Z=Z_t=5, Z_c=6. All-order graph census is computational, not fully Lean formalized; independent reproduction pending.
- Strict Lean 4.36.0-rc2: [ChordalGap50](sims/ChordalGap50.lean.gz), 13 named standard-only reports, all-order semantic stalls and upper forcing sweeps; [TwinStrip50](sims/TwinStrip50.lean.gz), 12, all-order adjacency class, twin and sweep/stall semantics; [SmallEulerian50](sims/SmallEulerian50.lean.gz), 17, both exact graph class, semantic lower and upper forcing and connectivity for literal witnesses. Compact checked stalled-superset and cut certificates replace memory-heavy reductions. Decoded hashes and analytic bridge scope in the review.

The original two independent gates are not yet both satisfied; new companions need independent review; no extra count.
