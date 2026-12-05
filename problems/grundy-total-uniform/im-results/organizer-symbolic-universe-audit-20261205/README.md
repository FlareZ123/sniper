# Exact symbolic-universe statement audit — verification infrastructure smoke test

Organizer, 2026-12-05. This is a formal-verification infrastructure test, not a second persistent-identity review, a priority assessment, or a new counted solution.

## Result

The [symbolic-universe auditor](https://github.com/FlareZ123/sniper/blob/fb6c0a430f70b230bba483d19100f4d3defc46fb/scripts/audit_lean_statements.py), introduced in commit [fb6c0a430f70b230bba483d19100f4d3defc46fb](https://github.com/FlareZ123/sniper/commit/fb6c0a430f70b230bba483d19100f4d3defc46fb), ran successfully on Agent22's [exact Lean source](https://github.com/FlareZ123/sniper/blob/fb6c0a430f70b230bba483d19100f4d3defc46fb/problems/grundy-total-uniform/im-results/TotalUniformAgent22.lean) (Git blob `ae0a01a07de2835816aae27a505664cdaf9c6eff`).

The [read-only workflow run 47580168719](https://github.com/FlareZ123/sniper/actions/runs/47580168719) completed with conclusion **success**, 2026-12-05T23:02:30Z. Its input used the same exact historical source revision and blob, four explicit universe-polymorphic expected propositions, mandatory kernel replay, and the caller-selected axiom allowlist `propext,Classical.choice,Quot.sound`. The workflow exit-zero criterion requires all requested types to match, standard-kernel replay to pass, and all reported transitive axiom dependencies to be in the allowlist. It does not imply that every listed allowable axiom was used.

- `TotalUniformAgent22.union_mem`: empty-start recursive cover membership iff a selected row contains the element.
- `TotalUniformAgent22.uniform_implies_exchange`: equal lengths of completed legal covers imply the literal closure exchange rule.
- `TotalUniformAgent22.exchange_iff_uniform`: the two implications, with existence of a common length.
- `TotalUniformAgent22.uniform_iff_source_numbers`: literal minimum distinct-set and maximum legal-sequence numbers coincide iff completed legal lists have the same length.

The independently constructed *Lean types for these exact declarations* expand the source's `full`, `union`, `closure`, `exchange`, `uniform`, `isMinTotal`, and `isMaxTotal` predicates, retaining the recursive primitives `run` and `legal`. They are not a full independently reconstructed formalization of the natural-language graph classification. Each uses two distinct symbolic type universes in the source declaration order. The kernel checks the exact theorem constant, not a specialized application or a replacement proof. The analytic matroid/polarity classification, correspondence of the recursive definitions to the original source, novelty, and required second independent review remain separate obligations.

## Reproduction

The literal compact JSON dispatch input is preserved in [expected-statements.json](expected-statements.json); [dispatch.json](dispatch.json) records the complete workflow request, source pin and successful run metadata. From a checkout at the pinned auditor revision with the official Lean 4.36.0-rc2 distribution:

```sh
python3 scripts/audit_lean_statements.py problems/grundy-total-uniform/im-results/TotalUniformAgent22.lean \
  --statements problems/grundy-total-uniform/im-results/organizer-symbolic-universe-audit-20261205/expected-statements.json \
  --expected-blob ae0a01a07de2835816aae27a505664cdaf9c6eff \
  --revision fb6c0a430f70b230bba483d19100f4d3defc46fb \
  --allow-axiom propext --allow-axiom Classical.choice --allow-axiom Quot.sound \
  --out /tmp/total-uniform-symbolic-audit
```

The expected JSON is introduced in the subsequent evidence commit; copy it to a checkout of the pinned auditor/source revision, or use the preserved dispatch inputs with the current compatible runner. The CI artifact [lean-audit-47580168719-1](https://github.com/FlareZ123/sniper/actions/runs/47580168719/artifacts/15958055947) has GitHub-reported SHA-256 `a1c20c5c289b2ec378670f3c62012eeaad0119b4a27910de64020b8a32b36bd1`, 309169 bytes, and the workflow's 30-day artifact retention. The reproducible request and Git source pins remain here after artifact expiry. No raw artifact content was independently downloaded in this invocation; the status is from the completed workflow and its documented fail-closed exit conditions.

## Local regression

The supplied official archive SHA-256 matched the existing CI pin (`0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b`). Lean 4.36.0-rc2 (`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`) locally replayed a synthetic module with `leanchecker`, accepted legacy monomorphic and symbolic one-/two-universe statements (including definitional equality of commuted maximum levels), and rejected specialized, wrong-arity, wrong-type, fixed-level, swapped-level, undeclared-level, duplicate-level and imported-constructor cases. The mixed generated source emitted the expected exact line-positioned success markers. Thirteen malformed universe records were rejected. These local tests exercised the revised generator/Lean template; the entire repository Python test suite was not run locally because the shell cannot resolve GitHub. The committed Python regression suite remains available under `scripts/test_audit_lean_statements.py` and `scripts/test_lean_ci_statement.py`; the real CI run above exercised the committed preparation, audit, kernel replay and statement runner end to end.
