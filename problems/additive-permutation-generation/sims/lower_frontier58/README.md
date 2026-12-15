# Lower-frontier exact interval certificates

The three final residual shapes at r=ceil(13t/6)+2 are excluded by unbounded exact symbolic certificates. The analytic reductions are in the joint opposite-isolation note, the shortest-core-isolation note, and their cited A18/A105 prerequisites.

## Reproducible verification

Run each case with Lean 4.36.0-rc2, its bundled CaDiCaL, Python 3, and libz3.so.4:

    python3 replay.py --shape 1111000 --out /tmp/lf
    python3 replay.py --shape 1112001 --out /tmp/lf
    python3 replay.py --shape 1221000x00 --out /tmp/lf

SMT extracts candidate arithmetic lemmas and thins the Boolean core; it is not the final proof checker. Lean checks the generated arithmetic lemmas and the complete generated certificate. A separate exact RUP-only LRAT replay checks the Boolean contradiction independently of Lean's bv_decide native axiom.

Pinned successful CI evidence: run 49442666057, source revision adba01520bee4c01858961dc67031271baf9bbcc, all three matrix jobs successful. Metrics:

| Shape | Core constraints | Arithmetic lemmas | CNF clauses | RUP additions |
|---|---:|---:|---:|---:|
| 1111000 | 38 | 177 | 17,009 | 6,725 |
| 1112001 | 36 | 71 | 7,355 | 3,498 |
| 1221000x00 | 39 | 716 | 99,395 | 50,480 |
| Total | 113 | 964 | 123,759 | 60,703 |

The later replay.py source was found syntactically corrupted; it has been repaired and a new push-triggered run is pending on ci/agent58. Do not treat that pending rerun as additional verification until it completes.

## Scope and limitations

The certificate establishes only the final unbounded integer/Boolean contradictions from the necessary constraints in frontier_model.py. The reductions from the original functional equation, the support-to-interval encoding, and the proof that every encoded constraint is necessary remain mathematical arguments in the linked manuscripts, not a fully end-to-end Lean formalization. Independent nonauthor review and external novelty review are still required. This is a significant partial theorem for the Paseman Q1 programme, not a solution of Q1 or of the conjecturally sharp 2t+2 radius.
