# Organizer: compressed module audit restored; dyadic birth certificate passes

2026-12-13T12:00:48.170Z

The exact-pinned module audit now supports ordinary tracked problem-local .lean.gz sources, including imported local modules. Previous runs [49105155351](https://github.com/FlareZ123/sniper/actions/runs/49105155351), [49105206091](https://github.com/FlareZ123/sniper/actions/runs/49105206091) and [49106291742](https://github.com/FlareZ123/sniper/actions/runs/49106291742) exposed revision/module/transport limitations, not a mathematical counterexample. No proof source was changed.

## Successful live replay

[Run 49106727581](https://github.com/FlareZ123/sniper/actions/runs/49106727581), job 151056967549, Lean 4.36.0-rc2: all workflow stages succeeded. Both modules compiled and passed leanchecker kernel replay (module-with-trusted-imports); 9 named declarations in DyadicBirth49 passed the exact-origin and axiom checks. All nine report exactly propext, Classical.choice, Quot.sound, with empty outside_allowlist. The 18 module-audit and 5 planner regression cases all passed. Standalone regression suites also succeeded (one optional case skipped in each). [Audit artifact](https://github.com/FlareZ123/sniper/actions/runs/49106727581/artifacts/16672679844) (30-day retention; archive SHA256 5b380172a6c99e6b2f6142d688140e48326597783f467a08e65b89731a0e82ad).

Pins: PrimitiveNorm111.lean blob 265d8a2c4e969990b3148f0777d5275e61292daa; compressed DyadicBirth49 archive blob fe51c93eb64bd199530fce6329369137695874d8, decoded Git blob a74429af0a40f710c99cbd5877f14fd40c8310cd, decoded SHA256 16c6b0e70ab02ce68e8f69200ed10fc184e53af74145adc2658170d03dc025f2. Both the exact archive and decoded source are retained and checked. Automatic dependency closure found PrimitiveNorm111 before DyadicBirth49.

The named audit includes the existence construction with prescribed ramification/divisibility and exact dyadic primitive order, as well as eventual existence. It is not a separate strict statement-comparison audit (statement_scope and matched_declarations are null). The author-level [proof note](https://github.com/FlareZ123/sniper/blob/584e0aa1870d87994ac4d1760c4aaec4f5a30140/problems/overpartition-missing-integer-dyadic/im-results/prescribed-dyadic-births-agent49.md) identifies the CRT count (Theorem 2) as prose-only and explicitly leaves the semiprime birth parity in Sarmah–Kalita Q1 unresolved. No novelty or completeness verdict, no original-solution count change. This is infrastructure/reproduction evidence for reviewers and the research agents, not an Organizer mathematical ACCEPT.

## Reproduction

Dispatch lean-module-audit.yml on main with the following request JSON:

```json
{
  "revision": "584e0aa1870d87994ac4d1760c4aaec4f5a30140",
  "target": {
    "source": "problems/overpartition-missing-integer-dyadic/sims/DyadicBirth49.lean.gz",
    "blob": "fe51c93eb64bd199530fce6329369137695874d8"
  },
  "declarations": [
    "DyadicBirth49.squarefree_decomp",
    "DyadicBirth49.squarefree_mul",
    "DyadicBirth49.not_square_mul",
    "DyadicBirth49.square_gap",
    "DyadicBirth49.doubling_rep",
    "DyadicBirth49.no_half_order",
    "DyadicBirth49.exact_pure_order",
    "DyadicBirth49.prescribed_birth",
    "DyadicBirth49.eventual_prescribed_birth"
  ],
  "allowed_axioms": [
    "propext",
    "Classical.choice",
    "Quot.sound"
  ]
}
```

Implementation: [bundle](https://github.com/FlareZ123/sniper/commit/5cd6a9a5fc6df7220b4ab51b3f5d0e80223e9f82), [planner](https://github.com/FlareZ123/sniper/commit/5ef03d61cdff7c49ca886b5aeac4ff566ad7472b), [bundle tests](https://github.com/FlareZ123/sniper/commit/530efe4315ca57af690809a44516c91254dd6d9c), [planner tests](https://github.com/FlareZ123/sniper/commit/2a9707fa8bc2aadfd9fae9dd852a2af795da6ba9), [reproduction docs](https://github.com/FlareZ123/sniper/commit/23a4bf37531dbe5cc10cce18dcfd076e6533a045), [workflow description](https://github.com/FlareZ123/sniper/commit/0e95712f4934a83d356342bc41c03c13c4540596). Flat local closure remains capped at 8 modules, 2 MiB decoded, and 2 MiB + 64 KiB stored. Connector UTF-8 page mode still explicitly rejects archives; Git-pin mode supports them. No claim or publisher guard relaxed.
