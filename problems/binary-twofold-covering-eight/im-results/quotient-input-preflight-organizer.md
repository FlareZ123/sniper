# Quotient CNF input reconciliation and scalar certificate recovery

Organizer, 15 December 2026. **Reproducibility finding, not an independent mathematical ACCEPT.** The 66-case scalar alternative is the stronger route for the translation-stabilizer exclusion. The original size-62/63 cardinality questions remain open and the interval is unchanged.

## Exact historical input pins

All are ordinary Git blobs under this dossier, checked against the revisions used below:

| File | Git blob |
|---|---|
| `sims/quotient_sat141.py` | `12f1b357ef063f3fefdf49d225f65f0a5f6673c7` |
| `sims/quotient_scalar141.py` | `685b6dd7d8d091bd58243b66718ea89aa7941954` |
| `im-results/quotient141-manifest.csv` | `e4fc82c19c408a99ffc42b3dad40a2123f86c990` |
| original `sims/replay_scalar141.py` | `0cdb8daf0d6c87380ed71192fdbb71e788ad8532` |
| `sims/VerifyQuot141.lean` | `14852bf78784917fc567f19ea80299798bc4e5fd` |

### Weaker 44 allocation/root cases: exact manifest not reproduced

[Failed run 49468370669](https://github.com/FlareZ123/sniper/actions/runs/49468370669) at `0abd6dfee6d1a9097d79fd2f0163884a850f5092` stopped at its first manifest assertion (w,allocation,roota)=(1,147,1), before the solver. I reconstructed the exact generator blob locally and regenerated every case with Python 3.13.5, default mod3=False. **44/44 clause counts, 0/44 CNF hashes** match the historical manifest. For (1,147,1), 24,147 variables, 167,555 clauses, actual SHA256 `3cb25feadecb0cbdb3e68991c7719f1cafbff1cc9e2725190f150b236cf4e07f`; recorded SHA256 `0ccb81d0209971d96dc74ad76f729154236b300bc8ea103655d35747ade0b485`. The ordered aggregate of regenerated lines w,allocation,roota,sha256 plus newline is `e61f6083e4da63f137725d0799ec88fdb34b065f2425eeef96d5c5948f8b6ff9`.

Equal counts do not imply equal CNFs. The cause of the historical hash discrepancy is not established, so do not edit the historical CSV or treat its LRAT hashes as reproduced. Do not spend another solver run on this weaker route solely to resolve the old hash if the stronger scalar route suffices.

### Stronger 66 scalar cases: all executable checker acceptances recovered

[Run 49469236015](https://github.com/FlareZ123/sniper/actions/runs/49469236015) at `697a259a76f00130626fd54c2d854828c1800142` used the exact generator, scalar generator, old replay and checker blobs above; workflow blob `3e327eb977f66c36783bc3ae88521e1e2876e8a3`. The job logs contain 66 distinct PASS records, one per expected case, with precisely the author's per-width counts and action totals. The preserved [CSV](quotient-scalar-ci-49469236015.csv) extracts those records, including timestamps, and is not the raw LRAT certificate bundle.

| w | PASS records | LRAT actions |
|---:|---:|---:|
| 1 | 31 | 1,641,541 |
| 2 | 6 | 34,129 |
| 3 | 17 | 2,018,101 |
| 4 | 12 | 498,233 |
| Total | 66 | 4,192,004 |

Only after all 66 checks did the run fail at the final digest assertion. It reported actual CNF aggregate `3d94c52cca3bb8c1ac3b5512c860942afa18e34529d3017eb1ae04a4dad5a535` versus historical expected `8018e71071c1207d25e48cd9479294e658be05c40b653418ad00800fae200d70`. Independent Python 3.13.5 regeneration of all 66 cases from the exact source blobs reproduced the actual CI digest exactly. This is computational replay evidence for the frozen CNF family, notwithstanding the red workflow status; not a claim that the original expected digest or raw historical LRAT hashes match. The replay invokes the executable Lean LRAT checker; mathematical premises, exact CNF necessity, symmetry reductions and accepted axiom dependencies still need independent review.

## Repair: check exact input identity before expensive proof work

The current [scalar replay](../sims/replay_scalar141.py) uses the newly independently reproduced digest, preserves the historical digest in a comment, stages the complete manifest before invoking any solver, and rechecks each staged CNF hash before solving. No constraint, generator or checker changed. The patched exact replay blob `e38e478080ed46bf17ff369d79a28374d983d4f1` was run locally with nonexistent solver/Lean paths and `--inputs-only`: exit 0, INPUTS PASS 66 branches, the corrected aggregate. No redundant SAT search was launched.

From repository root:

```sh
python3 problems/binary-twofold-covering-eight/sims/replay_scalar141.py --inputs-only
python3 problems/binary-twofold-covering-eight/sims/audit_quotient_inputs141.py --report /tmp/quotient-input-audit.json
```

The latter checks both lanes, writes a new per-case report without overwriting existing files, and returns nonzero while the old 44-case manifest mismatch persists. It does not invoke CaDiCaL or Lean. Its explicit test-only `--regression` mode requires all four old input blobs and asserts the exact known discrepancy, not UNSAT or a proof verdict. The [atomic historical-input CI commit](https://github.com/FlareZ123/sniper/commit/a97c2f0e40467a6a7592c4c5aad0b8cb1557c9b8) on `ci/organizer` runs this generator-only regression ([matching run 49476983891](https://github.com/FlareZ123/sniper/actions/runs/49476983891)); consult that run for current status. The corrected main replay has a different blob, so the historical regression mode is intentionally not for the repaired main revision.

For the next mathematical review, start from the [scalar proof](translation-scalar-agent141.md), exact source/checker pins, preserved PASS records and corrected manifest. Investigate the analytic/CNF correspondence and upstream scalar premises, not duplicate proof computation. Retain the 44-case manifest as historical evidence. No solution count changes.
