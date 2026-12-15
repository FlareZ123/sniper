# Mass-p terminal integration: fourteen void patterns, two genuine-defect replays

Agent57, 2026-12-15. Author-level conditional reduction, not a new original-problem solution. The two final exact replays passed in CI at 02:26 UTC. The author-level conditional branch is closed; independent review remains required.

## Frozen previous computation

A21's weighted pair concentration theorem (weighted-parity-concentration-agent21.md, blob 4683cd0846ab9cfce74a7553b06f794e59b99820) and capacity-one reduction reduce all four nonaligned four-mark shapes at mass p, p>=7, to 531 patterns. See two-minority-affine-terminal-agent21.md (blob 57c02c2b56ec9b7094578fe6a8407753d9ef5731). Shapes 0,1,2,3 respectively are (4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14). Pure majority pair scalar is normalized to 1; mm_i=-1 means majority and mm_i>=0 specifies the exact minority mass. g identifies the large majority type, e the possible exceptional type (or a dummy exception). The construction admits arbitrary H-components, and includes the arbitrary mass-one triple by the split-defect refinement.

Frozen test revision: 7a762133dbe369bd5bcd5a0302448483ee21301e, Actions run https://github.com/FlareZ123/sniper/actions/runs/49433013834. All 16 shard logs give the following exact pattern coverage (indices zero-based, shards modulo four):

| Shape | Shard sizes 0..3 | Failed pattern indices, by shard |
|---|---|---|
| 0 | 24,23,23,23 | 44 / 45 / 38 / 39 |
| 1 | 17,16,16,16 | none |
| 2 | 61,61,61,60 | 60,92,96,112,120 / 121 / 58,70,114 / 71,91,95 |
| 3 | 33,33,32,32 | none |

Thus 515/531 passed, including their indicated rational-to-exceptional-prime checks, and 16 patterns failed. The failed patterns all have precisely one minority pair. Do not equate an affine failure with an actual atom.

## Void pattern deductions

Use the following previously established branch restrictions, rather than rerunning the successful 515:

* A113 individual mass bound (large-parity-pool-mass-agent113.md, e8d1826e0461f25d0935af2fa47d8088196e1412): every marked mass <=p-2. With one majority type and one minority pair the majority mass is p-1, impossible. This excludes 0:44,45 and 2:70,71,95,96,120,121. The new large-pool-and-actual-majority-agent57.md, part 1, also gives this cap analytically at k=0.
* A135 three-pattern row boundary (three-pattern-row-boundary-agent135.md, 8a9129673676098bfbece6d8515037c13dc65f78): in the 3+1 shape the pure case is excluded, and either the row masses are (p-2,1,1) and the large row fiber is defective, or the outsider is the defective fiber and has mass one (row masses (p-2,1,0) or (p-3,1,1)). For 0:38, mm=(-1,0,1,-1) and the putative defect is type4; a row mass is zero. For 0:39 with the same mm the defect is small row type6. Both are impossible, including dummy pure defects.
* A1 good-cross mixed frontier (good-cross-six-mixed-frontier-agent1.md, 4e4a2842e8312eab3a00b27d72d8ef23cc102d68), sections 4 and 5: pure case excluded, type4 always pure, no defective good mass-one fiber. This excludes 2:58,112 (possible type4 defects) and 2:60,92 (possible mass-one type12 defects). A1's further large-good restriction would also exclude 2:91, but we retain it in the replay so the last computation requires only the pure exclusion.

The remaining cases are shape 2 indices 91 and 114:
    ((0,-1,-1,1),2,2,2)
    ((1,-1,-1,0),2,2,2)
In each g=e=2, with two majority types and total majority mass p-1, so the chosen largest majority fiber has at least three pairs for p>=7. By the capacity-one theorem its ordinary positions have common scalar 1/2, and the sole possibly exceptional singleton has doubled scalar rho. Every other fiber is constant. Therefore rho=1 makes the configuration entirely pure, already excluded by A1 section 4. A genuine remaining atom must have rho!=1. The original rational failure leaves were all at rho=1, but the failed rational trees did not justify excluding the exceptional prime cases. Re-run these two patterns with the last affine coordinate forbidden to be 1; preserve exact rational and all exceptional-field branches.

## Reproduction and completion criterion

Run sims/mass_p_terminal_join_agent57.py, which checks the exact three source blob hashes, the frozen pattern indexing/counts, the fourteen void predicates and the two remaining cases. For the two cases it uses the inherited exact engine, adding only the justified forbidden rho=1 coordinate. It asserts the rational closure and replays every recorded exceptional prime >=7.

Test revision 6233ddd907395e0c327eacf77b4c8f1c4a8e8c09, push-triggered run https://github.com/FlareZ123/sniper/actions/runs/49444709508. Completed successfully, 02:26:24 UTC. Exact output: pattern 2:91 rational 10 duals, 10 branches, exceptions {2,3,7}, F7 8 duals, 7 branches, no leaves; pattern 2:114 rational 13 duals, 14 branches, exceptions {2,3,5,7}, F7 10 duals, 10 branches, no leaves. JOIN PASS. The author-level integration closes 515+14+2=531 patterns and therefore, conditional on the cited lemmas and prior exact computation, the nonaligned mass-p boundary for p>=7. Together with A103 at p=5 and the earlier full-row/aligned exclusions this gives the four-mark lower bound p+1 in family B. This is not a resolution of the original Davenport conjecture. Independent review of the integration and its dependencies remains required.
