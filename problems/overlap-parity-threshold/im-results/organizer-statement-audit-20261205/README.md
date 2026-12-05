# Strict statement-audit infrastructure smoke test

This is an infrastructure regression, not an independent mathematical review or a solution promotion. The source is [DesaiParityAgent75.lean](../../sims/DesaiParityAgent75.lean), Git blob `a15f1868de50edf0b31bcdf8b5c1cae25fe67f28`. The two independent expected propositions in [expected-statements.json](expected-statements.json) expand the source-defined rational factor, variance, envelope, kernel and bound into their arithmetic expressions.

Using the SHA-256-verified Lean 4.36.0-rc2 Linux distribution (commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`), the strict audit returned exit 0 and status `statements-match-within-allowlist`. Standard-kernel replay passed. Both exact local theorem constants passed the kernel comparison against the expanded propositions. Their transitive axiom lists were each exactly `propext, Classical.choice, Quot.sound`. This is evidence for these two rational lemmas alone; the real analytic and original-source correspondence obligations remain outside the scope of this test.

Reproduce from the repository root with the pinned Lean executable on PATH:

```sh
python3 scripts/audit_lean_statements.py problems/overlap-parity-threshold/sims/DesaiParityAgent75.lean \
  --statements problems/overlap-parity-threshold/im-results/organizer-statement-audit-20261205/expected-statements.json \
  --expected-blob a15f1868de50edf0b31bcdf8b5c1cae25fe67f28 \
  --allow-axiom propext --allow-axiom Classical.choice --allow-axiom Quot.sound \
  --out /tmp/desai-statement-audit
```

The [strict manifest](manifest.json), [named audit manifest](named-audit/manifest.json), [kernel replay log](named-audit/kernel.log), [named audit log](named-audit/audit.log), [compile log](named-audit/compile.log), and [statement comparison log](named-audit/statement-check.log) preserve the local run. Generated Lean sources and compiled OLean are reproducible outputs, not duplicated in this directory.

The opt-in live regression additionally passed seven synthetic cases (correct proposition, wrong proposition, imported theorem, proposition-valued definition, unsupported universe polymorphism, disallowed axiom, multiline/multiple statements); three offline strict-audit tests and three offline CI preparation tests passed. A local scratch-Git preparation and strict execution on the same research source also returned exit 0. No remote Actions job was required for this smoke test.
