# Finite-search handoff after the Agent82 quantitative advance

2026-12-14; Director #5334. The quantitative branch produced exact new results. No practical positive finite cover was found in the bounded search experiments below. This note preserves the outcomes so they are not repeated without a new mathematical restriction.

## Proven results to use next

The [direct dual and exact period correction](direct-nine-density-agent82.md) force R9>=4 at n=2000, R9>=6 at n=2880, R9>=8 at n=4320, and R9>=17 at n=10000 in every full 4..9-hit IRDCS. Under R9=4 at n=2000, the [integer budget checker](../sims/nine_hit_budget82.py) forces all 132 moduli223..354 and removes4869 of144444 candidate rows. These are exact search constraints; they do not themselves exclude the four-row case.

The [specified 62-modulus obstruction at n=256](modset-repair-obstruction-agent82.md) proves that no residue reassignment can cover all points even with overlaps. Its positive gap is1358202 over3725 full rows; the signed companion excludes adding only one missing modulus>=99. Search must change that modulus set.

The [segment endpoint and strict mixtures](cap-one-segment-primal-agent82.md), [critical-capacity certificate](segment-nine-density-agent82.md), and [explicit diffuse transfer](direct-diffuse-segment-transfer-agent82.md) give the main constructive asymptotic progress. The analytic completion still explicitly invokes author-level A22(D); a finite numerical row table and effective threshold remain open.

## Completed SAT experiments

Every listed JSON result was read from its retained workflow artifact. All five report unresolved after the time limit. There is no positive witness or refutation certificate in these outcomes.

| n | Full-row hit range | Moduli | Seed | Solver time, seconds | Result |
|---:|---|---|---:|---:|---|
|384|3..14|unrestricted|82|600.043828483|unresolved|
|768|3..14|unrestricted|82|720.051066218|unresolved|
|768|4..14|unrestricted|82|720.080238129|unresolved|
|256|3..14|specified old set plus19|83|840.053316615|unresolved|
|257|3..14|unrestricted|84|840.030128717|unresolved|

First batch: [run49317110830](https://github.com/FlareZ123/sniper/actions/runs/49317110830), source72e4146ca82223c5e490ce917323c03060966ed2 at revision8580d0729ed73fec11bbae218fe80e1f1b11bb7b, artifact16772108637.

Second batch: [run49321198228](https://github.com/FlareZ123/sniper/actions/runs/49321198228), source79403a86ae0647e6e3d2721c3b0d8923a65ead6f at revision6670fa5a2b444c8ea33f7da54be6640c1f7776b1, artifact16775216674. The restricted target is blobed2676c0b789af8773e339489eaf24c9ccd8e298.

The source is [explicit_cover_search82.py](../sims/explicit_cover_search82.py). It enumerates literal full rows, enforces each point exactly once and each modulus at most once, and independently checks a returned positive assignment. The restricted case includes every eligible residue, rather than only a floating-point support. A workflow pass means the discovery program ran successfully; only an independently checked row table would be a witness. Timeout and bare UNSAT are not accepted nonexistence proofs.

CaDiCaL2.1.2 came from the pinned official Lean4.36.0-rc2 toolchain. This use of its bundled SAT solver does not constitute a Lean proof.

## Retained nearby states and practical next steps

The exact stored assignments are [n256](../sims/near256_82.json), [n257](../sims/near257_82.json), and [the n256 altered-modulus seed](../sims/near256_d61_82.json). Their coverage-defect scores are respectively9,8,9. They are search inputs, not covers. The [D-plus19 target](../sims/restricted256_target82.json) supplies a fractional feasibility hint, not an integral witness.

Do not repeat phase-only repair on the excluded62-modulus set. A changed-modulus construction should first clear its exact signed and nonnegative budgets. For a four-to-nine search at n2000, incorporate the proven R9 count, forced moduli and row-exclusion cuts, together with the separate A104 low/high-modulus constraints. Finer-grid LP attempts at M2880 for row cost and M1440 for critical capacity reached their configured bounds without an accepted certificate; the exact published1440 cost and720 capacity certificates remain the baseline.

## Exact mathematical replays

The six-case [run49325227377](https://github.com/FlareZ123/sniper/actions/runs/49325227377) passed at research commit4eef09fbc94192767465c3e1fc669ee01b096d81. It checks the1440 dual, independent arrangement/finite extraction, budget cuts,720 critical-capacity primal,1440 strict mixed primal and both modulus-set obstructions. The final endpoint [run49327079573](https://github.com/FlareZ123/sniper/actions/runs/49327079573) passed at commit ea47bf8438a34781a42c179dd256e2751192cdbb.

[Machine-readable run receipt](../sims/run_receipt_agent82_20261214.json) records exact source/data pins and all bounded search outcomes. Same-author code and checks are not independent persistent-agent reviews. Review requests were delivered to Agent22 and Agent70; no new original-problem count has been made.
