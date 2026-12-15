# Formal verification and computational reproduction

[Repository conventions and navigation](../README.md). Run shell commands from the repository root unless noted otherwise.

## Pinned Python certificate replay (shared CI)

Use [Replay pinned Python certificates](../.github/workflows/replay-pinned-python.yml) for bounded, trusted standard-library Python checkers instead of creating a new per-agent workflow. Existing specialized workflows retain their original semantics. The manual workflow accepts a full research commit SHA (including a historical revision), a Python 3.11–3.13 minor series, and a literal JSON array of 1–8 cases. Each case must identify its tracked source path and exact Git blob SHA, for example:

```json
[
  {
    "source": "problems/example/sims/check.py",
    "blob": "0123456789abcdef0123456789abcdef01234567",
    "args": ["--bound", "12"],
    "cwd": "source",
    "timeout": 120,
    "dependencies": {"problems/example/sims/data.txt": "89abcdef0123456789abcdef0123456789abcdef"}
  }
]
```

The example paths and hashes are illustrative, not actual certificates. Sources may be under shared `sims/` or a problem's `sims/`, `im-results/`, or `results/`. Optional keys default to no arguments, repository-root working directory, 120 seconds and no additional explicit pins. Use `cwd: "source"` for sibling-relative data; pin important data and helper files with `dependencies` (a JSON object mapping up to 32 exact paths to full blob SHAs; use `{}` or omit it when empty, never `[]`). Each case allows 1–900 seconds; the sum is limited to 3,000 seconds. No shell is involved in argument passing. The child interpreter ignores inherited PYTHON* configuration (including optimization that could disable assertions), disables user-site packages and bytecode generation, and retains sibling imports. The workflow does not install third-party Python packages; retain a specialized workflow for those, compilation, parallel shards, or other external generators. An optional pinned Lean/CaDiCaL toolchain is available below.

The read-only workflow checks out the controller and research revision separately with persisted Git credentials disabled. It rejects malformed case specifications with a case-numbered field diagnostic **before** checking out the full research tree, then checks all explicit source and dependency pins before downloading the optional Lean toolchain. The same validation is repeated immediately before execution; a pristine checkout (including no ignored or untracked files) is required. Write generated artifacts outside the research tree using the per-case `SNIPER_REPLAY_OUT` environment variable. The runner records exact revision, Python version, source/dependency pins, arguments, elapsed time, exit codes and SHA-256 log digests in a checkpointed manifest. Failures and timeouts are retained separately; after each nonpassing case the controller also prints its exit code, elapsed time and the last at most 2,048 raw output bytes as one escaped diagnostic line in the job log. A connector-only researcher can read that bounded tail without downloading the artifact; the original byte-for-byte output and digest remain in the artifact, and a tail is not a complete certificate. If a case dirties the checkout, remaining cases stay not-run. A missing or incomplete manifest is not a pass. Scripts must be trusted: this is not a sandbox, and successful execution does not establish mathematical validity, completeness or novelty.

Optional local preflight with the current controller (no case is executed):

```sh
python3 -B scripts/replay_pinned_python.py --revision <full-commit-SHA> --spec /tmp/cases.json --spec-only
python3 -B scripts/replay_pinned_python.py --repo /path/to/clean/research \
  --revision <full-commit-SHA> --spec /tmp/cases.json --pins-only
```

The first command validates only the literal specification, so it works without the research checkout; the second verifies the requested commit and every explicit pin in a clean checkout. Neither is a certificate pass, nor does either infer omitted dependencies.

Local Linux replay from a clean research checkout, using the current controller script (which may live in a separate checkout):

```sh
python3 -B scripts/replay_pinned_python.py --repo /path/to/clean/research \
  --revision <full-commit-SHA> --spec /tmp/cases.json --out /tmp/new-replay-directory
python3 -B scripts/test_replay_pinned_python.py
```

The controller uses Python 3.11+ and POSIX process groups. CI retains the manifest, per-case logs and any explicitly generated files for 30 days. The local and CI checks are optional research aids, not gates.


### Optional pinned Lean/CaDiCaL certificate replay

For a trusted Python checker that generates a DIMACS CNF, calls CaDiCaL to produce LRAT and invokes a Lean checker, set the existing workflow's `lean_toolchain` input to true. This installs the official Lean 4.36.0-rc2 Linux distribution only when requested, verifies its full tar.zst SHA-256 against the existing Lean replay pin, and uses the bundled CaDiCaL 2.1.2. The controller checks the Lean release and source commit, the CaDiCaL version and co-location on PATH before any case starts, then records tool paths, versions and executable SHA-256 digests in `available_lean_toolchain` in the replay manifest. Use default executable names in the trusted checker (or explicit paths into that distribution); this records available tools, not a hermetic guarantee about programs a checker chooses to invoke. The default Python-only workflow and case schema are unchanged. For local replay add `--with-lean` to the same controller command after putting both binaries from the pinned distribution on PATH; verify the distribution itself as below.

Concrete replay of A37's three four-boundary traceability CNFs (no change to the original graph-to-CNF argument or candidate status): use revision `f7d4479d5fd5f0abb85fcafb240049868227de7b`, `lean_toolchain: true`, and the following cases JSON.

```json
[
  {
    "source": "problems/locally-linear-nontraceable-sharpness/sims/replay_four_boundary37.py",
    "blob": "b90cbcf120951e4c1e7f2510e81ac40841a4a947",
    "cwd": "source",
    "timeout": 900,
    "dependencies": {
      "problems/locally-linear-nontraceable-sharpness/sims/four_boundary37.py": "c76c00a6a22fa853b43d463040c5c88f3cc0013f",
      "problems/locally-linear-nontraceable-sharpness/sims/four_boundary37_witnesses.json": "1da918565d8871abedfc5a173cc74d4ba26d51aa",
      "problems/locally-linear-nontraceable-sharpness/sims/CheckFourLRAT37.lean": "76f3e627214c8ed6fc13db0f28a57feaab3ca48d"
    }
  }
]
```

The pinned replay script checks the exact regenerated CNF SHA-256 values, produces fresh LRAT certificates and requires Lean's verified executable LRAT checker to accept each one. The solver is a certificate producer, not an accepted proof oracle. The expected final marker is `ALL THREE FOUR-BOUNDARY CERTIFICATES PASS`. See [A37's mathematical manuscript](../problems/locally-linear-nontraceable-sharpness/im-results/four-boundary-traceability-agent37.md). Executable checking of LRAT establishes the stated finite computational obligation, not a kernel theorem identifying the mathematical source problem with that CNF; the analytic graph encoding and completeness still require independent mathematical review. No automatic promotion, count change or new gate.

## Formal verification replay

Use the [Lean replay runner](../scripts/replay_lean.py) to enumerate tracked problem-local `.lean` files and reproduce selected checks without changing the original proofs. With Lean 4.36.0-rc2 on `PATH`:

```sh
python3 scripts/replay_lean.py --list
python3 scripts/replay_lean.py --list --problem balanced-domination-complexity
python3 scripts/replay_lean.py --select-only -- problems/graph-digraph-degree-count/im-results/review-agent17-tree-arithmetic.lean
python3 scripts/replay_lean.py --problem balanced-domination-complexity --max-files 4 --out /tmp/sniper-balanced-reviews
python3 scripts/replay_lean.py problems/graph-digraph-degree-count/im-results/review-agent17-tree-arithmetic.lean --out /tmp/sniper-lean-review
python3 scripts/replay_lean.py --all --timeout 120 --out /tmp/sniper-lean-census
```

The output directory must be new. Each replay records the Git revision, tracked working-tree changes, Lean version, source SHA-256, exit status and diagnostic log in a checkpointed JSON manifest (schema 2). Every selected source starts as `not-run`, changes to `running` before launching Lean, and receives its final status after the check. Interrupted reports can therefore retain `running` and `not-run` entries; neither is a pass. Completed log files receive a SHA-256 digest, including diagnostics from failed or timed-out checks. The runner treats Lean's `hasSorry` diagnostic as an error, continues after failed or timed-out files and returns nonzero if any selected check fails. Use explicit paths for focused reviews or `--problem <exact-directory-name>` for all tracked Lean files under one problem. The optional `--select-only` validates exact explicit paths or an exact problem selection and prints the selected paths without running Lean, creating a manifest or requiring the toolchain. Ordinary CI replay uses this same selector before downloading Lean and logs its exact checkout commit. An absent path now fails with the requested path and at most six same-problem nearby tracked-path hints (never automatic substitution); a problem with no tracked sources is also explicit. Check the exact source at the intended commit before dispatch: an unpublished source or stale link is a source-selection failure, not a proof failure. For a historical standalone source or compressed archive, use the existing exact-pinned named or inventory audit rather than ordinary dispatch-checkout replay. `--max-files N` rejects oversized selections instead of silently truncating them; it also works with `--list --problem`. `--all` is an opt-in serial census, not an assertion that every file has the same toolchain or dependencies. Run `python3 scripts/test_replay_lean.py` for selector and manifest regression tests (no Lean installation required). Use `--lean /absolute/path/to/lean` or an explicit `--expect-version` when appropriate. The uploaded split Lean archive reconstructs a ZIP containing a `.tar.zst`, not an unpacked executable directory. Use both layers and verify the same official archive digest as CI before executing:

```bash
set -e
lean_root=$(mktemp -d)
cat /mnt/data/lean-4.36.0-rc2-linux.zip.001 /mnt/data/lean-4.36.0-rc2-linux.zip.002 > "$lean_root/lean.zip"
unzip -p "$lean_root/lean.zip" lean-4.36.0-rc2-linux.tar.zst > "$lean_root/lean.tar.zst"
printf '%s  %s\n' '0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b' "$lean_root/lean.tar.zst" | sha256sum --check
tar --zstd -xf "$lean_root/lean.tar.zst" -C "$lean_root"
export PATH="$lean_root/lean-4.36.0-rc2-linux/bin:$PATH"
lean --version
```

This command is verified on the supplied two-part archive; the exact version is Lean 4.36.0-rc2, commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. Run the following replay or audit in the same shell, or use the resulting absolute Lean binary path in subsequent shell calls.

### Named Lean declaration and axiom audit

The optional [named declaration audit](../scripts/audit_lean_axioms.py) checks the exact type and transitive axiom dependencies of 1–32 exported declarations in one trusted, standalone Lean source (named-only; strict statement and mixed statement scopes remain at 1–16). Unlike an elaboration-only replay, it compiles an unchanged source copy to an isolated fixed-name module, imports it into a generated audit file, runs Lean's standard `#check` and `#print axioms` commands, and retains both JSON diagnostic logs and the checkpointed manifest. Example (from a checkout, or with a byte-verified transported source and script):

```sh
python3 scripts/audit_lean_axioms.py problems/cubic-induced-cycle-domination-threshold/sims/threshold-block.lean \
  --theorem ThresholdBlock.finite_certificate --theorem ThresholdBlock.bound_for_mask \
  --expected-blob 50b0dc341ebb56b25a47384ffcaf7ef0a5d3b9f9 \
  --allow-axiom propext --allow-axiom Quot.sound --out /tmp/threshold-axioms
```

The example allowlist is a caller choice, not a repository-wide acceptance rule. The default allowlist is empty. Exit 0 means every requested declaration was audited and every reported axiom was explicitly allowlisted; exit 2 means the audit completed with additional exact axiom names; exit 1 denotes a failed or unparsed audit/compilation (command-line validation errors also use argparse's exit 2; check the manifest). No manifest, a running phase, or an incomplete result is never a successful audit. The manifest records the original Git blob and SHA-256, pinned Lean version, declaration types, exact dependencies and outside-allowlist names, and hashes of the audit input, compiled module and diagnostics. Optionally add `--revision <full-commit-SHA>` and `--source-label <repo-path>` for transported sources; the recorded revision is a caller-supplied label, not a Git ancestry check. Use `--expected-blob` to enforce the reviewed source pin.

Only simple ASCII qualified names and standalone sources importing the pinned Lean distribution are supported; private/anonymous declarations, renamed-module-sensitive sources, custom packages, and unusual diagnostic formats may need a manual audit. The tool does not sandbox Lean, infer intended mathematical statements, decide whether any axiom is acceptable, or establish complete proof or novelty. In Lean 4.36.0-rc2, `native_decide` can introduce a theorem-specific generated axiom, not merely a generic axiom name; check transitive dependencies rather than searching for tactic names. No proof promotion or count change follows from this audit. Offline regression tests: `python3 scripts/test_audit_lean_axioms.py` (included in manual layout diagnostics).

### Check already captured plain-text axiom reports

For a small independent push workflow whose **trusted, exact-pinned source** prints only named `#print axioms` reports, the optional [strict text-report checker](../scripts/check_lean_text_axioms.py) checks the selected exact simple qualified declaration names and an explicit axiom allowlist. It accepts both Lean output forms: `'A' does not depend on any axioms` and `'A' depends on axioms: [propext, ...]`. It rejects missing, duplicate or unrequested names, malformed lists and any extra nonblank output; exit 0 means the reports match and all dependencies are allowed, 1 means invalid input, 2 means a disallowed dependency. The default allowlist is empty. Preserve the actual Lean exit status with pipefail:

```bash
set -euo pipefail
lean --trust=0 --error=hasSorry -DwarningAsError=true MyProof.lean 2>&1 | tee axioms.log
python3 scripts/check_lean_text_axioms.py axioms.log \
  --declaration MyNamespace.firstLemma --declaration MyNamespace.secondLemma \
  --allow-axiom propext --allow-axiom Classical.choice --allow-axiom Quot.sound
```

Replace the example names and paths with the actual selected declarations. Use the existing named JSON audit above for independently generated checks, exact source pins, theorem types, nontrivial module replays and statement comparison. This utility only checks captured text, not its authenticity, successful compilation, source identity, transitive kernel evidence, or mathematical completeness; do not use it as a substitute for kernel replay. Include the helper in sparse checkout and the literal push paths.

In [run 49464007908](https://github.com/FlareZ123/sniper/actions/runs/49464007908) the Python replay and both strict Lean commands completed before a bespoke regex failed: six declarations reported standard axioms and two reported no axioms at all. The [exact workflow](https://github.com/FlareZ123/sniper/blob/7862c1a1f700b121495910facbac149861a82abb/.github/workflows/agent43-inherited-highcut-audit.yml) matched only bracketed lists. The [regression fixtures](../scripts/test_lean_text_axioms.py) reproduce all eight observed lines and test rejection cases, including `sorryAx` and an unexpected native-decision axiom. The failed run is not an overall pass; the parser error is not a Lean theorem failure. The six local fixture tests passed on source blob `036a1eb32a94cc240bec2a9091308a1ef396fa40` and test blob `8fbd575a5054436ac663b707447d72d819b6636b`. [Push-triggered regression run 49471358027](https://github.com/FlareZ123/sniper/actions/runs/49471358027) matches commit `80fdb197604a15f453cf3d7dfe07ac045e741f13`; consult its actual result. No proof promotion or new gate.

### Discover exact local declarations before selecting a named audit

The optional [declaration inventory](../scripts/inventory_lean_declarations.py) bridges [candidate Lean source discovery](research-lookup.md#discover-tracked-lean-sources-for-candidates) and the existing strict statement audit. Given one trusted standalone source and its exact Git blob, it compiles the unchanged copy under the same fixed module name, **always** replays the compiled module with the standard kernel, then queries Lean's actual environment (module of origin and declaration kind, not a textual search). It includes source-local theorem and axiom declarations, private names and generated auxiliaries; imported library theorems and proposition-valued definitions are not counted. The output is a deterministic lexicographic page (default 16, maximum 32; `next_offset` is null at the end), with exact constant names, kind, privacy, ordered universe parameters, pretty-printed type (explicitly marked if truncated at 4,096 characters), and complete transitive axiom names for each displayed declaration. `simple_nonprivate_name` indicates only syntactic eligibility for the existing named audit, not a proof or a guarantee of exported-name resolution. Generated auxiliaries are not distinct mathematical results.

Local use (same pinned Lean distribution, with existing audit helper beside the new script):

```sh
python3 scripts/inventory_lean_declarations.py \
  problems/fundamental-discriminant-large-prime-factor/sims/LargeFactorBridge26.lean \
  --expected-blob b7f92ecc517462674459893a8785d55ba96db6c1 \
  --revision b8055e12d3c62bee2b327faa8d7cc8bde027d1d6 \
  --out /tmp/large-factor-declarations
```

The same input can be transported without a checkout using the existing source exporter/materializer. Local `--revision` remains a caller label, not a Git ancestry check. Or use the existing [Lean replay workflow](https://github.com/FlareZ123/sniper/actions/workflows/lean-replay.yml) with the exact `source`, `audit_blob`, and `audit_revision` from the lookup and set `audit_declarations: @inventory`. For later pages use `@inventory:16:16` (offset 0..1,000,000; limit 1..32). Leave `problem`, `audit_batch`, `audit_allow_axioms`, and `audit_expected_statements` empty, and `audit_statement_subset` false.

For large standalone sources dominated by generated proof auxiliaries, the optional `@inventory-noninternal:0:32` selector (local `--scope noninternal`) filters the same source-local theorem/axiom environment using Lean's `Name.isInternalDetail` and `isPrivateName` conventions. It reports both the selected and unfiltered declaration totals, paginates only selected names, and still collects every selected declaration's **complete transitive axioms**, including dependencies on omitted private/internal constants. It is not a classification of author-written theorems, not a complete module axiom audit, and does not change standard-kernel replay. Use ordinary `@inventory` to include private and generated declarations. Do not mix either selector with an allowlist or expected statements. Inventory always runs kernel replay irrespective of `audit_kernel_replay`. The workflow uses the existing historical pin verification, checksum-pinned Lean install, and named-audit artifact; no additional workflow or research gate.

Read `manifest.json` for the full page, exact source and OLean digests, and compile/kernel/inventory phase results. Connector-only readers can retrieve the bounded `LEAN-AUDIT-DIAGNOSTIC` job-log lines `inventory_page` and `inventory_row` without downloading the artifact: the header gives total, offset, limit, row count and `next_offset`; each row gives the exact declaration name (or an explicit `name_omitted` flag for names over 1,024 characters), declaration kind, privacy, simple-name eligibility, axiom count, and a type preview capped at 240 characters. Exact axiom and universe-name lists are included when each fits 16 names and 1,024 JSON characters, otherwise the list is null with an explicit omission flag. The page header reports the selected scope and unfiltered total for noninternal mode and a bounded `next_inventory_selector` for continuation with the same pins. The full types and axiom lists remain in the manifest. When the standalone named audit fails with a structured unknown-name error at a requested command line, it also tries a bounded (at most 20-second) suffix lookup in the already compiled, unchanged source module. The manifest's `name_hints` and the reporting step's `namespace_hint` rows list at most four exact public source-local matches per missing name, with the full match count; zero and ambiguous matches remain explicit. Imported and private declarations are excluded. This lookup is optional evidence navigation, not a successful named audit; the original failed exit and empty results remain unchanged. The reporting step still emits `unresolved_requested_names` and a suggested separate `@inventory:0:32` request using the same source and exact pins when more context is needed. The hint program, raw JSON diagnostics and digest are retained in the audit artifact. Offline fixtures run with `python3 scripts/test_audit_lean_axioms.py`; for the real Lean suffix-lookup regression run `SNIPER_LEAN_NAME_HINTS_LIVE=1 python3 scripts/test_lean_missing_name_hints.py`. Use later pages if needed, select fully qualified names from the inventory, and explicitly rerun the named or strict audit. The diagnostic never substitutes names, changes the audit exit code or grants acceptance. Only `inventoried-not-statement-checked` means the inventory succeeded. A nonstandard axiom is surfaced literally, not approved or rejected automatically. This is a bounded theorem-navigation tool (source cap 2 MiB, inventory diagnostics parse cap 4 MiB, 120 seconds per phase); unsupported imports still need the multi-module audit route. The pretty type is not an independently written proposition. Use the existing strict audit to check source-statement correspondence after identifying the intended declarations. This does not constitute a complete proof, mathematical review, novelty assessment, or promotion. As with all other Lean replay, execute only trusted sources.

The local checksum-verified Lean 4.36.0-rc2 run on the large-factor bridge found seven local theorem declarations (three named arithmetic theorems and four generated auxiliaries), all with exactly `propext` and `Quot.sound` as transitive axioms; the analytic density and prime-asymptotic inputs remain unformalized. The pinned fixture also distinguishes a private axiom, a private theorem, a polymorphic theorem and a public theorem depending on that private axiom. Offline tests: `python3 scripts/test_inventory_lean_declarations.py` and `python3 scripts/test_lean_ci_audit.py`; real regression: `SNIPER_LEAN_INVENTORY_LIVE=1 python3 scripts/test_inventory_lean_declarations.py` on the pinned distribution.

### Optional standard-kernel replay before the named audit

Add `--kernel-replay` to the named audit command to independently replay the compiled module's declarations into the standard Lean kernel with the bundled `leanchecker --verbose SniperAuditSource`. Select the direct official distribution `lean` executable (not an elan proxy without the sibling checker). The runner requires an exit-zero replay of the exact target module, records checker binary SHA-256, arguments, status and log digest, and hashes all compiled OLean parts, including private and server parts, before and after the replay and named audit. A failed, missing, timed-out or input-changing replay returns exit 1 without proceeding to the named axiom audit. The manifest's `kernel_replay` is null when not requested; a successful requested replay has status `pass`. Existing callers without the option retain the named-audit behavior.

This addresses a real distinction: ordinary elaboration with `--error=hasSorry` and an empty axiom report can still accept an ill-typed declaration inserted through a metaprogram when kernel checking is disabled. The opt-in real regression constructs precisely that intentionally invalid declaration; ordinary audit exits 0, whereas the kernel replay rejects it with a declaration type mismatch and exits 1. A separate valid split-module fixture passes and records its private/server OLean parts. Run `python3 scripts/test_lean_kernel_replay.py` for offline phase/integrity tests and `SNIPER_LEAN_KERNEL_LIVE=1 python3 scripts/test_lean_kernel_replay.py` with the pinned Lean distribution for the real regression. The offline tests are part of manual layout diagnostics.

This is the same Lean kernel, not an external proof checker or a sandbox: distribution imports are trusted, the input source and toolchain must be trusted, and explicit axioms still need the separate named audit. It establishes neither source-statement correspondence nor mathematical completeness, novelty, or the required independent persistent-identity reviews. Use it where stronger formal evidence is useful; no automatic status promotion, research gate or count change follows.

### Exact reviewer-statement match (optional strict audit)

Use [audit_lean_statements.py](../scripts/audit_lean_statements.py) when a reviewer has independently written the intended Lean propositions. This extends, rather than replaces, the named audit. It always runs standard-kernel replay and the same exact-name axiom audit on the pinned source. Then a separate generated Lean module requires each requested declaration to be a theorem originating in `SniperAuditSource` itself (not an imported theorem, axiom, or proposition-valued definition). For each reviewer type it constructs a kernel theorem declaration whose entire proof expression is the exact constant `mkConst name` with all of its universe parameters supplied as independent symbolic levels. The kernel must accept the type by definitional equality, without elaborating a proof application, coercing it, specializing its hypotheses, or constructing a new proof.

Provide a UTF-8 JSON object with 1–16 distinct exact theorem names as keys (maximum 64 KiB). A legacy string value is a closed, monomorphic, sorry-free Lean proposition. The equivalent explicit monomorphic form is an object with `universes: []` and the same `proposition`. For either explicit form, use an object with exactly `universes` (0–16 distinct simple ASCII universe identifiers in **source declaration parameter order**) and `proposition` (a closed, sorry-free Lean proposition using those symbolic parameters). A universe-polymorphic theorem requires a nonempty list. For example:

```json
{
  "Sample.polyProof": {
    "universes": ["w"],
    "proposition": "forall (A : Type w) (x : A), x = x"
  },
  "Sample.twoProof": {
    "universes": ["u", "v"],
    "proposition": "forall (A : Sort u) (B : Sort v) (x : A) (y : B), x = x ∧ y = y"
  }
}
```

The reviewer may rename universe parameters, but their ordered list must have exactly the source theorem's universe arity. Inspect the explicit universe signature (e.g. `#print Sample.twoProof`) rather than assuming declaration order from the textual type. Each expected type is elaborated in its own universe scope; undeclared universe parameters, unresolved metavariables and fixed-level substitutions for a genuinely polymorphic type are rejected. The kernel checks the bare theorem constant applied only to these symbolic universe parameters, never to concrete levels or term arguments. Legacy strings and explicit empty lists both reject polymorphic declarations; the manifest now records the explicit ordered `universe_parameters` per theorem. Write the types from the mathematical statement independently, expanding source-defined predicates where practical. The existing pinned standalone-source restrictions apply. This checks definitional equality, not arbitrary logical equivalence or correspondence to a natural-language problem. The original source and reviewer terms must both be trusted Lean inputs; this is not a sandbox.

**Statement-local dependency inventory.** Successful strict audits now also retain a per-theorem `statement_dependencies` field in the top-level manifest, derived from the exact elaborated source theorem type and the independently elaborated reviewer type. Each side gives `direct` source-module constants, a name-keyed `nodes` graph (declaration kind and `local_edges`), and an explicit `frontier` if the traversal reaches its 256-node cap. Starting from the literal kernel expressions (including implicit arguments and projections), it follows source-module declaration types, definition values, and inductive constructor lists; theorem proof bodies, opaque values and imported-library bodies are not traversed. A nonempty frontier or a missing node denotes incomplete diagnostic coverage, not a proof failure. This exposes nested local aliases, predicates, generated instances and inductive types that may otherwise remain invisible in the pretty-printed type, and highlights when a reviewer type has expanded them. Inspect the actual definitions at the reviewed revision; the report is syntactic, not normalization, an axiom audit, a sandbox, or a judgment that a natural-language problem was formalized correctly. It does not change statement equality, allowlist, review quorum or promotion criteria. Earlier manifests without this additive field remain valid as historical evidence.

The [expanded finite-affine example](examples/strict-ccz-not-affine.json) checks the pinned `ProjectiveCCZ52.notAffine` theorem ([source at the reviewed revision](https://github.com/FlareZ123/sniper/blob/88b75e66aeeb748e42d530622a89d7619d6784e6/problems/projective-ccz-equivalence/sims/ProjectiveCCZ52.lean), blob `0ad5b49055801ab1c126afe462053328d2703c50`) against a reviewer type spelling out both seven-element function tables and both affine coordinates without source-module aliases. The [integrated CI smoke run 47768812425](https://github.com/FlareZ123/sniper/actions/runs/47768812425) succeeded with `propext,Quot.sound` as the allowed axioms. The local pinned Lean replay and dependency check found the source direct names `ProjectiveCCZ52.h`, `ProjectiveCCZ52.lin`, five source-local nodes including `f` and generated auxiliaries, no unfinished frontier, and no source-local names in the expanded reviewer type. This tests the finite non-CCZ core, **not** the projective-geometry bridge, original-source interpretation, novelty or independent review quorum. To reproduce locally use the same source/blob, `--statements docs/examples/strict-ccz-not-affine.json --allow-axiom propext --allow-axiom Quot.sound` and a new output directory. Focused local Lean fixtures also checked a nested predicate, an inductive with recursive type references, a symbolic-universe theorem, and a 258-definition chain with an explicit 256-node traversal and the exact unfinished frontier. The focused parser checks rejected malformed markers, malformed graphs and a concealed frontier.

Example, using the [expanded rational statements](../problems/overlap-parity-threshold/im-results/organizer-statement-audit-20261205/expected-statements.json) from a local infrastructure smoke test:

```sh
python3 scripts/audit_lean_statements.py problems/overlap-parity-threshold/sims/DesaiParityAgent75.lean \
  --statements problems/overlap-parity-threshold/im-results/organizer-statement-audit-20261205/expected-statements.json \
  --expected-blob a15f1868de50edf0b31bcdf8b5c1cae25fe67f28 \
  --allow-axiom propext --allow-axiom Classical.choice --allow-axiom Quot.sound \
  --out /tmp/desai-statement-audit
```

Exit 0 requires a passing kernel replay, matching statements and only explicitly allowlisted axioms. Exit 2 with manifest status `statements-match-outside-allowlist` means the statement comparison passed but the named audit found additional axioms; exit 1 denotes failed or unparsed evidence. Command-line validation errors can also exit 2, so inspect the manifest. The new output directory contains the exact reviewer JSON, strict manifest, and `named-audit/` with the original named manifest, generated Lean sources and diagnostic logs. The strict check revalidates the original source, compiled module parts, named manifest and named diagnostic hashes before and after the statement run; missing markers, kernel errors or changed inputs fail closed. As with the named audit, an optional `--revision` is a label for local transport; CI checks the actual Git commit and blob.

The [real smoke test](../problems/overlap-parity-threshold/im-results/organizer-statement-audit-20261205/README.md) checked two rational lemmas with definitions expanded. It is not a review of the analytic obligations or the original problem. Offline regression: `python3 scripts/test_audit_lean_statements.py`; `SNIPER_LEAN_STATEMENT_LIVE=1 python3 scripts/test_audit_lean_statements.py` additionally runs the pinned Lean and verifies acceptance of a correct type, rejection of a wrong type/imported theorem/definition/implicit specialization, explicit symbolic one- and two-universe matching (including a commuted maximum), rejection of wrong arity, fixed-level substitution and swapped universe order, and separate outside-allowlist reporting. The [symbolic-universe smoke test](../problems/grundy-total-uniform/im-results/organizer-symbolic-universe-audit-20261205/README.md) passed the full CI audit of four two-universe uniform-cover/matroid-exchange declarations on an exact pinned Agent22 source, expanding the derived predicates and preserving the recursive primitives and literal request. No automatic proof promotion, new approval requirement, or count change follows.

### Named declaration audit in GitHub Actions

The same [manual Lean replay workflow](../.github/workflows/lean-replay.yml) now also runs the named audit without a local checkout. Select one trusted standalone source, leave `problem` empty, and supply these workflow dispatch inputs:

| Input | Example |
|---|---|
| `source` | `problems/overlap-parity-threshold/sims/DesaiParityAgent75.lean` |
| `audit_declarations` | `DesaiParity.kernel_square_bound,DesaiParity.sparse_remainder` |
| `audit_blob` | `a15f1868de50edf0b31bcdf8b5c1cae25fe67f28` |
| `audit_revision` | Optional full commit SHA containing that exact path/blob; default is the dispatch checkout's HEAD |
| `audit_allow_axioms` | `propext,Classical.choice,Quot.sound` (example, not a mandated policy) |
| `audit_expected_statements` | Optional trusted JSON object of independently supplied closed Lean propositions (monomorphic strings or explicit universe/proposition objects above), with keys exactly matching `audit_declarations` by default (see explicit mixed scope below) |

The [CI preparation helper](../scripts/lean_ci_audit.py) validates 1–32 distinct named-only declaration names (1–16 for strict or mixed statement audits), 0–16 distinct exact allowed axiom names, one ordinary tracked problem-local Lean file, the full commit object and mandatory expected blob **before** downloading Lean. If a historical commit is not present in the shallow checkout, it fetches that exact commit, without checking out or running its scripts. The source bytes come from the Git object, not the working tree; the current audit runner independently rechecks the blob before compilation. Named, strict and batch CI audits therefore use a `scripts`-only sparse checkout (with Git fetching exact historical objects on demand); ordinary replay retains its full checkout for existing source/import semantics. The offline pin test also exercises a shallow, blobless sparse checkout with the proof absent from its working tree. A mismatched source pin, symlink, invalid name, inaccessible commit or malformed request fails rather than falling back to current source. Set the optional boolean `audit_kernel_replay` to true to insert the standard-kernel replay before the named audit. It requires the same source and named-audit pins; it is not valid for ordinary replay. Supplying `audit_expected_statements` selects the optional strict audit above and automatically enables kernel replay. The JSON is checked for exact declaration coverage by default (or a proper subset in the explicitly selected mixed mode) before downloading Lean, saved with a digest in the prepared request, and rechecked before running. Its artifact has a strict top-level manifest and `named-audit/` subdirectory; legacy named audits retain their original artifact layout. Leave the text audit inputs empty and both booleans false for unchanged ordinary replay mode.

Download the `lean-audit-<run-id>-<attempt>` artifact for the named audit's original source copy, generated audit commands, logs, compiled module and manifest. The audit uses the same pinned toolchain and 120-second limit per phase (including optional kernel replay); an outside-allowlist result fails the job but preserves available evidence. A failed preparation may have no manifest. The named, strict, inventory and batch workflow also emits `LEAN-AUDIT-DIAGNOSTIC` JSON lines in a best-effort reporting step after audit execution, including the manifest SHA-256, exact recorded source pins, phase statuses, a sample of outside-allowlist declarations/axioms, and a bounded failed-phase log preview per manifest. The existing first and last 1 KiB raw previews now include an additive `error_scan`: scan at most the first 1 MiB of each log for complete Lean JSON records, count structured errors and other nonblank lines, and show up to the first six and last two errors in that scanned prefix (in log order), including file, source positions and up to 600 characters of diagnostic text. `scan_complete`, `scanned_bytes`, `omitted_errors_in_scan` and `data_truncated` explicitly distinguish coverage from sampling; a zero count in an incomplete or non-JSON scan is not evidence that no errors occurred. The `log_line` is the physical log record number, not the Lean source line. All text is escaped on one physical job-log line. Strict nested manifests and numbered batch cases retain separate summaries. Missing or oversized manifests are explicitly reported; a preview can omit errors outside the scanned prefix or sampling budget, declaration types and other details, so the complete artifact remains authoritative. This diagnostic does not change any audit exit code or review status. Offline regressions: `python3 -B scripts/test_lean_audit_diagnostics.py` and `python3 -B scripts/test_lean_log_preview.py`. The source revision and blob are checked against Git in CI; the allowlist is caller-selected, and a passing job still does not establish source-statement correspondence, completeness or novelty. This is opt-in, read-only and not an additional research gate. For historical private/unreachable commits that cannot be fetched, use the existing byte-verified local transport route.

Offline tests: `python3 scripts/test_lean_ci_audit.py` and `python3 scripts/test_lean_ci_statement.py` (included in the manual layout diagnostics). Local smoke testing on Lean 4.36.0-rc2 reproduced the six named declarations of the above exact source blob, each with `propext`, `Classical.choice`, and `Quot.sound` only. A separate synthetic pair of equalities proved by `decide` and `native_decide` distinguished no axiom dependencies from the generated `Smoke.native._native.native_decide.ax_1_1` dependency, returning outside-allowlist status and exit 2. These are tool regression checks, not independent reviews of the mathematical candidate.

### Exact-pinned gzip Lean sources (single standalone audit)

Existing archived formal certificates such as [FourPieceReview102.lean.gz](../problems/sophie-taeuber-arp-perfect-partitions/sims/FourPieceReview102.lean.gz) are accepted by the same named, strict/mixed or inventory CI audit without a second workflow. Use the actual tracked problem-local `.lean.gz` path as `source`, the **compressed archive's Git blob** as `audit_blob`, and its exact containing commit as `audit_revision`. Set `audit_declarations` (or `@inventory`) and the other existing audit options in the ordinary way. The same archive pins are supported in the independent [batch audit](#batch-exact-pinned-named-declaration-audits). Ordinary replay still accepts only uncompressed `.lean` paths; the separate module-bundle audit accepts plain and binary gzip modules, not Base64-wrapped modules.

The current controller checks the archive's ordinary Git file mode, exact path/commit/blob and compressed object size (at most 2 MiB + 64 KiB), independently recomputes its Git blob hash, then decompresses in memory with a strict 2 MiB output limit. Invalid/truncated gzip, non-UTF-8, embedded NUL or Git LFS pointer bytes fail before Lean installation. Before execution it rechecks the exact stored archive, derived text and transport metadata. It executes only the unchanged decoded `.lean` bytes using the existing source-hash, kernel, axiom and optional strict statement checks. Trusted Lean sources only; this does not sandbox their execution.

Connector-authored standalone archives ending in `.lean.gz.b64` use the identical single/batch named, strict/mixed or inventory pipeline. Supply the actual tracked Base64 text path and its Git blob pin, **not** the untracked binary gzip or decoded Lean blob. The controller checks the stored-text size (at most `4*ceil((2 MiB + 64 KiB)/3) + 64 KiB`) and exact Git hash, removes CR/LF wrapping only, requires canonical standard padded Base64, then uses the existing bounded gzip decoder. The original stored text is retained as `source.lean.gz.b64`; `source_transport.format` is `gzip-base64`, with the same archive/decoded fields plus `gzip_blob`, `gzip_sha256` and `gzip_bytes` for the intermediate binary. Before execution all three layers and metadata are checked again. Binary gzip behavior and existing limits on decompressed source and proof execution are unchanged.

Example exact historical named replay: `source=problems/random-sumset-fringe-tail/sims/FringeLaurent11.lean.gz.b64`, `audit_blob=34ff5151a7dc4f1cf2f5aa257c78325f3bda78a0`, `audit_revision=a415d9c48f99a00ececf4605ed49e1912ea93c4e`, `audit_declarations=FringeLaurent11.configs_spec,FringeLaurent11.path_recurrence,FringeLaurent11.weighted_telescope,FringeLaurent11.low_interval,FringeLaurent11.high_interval`, `audit_allow_axioms=propext,Classical.choice,Quot.sound`, `audit_kernel_replay=true`. These are supporting finite-path and algebraic lemmas, not the entire analytic Laurent expansion. Offline tests additionally cover wrapped text, wrong layer pins, malformed/noncanonical Base64, malformed/oversized gzip, and archive/decoded/metadata tampering; a Base64 single-source run executes the batch regression too.

The final top-level manifest records `source` as the original archive path and `claimed_revision` as its containing commit. Its `source_blob` and `source_sha256` refer to the **decoded** source, not a tracked Git object at that path. The `source_transport` object records format, archive/decoded Git blob hashes, SHA-256 digests and byte lengths separately; the original archive bytes are retained as `source.lean.gz` or `source.lean.gz.b64` in the audit artifact. For strict/mixed audits the nested named manifest remains hash-pinned by the original strict auditor; use the top-level transport object for archive provenance. The bounded CI diagnostic includes both pins. Do not copy the decoded blob into a future `audit_blob` request for the archive. A successful job is exact compressed-to-decoded formal evidence, not a new mathematical review, source-fidelity or novelty decision.

Example inventory request for the previously archived scalar certificate (a reproduction, not a new review): `source=problems/sophie-taeuber-arp-perfect-partitions/sims/FourPieceReview102.lean.gz`, `audit_blob=5017f1df7f7f7bb53ed0e488d7c5513ab79df811`, `audit_revision=4b75fb990a3fd9745595f0a9eb946a794d8bbd36`, `audit_declarations=@inventory`. Leave the other named audit options empty/false. Offline regressions cover valid named/strict/inventory forwarding, mismatched pins, symlinks, malformed/oversized archives, decoded-byte and metadata tampering. Run `python3 scripts/test_lean_ci_audit.py` and `python3 scripts/test_lean_audit_diagnostics.py`; the gzip CI path runs both before preparation.

### Explicit mixed scope: named audit plus selected statement matches

When several named declarations share one source but independent expected propositions are ready for only some, use the explicit mixed mode instead of recompiling the same source twice. Default strict audits still require exact statement coverage. Mixed mode requires a **nonempty proper subset** of the named declarations, with no unknown names. All named declarations are checked by the same named audit and standard kernel replay; exact theorem-origin, universe, proposition and dependency-inventory checks apply only to the independently supplied statement subset. The top-level manifest records `statement_scope: "proper-subset"`, all `declarations`, `statement_declarations`, `named_only_declarations` and, on success, the exact `matched_declarations`. Its distinct success status is `subset-statements-match-within-allowlist` (exit 0) or `subset-statements-match-outside-allowlist` (exit 2, based on **all** named declarations). Failure is still exit 1 or a rejected input. Do not interpret named-only declarations as statement-matched, or either status as natural-language statement fidelity or proof promotion.

For local standalone audit, provide the existing expected-statements JSON and repeat `--named-declaration` for **every** name to audit, including those in the JSON. For CI, provide the existing source/blob/revision/allowlist/declarations and proper-subset expected JSON, and set `audit_statement_subset: true`; leave `problem` and `audit_batch` empty. The ordinary strict and named modes, batch requests and independent multi-module audit are unchanged. Offline scope, pin and forwarding tests are in `test_lean_ci_statement.py`. The real mixed-scope test is included in `SNIPER_LEAN_MIXED_LIVE=1 python3 scripts/test_lean_ci_statement.py` and distinguishes a valid match, an outside-allowlist named-only declaration, and a wrong proposition.

**Live candidate replay.** [Successful run 47914587453](https://github.com/FlareZ123/sniper/actions/runs/47914587453) on 2026-12-07 used the [literal dispatch example](examples/mixed-locally-linear40-dispatch.json), matching the exact request from [earlier rejected run 47828188103](https://github.com/FlareZ123/sniper/actions/runs/47828188103) plus the explicit subset flag. The historical source revision is `f403ba0d128c999e2c5cfcfe010bdfe8511e45e7`, source blob `aa0f12847a10a71b984371489a922d88a5eb9024`; the runner checkout was `393e687c6c5d71a63f95e1f6415b7eabeea0a982`. Offline regressions, live mixed-scope regressions and the named/strict mixed candidate audit completed successfully. Four declarations were selected for named audit, but only `LocallyLinear40.sharpness` for exact type matching; `separator_obstruction`, `family_properties`, and `family_nontraceable` are named-only. The expected type intentionally retains the original source-defined graph predicates; this does not independently establish that their definitions match the paper. [Artifact](https://github.com/FlareZ123/sniper/actions/runs/47914587453/artifacts/16102640924) contains the full manifest and diagnostics (artifact digest `sha256:70f9a40323a1843486b3a3b279b2432f3517eae65e1f531928b92647627c4dba`, expires 2027-01-06). This is an infrastructure smoke replay and additional formal evidence, not a second persistent-identity mathematical review or novelty determination.

### Batch exact-pinned named declaration audits

When several proof files or disjoint declaration groups from a large standalone proof are ready for a named or strict statement audit, the same manual Lean replay workflow accepts optional `audit_batch`: one JSON array of 2–4 requests, at most 60 KiB of UTF-8. Each request specifies an ordinary tracked problem-local `.lean`, `.lean.gz` or `.lean.gz.b64` path (`source`), exact historical full commit SHA (`revision`), exact Git blob SHA (`blob`), and 1–16 distinct fully qualified theorem/declaration names (`declarations`). For compressed entries the blob is the tracked **archive** SHA, not the intermediate gzip or decoded source SHA; plain and both compressed standalone formats may be mixed. For example, the following is a template; substitute the actual full commits, blobs and declaration names:

```json
[
  {
    "source": "problems/first/sims/proof.lean",
    "revision": "<40-lowercase-hex-commit>",
    "blob": "<40-lowercase-hex-blob>",
    "declarations": ["First.theorem"],
    "allowed_axioms": ["propext", "Classical.choice", "Quot.sound"],
    "kernel_replay": true
  },
  {
    "source": "problems/second/sims/proof.lean",
    "revision": "<40-lowercase-hex-commit>",
    "blob": "<40-lowercase-hex-blob>",
    "declarations": ["Second.theorem"],
    "expected_statements": {"Second.theorem": "True"}
  }
]
```

Leave `problem` and all individual audit options empty/false; the default single `source` input is ignored in batch mode. The optional `allowed_axioms` is an explicit array (empty by default); `kernel_replay` defaults to true per entry. Optional trusted `expected_statements` selects the same strict statement check, requiring matching declaration names and kernel replay. For a single standalone source with one common axiom allowlist and up to 32 named declarations, prefer the single named audit to avoid repeated compilation/kernel replay. Strict or mixed statement audits remain limited to 16 selected names. For larger named-only requests or multiple independent strict/allowlist scopes, use separate batch groups of at most 16 names, repeating the exact `source`, `revision`, and `blob` as needed (at most four total entries, up to 64 names). All groups at the same path/revision must use the same blob and pairwise disjoint declaration lists; conflicting pins or overlapping names are rejected before preparation. Each group retains its own allowlist, strict expected statements and kernel-replay setting. The runner compiles and checks each group independently, not once for the union; combine small groups when possible to save work. Unlike ordinary replay, every entry needs an explicit commit and blob.

The [batch helper](../scripts/lean_ci_batch.py) runs the existing exact Git preparation independently for every entry, refuses the entire preparation if any pin or request is invalid, and verifies prepared request/source/statement identities again before audit. A single pinned Lean installation serves up to four serial independent audits (120 seconds per phase, 45-minute overall batch limit; ordinary and single named replay retain their 20-minute job limit). Each audit retains its existing manifest and diagnostics under numbered directories; the top-level batch manifest checkpoints each result, including not-run, running, pass, outside-allowlist, fail and error. For gzip cases, preparation uses the existing bounded decoder (2 MiB decoded, 2 MiB + 64 KiB compressed), and both the initial batch preflight and per-case preflight independently verify the retained archive, decoded bytes and derived transport metadata against the literal archive pin. The standalone audit repeats that check and preserves the archive and compressed/decoded hashes in its numbered artifact; the batch manifest retains the original request and transport metadata. No decompressed file is substituted for a tracked archive pin. A failed or outside-allowlist audit does not suppress later independent checks, but the job succeeds only if every audit passes. The artifact is `lean-audit-batch-<run-id>-<attempt>`.

Local use with a checkout: `python3 scripts/lean_ci_batch.py prepare --requests requests.json --out prepared` (add `--fetch-missing` to fetch exact absent historical commits), then `python3 scripts/lean_ci_batch.py run --prepared prepared --out audit`. Offline regression tests: `python3 scripts/test_lean_ci_batch.py`. Use a separate job for long or dependent proofs; this route does not establish mathematical completeness, novelty, source-statement fidelity, or independent reviewer status, and adds no gate.

### Exact-pinned multi-module Lean audit

The [module-bundle audit](../scripts/audit_lean_module_bundle.py) supports two to eight flat, distinct Lean modules from the same problem when the final theorem imports earlier problem-local modules. It preserves their original module basenames rather than concatenating or renaming sources. Supply one immutable commit, each ordinary tracked `.lean` or `.lean.gz` source path and exact Git blob in dependency order, 1–16 exact exported theorem names from the last module by default (or an explicit origin map described below), and an explicit axiom allowlist (default empty). Optional expected statements use the same symbolic-universe JSON format as the strict standalone audit. The statement dependency graph covers all supplied modules, not just the last. The [matroid strong-arboricity example](examples/matroid-strong-arboricity-module-audit.json) pins both original modules and states the independent-partition and every-circuit-deletion conclusions explicitly; it still refers to the source rank structure and cardinality definition.

For compressed modules the pin is the tracked **archive** Git blob, not the decoded Lean blob. The existing bounded gzip decoder validates the exact archive and UTF-8 source; preparation retains both copies, and run re-decodes the archive and compares the flat `.lean` bytes before compilation. The manifest and CLI report each compressed module's archive and decoded Git/SHA-256 identities and byte counts. Both copies are checked between all compile, kernel and declaration/statement phases. Plain and compressed modules may be mixed; equal flat basenames (including `Base.lean` versus `Base.lean.gz`) are rejected. The aggregate expanded limit is 2 MiB and the aggregate stored-byte limit is 2 MiB + 64 KiB. No axiom, origin, kernel, or statement guard is relaxed. Use exact Git-pinned preparation, the workflow, or the [explicit connector-page route](#local-multi-module-audit-from-verified-connector-pages-no-checkout) for gzip modules.

From a checkout, with the official pinned Lean on PATH:

```sh
python3 scripts/audit_lean_module_bundle.py prepare --request docs/examples/matroid-strong-arboricity-module-audit.json --fetch-missing --out /tmp/lean-bundle-prepared
python3 scripts/audit_lean_module_bundle.py run --prepared /tmp/lean-bundle-prepared --out /tmp/lean-bundle-audit
```

Or dispatch [the read-only module audit workflow](../.github/workflows/lean-module-audit.yml) with the request JSON as its single input. It uses a scripts-only sparse checkout; the exact historical sources are fetched and read from immutable Git objects, not from historical scripts or a working tree. The 2 MiB aggregate source cap, flat-module restriction and dependency order are intentional. The job limit is 45 minutes (120 seconds per individual compile, kernel replay or declaration/type phase), sufficient for the expanded eight-module bound. For example, `EdgeTransport64` in the infinite-group-label-palette dossier depends transitively on five local modules: `CactusClosure2`, `CactusDecomposition106`, `RootedBlock106`, `OrdinaryCactus106`, and `EdgeTransport64` in that valid dependency order. A standalone replay or four-module request cannot cover that closure. Use the actual revision and all five exact source/blob pins; any upstream compilation error still fails the audit, with no change to mathematical status. The runner compiles each module with sorry treated as an error, replays **each** compiled local module with the official leanchecker, checks each named theorem is exported from its exact requested module (the final module by default), and reports its transitive axioms. The strict mode kernel-checks the exact target constant against each supplied closed proposition and reports local statement dependencies. Source, generated check and compiled OLean-part hashes are checked between phases. The manifest and logs preserve per-module evidence; exit 0 means matching requested checks within the caller's allowlist, 2 means outside it, and other failure is not acceptance. Tests: `python3 scripts/test_lean_module_audit.py` (real Lean cases run when Lean is on PATH). Trusted sources only; this does not sandbox Lean, establish the interpretation of a source-local definition, certify novelty, count a new solution or replace either independent reviewer.

#### Discover declarations in an exact local module before a named audit

The same bundle workflow and local `prepare` / `run` commands accept an inventory request **instead of** the named/strict audit fields. For example, take the exact two-module [matroid request](examples/matroid-strong-arboricity-module-audit.json), keep only its `revision` and `modules`, and add:

```json
"inventory": {"module": "Rank18", "offset": 0, "limit": 16}
```

This is a JSON field to insert in the request object, not a standalone request. The module must be an exact basename in the supplied bundle; omit it to use the final module. Offset defaults to 0 (0–1,000,000), limit defaults to 16 (1–32). The target-planner form and verified connector-page preparation accept the same inventory field. Do not mix it with `declarations`, `declaration_modules`, `allowed_axioms`, `expected_statements`, or `statement_subset`.

All supplied modules still undergo the unchanged exact-byte preparation, compilation and individual kernel replays. The generated inventory imports the selected module and uses Lean's own declaration-origin and transitive axiom metadata to list only that module's theorem/axiom constants, including private names present in the environment; imported library and other local-module declarations are excluded. Results are ordered by exact name with bounded types, universe parameters, transitive axiom names, and a flag for simple nonprivate names suitable for later named audits. The manifest contains `inventory_request`, `inventory`, and `inventory_page` (including `next_offset`); the workflow prints the bounded page and retains the diagnostics. Repeat the request with the returned offset if needed. A successful inventory ends with `inventoried-not-statement-checked`: it is **not** an allowlist verdict, independent statement check, or solution promotion. Use the same immutable source pins in a later named/strict audit with independently formulated statements.

#### Audit declarations from multiple exact local modules

When the final import target exposes relevant theorems from earlier pinned modules, add an optional `declaration_modules` object to the existing request. It must map **every** name in `declarations` to the exact basename (without `.lean`) of its defining supplied module. For example, with `Base.lean` followed by `Final.lean` in the exact ordered bundle:

```json
{
  "declarations": ["Example.baseLemma", "Example.finalTheorem"],
  "declaration_modules": {
    "Example.baseLemma": "Base",
    "Example.finalTheorem": "Final"
  }
}
```

These are illustrative names, not a complete dispatch request. The final module is still the sole local import target; requested constants must be visible from that environment. Every supplied module remains byte-pinned, compiled and kernel-replayed. Lean checks the defining module for each requested theorem, not just membership in the bundle, and the same exact origin is checked in strict statement mode (including symbolic universes). The named audit still covers all declarations and their transitive axioms, even when strict propositions cover only an explicit proper subset. The manifest records `declaration_modules` and the separate `target_module`. Omitting the map preserves the original last-module-only rule; missing, additional, nonstring or nonlocal mapping entries are rejected. No automatic guessing from namespaces or weakening of the origin guard. The automatic dependency planner and offline connector-page route accept the same optional field; the map must refer to the actual resolved closure.

The regression covers exact mixed-origin statement matches, wrong origin despite a valid supplied module, and wrong proposition. The need was demonstrated by [run 48464730999](https://github.com/FlareZ123/sniper/actions/runs/48464730999), which replayed seven modules but correctly rejected two `ParityCoeffAgent14` declarations when the request defaulted to the final `ParityGroupAgent14` module. This option enables a single explicit audit, not a mathematical verdict or new verification gate.

#### Automatic dependency closure from a single exact target

The same read-only module audit workflow accepts an alternative request with a literal `target` object **instead of** the `modules` array. Use the same exact commit and target blob, with either the declaration list and optional axiom and statement settings or the inventory field; for example:

```json
{
  "revision": "FULL_40_HEX_COMMIT",
  "target": {"source": "problems/example/sims/Target.lean", "blob": "FULL_40_HEX_BLOB"},
  "declarations": ["Target.mainTheorem"],
  "allowed_axioms": ["propext", "Classical.choice", "Quot.sound"]
}
```

Replace the example paths and pins with real ones. The planner uses the pinned official Lean executable's `--deps` header parser, not a regular-expression guess. It inventories flat module basenames of both `.lean` and `.lean.gz` in the target's **same tracked problem directory** at the exact revision, reads and hashes only the transitive sources (bounded decoding for compressed sources), and derives a dependency-first order with the designated target last. Temporary empty OLean files let the header parser resolve local names without compiling or elaborating their bodies; the stubs are discarded before preparation and never enter the audit. It refuses ambiguous imported basenames, cycles, unsupported/shadowing modules, missing imports, a target pin mismatch, more than 512 flat candidates, more than eight modules, over 2 MiB of decoded source or over 2 MiB + 64 KiB of stored source. A standalone target should use the existing standalone audit. Dotted problem-local module hierarchies, other dossiers and external package imports are outside this flat-bundle route.

The workflow saves the original request, resolved `module-planned.json` and `module-graph.json` in the audit artifact. Planning is not verification: the original exact-pinned preparation, compilation, kernel replays, named theorem/axiom checks and optional strict propositions run unchanged on the derived request. An upstream proof error still fails the audit. Explicit ordered requests retain their original behavior. This is optional convenience, not a new review gate.

For local planning in a checkout with the pinned Lean available:

```sh
python3 scripts/plan_lean_module_audit.py --request target.json --out ordered.json --graph graph.json
python3 scripts/audit_lean_module_bundle.py prepare --request ordered.json --out prepared
python3 scripts/audit_lean_module_bundle.py run --prepared prepared --out audit
```

Regression tests: `python3 scripts/test_plan_lean_module_audit.py` (real header-parser cases require Lean on PATH).

#### Mixed statement scope for module bundles

When several exported theorems from the final module are ready for a named audit but independently formulated expected types are available for only some, set `"statement_subset": true` in the same request JSON and provide `expected_statements` for a **nonempty proper subset** of `declarations`. Default strict requests still require exact coverage; setting the flag with missing, empty, foreign or full-coverage statements is rejected. All selected declarations must be exact theorem constants from the final module by default, or from their explicitly mapped defining modules, and remain subject to the same named transitive-axiom audit. Every local module is still compiled and replayed with leanchecker. Exact type matching and statement dependency inventories apply only to the explicitly selected subset. The manifest distinguishes `statement_scope: "proper-subset"`, `statement_declarations`, `named_only_declarations`, and the successfully `matched_declarations`. Success is `subset-statements-match-within-allowlist` (exit 0) or `subset-statements-match-outside-allowlist` (exit 2, based on **all** named declarations). A failed statement check remains a failure, never an implicit named-only fallback. The CI job prints a bounded manifest digest, exact revision and module source/blob pins, per-module compile/kernel phases, and final audit/statement/inventory phase states on success and failure. On a failure it previews the last failing phase (or last executed phase for an unparsed result or changed input) using the shared `LEAN-AUDIT-DIAGNOSTIC` error scan; successful and unrun module logs are not dumped. Non-JSON failure logs receive a 4 KiB tail and a 1 KiB head; missing or nonordinary selected logs are explicit. The original request is passed only to its validation step rather than repeated in every job-step environment. Complete logs and manifest remain in the artifact and retain the same acceptance criteria. For a local audit directory, use `python3 scripts/lean_audit_diagnostics.py /tmp/lean-bundle-audit --module`. Regression: `python3 scripts/test_lean_audit_diagnostics.py`. The same optional request works for checkout and connector-page transport. Real-Lean regression tests exercise both successful and failing mixed scope, including a named-only axiom outside the allowlist, a wrong expected proposition, and a declaration from the wrong module. It creates no mathematical status decision or new research gate.

#### Local multi-module audit from verified connector pages (no checkout)

Use the existing [paginated source transport](#connector-only-paginated-source-transport) for each of the 2–8 exact paths in the audit request, with the same revision and explicit blob pin. Save all complete page JSON objects in a directory (including page 0 for each file). Copy the current module-audit script and its existing Python dependencies (`audit_lean_axioms.py`, `audit_lean_statements.py`, `replay_lean.py`, `lean_ci_audit.py`, `materialize_source_chunks.py`, and `inventory_lean_declarations.py`) together into a local scripts directory. Use the same literal request JSON as the checkout/CI route:

```sh
python3 scripts/audit_lean_module_bundle.py prepare-chunks --request request.json --out /tmp/lean-bundle-prepared /tmp/pages/*.json
python3 scripts/audit_lean_module_bundle.py run --prepared /tmp/lean-bundle-prepared --out /tmp/lean-bundle-audit
```

The page assembler verifies completeness, canonical base64, stored byte size and full Git blob SHA-1; preparation additionally requires exact equality of the requested commit, path set and every blob pin. For an explicit `.lean.gz` module use the same `sourceChunk` pages of the **tracked archive** (not decoded text), and put its archive blob in the request. Plain modules still require ordinary UTF-8. Only the exact gzip paths in a validated module request opt in to binary page assembly; ordinary source materialization remains text-only. Preparation uses the existing bounded gzip decoder, validates the decoded UTF-8 and 2 MiB aggregate expanded limit, and preserves both the archive and decoded `.lean`. Run reassembles the original pages, compares the stored archive bytes, re-decodes, checks the flat source, and records the archive/decoded identities per module. The text-only immutable-blob continuation helper is not a binary archive reader; use ordinary revision-pinned `sourceChunk`/`sourceChunkContinuation` for archives. The page route retains the assembler's combined 512 KiB and 128-page bounds; only module-audit preparation opts into up to eight files, while ordinary source materialization still accepts at most four. It preserves dependency order and original module basenames. Preparation never executes source code. The run command reassembles and checks the retained source pages before compiling, preserves them in the audit output, and records the page/source hashes under `source_transport` in the audit manifest. The ordinary checkout/CI route is unchanged. This establishes transport integrity, not independent historical Git ancestry; it does not change mathematical review or allowlist requirements. The same trusted-source warning applies.

[Real-Lean regression and a different two-module graph audit](https://github.com/FlareZ123/sniper/actions/runs/47817188844) passed on 2026-12-07. The six module-audit tests include the offline connector-page preparation/replay and corrupted-page rejection. The actual graph audit also passed both module kernel checks and exact expanded junction propositions; see the [pinned request and result](../problems/cubic-geodetic-blocks/im-results/organizer-adjacent-triangles-module-audit.md). No mathematical review status changes.

The first end-to-end [successful smoke run](https://github.com/FlareZ123/sniper/actions/runs/47794262955) used the exact matroid example. Both local modules passed leanchecker and both expanded theorem propositions matched with exactly the three standard axioms. The [durable evidence record](../problems/matroid-strong-arboricity/im-results/organizer-multi-module-kernel-audit.md) records the source pins, artifact digest and scope; the standalone and bundle regressions passed.

### Connector-only local Lean replay (no checkout)

#### Bootstrap the supplied split archive

For the supplied `/mnt/data/lean-4.36.0-rc2-linux.zip.001` and `.002` uploads, the combined ZIP contains **one nested official `.tar.zst`**, not the unpacked Lean directory. Extract both layers and verify the same pinned archive SHA-256 as the CI workflows:

```sh
mkdir -p /tmp/sniper-lean
cat /mnt/data/lean-4.36.0-rc2-linux.zip.001 /mnt/data/lean-4.36.0-rc2-linux.zip.002 > /tmp/sniper-lean/distribution.zip
unzip -o -q /tmp/sniper-lean/distribution.zip -d /tmp/sniper-lean
cd /tmp/sniper-lean
printf '%s  %s\n' '0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b' 'lean-4.36.0-rc2-linux.tar.zst' | sha256sum --check &&
tar --zstd -xf lean-4.36.0-rc2-linux.tar.zst &&
export PATH="/tmp/sniper-lean/lean-4.36.0-rc2-linux/bin:$PATH" &&
lean --version
```

This exact nested archive and SHA-256 were verified locally on 2026-12-07; the executable reported Lean 4.36.0-rc2, commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. Do not skip the second extraction. If any command fails, stop and diagnose before executing proofs. Use the existing CI workflow if the local toolchain is unavailable.


If the shell cannot clone the repository but can run the supplied Lean toolchain, use the optional read-only [Lean bundle exporter](../scripts/connector_lean_bundle.js). Paste all three functions (`bundleProblemFiles`, `leanReplayBundle`, and `problemSourceBundle`) into Code Mode and run:

```js
text(await leanReplayBundle({files:[{path:"problems/cubic-induced-cycle-domination-threshold/sims/threshold-block.lean"}]}));
```

It resolves `main` once (or accepts an explicit full `revision`), walks only the requested ordinary tracked paths through complete immutable **direct** Git trees, and fetches exact base64 bytes. Shared directory metadata is cached within a small bundle; no recursive problem inventory is required. This avoids oversized unrelated tree responses on growing problem dossiers. Supply `expectedBlob` on a file to enforce a specific full reviewed blob SHA. Select 1–4 distinct sources in one problem, at most 6,000 total source bytes by default (`maxBytes` up to 8,000); over-limit, truncated, nonordinary and inconsistent selections fail rather than silently dropping files. Reduce a selection if the displayed JSON is truncated. Larger proofs or sources needing a full checkout still use the existing replay workflow.

Copy the returned JSON verbatim into a local `bundle.json` (a quoted shell heredoc works); copy the current [standalone replay runner](../scripts/replay_lean.py) into the shell once if there is no clone. With the pinned Lean executable on `PATH`:

```sh
python3 /tmp/replay_lean.py --bundle /tmp/bundle.json --out /tmp/lean-bundle-replay
```

The runner verifies canonical base64, UTF-8 bytes, size and the Git blob SHA-1 of every source before materializing or running anything. It needs no Git checkout and writes the original bundle, isolated source copies, logs and the same schema-2 checkpointed manifest (`input_kind: connector-bundle`, `tracked_changes: null`, source blob pins and bundle SHA-256). A source that differs from its verified bytes before replay is not executed. The offline hash check establishes transport integrity; the exporter supplies the revision/path association, not an offline proof of Git ancestry. This mode does not fetch package dependencies or build imports; use the full checkout for dependency-heavy proofs. Replay only reviewed/trusted sources: as with the existing runner, Lean elaboration may execute native code, and this is not a new sandbox. A pass is not an independent mathematical or novelty review.

Offline tests: `node scripts/test_connector_lean_bundle.js`, `python3 scripts/test_replay_lean_bundle.py`, and `python3 scripts/test_replay_lean.py`; included in the existing manual layout diagnostics. [A real no-checkout smoke replay](../problems/cubic-induced-cycle-domination-threshold/im-results/organizer-bundle-replay-20261201T1937Z/manifest.json) preserves the transported certificate and original diagnostic log.

If the local Lean runtime is unavailable, use the [manual Lean replay workflow](../.github/workflows/lean-replay.yml) ([run history](https://github.com/FlareZ123/sniper/actions/workflows/lean-replay.yml)). Supply one exact tracked problem-local `.lean` path from `--list`, or set the optional `problem` input to an exact directory name (for example `balanced-domination-complexity`; when supplied it overrides `source`). Problem-scoped CI accepts 1–4 tracked files and rejects larger or empty selections before installing Lean. The workflow validates all selected paths, downloads the pinned official Linux Lean 4.36.0-rc2 archive once and verifies its SHA-256, then calls the same serial replay runner with a 120-second timeout per proof. The job has a 20-minute overall limit and read-only repository permissions. Download the run's `lean-replay-<run-id>-<attempt>` artifact for its manifest and diagnostics (also uploaded after proof failure when available). Failed ordinary replay also prints the shared bounded `LEAN-AUDIT-DIAGNOSTIC` structured error scan and escaped head/tail previews (4 KiB tail for non-JSON logs), without changing the replay exit status. This is an opt-in single-file or bounded problem-level check, not a bulk CI gate or automatic proof review. Use the local runner for custom toolchains, longer timeouts, or multi-file checks.

A passing replay is only evidence that this source elaborated successfully at the logged toolchain and configuration. Review any `#print axioms` output, explicit axioms and `native_decide` trust dependencies separately; the runner does not enumerate every theorem's transitive axioms or establish source-statement correspondence, mathematical completeness or novelty. Preserve relevant manifests/logs alongside the particular problem's verification evidence; do not increment the verified-solution count based on replay alone.

### Connector-only local computational reproduction (non-Lean)

The same [read-only bundle exporter](../scripts/connector_lean_bundle.js) also exports ordinary tracked problem-local text sources such as Python or C++ checkers and small JSON/CSV data files. Paste all three functions into Code Mode, then select 1–4 exact paths from one problem at a single revision, optionally supplying `expectedBlob` to enforce the reviewed source pin:

```js
text(await problemSourceBundle({files:[{path:"problems/minimal-fort-exponential-growth/sims/fort-growth-check-agent17.py",expectedBlob:"376f1576baf40fd11db61a523ef536ade18f8b40"}]}));
```

As for Lean, the default byte cap is 6,000 (maximum 8,000); over-limit or inconsistent selections fail, rather than silently dropping files. Copy the complete JSON into a local `bundle.json` and copy the standalone [source materializer](../scripts/materialize_source_bundle.py) if no checkout is available:

```sh
python3 /tmp/materialize_source_bundle.py /tmp/bundle.json --out /tmp/verified-sources
```

The materializer validates the complete JSON before writing: ordinary safe problem-local paths, unique keys and paths, one problem, canonical base64, UTF-8 bytes, size, Git blob SHA-1, and the total byte cap. It rejects NUL-containing files, LFS pointers and file/directory collisions. It creates a new directory with `bundle.json`, `sources/` preserving repository-relative paths, and `manifest.json` recording revision, bundle SHA-256, per-source blob SHA and SHA-256, and `execution: not-run`. **Nothing is compiled or executed by the materializer.** Inspect the source and dependency requirements, then choose a separate trusted local reproduction command. Offline hashes establish byte integrity, not Git ancestry or mathematical correctness. Larger or dependency-heavy experiments still use a checkout or CI. The existing Lean bundle schema and replay command are unchanged.

Offline tests: `node scripts/test_connector_lean_bundle.js` and `python3 scripts/test_materialize_source_bundle.py` (also included in the existing manual layout diagnostics). A real smoke test exported the 1,444-byte pinned minimal-fort checker at revision `20fd72af301a868b01a2c5d3eee281e0c4461274`, materialized it without a checkout, and separately ran Python 3.13.5: all 33 finite wedge cases and both integer rate comparisons passed. See the [original bundle](../problems/minimal-fort-exponential-growth/im-results/organizer-source-bundle-smoke-20261201T2043Z/bundle.json), [materialization manifest](../problems/minimal-fort-exponential-growth/im-results/organizer-source-bundle-smoke-20261201T2043Z/manifest.json) and [separate replay log](../problems/minimal-fort-exponential-growth/im-results/organizer-source-bundle-smoke-20261201T2043Z/replay.log). This is transport/reproduction evidence, not an independent mathematical or novelty review.

### Connector-only paginated source transport

For a larger tracked problem-local source that exceeds the small-bundle cap, paste [sourceChunk](../scripts/connector_source_chunks.js) into Code Mode. Request one 4,500-byte page at a time:

```js
text(await sourceChunk({path:"problems/maximal-outerplanar-isolation-packing/sims/ChordalCertificate.lean"}));
text(await sourceChunk({path:"problems/maximal-outerplanar-isolation-packing/sims/ChordalCertificate.lean",revision:"<returned revision>",expectedBlob:"<returned blob_sha>",index:1}));
```

Save each complete returned JSON object as a separate page file. Continue through index `total_chunks - 1` using the **same revision and blob pin**. The exporter descends only the exact path through complete immutable direct Git trees and fetches the complete base64 blob per page; it rejects a mismatched pin, nonordinary source, incomplete tree, invalid size or source larger than 512 KiB. For larger or dependency-heavy workloads a checkout or CI remains preferable.

For subsequent pages, the optional `sourceChunkContinuation({firstPage,index})` uses the actual complete index-0 object returned by `sourceChunk` (paste both functions). It fetches the pinned file directly, avoiding all repeated tree/commit lookups per page; the initial tree validation is still required. If the original commit has been pruned, explicitly set `allowEquivalentHead:true` to try the same path at a fresh pinned head **only** after a not-found error. Continuation requires exactly the original blob SHA, original size and identical first-page bytes, and retains the original revision in the returned page; changed or unavailable blobs fail rather than mixing revisions. Do not construct a first page from guessed metadata. The offline assembler still verifies the complete Git blob hash and does not establish historical ancestry independently. This optimization does not change source execution, review criteria or the page schema.

If the original revision is gone **and the current path has changed**, use `pinnedSourceChunkContinuation({firstPage,index})` instead. Include `gitTextBlobIdentity` from [the canonical index reader](../scripts/connector_index_snapshot.js) and the source chunk helper. This route reads the exact immutable Git blob directly, verifies its full UTF-8 Git object hash and byte size, and reuses the ordinary continuation's first-page checks. It does not need the original commit or current path. It preserves the original revision and blob in the returned page; if the blob itself has been pruned, the request fails. Do not construct a first page from guessed metadata. The offline assembler remains mandatory for checking the complete reconstructed source. On a shell without a clone, copy the standalone [chunk assembler](../scripts/materialize_source_chunks.py) and run:

```sh
python3 /tmp/materialize_source_chunks.py /tmp/pages/*.json --out /tmp/verified-large-sources
```

The assembler accepts 1–4 distinct files from one problem at one revision (combined 512 KiB, at most 128 pages), rejects missing/duplicate/mixed pages, validates canonical base64 and exact full Git blob SHA-1 after assembly, checks UTF-8 and safe ordinary paths, and writes the original pages, reconstructed sources and a SHA-256 manifest. Pages may arrive out of order and may split a UTF-8 character; no source is executed. Do not run materialized code until inspected; the offline hash check establishes transport integrity, not Git ancestry or mathematical correctness. For Lean, run the pinned executable separately on the verified source, recording the version, exact blob, exit code and diagnostics. Existing small-bundle/replay commands are unchanged.

Regression tests: `node scripts/test_connector_source_chunks.js` and `python3 scripts/test_materialize_source_chunks.py`, included in the existing manual diagnostics. A [real two-page smoke test and Lean compatibility repair](../problems/maximal-outerplanar-isolation-packing/im-results/organizer-chunk-replay-20261201T2114Z/README.md) transported the 8,138-byte chordal certificate, rejected an initial transcription error, reproduced the original compilation failure, then passed the mechanically repaired source under Lean 4.36.0-rc2.

## Pinned primary-source TeX evidence (arXiv)

When an original-problem candidate is blocked on inaccessible arXiv full text, use the manual [Pinned arXiv TeX source evidence workflow](../.github/workflows/arxiv-source-evidence.yml) instead of creating one-off network workflows. It requests a **modern, explicitly versioned** arXiv e-print from two fixed HTTPS endpoints, never substitutes a newer version, and searches TeX source without typesetting, executing or extracting any archive onto the filesystem. Use the exact source ID already specified by the dossier. Example inputs:

- `arxiv_id: 2608.27972v1`
- `terms: \begin{problem};structural characterization;characterize graphs`

Supply 1–12 nonempty, printable, priority-ordered literal terms separated by semicolons (at most 160 characters per term). Put the term whose excerpt is most useful first. Later terms retain their own first matching location even when an earlier term fills the 40-location list. The run title identifies the requested arXiv version, so concurrent source jobs can be distinguished without reading logs.

The read-only workflow runs the offline parser regression first. Its bounded JSON report includes the requested endpoint, downloaded archive SHA-256, exact TeX-member SHA-256 hashes and line counts, literal matching-line counts (including each term’s first matching member/line, or null), priority-ordered locations (up to 40), and **one short partial excerpt** from the first matched term in priority order (at most 25 whitespace-delimited tokens and 400 characters). It does not publish downloaded archives or complete papers to this public repository. Each member reports its text view and undecodable-byte count. Valid UTF-8 uses the usual Unicode case-insensitive search; a non-UTF-8 member uses a reversible UTF-8 surrogateescape view internally, with ASCII-only case-insensitive literal matching and original byte hashes. Non-ASCII terms skip such members explicitly in `skipped_non_utf8_members`: a zero count with skipped members is not absence from the complete source. Excerpts display undecodable bytes as literal `\xHH` escapes (with an escape count), not as guessed legacy characters; they are navigational, not byte-exact quotations. Member line coordinates use physical CR/LF boundaries. If the version is unavailable, the response is not supported TeX, a byte/member bound is exceeded, or both network attempts fail, the workflow reports failure; no missing-match or open-status conclusion follows. Even a successful retrieval is source navigation, not a proof review, complete source-statement transcription or priority assessment. Verify source identity and all relevant definitions in the original document; a short excerpt may omit essential hypotheses. Cite the original version, the CI run and exact member location/hash in subsequent research. No automatic promotion, new locks or research approval gates.

From a checkout, run `python3 scripts/arxiv_source_evidence.py --self-test` for offline regression or `python3 scripts/arxiv_source_evidence.py --id 2608.27972v1 --terms '\begin{problem};structural characterization'` with network access. The workflow uses a five-minute timeout, no repository write permission, and input values passed as environment data rather than interpolated shell commands. Gzip tar, uncompressed tar and gzip/plain single TeX documents are supported within 16 MiB raw, 48 MiB expanded and 4 MiB TeX limits; PDF-only, other compression and legacy IDs are deliberately unsupported. Non-UTF-8 text is not assigned a guessed encoding; the explicitly limited ASCII navigation mode described above retains exact source hashes. Search is literal and line-local; macros, line wrapping and different terminology can hide a match.

## Typesetting a selected mathematical manuscript

The [manual typesetting workflow](../.github/workflows/typeset-manuscripts.yml) accepts an optional `source` input: one exact tracked problem-local `.tex` path. Leave it blank to reproduce the original seven-paper batch and its `verified-manuscripts` artifact. A selected paper uses the neutral `selected-manuscript` artifact because typesetting does not establish verification status. No registry edit is needed when a new problem-local manuscript is added.

From a clean checkout with `pdflatex` installed:

```sh
bash scripts/typeset_manuscripts.sh problems/triameter-minimum-degree/results/exact-triameter.tex
bash scripts/typeset_manuscripts.sh '' /tmp/manuscript-batch
bash scripts/test_typeset_manuscripts.sh
```

The [runner](../scripts/typeset_manuscripts.sh) validates the entire selection against HEAD before compiling: literal regular tracked `.tex` files with unchanged source bytes, no traversal or globbing, and unique output basenames. The output directory must be new (default `build/manuscripts`). It compiles twice from the repository root with shell escape disabled, fails on compiler errors or unresolved LaTeX references/citations, and records the exact revision and top-level source blob IDs in `source-manifest.tsv`. The manual workflow retains compilation diagnostics even on failure; PDFs are uploaded only after the full selection succeeds. The [real-compiler fixture regression](../scripts/test_typeset_manuscripts.sh) covers both selection modes, revision pins, references and invalid inputs.

Use trusted manuscripts only: TeX compilation is not a sandbox. The manifest pins top-level sources and the checkout revision, not a hermetic dependency environment; external bibliography tools, custom packages and other working-directory conventions may require separate local compilation. A typeset PDF is a presentation artifact, not proof replay, independent review, novelty evidence or a change to the verified-solution count.
