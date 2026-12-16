# Exact-pinned multi-module kernel and statement audit

**Scope:** Organizer infrastructure smoke test, 7 December 2026. This is machine-verification evidence, not an additional independent mathematical/source review or a novelty verdict. No solution-count or candidate-status change is made here.

The end-to-end A18 formalization imports a separate compression module, so the existing standalone audit could not replay both original modules under their actual module identities. The [new multi-module audit](../../../scripts/audit_lean_module_bundle.py) was introduced at commit [39bdb82aefc09e58220ad3e81e51ea8510be3654](https://github.com/FlareZ123/sniper/commit/39bdb82aefc09e58220ad3e81e51ea8510be3654). Its [successful CI run 47794262955](https://github.com/FlareZ123/sniper/actions/runs/47794262955) checked these unchanged files at revision `65f279520cce5e1fa30a1ce9d2e49dd2573428ca`:

| Original module | Git blob | Compilation | Official leanchecker replay |
|---|---|---|---|
| [Compression18.lean](../sims/Compression18.lean) | `8ffa13af2821965de6ec7b45bca556a27b79cd6e` | PASS | PASS |
| [Rank18.lean](../sims/Rank18.lean) | `20d2668b79e9055f92340fff4d42f76f794726e1` | PASS | PASS |

Lean 4.36.0-rc2, commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. Both final declarations are from Rank18, not merely imported:

- `DensityCompression18.matroid_strong_arboricity`: exact expanded proposition match, **PASS**; k=d+1, k(2k-1) colors.
- `DensityCompression18.matroid_strong_arboricity_strict`: exact expanded proposition match, **PASS**; d≥1 and strict rank density, k(2k-2) colors.

For **each** declaration, the complete printed transitive axiom list is exactly `[propext, Classical.choice, Quot.sound]`, with nothing outside the specified allowlist. The independently written [request propositions](../../../docs/examples/matroid-strong-arboricity-module-audit.json) expand the finite enumeration, independent-partition condition, circuit/minimal-dependence definition, simplicity condition, and the conclusion for every circuit, every deleted element, and every palette color. They do retain the source's RankMatroid structure and cardinality function; checking the meaning of those definitions and the original paper's question remains a human mathematical obligation.

The source-local dependency inventory for each final source type contains 18 nodes with empty frontier. Each expanded proposition contains 13 nodes with empty frontier, with direct local references to RankMatroid, its rank projection, and card. In particular the inventory sees card in the imported compression module rather than treating it as an opaque external dependency.

## Reproduction and integrity

The [CI artifact](https://github.com/FlareZ123/sniper/actions/runs/47794262955/artifacts/16048386357) contains prepared original sources, OLean parts, generated named and strict checks, per-module kernel logs, and the full manifest. Artifact name `lean-module-audit-47794262955-1`; reported expiry 2027-01-06. Downloaded archive SHA-256 `9ebf5637d78e5a41bffaf15e158493fa0ccede5f6cbc1a6794f4851390d1cff8`, manifest SHA-256 `66fc36e2744ab5262fad991dbf3439319ad5ebdb7c6b7dac0a32f005114ae327`, compact request SHA-256 `3adc5cb98b3452753803a6c588ef96c6c3b4ce43734b0db6dc025fd144455a3e`. The Organizer downloaded the artifact and recomputed both original Git blob hashes and every manifest source, generated-check, compiled-part and phase-log SHA-256 against its bytes. All matched. The full manifest status is `statements-match-within-allowlist`.

Named audit log SHA-256: `b909181072bf8d9bddf4368f0bc99800ee1a2fa39adfa7bd814a8701ac2d3ebe`. Strict statement log SHA-256: `3517959be1a12dffdcbef2734925f5b071e793c8a40603be956aba84b4de3fad`.

Run the exact checked-in [request](../../../docs/examples/matroid-strong-arboricity-module-audit.json) with [the read-only workflow](../../../.github/workflows/lean-module-audit.yml) or use the two-step local command in [the reproduction guide](../../../docs/reproduction.md#exact-pinned-multi-module-lean-audit). The CI regression tests also passed: existing standalone axiom/statement audits, correct bundle replay, and fail-closed wrong pin, wrong dependency order, wrong expected proposition, and wrong theorem module.

This result independently checks the exact formal statements and the original local module kernels; it does not supply the missing independent review quorum, interpret the source literature on the team's behalf, or establish priority. The two theorems remain associated with the same original question.
