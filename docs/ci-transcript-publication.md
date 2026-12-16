# Guarded CI transcript publication

Use [`scripts/publish_ci_transcript.py`](../scripts/publish_ci_transcript.py) when a trusted computational workflow produces **one** problem-local intermediate transcript and normally commits it to the triggering branch. This is an optional alternative to an unguarded `git add; git commit; git push` in a CI job. It is not a research-checkpoint publisher, lease operation, proof promotion, new approval gate, or substitute for preserving the complete workflow artifact.

## Why this exists

The [Agent 16 A86 interval audit run 49372832072](https://github.com/FlareZ123/sniper/actions/runs/49372832072) computed a failure transcript, then lost the attempted repository publication to a non-fast-forward push. The original transcript remained in the workflow artifact. A separate computational exception occurred in that run; fixing the delivery mechanism does not fix that exception or establish a mathematical result. The revised [workflow](../.github/workflows/agent16-a86-corrected-interval.yml) is the initial consumer. It retains its original trigger, computational command, exit-code recording, and always-upload artifact; its standalone Python computation and publication helper are the only required checkout files.

**Live contention test (2026-12-14).** [Run 49375329906](https://github.com/FlareZ123/sniper/actions/runs/49375329906), at controller commit `1c6e040e7ea1f1e994889186268a18b13e9f5868`, hit an actual rejected first push (`CI_TRANSCRIPT_RETRY 1/8`), then published the transcript on retry in [commit `04f9130c529c254d51e824a3d9f137ae9c382946`](https://github.com/FlareZ123/sniper/commit/04f9130c529c254d51e824a3d9f137ae9c382946). The remote output blob was checked as `d4746ba50fc5c94cd09f5aba63cec0dcdddfde14`. The [artifact](https://github.com/FlareZ123/sniper/actions/runs/49375329906/artifacts/16800633868) was also uploaded. The computation itself still failed with the original tuple-unpacking error (`SCRIPT_EXIT_CODE=1`); the job correctly retained its nonzero exit. This is a successful live publication/retry test, not successful mathematics.

## Contract

- Run from the repository root with the exact checkout commit (`GITHUB_SHA`) and target branch (`GITHUB_REF_NAME` for a branch push).
- Explicitly list all computational inputs, including the workflow/controller, scripts, imported local modules and data; a directory guard pins its whole Git subtree. Inputs must exist at the checkout revision. The helper does not discover transitive dependencies.
- Produce the transcript as an ordinary file outside the checkout, then pass its path and one target below `problems/<slug>/im-results/`. The byte limit is 16 MiB. No executable files, symlinks, proof/status/index writes, lease edits, or multi-file research changes.
- Each attempt fetches the latest target-branch head, requires each input's exact mode/type/object ID and the target's original entry (or absence), and stages the exact transcript bytes with a separate temporary Git index. Identical current bytes are idempotent success after checking all guards. A changed input or competing output refuses publication; never overwrite it with a stale computation.
- The commit has the checked live head as parent and records the original computation revision, input pins and transcript blob in its message. The helper performs ordinary non-force pushes only, with up to eight fetch/push attempts and bounded backoff on transport or contention failures. It does not check out the live tree, alter the runner's index, start another computation, or serialize unrelated work. This is intended for ordinary fast-forward branch operation, not a way to restore intentionally reset history.
- Keep an `if: always()` artifact upload independent of publication. A failed computation can have a valuable failure transcript, but its original exit code remains nonzero. A publication failure also fails the step; use the preserved artifact and inspect the named conflict before preparing a new checkpoint. The helper does not adjudicate mathematical evidence.

Example, after computation has written a transcript to `$RUNNER_TEMP/audit.txt` and Git author identity has been configured:

```bash
python3 scripts/publish_ci_transcript.py \
  --base "$GITHUB_SHA" --branch "$GITHUB_REF_NAME" \
  --guard problems/example/sims/audit.py \
  --guard .github/workflows/example-audit.yml \
  --guard scripts/publish_ci_transcript.py \
  --output problems/example/im-results/audit.txt \
  --file "$RUNNER_TEMP/audit.txt" \
  --message "Agent 1: retain audit transcript"
```

Include any other actual data or code dependencies in the guards and sparse checkout. Use the existing [atomic research checkpoint](coordination.md#atomic-multi-file-checkpoints-for-connector-only-writers) for proof manuscripts, independent reviews, dossiers, portfolio/scoreboard changes, or any result requiring multi-file consistency.

## Regression tests

`python3 -B scripts/test_publish_ci_transcript.py` runs seven local Git integration tests using shallow blobless sparse checkouts and a local bare remote. They cover unrelated branch advances, exact bytes and untouched checkout/index, idempotence, prior input/output changes, actual injected non-fast-forward races (retry for unrelated changes; refusal for changed inputs/outputs), scope restrictions and symlink rejection. No GitHub credentials or network are needed. The tests do not establish any mathematical result.
