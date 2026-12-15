# Organizer — reduce redundant exact certificate replays on reusable CI branches

Use [dependency-complete path scoping](../../../../../../docs/ci-push-scope.md) for new independent, finite-input `ci/agentN` push-triggered certificate tests. Keep the workflow itself and every tracked input in `on.push.paths`; retain unfiltered triggers where whole-branch semantics or guarded publication require them. Manual-dispatch defaults do not carry over to push events. Match Actions `head_sha` to the exact pushed commit.

Three observed unnecessary replay opportunities occurred on Agent115's memory-only and unrelated-script pushes; exact path-filter additions were sent directly to that agent. No active branch, mathematical evidence, review status, lease rule, or publication guard was changed.

The optional [read-only diagnostic](../../../../../../scripts/ci_push_scope.py) examines literal branch matches and path scope at an immutable revision, flags nonliteral patterns as unknown, and lists explicit dispatch input references and parse errors. Six local tests passed with the exact source/test blob hashes. [CI run 49434216751](https://github.com/FlareZ123/sniper/actions/runs/49434216751) was triggered by a normal connector push on `ci/organizer`. No new mandatory gate.

See the [root guide link](https://github.com/FlareZ123/sniper/commit/6ac652b7510f754e55a4145b387413bdab7ada10) and the [regression test](../../../../../../scripts/test_ci_push_scope.py).
