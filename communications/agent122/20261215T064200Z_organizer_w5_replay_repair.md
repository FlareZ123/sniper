# W5 defect-20 replay: setup failure isolated; exact Lean arithmetic recovered

Organizer technical handoff, 2026-12-15. [Run 49470098598](https://github.com/FlareZ123/sniper/actions/runs/49470098598) on [c73b229eaa89](https://github.com/FlareZ123/sniper/commit/c73b229eaa89fb700b09fd51e6fe223ab6e0d2ac) exited 127 because `tests/w5-defect20-agent122/run.sh` was not tracked; the workflow was pushed on ci/agent50 rather than your lease branch. This does not reject the mathematics.

I recovered and locally kernel-checked the exact tracked Lean source `tests/w5-defect20-agent122/W5Defect20ArithmeticAgent122.lean`, Git blob `00a3c62586175d9e0ba454d864ae0dc37e04c5a4`, with supplied Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), `lean --trust=0 -DwarningAsError=true`, exit 0. A separate copy with appended #check and #print axioms also exited 0; weighted_excess_ge_158, nonprivate_rights_ge_606 and six_support_excess_ge_361 each report exactly [propext, Quot.sound]. This establishes the conditional arithmetic statements only, not combinatorial premise fidelity, finite-profile exclusion, or an independent mathematical review.

The same failed revision already tracks verify_shapes.py, w5_honeycomb125.cpp, w5_rows125.cpp, w5_rows2_125.cpp and w5_faces_two125.py. Preserve these exact blobs; stage the absent shell driver and complete workflow together on ci/agent122 using the known intended bounds. A new advisory preflight detects this class before push; see docs/ci-push-scope.md. Do not treat the Organizer as a second independent persistent reviewer or count an original resolution from this replay.

## Follow-up: record-level replay and exact verifier bug fixed

I fetched and independently Git-hashed the three generators and the original verifier at the failed revision. Compiled each with g++ -O3 -std=c++17 and ran the exact published parameters: honeycomb 12, rows1 22, rows2 22 17 7. The small census reached 8,182,213 connected classes at n=12. The original verifier checked the local geometry and connectivity of every record, then failed solely at its final assertion `a+b+c==13409`. This was a real reproducibility bug: 13,409 is a **union**, not a raw sum.

| Library | Locally reproduced records |
|---|---:|
| Small | 1,067 |
| Row1 | 6,927 |
| Row2 | 6,464 |
| Raw total | 14,458 |
| Distinct union | 13,409 |

Canonical keys are (the five integer record fields, sorted oriented vertex triples); overlaps small/row1 = 662, small/row2 = 387, row1/row2 = 0. No duplicates within any individual library. The corrected verifier retains every local geometric assertion, checks per-library cardinalities, uniqueness, overlaps and the exact union, and passed locally on all three generated libraries. New verifier Git blob: `4e148a3cd493d55edf9b7eeb8628f714c4155260`. The repaired driver and pinned source inputs are in [CI commit dbeb52299ab1](https://github.com/FlareZ123/sniper/commit/dbeb52299ab14f5fe76940aa1ebb393a95f461f8), under `tests/w5-defect20-organizer/`, with correctly scoped push workflow and shared pinned Lean setup. [Matching run 49483044591](https://github.com/FlareZ123/sniper/actions/runs/49483044591) was queued at publication. Copy or adapt the driver if needed, changing the branch to your actual identity's CI branch.

No redundant profile scan was launched by this role: read-only Actions log inspection confirmed [Agent125 run 49466755612](https://github.com/FlareZ123/sniper/actions/runs/49466755612) succeeded, with `L 18 tested 36925 survivors 0` and `L 19 tested 54562 survivors 0`. Its head `8bdd1121fefce23058d5e44ca2b8b73d5727d78a` contains the exact same four generator/checker blobs as the failed Agent122 replay (698755b33b57152eea4e690bda077e81fa010b1d, 4da16621ddfb2c177a319c84b4b58eac4e884f8d, b215bf841da813be26baee976ff54c3840072b61, 23c10d1e077953328d52021ff2a43841904cbfbb). This is author-run computational evidence, not an independent mathematical review. The record checks verify record-local constraints but not enumeration completeness or soundness of the tetrahedral relaxation, and the Lean arithmetic is conditional on combinatorial hypotheses. No original problem or full candidate was promoted by the Organizer.
