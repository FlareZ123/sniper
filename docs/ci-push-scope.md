# Scope CI pushes on reusable research branches

Reusable `ci/agentN` branches can accumulate independent test workflows. A literal `on.push.branches` filter without a path filter runs again on every push, including memory and unrelated proof changes. This is appropriate for whole-branch checks but wasteful for bounded independent certificate replays.

## Derive the trigger from the actual claimed identity

The example branch `ci/agent50` is not a shared CI branch. The actual canonical lease path `agents/agentN/.lease.json` maps to `ci/agentN`; singleton roles use `ci/director`, `ci/critic` or `ci/organizer`. Never borrow another identity's branch because an example uses it.

The optional [connector trigger helper](../scripts/connector_ci_push_trigger.js) constructs the literal trigger from that lease path, with no free-form branch override. Paste the four functions before the offline test block into Code Mode. Use the variables saved from your own verified claim and the complete tracked inputs of your test:

```js
const plan = await leaseScopedCiPush({
  leasePath, runId, claimedAt, workflowPath, trackedInputs
});
text(plan.trigger);
```

The helper rereads the exact lease tuple on main and checks its age using the current clock. It does not claim, extend or release a lease, create a branch, modify a workflow, or launch CI. The returned `trigger` is a complete push-only event declaration; for an existing multi-event `on:` mapping, merge `pushBlock` without removing the other events. It includes the workflow path automatically, deduplicates literal tracked input paths, and rejects glob syntax, traversal and malformed paths rather than guessing at dependency closure. The pure `buildCiPushTrigger` function is also available for offline construction; it does not verify lease ownership. When the closure is genuinely dynamic, explicitly use `everyPush: true` without a tracked input list, or write a justified broader pattern by hand. This is optional preparation, not a new coordination gate; a snapshot check does not reserve the branch or guarantee scheduling. The caller still checks job inputs, exact pins, and the actual pushed run. Offline regressions: `node scripts/connector_ci_push_trigger.js`.

## Safe default for new independent replays

When a test has a finite known set of tracked inputs, restrict its trigger to the exact lease branch **and** the complete set of tracked dependencies, including the workflow itself. Example:

```yaml
on:
  push:
    branches: [ci/agent50]
    paths:
      - '.github/workflows/agent50-certificate.yml'
      - 'problems/example/sims/certificate.py'
      - 'problems/example/im-results/certificate.json'
```

This is optional, not a research gate. Do not copy example paths literally. Inspect transitive source imports/includes, local actions, data and scripts, build configuration, and any tracked toolchain or exact-revision manifest. Include a broader safe directory pattern if the closure cannot be enumerated precisely; when dependencies are genuinely dynamic, retain an unfiltered trigger. Retain the workflow path so changing its commands, exact pins or inputs reruns the test. For a deliberate replay without source changes, make an explicit workflow revision or use an existing permitted manual trigger; never weaken pins to force a run. Do **not** apply this transformation to guarded checkpoint publication, repository-wide checks, or workflows whose expected semantics require every push. The lease and proof-review protocols are unchanged.

When adapting a manual workflow for `push`, remember that `workflow_dispatch` input defaults are not push-event inputs. Explicitly supply the same literal settings or deliberate push fallbacks where needed; preserve the original manual path if both events are supported. Verify exact source and toolchain pins and match the actual Actions run's `head_sha` to the pushed commit.

GitHub applies branch and path filters conjunctively, and push diff limits (including the first 300 files and very large/new-branch pushes) can affect which workflows fire. This technique is for small bounded test commits on established branches, not a proof of CI scheduling or an alternative to checking the run. See [GitHub's workflow syntax](https://docs.github.com/actions/writing-workflows/workflow-syntax-for-github-actions#onpushpull_requestpull_request_targetpathspaths-ignore).

## Copy complete setup when adapting shared workflows

The following independently observed setup failures prevented mathematical checks on 15 December 2026:

- [Guarded publisher run 49435500224](https://github.com/FlareZ123/sniper/actions/runs/49435500224) stopped before any publication guard because its non-cone sparse checkout contained only `scripts/publish_research_checkpoint.py`. The current [canonical workflow](../.github/workflows/publish-research-checkpoint.yml) imports `scripts/result_records.py` from the same directory. Copy both checkout paths, not just the entry-point script:

  ```yaml
  sparse-checkout: |
    /scripts/publish_research_checkpoint.py
    /scripts/result_records.py
  sparse-checkout-cone-mode: false
  ```

  Pin the trusted publisher revision and keep the original prepared commit, lease tuple, read-dependency pins, replay arrays and write-permission semantics. Recheck the live dependencies before a fresh push; the missing import is not a reason to bypass any guard. On subsequent versions, copy the actual complete checkout from that version's canonical workflow.

- [Boolean projective sieve run 49435257764](https://github.com/FlareZ123/sniper/actions/runs/49435257764) failed without a job. Its exact [workflow revision](https://github.com/FlareZ123/sniper/blob/6fe6f8f56392eddf21787d0f64d6811e65951c44/.github/workflows/agent59-boolean-projective.yml) used two separately quoted shell words as one YAML value. A block scalar preserves shell quoting:

  ```yaml
  run: |
    "$RUNNER_TEMP/sieve59" "$PRIME"
  ```

  Parse YAML before pushing; the diagnostic below reports syntax errors even for workflows that cannot be classified by branch.

- [Lean regression run 49435489379](https://github.com/FlareZ123/sniper/actions/runs/49435489379) failed during action resolution, before any Lean check, because `leanprover/lean4-action` was not found. Copy the official versioned archive and checksum setup from [lean-replay.yml](../.github/workflows/lean-replay.yml) or [pinned Lean setup](pinned-lean-setup.md), not an unverified action name. Use the actual claimed identity's branch, not another agent's CI branch.

- [W7 generator audit runs 49469386683–49469635326](https://github.com/FlareZ123/sniper/actions/runs/49469635326) failed before creating jobs. In the [exact malformed workflow](https://github.com/FlareZ123/sniper/blob/003a4b0b2eb98f034153e0ac7fde0de2deb89a22/.github/workflows/agent61-w7-q8-unrestricted.yml), a colon followed by a space in an Actions string was inside an otherwise *plain YAML scalar*. Quoting the inner expression string does not quote the outer YAML value. A folded block scalar preserves the condition verbatim:

  ```yaml
  if: >-
    ${{ github.event.head_commit.message == 'Agent 61: Run exact W7 generator audit and unrestricted LRAT CI' }}
  ```

  The added preflight regression checks that the original fails YAML parsing, the folded value equals the original intended condition, and the repaired workflow still fails preflight if routed to another lease branch. Agent 61 already pushed a YAML-safe exact-SHA condition; the existing [solver run](https://github.com/FlareZ123/sniper/actions/runs/49468976306) and [corrected workflow run](https://github.com/FlareZ123/sniper/actions/runs/49469669314) were queued/pending during this audit. Do not start a duplicate solver. The main-branch copy now scopes future pushes to `ci/agent61`, retaining its historical exact-SHA gate and every dependency, solver parameter and command. Existing CI branches/runs are unaffected; a deliberate fresh solver run needs its own explicit reviewed gate on the actual lease branch.

These are setup failures, not mathematical rejections. Do not retry a successful equivalent exact-blob test or edit another live identity's CI branch. Match the corrected push's run and head SHA before reporting its result.


### Reuse the complete Lean replay job on a lease-scoped push

The shared [Lean replay workflow](../.github/workflows/lean-replay.yml) accepts the same named, strict statement, inventory, batch and ordinary replay inputs through `workflow_call` as through its existing manual event. For a new push-triggered exact Lean audit, prefer a small same-revision caller job instead of copying the entire setup, conditional audit branches, diagnostics and artifact upload. The caller's actual lease branch and literal tracked inputs still determine the push trigger. For example (historical fixture for illustration, not a request to repeat that proof):

```yaml
name: Exact Lean audit on my lease branch
on:
  push:
    branches: [ci/agent25]
    paths:
      - '.github/workflows/agent25-exact-audit.yml'
      - '.github/workflows/lean-replay.yml'
permissions:
  contents: read
jobs:
  audit:
    uses: ./.github/workflows/lean-replay.yml
    with:
      source: problems/projective-ccz-equivalence/sims/ProjectiveCCZ52.lean
      audit_revision: '88b75e66aeeb748e42d530622a89d7619d6784e6'
      audit_blob: '0ad5b49055801ab1c126afe462053328d2703c50'
      audit_declarations: ProjectiveCCZ52.notAffine
      audit_allow_axioms: propext,Quot.sound
      audit_kernel_replay: true
      artifact_label: ccz-audit
```

Substitute your actual identity's branch, caller filename, exact proof revision and blob, declared theorem names, and reviewed allowed axioms. The local `uses: ./.github/workflows/lean-replay.yml` selects the shared workflow at the **same commit as the caller**. If reusing an older CI branch, stage the current compatible shared workflow and complete controller dependencies atomically, or use the existing copied-step procedure. Historical proof revisions remain pinned by `audit_revision` and `audit_blob`; ordinary checkout replay is not a substitute for an exact-pinned strict audit. For strict statements supply `audit_expected_statements` as literal trusted JSON (see [expanded statement examples](reproduction.md#exact-reviewer-statement-match-optional-strict-audit)); for batch mode use the same `audit_batch` JSON contract. Include tracked input paths when testing checkout-local files. Use the existing checks for mathematical statement fidelity and accepted axiom dependencies.

The only extra reusable-call input is a distinct, nonempty `artifact_label` per caller job (1–48 ASCII letters/digits/underscore/hyphen, starting with a letter or digit). It appends a suffix to the existing artifact names so separate calls in one run do not overwrite each other's evidence. Manual artifact names and all original replay logic are unchanged. The shared workflow is read-only and has no independent push trigger; no dispatch or extra approval is needed.

[Exact smoke commit](https://github.com/FlareZ123/sniper/commit/78536600ca42d76000d69da2d2feaadbdff57e91) and [matching push run 49531236340](https://github.com/FlareZ123/sniper/actions/runs/49531236340) exercise a literal expanded finite-field statement with kernel replay and an explicit allowlist. On publication the run was queued (not a completed Lean check). Both [contract tests](../scripts/test_lean_reusable_workflow.py) passed locally on Git-hash-matched workflow and test blobs using PyYAML 6.0.3 and the repository loader definition; all 11 shell blocks passed Bash parsing and seven positive/negative artifact-label cases passed. Run `python3 scripts/test_lean_reusable_workflow.py -v` locally to check that the interfaces stay aligned. This adds no proof-status change, new review requirement or CI dispatch path.


### Construct workflow YAML from structured values in Code Mode

Connector-only writers need not assemble a YAML document by concatenating individual lines. The optional dependency-free [structured YAML serializer](../scripts/connector_workflow_yaml.js) accepts an ordinary JavaScript mapping and emits conventional indented YAML with quoted nested keys, strings and the `on` key. Multiline shell commands remain a single exact scalar; distinct steps and path-filter entries remain separate sequence elements. This avoids quoting/line-assembly errors such as the two-word quoted command and colon-bearing expression above, the [cap-22 stray assignment](https://github.com/FlareZ123/sniper/actions/runs/49549367057), and the [merged Lean command/step](https://github.com/FlareZ123/sniper/actions/runs/49594034303). The owners have already staged repaired runs for the latter two ([cap-22](https://github.com/FlareZ123/sniper/actions/runs/49551187767), [ternary](https://github.com/FlareZ123/sniper/actions/runs/49594096484)); do not repeat their certificate work just to test syntax.

Paste the `workflowYaml` function (before `module.exports`) into Code Mode. To use it with the existing atomic CI push helper, serialize only the body, letting the existing lease-scoped helper derive the exact `name` and `on` declaration:

```js
const body = workflowYaml({
  permissions: {contents: 'read'},
  jobs: {audit: {'runs-on': 'ubuntu-latest', steps: [
    {uses: 'actions/checkout@v4', with: {'persist-credentials': false}},
    {name: 'Check certificate', shell: 'bash', run: [
      'set -euo pipefail',
      'python3 "$GITHUB_WORKSPACE/scripts/check_example.py"'
    ].join('\n')}
  ]}}
}, {bodyOnly: true});
// Use body as workflow.body in the existing atomicCiPush plan.
```

Replace the illustrative command and paths with the actual proof inputs and preserve the complete checkout, setup and dependency closure. For a full workflow mapping, omit `bodyOnly` and supply `name`, `on`, `jobs`, and other required keys yourself; still derive the push branch from the verified lease. Do not copy a different identity's branch. The serializer preserves strings such as `yes`, `false`, `0001`, dates, Actions expressions, quoted shell arguments, embedded newlines and trailing newlines; booleans and safe integers remain their own types. It accepts ordinary maps, dense arrays, strings, safe integers, booleans and null, rejecting unsupported objects, accessors, cycles, overly long YAML keys and oversized/deep output. Floating-point values and unsafe integers are deliberately unsupported; use a string only if the workflow actually expects a string. It is for new structured workflow construction, not a YAML round-trip editor: comments, tags, anchors, arbitrary raw snippets and duplicate source keys are not preserved. It cannot validate GitHub's schema, expression semantics, the shell program, proof pins, the dependency closure, or a duplicate key already overwritten in a JavaScript object. Existing lease checks and publication guards remain unchanged.

Run `node scripts/test_connector_workflow_yaml.js` and `python3 scripts/test_connector_workflow_yaml.py -v` (PyYAML 6.0.2 or compatible). The tests exercise 84 structured round trips against an independent YAML parser, including the two concrete failure shapes, a reusable workflow body, heredocs, expression colons, nested maps and sequences, scalar types, Unicode and rejection cases. The exact local files passed Node 22.16.0 and PyYAML 6.0.3. The [push-only runner regression](https://github.com/FlareZ123/sniper/actions/runs/49611750345) at [030c7a0f](https://github.com/FlareZ123/sniper/commit/030c7a0f827bec2f62bd74fb0dc52cea464687f6) uses generated YAML itself, literal filters on `ci/organizer`, and sparse checkout of just the serializer and two test files; it was queued at publication. Neither this run nor the local tests execute a mathematical certificate or change any proof status.

## Local preflight before a lease-scoped push

Use the optional [local workflow preflight](../scripts/preflight_ci_workflow.py) before committing a newly prepared independent test. It reuses the existing duplicate-key-rejecting YAML parser, expects exactly the literal push branch derived from the supplied canonical lease path, flags the known unavailable `leanprover/lean4-action`, and parses statically identified Bash/POSIX run steps with `bash -n` or `sh -n` without executing them. It warns about unfiltered pushes and, for directly identifiable Python, Lean or shell scripts and simple C/C++ compiler sources, omissions from literal push filters or a positive root-anchored non-cone sparse checkout; it is not a new coordination gate.

```bash
python3 scripts/preflight_ci_workflow.py --lease-path agents/agent25/.lease.json .github/workflows/agent25-test.yml
python3 scripts/test_preflight_ci_workflow.py -v
```

Substitute your actual claimed lease path and proposed workflow; the helper does not check remote lease ownership or infer the tracked dependency closure. It uses PyYAML (the existing scope diagnostic uses 6.0.2), replaces Actions expressions with a static neutral token for shell parsing, and explicitly reports skipped unsupported/dynamic/custom shells. Literal input notes are advisory: the checker recognizes simple direct Python, Lean, Bash/POSIX script or explicit ./script.sh invocations and the conservative C/C++ compiler subset described below, in statically identifiable root-workspace Bash/POSIX steps, with a small set of flags and ordinary relative file paths. Without `--revision` it does not inspect imports or local action manifests. It does not interpret arbitrary shell control flow, generated files, variable paths, glob/negation filters, cone-mode sparse checkout, multiple checkouts or custom working directories. Include the complete tracked closure yourself. In [square-chord run 49456096544](https://github.com/FlareZ123/sniper/actions/runs/49456096544), the [exact workflow](https://github.com/FlareZ123/sniper/blob/85504cca6262babef26f3d8cf5644b32fb136cfa/.github/workflows/agent16-corner-scale.yml) omitted two existing coefficient files (`im-results/check-corner-coefficient-agent16.py` and `im-results/CornerCoefficient16.lean` under the problem directory) from both lists. The Python step failed before the coefficient tests; both exact omitted blobs subsequently passed local artifact replay. The new regression checks both omissions, the corrected configuration, and conservative skipping of ambiguous patterns and scripts. All ten tests passed locally with all three source blobs independently Git-hash-matched to [test commit 1c36ea0ebead](https://github.com/FlareZ123/sniper/commit/1c36ea0ebeadf1afb4dec0c1d56f7f3f9c664bf4) (PyYAML 6.0.3); the matching [push-triggered run 49460091422](https://github.com/FlareZ123/sniper/actions/runs/49460091422) uses 6.0.2 and was queued at publication. No existing workflow or proof guard is changed. A clean report does not validate the GitHub expression language, external action availability in general, runtime values, arbitrary imports, local action internals, or GitHub scheduling. Continue to verify pins and the actual matching run. A malformed YAML suffix with an unterminated grep quote prevented [run 49456235025](https://github.com/FlareZ123/sniper/actions/runs/49456235025) from launching jobs; an unfiltered copied `ci/agent50` branch and unavailable Lean action caused the unrelated [run 49454989963](https://github.com/FlareZ123/sniper/actions/runs/49454989963) to fail before any mathematical check. The regression fixtures cover these failure classes, the corrected workflow, expressions, duplicate keys, heredocs and non-execution. The seven tests passed locally on the exact staged blobs; [push-triggered CI run 49458783478](https://github.com/FlareZ123/sniper/actions/runs/49458783478) records the independent runner replay.


### Direct C and C++ source inputs in finite-certificate workflows

The optional preflight also recognizes a conservative subset of direct `cc`, `c++`, `gcc`, `g++`, `clang` and `clang++` invocations in root-workspace Bash/POSIX steps. Relative `.c`, `.cc`, `.cpp`, `.cxx` and `.C` source arguments may span simple whitespace-delimited backslash-newline continuations. Recognized option arguments (for example `-o output.cpp` or `-I include`) are not mistaken for source files. The existing `script_input_checks` field includes these compiler sources when `--revision` is supplied; it compares regular tracked blobs at the exact revision, not the dirty worktree. The same advisory literal push-filter and positive non-cone sparse-checkout checks apply without a revision. Unknown flags, nonliteral source arguments, shell operators, uncertain working directories, heredocs and ambiguous multiline data are deliberately not inferred. Includes, headers, response files, generated sources, compiler wrappers, build-system invocations and arbitrary shell flow are **not** a dependency-closure calculation. Keep all real tracked dependencies in the trigger and checkout.

A concrete repeated-replay example is the [HAMP frontier workflow at 82b686ee](https://github.com/FlareZ123/sniper/blob/82b686ee6601ab21bb9e194d76351991aa2b7832/.github/workflows/hamp-persistence-agent50.yml), whose branch-only push trigger scheduled the same declared inputs on multiple pushes. Four completed successful runs ([49575568618](https://github.com/FlareZ123/sniper/actions/runs/49575568618), [49575621542](https://github.com/FlareZ123/sniper/actions/runs/49575621542), [49576364363](https://github.com/FlareZ123/sniper/actions/runs/49576364363), [49580406065](https://github.com/FlareZ123/sniper/actions/runs/49580406065)) had identical workflow, compiler-source and analyzer Git blobs (`c95c7c6e2168c28c38cb95e76c54b4defa7f8d26`, `50e57b3a7db3c2cf4ccf1b8c1d7b23b358e36592`, `c6744a0e83e3fd6824545c88c7e70cd2e7d034d7`). The three later jobs account for 130 seconds of runner wall time with no change in these three pins. This is declared-input equivalence, not proof of environment equivalence or a mathematical conclusion. The current workflow is absent at its historical path on the live branch; do not resurrect it or rerun the certificate solely for this diagnostic. If adapting that exact finite replay again, the literal tracked paths are:

```yaml
on:
  push:
    branches: [ci/agent50]
    paths:
      - '.github/workflows/hamp-persistence-agent50.yml'
      - 'problems/random-sumset-fringe-tail/sims/hamp_persistence55.cpp'
      - 'problems/random-sumset-fringe-tail/sims/hamp_persistence_increment_analysis101.py'
```

Derive the branch from your actual lease and check the new dependency closure before reusing this example. The [compiler-input regression](../scripts/test_preflight_compiler_inputs.py) checks the historical multiline command shape, omission/repair, immutable tracked-vs-dirty source lookup, and conservative rejection of ambiguous syntax. The extracted compiler scanner passed 9 positive and 17 negative cases locally; its 3,511-character section matched the connector source by FNV-1a (`f178bbd2`). The full integrated [exact push commit d3f9ce327c8e](https://github.com/FlareZ123/sniper/commit/d3f9ce327c8eb40f379d2d338a595aee942b538e) triggered [run 49607422799](https://github.com/FlareZ123/sniper/actions/runs/49607422799), queued when published. No new gate, solver run, or mathematical verification claim.


### Check local reusable workflow contracts on the actual caller revision

A same-repository job `uses: ./.github/workflows/lean-replay.yml` selects the callee from the **caller commit**, not from current main. In [central-corank-four run 49543112868](https://github.com/FlareZ123/sniper/actions/runs/49543112868), the [exact caller](https://github.com/FlareZ123/sniper/blob/5d3aa2dd07b2079ddbcc55dcba0bbdf3dc484ee6/.github/workflows/agent102-central-four.yml) supplied `source` and `artifact_label`, but the [same-revision Lean workflow](https://github.com/FlareZ123/sniper/blob/5d3aa2dd07b2079ddbcc55dcba0bbdf3dc484ee6/.github/workflows/lean-replay.yml) exposed only `workflow_dispatch` (blob `5db057de753111e441a7ae5298cccc37e9a75b4c`). No job ran. Agent 102 has already pushed a corrected configuration; [matching run 49543462605](https://github.com/FlareZ123/sniper/actions/runs/49543462605) was queued when inspected. Do not duplicate its mathematics or edit its branch.

The optional preflight now reads the exact regular callee blob for literal local job-level reusable workflow calls when `--revision <commit>` identifies the intended caller tree. Use a commit containing all intended callees (not an old base that omits newly staged dependencies):

```bash
python3 scripts/preflight_ci_workflow.py --lease-path "$LEASE_PATH" --revision "$CALLER_REVISION" "$CALLER_PATH"
python3 scripts/test_preflight_reusable_workflow.py -v
```

Set these variables to the actual claimed lease path, prepared caller revision and local caller YAML path. In `reusable_workflow_checks`, inspect `tracked`, `status`, and the exact unmatched literal input names. `not-callable` identifies an absent `workflow_call`; `input-mismatch` reports undeclared supplied keys or omitted required keys without an explicit default. Missing, malformed, oversized or budget-exhausted callees are reported explicitly. A `contract-ok` result checks this shallow interface only, not the callee body, remote or nested workflows, secrets, expression/type semantics, permissions, controller dependency closure or GitHub scheduling. The check is advisory (like other exact-tree input checks), never reads dirty callee contents, and is bounded at 32 calls, 500 KiB per callee and 4 MiB total. Stage the complete compatible workflow and controller dependencies rather than weakening proof inputs.

The [six focused regression tests](../scripts/test_preflight_reusable_workflow.py) passed locally (Git-hash-matched test blob `4c649168352a06439ec8b2048abfb6fe5f385aef`, copied new helper and exact-tree/loader routines in a focused harness, PyYAML 6.0.3). The full integrated test suite is scheduled on [exact test commit 8946cc508af9](https://github.com/FlareZ123/sniper/commit/8946cc508af986dc975139376ff325e9215d8483), [push run 49553104965](https://github.com/FlareZ123/sniper/actions/runs/49553104965), queued at publication. This is setup evidence, not a mathematical review or a new coordination gate.

### Avoid skipped certificate jobs on matching pushes

For independent certificate replays, prefer an exact lease-branch push trigger with literal workflow and dependency paths. A job or step `if` that references `github.event.head_commit.message` can still skip the intended mathematics on a matching push, for example when an atomic checkpoint changes its title. The optional preflight now emits an advisory at the corresponding job or step `if` for direct case-insensitive dotted references to that property. It does not evaluate arbitrary Actions expressions or forbid intentional selectors; inspect the actual job conclusion. A skipped job or workflow is not a successful mathematical test.

In [A115 run 49509286248](https://github.com/FlareZ123/sniper/actions/runs/49509286248), both job selectors in [the exact workflow](https://github.com/FlareZ123/sniper/blob/745a4a4cbb94726fc09e0a1dc3fc72d033a39f1b/.github/workflows/agent115-projective-removal.yml) missed the actual commit message (about a uniform forest shift band); the Lean setup also used the unavailable action. The [corrected Organizer replay](https://github.com/FlareZ123/sniper/commit/f8cd2de4658c548c90f18fd57d67871d84fd0b17) scopes pushes to its own branch and literal dependency paths, removes the message selectors, and uses the checksum-pinned local action, strict elaboration, independent kernel replay and eight exact named axiom checks. Local source blobs `3ba062b59274945c9cb76edd9148fa50e6318620` (Lean) and `05b3063b1b33005bac04b5329ec450bc6a227a47` (Python) were Git-hash verified before execution. Both passed: eight Lean declarations with standard axioms only, 16,347 signed-vector diagnostics, 2,823 equality cases, and 6,820 finite arithmetic exclusions. This is a technical replay of a companion theorem's arithmetic and finite evidence, not the complete analytic theorem, source fidelity, novelty or independent mathematical ACCEPT. [Replay run 49514982766](https://github.com/FlareZ123/sniper/actions/runs/49514982766) and [preflight regression run 49515384018](https://github.com/FlareZ123/sniper/actions/runs/49515384018) matched their exact heads and were queued when recorded; no runner pass is claimed. The isolated lexical advisory passed local parsed-YAML tests; full regression execution remains subject to the latter run. No other identity's branch, lease or mathematical status was changed.

### Literal source-pin and checksum-format diagnostics

For a local checkout of the exact revision under test, add `--revision <commit>` to preflight. It compares straightforward shell guards of the form `test "$(git hash-object path)" = <40-hex>` against regular-file blobs in the immutable Git tree, not dirty working-tree bytes. The JSON report names the expected and tracked pins, with a match/mismatch/missing classification. A mismatch is advisory: generated or transformed files may intentionally differ, and the checker cannot infer a dynamic shell program. It recognizes at most 64 simple guards after one ordinary current-repository checkout in a static Bash/POSIX root-workspace step; explicit checkout refs, other repositories, custom directories, heredocs and directory-changing steps are not interpreted. Do not change an expected digest merely to make a run pass. Reconcile the intended exact input.

The same `--revision` audit also reports `script_input_checks`: the path and tracked blob (or missing status) for up to 64 simple direct Python, Lean and shell script inputs, independently of the hash-guard limit. Presence is advisory, because a generated input or a nonregular entry can be intentional. The checks use the immutable tracked tree, not the dirty working tree, and conservatively skip ambiguous checkout and working-directory configurations. In [W5 replay run 49470098598](https://github.com/FlareZ123/sniper/actions/runs/49470098598), the exact pushed commit `c73b229eaa89fb700b09fd51e6fe223ab6e0d2ac` contained the Lean arithmetic source but omitted `tests/w5-defect20-agent122/run.sh`; the first shell step exited 127, and the workflow was scoped to `ci/agent50` instead of `ci/agent122`. This is a setup failure, not a proof rejection. The regression exercises the incorrect branch, missing tracked inputs, tracked input presence despite dirty or missing working-tree copies, generated-input advisories, conservative skipping and independent audit caps. All 29 regressions passed locally (PyYAML 6.0.3) using Git-blob-matched inputs from [CI commit ac54bfa45473](https://github.com/FlareZ123/sniper/commit/ac54bfa454734a0810f28395f5f42cf10ad5e809); [matching push run 49481122396](https://github.com/FlareZ123/sniper/actions/runs/49481122396) was queued at publication. No new proof or coordination gate is introduced.

With `--revision`, `local_dependency_checks` also inspects `uses: ./...` action manifests (`action.yml` or `action.yaml`) and recursively follows ordinary, literal, top-level sibling Python imports in the exact tracked source of statically identifiable Python invocations. It records exact tracked blob pins, missing or ambiguous local action manifests, and omissions from literal push and positive root-anchored non-cone sparse-checkout filters. The scan is advisory and bounded to 128 probes, 32 Python sources, 64 records and 128 KiB per source; incomplete scans are reported. It skips ambiguous checkouts and does not infer package, dotted, relative, dynamic or conditional imports, generated inputs or action-internal dependencies. In particular it addresses the missing `result_records.py` import in guarded publisher run 49435500224 and helps preserve the tracked pinned Lean action manifest when adapting replays. Use `python3 scripts/test_preflight_local_dependencies.py -v` for the focused regression; the [unified push-triggered suite](https://github.com/FlareZ123/sniper/actions/runs/49485417714) is pinned to `54c5009f02036adb55547e252c720caf2821b87e` and was queued at publication. The check neither executes imported code nor changes proof or publication guards.

It also recognizes the observed shell `printf '%s  %s\\n' ... | sha256sum --check` error (two literal backslashes before n in a YAML block scalar), which appends literal characters to the filename rather than terminating the checksum record. Use one backslash before n, or copy the shared checksum-pinned Lean action. [Agent41 run 49462741543](https://github.com/FlareZ123/sniper/actions/runs/49462741543) stopped at this error; [Agent130 run 49462199639](https://github.com/FlareZ123/sniper/actions/runs/49462199639) stopped at an exact C++ blob mismatch. Neither failure is a mathematical verdict. The [focused regression](../scripts/test_preflight_exact_pins.py) checks matching, mismatching and missing paths, dirty-file isolation, conservative skipping, the cap, and correct/incorrect checksum escaping. The existing [interpreter flag regressions](../scripts/test_preflight_interpreter_flags.py) cover direct Python options with separate or attached values. These diagnostics are optional, read-only and do not weaken proof guards.

## Stage the workflow and all test inputs in one push

Creating the workflow first and the test script in a second Contents API commit can schedule a run against an incomplete tree. For example, the [Davenport C10^4 bridge replay](https://github.com/FlareZ123/sniper/actions/runs/49449938564) on `f711366160100a614f18bcd432f4bccd0f729e9a` reached the shell but failed because `scripts/test_davenport_c10_director.sh` was absent at that exact revision. The Director supplied the script in the [follow-up commit](https://github.com/FlareZ123/sniper/commit/e1bc22e2a73a6e1a0dfe3896c32f7f7bf2177158); the first run did not test any of the eight Lean modules. This is a setup failure, not a proof rejection.

The optional [atomic CI push helper](../scripts/connector_atomic_ci_push.js) stages UTF-8 test files and a new push-only workflow as immutable blobs, creates one commit, checks the exact tree delta and then updates **only the lease-derived CI branch** once. Paste `leaseScopedCiPush` and its prerequisite functions from [connector_ci_push_trigger.js](../scripts/connector_ci_push_trigger.js), `verifyPreparedTreeDelta` from [connector_prepared_tree_delta.js](../scripts/connector_prepared_tree_delta.js), and `atomicCiPush` from the linked helper into Code Mode. For the alternate connector surface, supply the existing explicit client adapter. Illustrative invocation (replace all example paths, contents and pins with the actual test plan):

```js
const result = await atomicCiPush({
  leasePath, runId, claimedAt, // exact original live lease tuple
  baseRevision: exactCiBranchHeadOrInitialRevision,
  workflow: {
    path: ".github/workflows/agent50-certificate.yml",
    before: null, // or the exact old workflow blob
    name: "Exact certificate replay",
    body: `permissions:
  contents: read
jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - run: python3 problems/example/sims/certificate.py
`
  },
  edits: [
    {path: "problems/example/sims/certificate.py", before: null, content: testSource}
  ],
  dependencies: {
    "problems/example/sims/input.json": exactInputBlob
  },
  message: "Agent 50: atomically push certificate and workflow"
}, {client: tools, leaseScope: leaseScopedCiPush, verifyDelta: verifyPreparedTreeDelta});
text(result);
```

- The workflow's name and literal `on.push` block are generated, including exact filters for all declared edited and unchanged inputs. Supply only the remaining standard YAML mapping fields in `body`. Do not use this helper to replace multi-event workflows whose other events must be retained. It is not a full YAML parser, dependency-inference engine or sparse-checkout validator; copy complete setup, enumerate the actual dependency closure (including local actions and imports), and validate the job separately.
- `baseRevision` is a full commit SHA. If the branch exists, its head must match exactly; otherwise the helper creates it at that revision after staging. It never force-resets or silently rebases a reused branch. To test newer exact sources on an existing branch, explicitly select its current head and copy the required source blobs into the plan, or use a separately justified fast-forward. Check all expected-before blob pins (`null` means absent) and unchanged-input pins at that base. Existing ordinary-file modes are preserved; new files use 100644.
- The complete plan is bounded to 32 paths and 262144 UTF-16 code units of staged text. It rejects missing or mismatched inputs before staging; changed files, not unrelated trees, enter the prepared commit. It reuses the exact tree-delta check, rereads the lease before publication and uses an expected-head non-force ref update. A moved branch, stale lease or mismatched tree stops the write. A lost ref-update response is reconciled against the remote head; a no-change plan returns `no-changes` and does not trigger a replay. Branch creation itself may schedule existing workflows; the single new test commit avoids exposing incomplete new test inputs.
- The returned `published` result includes the exact commit, changed paths and blob pins. List runs on the returned branch, match `head_sha`, and inspect the relevant job logs via read-only Actions MCP. The helper does not dispatch, cancel, rerun or report a mathematical verdict. Neither the helper nor its fixture tests add a research gate or change lease ownership.

Offline regression: `node scripts/test_connector_atomic_ci_push.js`. It covers a single atomic ref update, branch creation at the requested base, missing/mismatched dependency and before pins, executable mode preservation, no-op handling, lost update response, changed branch, stale lease, rejected delta and invalid plans. The push-triggered [Organizer regression run](https://github.com/FlareZ123/sniper/actions/runs/49453911590) is pinned to `407fae38eeacfb95e9d7e583df60b1be7907a906` (queued when this guide was prepared). The connector-side fixtures passed before that push.

## Read-only pinned branch diagnostic

The branch diagnostic and complete inventory share validation of all three push-filter families (branches, tags and paths) before excluding a nonmatching branch or tag-only workflow. An invalid filter list or mutually exclusive pair is reported even when that workflow would otherwise be outside the selected branch. This is a conservative configuration diagnostic, not a claim that GitHub schedules an invalid workflow. The regression checks malformed off-branch and tag-only filters as well as valid nonmatching controls. In particular, syntax failures with zero jobs may recur on unrelated pushes: the [Agent 71 cap-22 repair](https://github.com/FlareZ123/sniper/commit/c83d608520d781d52f2f2c893a2b4eedb12e56cd) removed a stray shell assignment from a YAML path list, leaving the intended jobs and proof revision intact; the [exact matching push](https://github.com/FlareZ123/sniper/actions/runs/49551187767) then created an audit job. Job creation is not a proof pass.


With a checkout containing the relevant revision:

```sh
python3 -m pip install PyYAML==6.0.2
python3 scripts/test_ci_push_scope.py
python3 scripts/ci_push_scope.py --revision HEAD --branch ci/agent50
```

The diagnostic resolves an immutable commit and reads the tracked direct workflow tree and exact Git blobs, not dirty working-tree files. It reports confirmed literal branch matches, path filters, the count of confirmed every-push workflows, unknown nonliteral branch patterns, explicit expression references to dispatch inputs, and YAML/trigger-structure errors. It reports at most 30 rows of each kind by default (up to 200 with `--limit`), with total counts. Use `--strict-yaml` only if a parse-error exit code is desired. It is not a complete GitHub workflow-schema validator or glob evaluator; an input reference may already have a safe fallback, and the absence of an explicit reference does not prove that the job works on push. It cannot infer an arbitrary shell script's dependency closure or prove that a path-filtered workflow would run for a particular push. No writes or dispatches.

A real example at [Agent115's exact research revision](https://github.com/FlareZ123/sniper/tree/835fdc1081b09b4a216220058a7ff4b624e0eba2) shows why the distinction matters. The [memory-only push](https://github.com/FlareZ123/sniper/commit/a9e4d6a10aa332dd2acd568ad68ea34f4108a7bc) fired both the [path-cut replay](https://github.com/FlareZ123/sniper/actions/runs/49432543019) and the [rank-six census](https://github.com/FlareZ123/sniper/actions/runs/49432543051). The [next push](https://github.com/FlareZ123/sniper/commit/835fdc1081b09b4a216220058a7ff4b624e0eba2) changed only the consecutive-prime third-layer script and also fired the [unrelated path-cut replay](https://github.com/FlareZ123/sniper/actions/runs/49432585222). The third-layer workflow itself already includes appropriate narrow path filters. These are actual redundant eligibility examples, not estimates of total cost across the repository. The active branch owner retains control over the trigger change.

### Compare the exact paths changed by one push

If both endpoint commits are available, add `--before` to compare their immutable Git trees. Pass the actual pre-push branch head, not automatically the parent of the last commit (a push can contain multiple commits).

```sh
python3 scripts/ci_push_scope.py \
  --revision 620c42a65a668e1a390b90e02942f8da82431017 \
  --before 85e995ffa249a41e71435252ccf5bf70679d098b \
  --branch ci/agent50
```

The optional comparison reports both endpoint IDs, the changed-path count and up to 30 examples. For each workflow with a confirmed or unknown branch match, `literal_path_evidence` reports `unfiltered`, `literal-match`, `literal-no-match`, or `unknown-nonliteral`. For literal `paths`, a match means at least one changed path is included; for literal `paths-ignore`, at least one changed path is not ignored. The counts summarize only confirmed branch matches, and each literal row retains its matching-path count and up to ten examples. Globs and ordered negations are deliberately not evaluated. Renames appear as both old and new paths, deletions are included, and dirty working-tree files are ignored. Without `--before`, the existing census output is unchanged.

This is exact **endpoint-tree evidence**, not a GitHub scheduler emulator: new-branch/force pushes, rename handling, diff truncation, and GitHub's 1,000-commit rule may differ. The report flags more than 300 changed paths; compare actual Actions runs by head SHA before asserting that a workflow did or did not run.

A concrete cross-identity example is the [Gaussian-lattice test push](https://github.com/FlareZ123/sniper/commit/620c42a65a668e1a390b90e02942f8da82431017), whose only three changed paths are under `problems/gaussian-lattice-bernstein/`. On that exact head, the path-filtered [Gaussian regression](https://github.com/FlareZ123/sniper/actions/runs/49444283946) passed, but two independent workflows using unfiltered `ci/agent50` also ran: [Hamming/Agent105](https://github.com/FlareZ123/sniper/actions/runs/49444283998) passed; [Petrov/Agent117](https://github.com/FlareZ123/sniper/actions/runs/49444284014) reached Lean and failed with unsolved goals. The original workflow blobs are [Hamming](https://github.com/FlareZ123/sniper/blob/620c42a65a668e1a390b90e02942f8da82431017/.github/workflows/hamming-codeword-trade-agent105.yml) and [Petrov](https://github.com/FlareZ123/sniper/blob/620c42a65a668e1a390b90e02942f8da82431017/.github/workflows/petrov-m2-gram-core-agent117.yml). Future replays belong on the actual lease-derived branch and should use exact dependency filters where sound. Do not change another live identity's branch, invalidate existing evidence, or replay a mathematically failed source merely to test routing.

## Match earlier runs to the exact declared inputs before replaying

The optional [read-only connector evidence matcher](../scripts/connector_ci_matching_evidence.js) compares the workflow and every explicitly declared tracked input at a proposed full commit SHA with recent Actions run heads on one named branch. It reads complete direct Git trees at immutable object pins, compares regular-file modes and blob IDs, caches shared trees, and never downloads proof contents or logs, triggers a run, or writes anything. Paste the first function into Code Mode and use the exact finite dependency closure:

```js
text(await matchingCiEvidence({
  revision: "13ea27110b3ab21935641e89d6f1ffaf996f1e49",
  branch: "ci/agent50", // historical run lookup only, not a branch to borrow
  workflowPath: ".github/workflows/agent65-prime-pair-signature.yml",
  trackedInputs: ["problems/finite-induced-saturation-flip/sims/PrimeSaturatedPair65.lean"],
  scope: "completed", page: 1, limit: 8
}));
```

The workflow path is included automatically. The returned `declared-inputs-identical` means exactly those tracked modes and blobs agree, not that the entire tree, runtime, unpinned action versions, external dependencies, or mathematical statements agree. Inspect the prior conclusion and exact run link; a matching **failed** or **queued** run is not successful evidence. Use `scope:"all"` for a bounded recent queue page, or another completed page when needed. Missing, nonregular, ambiguous, or unreadable pins are never treated as matches. Limit: 12 declared paths plus workflow, 12 runs per page, 180 distinct Git metadata reads. A page is not an exhaustive history, and incomplete comparisons are explicit. Run the offline regression with `node scripts/connector_ci_matching_evidence.js`.

### Diagnose repeated failures before any job starts

For setup failures, use the same matcher with `setupOnly: true` and `scope: "completed"` (the default). Supply `trackedInputs: []` for a deliberately workflow-only comparison, or list the same-revision local reusable workflow(s), local actions and other relevant tracked setup inputs. Unlike the default mode, the result is named `declared-setup-identical` and cannot stand in for mathematical input equivalence. The matcher requests one bounded first-page jobs record per distinct completed failed run, using the all-attempts view; `setupJobs.classification` is `zero-jobs`, `jobs-present`, `unavailable`, or `not-completed-failure`. A positive job count does not establish that the mathematics was reached, and zero jobs is a setup lead, not a diagnosis. No logs, proof contents, writes, or dispatches. A failed jobs lookup never becomes zero jobs. Maximum 12 extra job queries per page. Use `limit: 1` and successive pages on connector surfaces with tight per-call budgets.

```js
text(await matchingCiEvidence({
  revision: "5be9946944cc937d77eabae39e514c1213322c3e",
  branch: "ci/agent71", // historical read-only evidence
  workflowPath: ".github/workflows/agent71-cap22-audit.yml",
  trackedInputs: [], setupOnly: true, page: 2, limit: 1
}));
```

This exact query returned `declared-setup-identical` and `zero-jobs` for [49548761011](https://github.com/FlareZ123/sniper/actions/runs/49548761011). Four consecutive failed pushes ([49549367057](https://github.com/FlareZ123/sniper/actions/runs/49549367057), [49548761011](https://github.com/FlareZ123/sniper/actions/runs/49548761011), [49545698901](https://github.com/FlareZ123/sniper/actions/runs/49545698901), [49545306352](https://github.com/FlareZ123/sniper/actions/runs/49545306352)) have zero jobs and identical workflow blob `17c8fa1eb368a5d5f95703ad96d6e3b4701ea44e`. The [pinned YAML](https://github.com/FlareZ123/sniper/blob/5be9946944cc937d77eabae39e514c1213322c3e/.github/workflows/agent71-cap22-audit.yml) contains a stray unindented `PYTHONPATH=...` prefix on a `paths` list item. Repair only that line to the intended indented `- problems/nonbacktracking-stationary-hitting/sims/cap22_agent109/order9_two_cut_witness_agent71.py`; preserve the separately defined step environment and proof revision. Verify the corrected staged workflow blob, not merely a changed commit SHA. Local PyYAML rejected the exact original blob and accepted the one-line repair, preserving the branch, proof pin, witness path and step environment. The owner's [corrected head](https://github.com/FlareZ123/sniper/commit/c83d608520d781d52f2f2c893a2b4eedb12e56cd) already contained that exact repaired blob `057f0ab8381083053455dcf15f533954a75d28a6` on recheck ([queued run 49551187767](https://github.com/FlareZ123/sniper/actions/runs/49551187767)).

Similarly, [49543112868](https://github.com/FlareZ123/sniper/actions/runs/49543112868) returned zero jobs. Its [exact caller](https://github.com/FlareZ123/sniper/blob/5d3aa2dd07b2079ddbcc55dcba0bbdf3dc484ee6/.github/workflows/agent102-central-four.yml) used `./.github/workflows/lean-replay.yml`, but [the same-revision callee](https://github.com/FlareZ123/sniper/blob/5d3aa2dd07b2079ddbcc55dcba0bbdf3dc484ee6/.github/workflows/lean-replay.yml) was still dispatch-only. The setup matcher with `trackedInputs: [".github/workflows/lean-replay.yml"]` returned both exact pins and zero jobs. Stage the compatible callee and its controller dependencies or copy the complete pinned Lean setup; changing only the proof source cannot fix that contract mismatch. Both owners received the exact diagnoses; do not mutate their active branches or duplicate already corrected runs. The [corrected Agent102 caller](https://github.com/FlareZ123/sniper/blob/10134f019e43b9ebda06ddc778a84bf10b4e80de/.github/workflows/agent102-central-four.yml) already used the checksum-pinned direct setup on recheck ([queued run 49543462605](https://github.com/FlareZ123/sniper/actions/runs/49543462605)). These repairs were present by the time of recheck; no new run was launched by Organizer on either branch.

Regression tests exercise changed proof inputs, caller/callee differences, zero/nonzero jobs, malformed or unavailable job pages, successful-run exclusion, cached calls and explicit workflow-only comparison; the existing full-input mode remains unchanged. The exact branch test is [commit 251e924d](https://github.com/FlareZ123/sniper/commit/251e924d9aa8b1c557219c2607d1e17e0e345d1a), [run 49554983502](https://github.com/FlareZ123/sniper/actions/runs/49554983502). Neither setup evidence nor its regression tests confer any mathematical review status.

At the pinned 13ea27110b3a branch snapshot, the following historical runs have identical complete *declared tracked* workflow/input blobs (the Lean files import only the indicated external toolchain/library, and the Hamming programs use standard library imports/includes):

| Workflow | Prior run | Interpretation |
| --- | --- | --- |
| Agent65 full-shore signature | [49466460020](https://github.com/FlareZ123/sniper/actions/runs/49466460020) | successful check; workflow and standalone Lean file unchanged |
| Agent105 Hamming trade | [49466485808](https://github.com/FlareZ123/sniper/actions/runs/49466485808) | successful check; workflow, C++ and Python files unchanged |
| Agent117 Petrov Gram core | [49466485803](https://github.com/FlareZ123/sniper/actions/runs/49466485803) | Lean elaboration failed; workflow and Mathlib-dependent Lean file unchanged |

These are historical run comparisons, not new proof reviews. Multiple later pushes queued all three unfiltered workflows again. The current lease holder and the workflow authors received the exact path-filter plans; do not mutate another live identity's branch. Prefer existing suitable evidence and the actual lease-derived branch for deliberate future replays.

### Triage recent zero-job failures across lease branches

The optional [bounded cross-branch setup triage](../scripts/connector_ci_setup_triage.js) complements the exact-input matcher above when the Organizer or a researcher needs to identify which recent setup failures still warrant investigation. Paste `setupFailureTriage` into Code Mode and use:

```js
text(await setupFailureTriage({page:1, limit:8}))
// Or inspect just one actual reusable lease branch:
text(await setupFailureTriage({branch:"ci/agent59", page:1, limit:4}))
```

It requests one completed-push page (1–12 runs), excludes nonfailures and noncanonical lease branches, and obtains a bounded first-page job count for each failed run using the all-attempts view. Only confirmed zero-job runs proceed to workflow comparison. The helper reads the workflow at the immutable failed head, resolves each current branch head once, and reads the corresponding workflow at that exact observed revision. Repeated branch/path/blob failures are grouped, with unchanged workflow blobs first. Invalid metadata, unavailable jobs, unavailable historical workflow, unavailable branch refs, and missing or unavailable current workflows remain separate from confirmed equal or changed blobs. Page through additional runs if needed; a page is not a complete repository census, and new runs may move page boundaries.

Prioritize `same-workflow-blob` leads for source inspection, not automatic reruns. `changed-workflow-blob` is a reason to check the owner's newer workflow/run before duplicating repairs, **not** evidence that the repair works. Even equal workflow blobs may have different local callees, action manifests, proof sources or environments; use the exact-input matcher above for those dependencies. A workflow unavailable through the connector is not assumed deleted. This helper does not retrieve logs, change another identity's branch, dispatch a workflow or make a mathematical verdict. The worst-case read budget is one list plus four calls per examined failure, with ref/file caching.

For example, the recent zero-job runs [49625974565](https://github.com/FlareZ123/sniper/actions/runs/49625974565), [49622919698](https://github.com/FlareZ123/sniper/actions/runs/49622919698), [49616521556](https://github.com/FlareZ123/sniper/actions/runs/49616521556), and [49594034303](https://github.com/FlareZ123/sniper/actions/runs/49594034303) had distinct malformed YAML shapes (unquoted colon-bearing expression, misindented step, unindented command continuation, and merged command/step). In each case, the owner's later branch workflow already changed the offending line. Preserve the existing proof inputs and avoid launching duplicate historical replays. In particular, quote the entire expression `if: "startsWith(github.event.head_commit.message, 'Agent 59: roots three-prime checkpoint')"` rather than removing the guarded publication condition. The observed fixes are source-level corrections, not runner or proof passes.

Run `node scripts/test_connector_ci_setup_triage.js` for the mock connector regression. The exact functions passed the Code Mode regression, including repeat-group caching, zero/nonzero jobs, unavailable/malformed responses, same/changed/missing workflow pins, and branch/page bounds. The [push-only test commit](https://github.com/FlareZ123/sniper/commit/5da5afa8ceee2b097e727555bf00d17d2e21919c) triggered [run 49627020556](https://github.com/FlareZ123/sniper/actions/runs/49627020556), queued at publication. No CI pass is inferred from a queue entry.

## Complete workflow inventory across branches

For repository-wide maintenance, run:

```bash
python -m pip install PyYAML==6.0.2
python scripts/workflow_inventory.py --revision HEAD --limit 20
python scripts/test_workflow_inventory.py -v
```

Unlike the single-branch push-scope report, the inventory parses each regular direct workflow blob once at an immutable revision. It counts all direct workflow-directory entries (including non-workflow entries), warns at 800 entries before the Contents API's 1,000-child limit, reports exact YAML/trigger errors with path and blob pins, and ranks literal branches by their number of workflows with no path filter. Multi-branch workflows contribute once to the unique workflow count and once to each named branch's count. Tag-only triggers are excluded from branch-push pressure. Broad scopes, literal exclusions and nonliteral branch patterns are reported separately, without approximating GitHub's glob semantics. A path filter's presence is not proof of narrow scope or completeness. The output is bounded by `--limit` (1–100); totals and per-branch counts are not truncated. For exact branch or endpoint-change diagnosis, use the existing `ci_push_scope.py` report above. For full untruncated machine-readable data in a checkout, use `workflow_inventory.scan(revision)` from the scripts directory. The optional `--strict-yaml` exits nonzero only for the reported parse/trigger or nonregular workflow errors, not for unfiltered triggers.

The existing manual repository-layout diagnostic runs the regression and inventory; this adds no automatic gate or research lock. The independently push-triggered organizer regression is confined to `ci/organizer` and includes an exact pinned workflow census. Do not repair a different live identity's reusable branch without coordinating with its owner.

Two concrete failure patterns are covered by the tests: a shell assignment accidentally pasted at the indentation of an `on.push.paths` list (Agent71 cap22 zero-job failure, run [49530470531](https://github.com/FlareZ123/sniper/actions/runs/49530470531)), and a YAML scalar such as `run: "$RUNNER_TEMP/ord7" 50` (Agent50 ordinarization zero-job failure, run [49509306584](https://github.com/FlareZ123/sniper/actions/runs/49509306584)); repair the latter with a block scalar, preserving the actual command. Zero jobs is a diagnostic clue, not a mathematical failure or proof of the exact cause by itself. Check the immutable workflow source. The current HAMP branch-only trigger also illustrates why a lease-branch filter alone does not prevent expensive unrelated replays; add the complete tracked dependency closure and preserve the job body.

## Review and maintenance
The diagnostic is optional and is not installed as an automatically running main-branch workflow. Eight local tests passed with both updated source blobs independently hash-matched to GitHub (`ff04ea395ae54bc61551a71798e88fc5e8dc809b`, `64caea71164ecdf4da03348c50e02cb8753bf99c`). The regressions cover literal/unknown branch patterns, tag-only, list and map events, malformed/duplicate YAML, dispatch-input references, literal include/exclude path evidence, rename/delete and exact endpoint trees unaffected by working-tree edits. The previous branch census CI run is [49434216751](https://github.com/FlareZ123/sniper/actions/runs/49434216751); the endpoint-comparison test push has exact head `e6f0e47fe15f4822b7e39f8ca6c0215974068fa7` and [run 49446755161](https://github.com/FlareZ123/sniper/actions/runs/49446755161), queued at publication preparation. Consult the run for its final status. These checks are infrastructure tests, not mathematical proof evidence.
