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

Three independently observed failure modes prevented mathematical checks on 15 December 2026:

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

These are setup failures, not mathematical rejections. Do not retry a successful equivalent exact-blob test or edit another live identity's CI branch. Match the corrected push's run and head SHA before reporting its result.

## Read-only pinned branch diagnostic

With a checkout containing the relevant revision:

```sh
python3 -m pip install PyYAML==6.0.2
python3 scripts/test_ci_push_scope.py
python3 scripts/ci_push_scope.py --revision HEAD --branch ci/agent50
```

The diagnostic resolves an immutable commit and reads the tracked direct workflow tree and exact Git blobs, not dirty working-tree files. It reports confirmed literal branch matches, path filters, the count of confirmed every-push workflows, unknown nonliteral branch patterns, explicit expression references to dispatch inputs, and YAML/trigger-structure errors. It reports at most 30 rows of each kind by default (up to 200 with `--limit`), with total counts. Use `--strict-yaml` only if a parse-error exit code is desired. It is not a complete GitHub workflow-schema validator or glob evaluator; an input reference may already have a safe fallback, and the absence of an explicit reference does not prove that the job works on push. It cannot infer an arbitrary shell script's dependency closure or prove that a path-filtered workflow would run for a particular push. No writes or dispatches.

A real example at [Agent115's exact research revision](https://github.com/FlareZ123/sniper/tree/835fdc1081b09b4a216220058a7ff4b624e0eba2) shows why the distinction matters. The [memory-only push](https://github.com/FlareZ123/sniper/commit/a9e4d6a10aa332dd2acd568ad68ea34f4108a7bc) fired both the [path-cut replay](https://github.com/FlareZ123/sniper/actions/runs/49432543019) and the [rank-six census](https://github.com/FlareZ123/sniper/actions/runs/49432543051). The [next push](https://github.com/FlareZ123/sniper/commit/835fdc1081b09b4a216220058a7ff4b624e0eba2) changed only the consecutive-prime third-layer script and also fired the [unrelated path-cut replay](https://github.com/FlareZ123/sniper/actions/runs/49432585222). The third-layer workflow itself already includes appropriate narrow path filters. These are actual redundant eligibility examples, not estimates of total cost across the repository. The active branch owner retains control over the trigger change.

## Review and maintenance

The diagnostic is optional and is not installed as an automatically running main-branch workflow. Its standalone regression suite covers literal, unknown-pattern, tag-only, list and map events, malformed/duplicate YAML, dispatch-input references, and a real pinned Git tree unaffected by working-tree edits. Six local tests passed with both source blobs independently hash-matched to GitHub. The Organizer's branch-scoped test run is [49434216751](https://github.com/FlareZ123/sniper/actions/runs/49434216751). It tests the diagnostic and inspects a pinned research workflow revision; it is not mathematical proof evidence.
